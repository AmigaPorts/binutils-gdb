/* atof_generic.c - turn a string of digits into a Flonum
   Copyright (C) 1987-2026 Free Software Foundation, Inc.

   This file is part of GAS, the GNU Assembler.

   GAS is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 3, or (at your option)
   any later version.

   GAS is distributed in the hope that it will be useful, but WITHOUT
   ANY WARRANTY; without even the implied warranty of MERCHANTABILITY
   or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU General Public
   License for more details.

   You should have received a copy of the GNU General Public License
   along with GAS; see the file COPYING.  If not, write to the Free
   Software Foundation, 51 Franklin Street - Fifth Floor, Boston, MA
   02110-1301, USA.  */

#include "as.h"
#include "safe-ctype.h"
#include <limits.h>

#define ASSUME_DECIMAL_MARK_IS_DOT

/***********************************************************************\
 *									*
 *	Given a string of decimal digits , with optional decimal	*
 *	mark and optional decimal exponent (place value) of the		*
 *	lowest_order decimal digit: produce a floating point		*
 *	number. The number is 'generic' floating point: our		*
 *	caller will encode it for a specific machine architecture.	*
 *									*
 *	Assumptions							*
 *		uses base (radix) 2					*
 *		this machine uses 2's complement binary integers	*
 *		target flonums use "      "         "       "		*
 *		target flonums exponents fit in a long			*
 *									*
 \***********************************************************************/

/*

  Syntax:

  <flonum> ::= <optional-sign> <decimal-number> <optional-exponent>
  <optional-sign> ::= '+' | '-' | {empty}
  <decimal-number> ::= <integer>
  | <integer> <radix-character>
  | <integer> <radix-character> <integer>
  | <radix-character> <integer>

  <optional-exponent> ::= {empty}
  | <exponent-character> <optional-sign> <integer>

  <integer> ::= <digit> | <digit> <integer>
  <digit> ::= '0' | '1' | '2' | '3' | '4' | '5' | '6' | '7' | '8' | '9'
  <exponent-character> ::= {one character from "string_of_decimal_exponent_marks"}
  <radix-character> ::= {one character from "string_of_decimal_marks"}

  */

/* The position of the leading digit is limited to this.  Extended and
   quadruple precision reach 10**4932.  */
#define MAX_DECIMAL_EXPONENT 8191

/* Digits that can make a difference.  The middle of two quadruple
   precision numbers has at most 11564 digits, that of the other formats
   fewer.  */
#define MAX_DIGITS 11600

/* Exact numbers are arrays of these, lowest first.  */
typedef uint32_t limb;
#define LIMB_BITS 32
#define LITTLENUMS_PER_LIMB (LIMB_BITS / LITTLENUM_NUMBER_OF_BITS)

/* A step multiplies or divides by up to this many powers of ten.  */
#define STEP_DIGITS 9
#define STEP 1000000000

static const limb power[STEP_DIGITS] =
  { 1, 10, 100, 1000, 10000, 100000, 1000000, 10000000, 100000000 };

/* Enough limbs for a number of N decimal digits.  */
#define LIMBS_FOR_DIGITS(N) ((N) * 3322ul / (1000 * LIMB_BITS) + 1)

/* Multiply the SIZE limbs at NUMBER by FACTOR and add CARRY.  Return the
   new size.  */

static inline unsigned int
multiply_add (limb *number, unsigned int size, limb factor, limb carry)
{
  unsigned int i;

  for (i = 0; i < size; i++)
    {
      uint64_t product = (uint64_t) number[i] * factor + carry;

      number[i] = product;
      carry = product >> LIMB_BITS;
    }
  if (carry != 0)
    number[size++] = carry;
  return size;
}

/* Divide the SIZE limbs at NUMBER by DIVISOR and return the remainder.  */

static inline limb
divide (limb *number, unsigned int size, limb divisor)
{
  uint64_t remainder = 0;

  while (size-- != 0)
    {
      remainder = remainder << LIMB_BITS | number[size];
      number[size] = remainder / divisor;
      remainder %= divisor;
    }
  return remainder;
}

int
atof_generic (/* return pointer to just AFTER number we read.  */
	      char **address_of_string_pointer,
	      /* At most one per number.  */
	      const char *string_of_decimal_marks,
	      const char *string_of_decimal_exponent_marks,
	      FLONUM_TYPE *address_of_generic_floating_point_number)
{
  int return_value = 0;		/* 0 means OK.  */
  char *first_digit;
  unsigned int number_of_digits_before_decimal;
  unsigned int number_of_digits_after_decimal;
  unsigned long decimal_exponent;
  unsigned int number_of_digits_available;
  char digits_sign_char;

  /*
   * Scan the input string, abstracting (1)digits (2)decimal mark (3) exponent.
   * It would be simpler to modify the string, but we don't; just to be nice
   * to caller.
   * We need to know how many digits we have, so we can allocate space for
   * the digits' value.
   */

  char *p;
  char c;
  int seen_significant_digit;

#ifdef ASSUME_DECIMAL_MARK_IS_DOT
  gas_assert (string_of_decimal_marks[0] == '.'
	  && string_of_decimal_marks[1] == 0);
#define IS_DECIMAL_MARK(c)	((c) == '.')
#else
#define IS_DECIMAL_MARK(c)	(0 != strchr (string_of_decimal_marks, (c)))
#endif

  first_digit = *address_of_string_pointer;
  c = *first_digit;

  if (c == '-' || c == '+')
    {
      digits_sign_char = c;
      first_digit++;
    }
  else
    digits_sign_char = '+';

  switch (first_digit[0])
    {
    case 's':
    case 'S':
    case 'q':
    case 'Q':
      if (!strncasecmp ("nan", first_digit + 1, 3))
	{
	  address_of_generic_floating_point_number->sign =
	    digits_sign_char == '+' ? TOUPPER (first_digit[0])
				    : TOLOWER (first_digit[0]);
	  address_of_generic_floating_point_number->exponent = 0;
	  address_of_generic_floating_point_number->leader =
	    address_of_generic_floating_point_number->low;
	  *address_of_string_pointer = first_digit + 4;
	  return 0;
	}
      break;

    case 'n':
    case 'N':
      if (!strncasecmp ("nan", first_digit, 3))
	{
	  address_of_generic_floating_point_number->sign =
	    digits_sign_char == '+' ? 0 : 'q';
	  address_of_generic_floating_point_number->exponent = 0;
	  address_of_generic_floating_point_number->leader =
	    address_of_generic_floating_point_number->low;
	  *address_of_string_pointer = first_digit + 3;
	  return 0;
	}
      break;

    case 'i':
    case 'I':
      if (!strncasecmp ("inf", first_digit, 3))
	{
	  address_of_generic_floating_point_number->sign =
	    digits_sign_char == '+' ? 'P' : 'N';
	  address_of_generic_floating_point_number->exponent = 0;
	  address_of_generic_floating_point_number->leader =
	    address_of_generic_floating_point_number->low;

	  first_digit += 3;
	  if (!strncasecmp ("inity", first_digit, 5))
	    first_digit += 5;

	  *address_of_string_pointer = first_digit;

	  return 0;
	}
      break;
    }

  number_of_digits_before_decimal = 0;
  number_of_digits_after_decimal = 0;
  decimal_exponent = 0;
  seen_significant_digit = 0;
  for (p = first_digit;
       (((c = *p) != '\0')
	&& (!c || !IS_DECIMAL_MARK (c))
	&& (!c || !strchr (string_of_decimal_exponent_marks, c)));
       p++)
    {
      if (ISDIGIT (c))
	{
	  if (seen_significant_digit || c > '0')
	    {
	      ++number_of_digits_before_decimal;
	      seen_significant_digit = 1;
	    }
	  else
	    {
	      first_digit++;
	    }
	}
      else
	{
	  break;		/* p -> char after pre-decimal digits.  */
	}
    }				/* For each digit before decimal mark.  */

#ifndef OLD_FLOAT_READS
  /* Ignore trailing 0's after the decimal point.  The original code here
     (ifdef'd out) does not do this, and numbers like
    	4.29496729600000000000e+09	(2**31)
     come out inexact for some reason related to length of the digit
     string.  */

  /* The case number_of_digits_before_decimal = 0 is handled for
     deleting zeros after decimal.  In this case the decimal mark and
     the first zero digits after decimal mark are skipped.  */
  seen_significant_digit = 0;
  unsigned long subtract_decimal_exponent = 0;

  if (c && IS_DECIMAL_MARK (c))
    {
      unsigned int zeros = 0;	/* Length of current string of zeros.  */

      if (number_of_digits_before_decimal == 0)
	/* Skip decimal mark.  */
	first_digit++;

      for (p++; (c = *p) && ISDIGIT (c); p++)
	{
	  if (c == '0')
	    {
	      if (number_of_digits_before_decimal == 0
		  && !seen_significant_digit)
		{
		  /* Skip '0' and the decimal mark.  */
		  first_digit++;
		  subtract_decimal_exponent--;
		}
	      else
		zeros++;
	    }
	  else
	    {
	      seen_significant_digit = 1;
	      number_of_digits_after_decimal += 1 + zeros;
	      zeros = 0;
	    }
	}
    }
#else
  if (c && IS_DECIMAL_MARK (c))
    {
      for (p++;
	   (((c = *p) != '\0')
	    && (!c || !strchr (string_of_decimal_exponent_marks, c)));
	   p++)
	{
	  if (ISDIGIT (c))
	    {
	      /* This may be retracted below.  */
	      number_of_digits_after_decimal++;

	      if ( /* seen_significant_digit || */ c > '0')
		{
		  seen_significant_digit = true;
		}
	    }
	  else
	    {
	      if (!seen_significant_digit)
		{
		  number_of_digits_after_decimal = 0;
		}
	      break;
	    }
	}			/* For each digit after decimal mark.  */
    }

  while (number_of_digits_after_decimal
	 && first_digit[number_of_digits_before_decimal
			+ number_of_digits_after_decimal] == '0')
    --number_of_digits_after_decimal;
#endif

  if (flag_m68k_mri)
    {
      while (c == '_')
	c = *++p;
    }
  if (c && strchr (string_of_decimal_exponent_marks, c))
    {
      char digits_exponent_sign_char;

      c = *++p;
      if (flag_m68k_mri)
	{
	  while (c == '_')
	    c = *++p;
	}
      if (c && strchr ("+-", c))
	{
	  digits_exponent_sign_char = c;
	  c = *++p;
	}
      else
	{
	  digits_exponent_sign_char = '+';
	}

      for (; (c); c = *++p)
	{
	  if (ISDIGIT (c))
	    {
	      if (decimal_exponent > LONG_MAX / 10
		  || (decimal_exponent == LONG_MAX / 10
		      && c > '0' + (LONG_MAX - LONG_MAX / 10 * 10)))
		return_value = ERROR_EXPONENT_OVERFLOW;
	      decimal_exponent = decimal_exponent * 10 + c - '0';
	    }
	  else
	    {
	      break;
	    }
	}

      if (digits_exponent_sign_char == '-')
	{
	  decimal_exponent = -decimal_exponent;
	}
    }

#ifndef OLD_FLOAT_READS
  /* Subtract_decimal_exponent != 0 when number_of_digits_before_decimal = 0
     and first digit after decimal is '0'.  */
  decimal_exponent += subtract_decimal_exponent;
#endif

  *address_of_string_pointer = p;

  number_of_digits_available =
    number_of_digits_before_decimal + number_of_digits_after_decimal;
  if (number_of_digits_available == 0)
    {
      address_of_generic_floating_point_number->exponent = 0;	/* Not strictly necessary */
      address_of_generic_floating_point_number->leader
	= -1 + address_of_generic_floating_point_number->low;
      address_of_generic_floating_point_number->sign = digits_sign_char;
      /* We have just concocted (+/-)0.0E0 */

    }
  else
    {
      /* The number is DIGITS * 10**EXPONENT.  Compute it exactly in limbs,
	 then keep the highest littlenums that fit.  */
      LITTLENUM_TYPE *low = address_of_generic_floating_point_number->low;
      unsigned int precision
	= address_of_generic_floating_point_number->high - low + 1;
      long dec_exp = (long) decimal_exponent;
      bool out_of_range = return_value != 0;
      long magnitude = 0;
      long exponent;
      unsigned long scale;
      unsigned int size, shift, count, n, i;
      limb *number, digits;
      bool inexact = false;

      if (!out_of_range)
	{
	  if (dec_exp >= 0)
	    {
	      if (dec_exp > MAX_DECIMAL_EXPONENT
		  || number_of_digits_before_decimal
		       > (unsigned long) (MAX_DECIMAL_EXPONENT - dec_exp))
		out_of_range = true;
	      else
		magnitude = dec_exp + (long) number_of_digits_before_decimal;
	    }
	  else
	    {
	      unsigned long neg_exp = -(unsigned long) dec_exp;
	      if (number_of_digits_before_decimal >= neg_exp)
		{
		  unsigned long diff
		    = number_of_digits_before_decimal - neg_exp;
		  if (diff > MAX_DECIMAL_EXPONENT)
		    out_of_range = true;
		  else
		    magnitude = (long) diff;
		}
	      else
		{
		  unsigned long diff
		    = neg_exp - number_of_digits_before_decimal;
		  if (diff > MAX_DECIMAL_EXPONENT)
		    out_of_range = true;
		  else
		    magnitude = -(long) diff;
		}
	    }
	}

      if (out_of_range)
	{
	  address_of_generic_floating_point_number->exponent = 0;
	  address_of_generic_floating_point_number->leader
	    = -1 + address_of_generic_floating_point_number->low;
	  address_of_generic_floating_point_number->sign = digits_sign_char;
	  return ERROR_EXPONENT_OVERFLOW;
	}

      count = number_of_digits_available;
      if (number_of_digits_available > MAX_DIGITS)
	number_of_digits_available = MAX_DIGITS;
      exponent = magnitude - (long) number_of_digits_available;

      /* For a negative exponent, start with as many limbs below the digits
	 as the division takes away, and enough for PRECISION more.  */
      scale = exponent < 0 ? -exponent : exponent;
      shift = 0;
      if (exponent < 0)
	shift = LIMBS_FOR_DIGITS (scale) + precision / LITTLENUMS_PER_LIMB + 1;
      number = xcalloc (shift + LIMBS_FOR_DIGITS (number_of_digits_available)
			+ (exponent < 0 ? 0 : LIMBS_FOR_DIGITS (scale)) + 1,
			sizeof (*number));

      size = 0;
      digits = 0;
      n = 0;
      for (p = first_digit; count != 0; p++)
	if (ISDIGIT (*p))
	  {
	    count--;
	    if (number_of_digits_available != 0)
	      {
		digits = digits * 10 + (*p - '0');
		number_of_digits_available--;
		if (++n == STEP_DIGITS)
		  {
		    size = multiply_add (number + shift, size, STEP, digits);
		    digits = 0;
		    n = 0;
		  }
	      }
	    else if (*p != '0')
	      inexact = true;
	  }
      size = shift + multiply_add (number + shift, size, power[n], digits);

      /* Dividing in steps gives the same quotient as dividing once, and
	 the number is exact if no step leaves a remainder.  */
      for (; scale >= STEP_DIGITS; scale -= STEP_DIGITS)
	if (exponent > 0)
	  size = multiply_add (number, size, STEP, 0);
	else
	  {
	    if (divide (number, size, STEP) != 0)
	      inexact = true;
	    if (number[size - 1] == 0)
	      size--;
	  }
      if (exponent > 0)
	size = multiply_add (number, size, power[scale], 0);
      else if (divide (number, size, power[scale]) != 0)
	inexact = true;

      /* From here on SIZE and SHIFT count littlenums.  */
#define LITTLENUM(I) \
  ((LITTLENUM_TYPE) (number[(I) / LITTLENUMS_PER_LIMB] \
		     >> ((I) % LITTLENUMS_PER_LIMB \
			 * LITTLENUM_NUMBER_OF_BITS)))
      size *= LITTLENUMS_PER_LIMB;
      shift *= LITTLENUMS_PER_LIMB;
      while (LITTLENUM (size - 1) == 0)
	size--;

      count = size < precision ? size : precision;
      for (i = 0; i < count; i++)
	low[i] = LITTLENUM (size - count + i);
      address_of_generic_floating_point_number->leader = low + count - 1;
      address_of_generic_floating_point_number->exponent
	= (long) (size - count) - (long) shift;
      address_of_generic_floating_point_number->sign = digits_sign_char;

      /* Set the lowest bit if anything below it was cut off, to tell a
	 number just above the middle of two others from the middle.  */
      for (size -= count; size != 0 && !inexact; size--)
	inexact = LITTLENUM (size - 1) != 0;
      if (inexact)
	*address_of_generic_floating_point_number->low |= 1;

      free (number);
    }
  return return_value;
}

/* end of atof_generic.c */
