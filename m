Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633435;
	b=1C8GK13QlgfCDvqkYNfEi3te3u67b/M1teMzoU2897a5paVPw7ByRsqTMJJBcsC/scUM
	 zmbkXxRmEI2I0S6SBwQiOkk7wOlcxBwGBoStRdT7zc8bhPgitVYZ3DebfVIfmZqOWrWpZ
	 W2d42KJU/bXYPZMVlC+K8D7um2bbLsbXn9pzlE2ZAs/6obiuIp6/9IPmjrt8I2cr610L2
	 G88JHEe8/urOmEq2fZNOuqYy/QlnK9uQ/EAmaxHVqX53N7g3keBP+cWiX4jFiGy14JSbT
	 PPY3TwARvuUG8xJOgUnyppIlgfkjFxlwibMPnrg+hcxAA/9sMUvmdSXuxB5+1Nv0DFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
	b=Wqk/UYgDvWhezBQrt4hQQkI8c7pUtBrtoxnqIRUtpQh6rHnJL5iW+yPxgA8CFEoI4WPz
	 kOya2ybqa764MCUIZh3FTuyDIZG6j16wQL3GWRf40HAXF5zw2wSDPkaNOTPFwK4FP7WxG
	 vWQvmXD4ju2PiNwzin+VGxkEsnJPdq4vwa1+jbWoyU/Z0pBvQmMDxe6+KtH+5697S2qwz
	 QEzqVprxlkU+D8XrXbdQAMJwK2SWExn5z3IjD0g4NZt8K1L8qeDNUhQcKDJyh/udI/QjA
	 54MPu1OIdJj1F+60vIhOq5Li8HDnBmeL1DoergfjcGAy6YnnYotZvmdTpW3Wj+r6QHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GxI8uk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB88B606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 22:37:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB88B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z3GxI8uk
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-58047a75c63so815665b6e.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633434; cv=none;
        d=google.com; s=arc-20260327;
        b=UrcXu4vqzDSm2kttRoVBKOCVto/OsET2EboSoc+f2rDPXNHOk9YIdktZqI2U9UFmCt
         AwB+DFxhtmnWkXaYpuYuQPKl1rFmR5RIFU3Ugr6Ihsu8GZL84r/PtTC6MawVJ0k+M/P1
         w5FsTdV2dGJv2CKj05SDA7rGM1AbmzgOh9brHUkynnKamBy04vR2Je6Xyr0VKDaWF/OE
         hNubsM1ma4Y12rPdaDQs6tGCzmVduHS/AEwWWIscaHUQl7VMJOM3NVsilfOcAGSxQVXs
         Fv3z9ETrnalVe7eupiIRIxATmuDKn7MY1khyD2VOGYcrFMGqeWG3gVUZjQZqbQVxkeE4
         U5kQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
        fh=FDKPvm4a+fPitmevjIOjBQ+6AX7e6/25Kf/QbXmiDXk=;
        b=D4Ja0sKV0YSiVuw/mT5ND+dbwOek9kI1gu+ZHv2w+E2mWBYlEveSjlWkhfOQR2Ysdh
         1NcmkRsoCGKfM1Xu8WAQKuZ1Q2mcBIoYJHalVs69oT0ruKGP+q4rrasaThCjXxG2Bodx
         oE4MFOwj4wQ3m5cAHiMNc0RD7Gjyneti6Kbo9Rx64uYnpklcDpPKCwo9cHS8OQxHZnID
         TkKvQg1YUQ0DeP4fDQ2cfroSuxBVEsSy/PEuCHnRB7b4NaZQUbJtSz1Rplm8DBRyRNmD
         ToEdJbe4XJaTTVod9JD/Qulli1B8TQZf4YuWgRkoNvYzUPyx/p34xjkk1NlAo/NYOE1M
         MsvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633434; x=1798238234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
        b=Z3GxI8ukHo4fhozMyBa7+bXyeo4wRKhLupJ+Kd4RW5v1yo+Ig7yZy24b4zyNcgHi+3
         JD7gvHP3YV0OyN54CpvpzWmR5xIk/8lUk6SeNBl5xoBr73Q8jbtNawP9pesA1vkqanMJ
         UFSdN9sCdRp9M/WIjlV7GO8RAalokXaQRAAYdwYPHhno/ratwR6iAQ3Kqcnkh5k1FOKR
         Z/uGAvY3g+SJ6YR2x8dgjBuuF4o5chbEQshrBJ4E0qZ1YXT0cQocO2m3+W+QwZNyjkmq
         ldH2//o9QgJrIEljjKs1vSVObAoAKM9HoT8BAImTOu+mHBNGVfKv44ykGlYKQa7M3Led
         r/cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633434; x=1798238234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jj9/cjLpVE4s04lvhyjD+voUWtw9NGh3KdpiS87Fm6k=;
        b=rPPLRNW429IMq2NVlCNuv5Rnu6dTQ8Tny2eulRfZ9dkIA5oZsU+e7qV5FdhAU9NO+h
         2FtrrqIesfAucnh1hc45k6yA22+CNzNn8aGyT5yfZKwZeFSygRYqEtyZqxPF4dAJPHET
         citZyIH5zoOVdzK6tr3prJI6niB0K2N+NB3oiia4imbMAYZAMqfJMnr6P0JLo09pd6VT
         bY0Nuv2J26EXdR0Awe7xQZRcVFmoXNIn75IODv66KBTzmtEw3oRrjRhoE45dFhJpjQgL
         qTbzbHYVMWmhA9WPtam9c1Tb82DDAf0xcdlHKIuQBpyE4czbvrIDj+7Xgnfi1bozaK+9
         D0Lw==
X-Forwarded-Encrypted: i=1; AL+hErEHpp+khWLDyPZQSXrIL82iEjp1n+a3wtjPa9dqoCmnmqwuV2CrqOulBh4UfMbxj8yRkG1TKzc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbyRIYfZ5vaSS9TWm6U4gHN6qXqVJgpKblHAehkPyBjZGtL2bP
	9EVpte9KXpaCK0xVcDbwKhybzVOVqm8k73UoSQyGbZE5R6beGITkr02OSsWaDX08XbiomDJ5ml8
	5TRZfkQyIF9DZ09/0IZfWiwxAivQ3/hE=
X-Gm-Gg: AZFdTZfWDeDv+Y3XqyLPwStXLLzGHxaJNxEfcmtE3/P3pBzY6M6XNKHpCnRQkWUw/xV
	MUP/o6mjDMz0ztykIxaDtMh8FRA4Epm+fPBplKL429IKXcddempfyZhhyz08wWE7oGUqRXg6P/F
	evZiOHOU/ISp+OjoBcoCZsKrhZIdfbOmAK60meJjIsTLpFIjR++5fKYNw/5zoQOOMsHoBtyfUBq
	FTZ1dnM9pqB3t621qr3CWB62DKwIlsWSe0q6ExhRLqQkwnDOAFjkifGwEyQRFXzOVcOPQ9FtU8m
	AafOG/1eznFEgSgH7bSDmYltOSQBT7uuUaWECKFcNCpmZIzv5Fquw28mvyek260v1MIwPowwobW
	TjDEnKdT6+12nX2bV6iWYSzcY2eDKAFGpxZ0F3Eg/H/tCef6JHHGoE527MT42kOVcOwR5JBaS6P
	xwqKymW81tLzgf7qvXO20Ck2OtjYdTbK80B/KJ8bsHO2CM6Oh02qDoWvsTttXt2Lk+I54A/BNNm
	A==
X-Received: by 2002:a05:6808:3027:b0:574:17be:1add with SMTP id
 5614622812f47-585422c58a9mr122781b6e.14.1797633433889; Fri, 18 Dec 2026
 14:37:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
In-Reply-To: <20261218-timekeeping-aux-inject-offset-v1-1-4dcfd1140947@linutronix.de>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 18 Dec 2026 14:37:02 -0800
X-Gm-Features: Aa3M54qUuPRLKrsqBDUcojosMda4rsLq_FNfXFVUIIObv6SInKCsDiqb0r3Cwbk
Message-ID: <CAGEkeHe7R9kD6pDKX4pEEhGbER6BSbBz0wyo9UOskhCYoRG91A@mail.gmail.com>
Subject: Re: [PATCH] timekeeping: Validate the offset for auxiliary clocks as timespec64
To: =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>
Cc: John Stultz <jstultz@google.com>, Thomas Gleixner <tglx@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Miroslav Lichvar <mlichvar@redhat.com>, Avi Weiss <thnkslprpt@gmail.com>, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 3:38 AM Thomas Wei=C3=9Fschuh
<thomas.weissschuh@linutronix.de> wrote:
[...]
> +               if (timespec64_compare(&aux_to_monotonic, ts) > 0 ||
> +                   !timespec64_valid_settod(&tmp)) {

I tried phc2sys syncing a freshly enabled CLOCK_AUX0 to a PHC that
was created after it, and the first step back now gets EINVAL. Since
timespec64_valid_settod() already rejects a negative tmp, could the
compare be dropped, or am I missing something?

Thanks,
Hungyu
