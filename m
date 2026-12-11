Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797006223;
	b=b5cCNe56lVszQ+NUcnZnUmCB7yEw4tsVFTB0q4sYTHL5s6sGr8wMdhnoqfp/TDXag1BM
	 9SXbPPkELJ2LvN+dElQ39oKyWS1idy71xUrvzUh9rqHP2lljKd7atJ/75UvYgB9NahJaB
	 eO3XequjRSu/DyDOEiBfKhy9OTUFvNPvwfdK9iOEOzuqTEvBqkNMiRwDY+58UoQhFBLOQ
	 OFs3hbms6vNMDn+ObUy8s/DMJhLYZ3Q1m6a/TmboZF7M2JYR2/wcyqtHjsJUR1kaEKf1g
	 qHH1xIEaP4PUvDqtxh5qJJNBZLKCYzpXgQF1v3BJh7xoZt25PS1oEhGlbMB5N08cxSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
	b=EsERHZLCB556FbFYQusolETvHXGF0UF/WXZ+2qRiKOl9vH9Zc450Z6H/vt0iKgI2KSog
	 lipOdpQQOV+MuzyYh3S6tdQUqKTHO++rX3bFq9863EFc+/FVU+j2bDBdx2xCc4ZwvRtSG
	 bzuhAzTJ8VwqK8kOCsZrVNwYcKfORWOGC3+0Kn2a+3Yb8oOcfg3OTq+j3z/Vbe44KQfTZ
	 oB7UqQBE+HK1J+ESRf7DTyGbvSgQK9Gqcy0KDnFbTnStbTwEsjwTr2NQFYAvWUBi4YsB4
	 bt4CKKNTH+M/qMgcbYCNWKvWUiNbk+A++aDPxt1eeqB3zoYo6Gtny7emG+W/T8YqTQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AZC1yqN7;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C0F1606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:23:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C0F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=AZC1yqN7
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso1432140a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:23:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006222; cv=none;
        d=google.com; s=arc-20260327;
        b=jF6FIBFCdfYZTdsKjEfA5jtpVwRjjlV0atVcLXcK+nx2rF/Go7YnXJ8EJ7B5Y1aWzP
         phbNdRDU+Dj+pW3F1jB4lJHvefxVOKqnRZakiPhlGGdJFULOVj/GyCbwFfUR8tPKlWV/
         FuEgBeZPNJ7eNOGDB3jxDW2g0KHOBludRD8mKpy9t+PaUdtb6/5pWSW3cg1zw/IUCQb0
         SYDfPIS2GJeY7ah+eoD2QvtL/+TkngKTIILsh5kVx+Z5GK6351F6NCJO5See10t9JUeE
         lNWHqIFGuzxvnKjG58+czFXyvz3gIaXVrLSkm8Xd9ciL4XBIkf0nKOpCsGGP0GFtN4Qu
         kpig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        fh=E9SrDwJgTwsQCsTCqM9iUJTJoznt0GNXJj+HZ099BbY=;
        b=XBh0r5eRUu8V5ozvH87HrgkpFpxcA6rcYFTWAwhJi0Kp/uM+4MgjNbtl1JG8iAWOpI
         UTUwsMqCOo9WH8AIuoUKpMDevOix35ZUs8PFKutpv3vYuyAJfqcmvpYKfVYT/QqoM5q9
         MTk9HbujOt0hmHsYDQC2cIqyOrBG3pOkpduiYk2xVD/yqtBKyU/RmTo9vm9B28OFCOAJ
         3UhZaJX5AZvhcPleiRRRFx1xTdQCHlxSYbSDY3cz6FIvbbolDPW3JjOLy8t2OK9RnDf6
         AWTn4O3qzjMSxXIdsQI9WN5kS4tRHIihNT+yK1QUrJb6YbbPkWwwgbbjwo2NEXWsOBU0
         gapg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797006222; x=1797611022; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        b=AZC1yqN75kN8PXWJ92/swGloaASQoz9UbrlSeOgVVoNjNw4wxYkoEt4DXnUr5LZRbh
         Fag27BcN9xy6CIqNskdl962uP6/8HGNfguPexnzATG3NOVzWcbDmBmWRKABSfC8YEGvn
         qQuqL20jAZ4nqYM7ZdFeTx7xQEgj3aax3FBRkTj2P9J4Qx87ILisEr77JBJnijS8wnd8
         OAFmHM1MI1ReZlN6HvN4Qaa7oRMbPGAIOtjKH8SC09mQVHxrhgkJUjrW/vof5y03J20P
         jQdVl51vvusflQ+t8vhL9yS0n+EuIJUkVxodGbKaYOOSFK2293ZYyo6CZwMxbAOnUl4n
         izFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006222; x=1797611022;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LxNeoXahhKpUM4XMNpUhz7FHPNwmGMrGhST3HCachzA=;
        b=AEczRWH9WWUqaIyKUz6gA0LnNi/akDbj+6rSAWOGAszG1mdNgHa9yt8ovrPvF7oexd
         Ch46NKXML7se1L559SOrr5M0c1y5tw1BHfriGV+HiDwUh6KHqsliAD1K158M6K78+Hmu
         XjP7vQk5mRew/2orZA9+ABx6bzeE0bY4A5p6sHciOvwcH8uNn1i/GtQT3QZiXaTTBrGT
         SHG8E74jX3jW1+iBqIsTB0W0ifyPtUD6jYRXSV7fldbn3Fs/VRPz3sEomolX6kZ5dF7E
         XpHevkC2BLrQPS490h1tMr6xpl+YPAHg+TbG6M++GflcT5BHKcHv43XaA4laOFtaKAvg
         z1/g==
X-Forwarded-Encrypted: i=1; AL+hErE0qNoETzDqpZHxQ8WgiSakpT9ZQ/sIB5V+id5WXUhSNJMswG/5CWTKvUS9p5SmtdAKwdClASQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KXlZ70ID17TEMMH2kUNzBmxV6rBspmGY3RDgIWQMO14m12O8l
	sHLY73oH1qMludjhWEWOi7EnOjz4choArRlbAH/OMexgEpIdUrBwgDvc6kvlVKjEMnZn33Bgf/S
	bHyQNVQhDTo+eitqvjs+yypdqBrWs5G5DEQHaMIj+wA==
X-Gm-Gg: AZFdTZdf7GCx3tdttWmJeTU2Ng48G9WgLBwUH4EPBcvRs1LVlujgapVm4CtoGyaC2QD
	bYh9JYNrO41E1ExLU4sUQQrax7bfEUT1ItZKHT7R2EmTjPX2VZd+j3fiz+tRmZi+ujnJVB9f5B8
	ZbOGzXhiy1zOJIPvjgQbY3kDrNeQmjx5+iFhOsJs0tcqD9nSVE3mwrBsGB2e9wsaPy8qSXY9Z99
	si2EP07KcZ+K7Fgh0OV6bfrwJy7JVqYqnuRpkm3L4yGRsJO/gADfgsRnei+PeoSrnALR+6G6Ofw
	9gwsW5iDk6BIEtYYcVNX7A068JAzeIc/U+8f/WUFdc6NZfzF7mKpdareOiH0wyOLp6QL5mY5aCy
	gRqmDLOXWmJhFCtTj7K3W0g7Bji7Tv4/Stwp3SpT5PLsG09EOCTlaxOFhzk8MV2mDpuLEzgCSuB
	n9cZrF222mm/H1V9E=
X-Received: by 2002:a17:907:2d28:b0:c55:88ad:b5 with SMTP id
 a640c23a62f3a-c55d7025d31mr202233766b.19.1797006221697; Fri, 11 Dec 2026
 08:23:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-pca953x-level-reenable-v3-0-5faa8dccbddb@flipper.net> <axwVjG6b-BKj4qwj@ashevche-desk.local>
In-Reply-To: <axwVjG6b-BKj4qwj@ashevche-desk.local>
From: Alexey Charkov <alchark@flipper.net>
Date: Fri, 11 Dec 2026 20:23:30 +0400
X-Gm-Features: Aa3M54rgaSutCffNVEDoTfT43lGOyLV7OwrKN8_8dOwwkrDLtvrOcUlHsDi3BIs
Message-ID: <CAKTNdwHJxh+Socb8cx1NTmRCpJ=dXXNiF8ZOUVicgb1tomUS+A@mail.gmail.com>
Subject: Re: [PATCH v3 0/6] gpio: pca953x: Re-check level-triggered interrupts
 that stay active
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
	Emanuele Ghidoli <emanuele.ghidoli@toradex.com>, 
	Francesco Dolcini <francesco.dolcini@toradex.com>, bui duc phuc <phucduc.bui@gmail.com>, 
	Potin Lai <potin.lai.pt@gmail.com>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	linux-gpio@vger.kernel.org, linux-doc@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 7:24=E2=80=AFPM Andy Shevchenko
<andriy.shevchenko@linux.intel.com> wrote:
>
> On Fri, Dec 11, 2026 at 12:39:31PM +0400, Alexey Charkov wrote:
> > The pca953x-family expanders only interrupt when an input changes, so
> > the driver's emulation of level-triggered interrupts misses a level tha=
t
> > is still active once its handler has run, or once its consumer enables
> > it again. On a Rockchip RK3576 board where the interrupt of a FUSB302
> > USB PD controller goes through a TCA6416, this loses messages in most
> > USB PD negotiations. With the FUSB302 handling its interrupt in the IRQ
> > thread [1], the driver stops getting interrupts altogether after a burs=
t
> > of USB PD messages.
> >
> > Patch 1 fixes a deadlock that is already there: suspend calls
> > disable_irq() with i2c_lock held, which waits for the IRQ thread, which
> > takes i2c_lock to read the inputs. Sashiko found it in review of v1,
> > which made it far easier to hit, and the rest of the series relies on
> > the fix.
> >
> > Patch 2 splits the IRQ handler and bus sync into helpers to make the
> > following fixes more digestible. Patches 3-5 are the fixes themselves, =
all
> > candidates for stable as one batch. Patch 6 adds a brief doc paragraph =
on
> > what the emulated level-triggered interrupt logic can and cannot do on
> > these chips.
> >
> > Note that the rescan in patch 3 is deliberately uncapped. A consumer th=
at
> > returns IRQ_HANDLED with its line still active storms on any
> > level-sensitive interrupt controller as well, and a cap would drop a le=
vel
> > that is still active, with nothing to retry it for an expander nested
> > behind another one.
> >
> > Deliberate limitations worth mentioning:
> > If an expander resumes while another one sharing its parent interrupt
> > still keeps it disabled, it handles its active levels once, and leaves
> > one still active after that to its next interrupt. A level-triggered
> > wakeup interrupt that its consumer enables only after the expander has
> > suspended does not abort the suspend, and is re-checked on resume. Of
> > the boards in linux-next, only TQ's MBLS1028A and MBa8Mx have a
> > level-triggered interrupt (from an Ethernet PHY) on an expander sharing
> > its parent interrupt, and a PHY clears its interrupt in its handler.
> > Only two Facebook BMCs (ventura2 and rainiera6) nest expanders, and
> > nothing there takes an interrupt from a nested one.
> >
> > Tested on a Flipper One with the FUSB302 interrupt going through a
> > TCA6416: Ping floods from another board at either power role, suspend
> > to RAM woken by a single Ping and under a Ping flood, and USB PD
> > negotiation with an iPhone 17 Pro. With a 50ms delay added after each
> > nested handler to widen the window, v1 hangs in suspend under a Ping
> > flood, and v2 and v3 do not.
>
> It still looks much too much of AI slop per patches 2, 3, and 5. Can you
> rethink the design and try to make the approach cleaner, please?

"AI slop" sounds a bit harsh, but I agree that it's now quite a
snowball of incremental additions. I did indeed react to Sashiko's
comments by adding stuff to fix gaps it pointed out and not by
rethinking the whole thing. I will give it another try, thank you for
bearing with me here.

Best regards,
Alexey
