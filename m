Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798025049;
	b=oNfEWcWOCNIz8VsgRp3WnjXw2W6+BH/wggF7c4Bu1feqwcltgKuWwIUGHfx0l1QkZhyY
	 c8nexnziqYNlMQQTTDa6T7toi6NXOKW+a563scySEqFaeYGukOSEY8U/hotZ/zH4X9dpL
	 6iobNLxX+9ZdQiWoqlUhYJTx1DRirK1z+Zt5xFUNo7usELrfpw3iemw2C+rU1naCk9cri
	 nrbsb5J+MLurSmcwutO2rI8C8kdbLWNJaR45TohuKFeyD6PazsAkbqAimt29JGPKm7Fet
	 e/JTR0ikuyd+0Qlmz4wlQ7RaCayUKgB5GH5maTbYdq+rKcAykQ5HI0q+mbUTN1ATuvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
	b=oZ1qmnt7ms4bk1UrKJI2FINxKzgHpjVInwd9RfTBMuk/YeIxuv0gzWdtars2OYRVAdpU
	 aFds39TjOplmJUKn7ZHkMFul8nOD9ZPVcDxkgoegslY1kz8YPeSw7/m7RU44CgHZXublO
	 uZjh2uN3q7UbOrSULBNsIvBcu5iSOIBQUQUiaPqJyhik+xVa2wkqLSWEHzF+pHg4/hVaE
	 2zj6+bJcA7SN4bLFN7MDYOVivyeUFkebYCFsk1SYBjLLENsDvv9UXDkTpXhXc1vO8SuVn
	 kCZvIWGGSgfx3IieZKpFPUTlpBur5Iu197TjYPeO4z0HSYnSRwOMMyX7XnQJQYOzpzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj6Yk01X;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1409606A337
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1409606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj6Yk01X
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681ea3db2b7so1560979d50.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:24:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798025048; cv=none;
        d=google.com; s=arc-20260327;
        b=UX9dGnr2q4raRKdOcISjan0xR+k1f0f/CjetC9JTmVv+7HCJE9I6KbfbzMhXM0AblM
         e5Zw+zy0jGC55DkiSPRgTmm9hiJxfoQ3bapTZ5Ge5+wySuNmrXF8bi07O++7w/UnZ6sF
         D5SvlKp0x6kUsggaOfnRLW1DrX2L5Tl10JZE1mMr8UVdGza7YBPrDFp4CGa1Cimixis3
         HP2V5/J1GR4NLXA3NRUmxJ4lm8eYzSChzvD6IaYvcrJkLmnWBKYgVljNfUJ+TavBhxrs
         5F13cxaVku1U9R7vP4HVQLM+SZnk1Cyl66OmKZy5d7tzsNelpJUTmmNL0Xu59GMK4ZO6
         5Qxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        fh=piGJdGClxalNRoO5fQUcu2ueswVJuzO+lqVyswhuBBQ=;
        b=h3JN5BHiYxsVDvmdwSnkR7KgwT9XbU08gvbOBGZ18r7FHtRU6q91ZfMEbevb4KI/x2
         3KntJZNV8AbNnOZYyvI01uZaHJ8t/aRQo02duhqm3bXd/C0Cs3+cb02w82aJ6TnD7XM3
         19jsvMNG6LkaSiKx5McAEua9UguVfbRDdLtTDYxGNM1VCMG2IwrIlvmC//byOXNuIzSq
         wMEnatvjoVt0/de7Uc2NDJjzdjKmlNTsCgtufwuVWE9Q4OAzuPAxyaDJkEAoiovxWOJ1
         0ZW85ndX3o7x10k5j8BotRPg/1ZlnO3ApQ44vihcUj8NC8eWKEEUJukrFCZeLJP6l2HM
         /lJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025048; x=1798629848; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        b=Cj6Yk01XaTy2DcuxQ+3Fi2hyZ9xqiOSnX592DBuNwKveFwYpQzY/twDYW6vn73bVbF
         WZDroOm3BBd68KC6GGy9o07ywaHc8Xv/DXkndIy2mww8E28LYAEMm/DGMYljgIKBxkxL
         D/wByHBrxndvZU8OzwE5Vzd/Qyj8pw4I4QPGgLd7AdPNo48mNBtPURNLmBgneSmS7qNw
         t2hOmclueCXSTgs+Gj7agQUuITKaPSPZWnjJZmeycuQUT6KYOOXCbTXZ8R0IiTNX3Ry6
         FjKXANZBqembk4E3mC3J6YkdJfjBGG54aptytWpwtLr/i14lzDT99GrDaZSvaBpoJRKC
         UwOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025048; x=1798629848;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+/DTmzbgPDgoyGymPGFQA1ZEVz2dQGdjR6X30eyBWZs=;
        b=IDUf4qp8oKvq+hLILDBTCzRV9a7Cyz4ZSnEdA2L40VzaBTX9oR2RR1s8YHagX7/tyB
         iQgnT4rgpBQPiFNx92/iHw75GnNlsM72ppoLxQ685kdSArK4728lyCLvTU6uJACmaW9/
         qGFO5qW87VMi9reT8tYV0eqnGS5yLqNvRpU9JQ6RGZKMFrPJElNoyPZ+Irc7IrDZs6Tg
         Vi/2Lu2L57Lb69RtakTJU+dQFP/C70VJFb9LuOI+sWdqbuBFzY01XJV1+JQlPSrRNuPv
         VkL9xMuz/FqTOJFZNCAF7CZHX9oC12FLt+LwiJoYQW5NyDhkRBkZa7+8JhbhtamF8Dup
         /9UA==
X-Forwarded-Encrypted: i=1; AL+hErEp2wO2KW4wNuYqvFuW4thfKEtzVIgmcVYZK+pI5VukdMAXX/T7xyZFs6mdr1zhDkMTORgxC6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGlp593x8qVnH1yMxKKphe4yyhhPCNq11Jh9amSbSqhgq7zMNy
	GhDsrOCPOu2/HFm09yEB8qSU1L5WZ1zpt7NJuoXSW5QRqxDKhF8BVQX1jKKRlDuR9jPjfybvBQ0
	uJGW/DNzSbfahqlvHhqtGBMXn4tzgDuE=
X-Gm-Gg: AZFdTZc/aWbV3EmCkRZ3bX0DtQbcDk58RT7lMpSmD/ZqCCUpLWXaNpTvwSKu79rNYEq
	x7C3EBavQIACwQveplVQBtVxkEQm0sKK37bOLqPVJ7tzzE1JJbyT0sGro/KqNP8V/1+G0lJpp7S
	zF/0LZ1cNPM8S6oPnO0/yNJeqXc7vD2m1Q44VBCy2/p59jllebLXvJJHsUy/cH6p5dlTm9FpGDc
	WE5RdxIcCqGZVd9Yz8jM3oBE4Zkh0N1lQBPSlkKZR6uIF82l3Um3UD5sFp/968457YhO+SNsAxC
	w1RQEB07gbmnh2doSr9L4rBuGWNpiAGvNAzrOankX4T1j3ZcjEm2Af20iacvDCTY4qA1G9MNk7f
	Hp0gz5QWEya3GOZuYgaBihwh7G4we7sxhG5lq+35Pt0aBb3gxLgtVJHJh2YpO3t4M8Wl9DmPrda
	YC58LwDBiVKgfQcMeXRDzjUnWi+N4QYlEs+++eL1IJlfo=
X-Received: by 2002:a05:690e:458a:20b0:681:e818:d87e with SMTP id
 956f58d0204a3-6820eb83d0amr931306d50.83.1798025047832; Wed, 23 Dec 2026
 03:24:07 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222190603.2223-1-veghag@gmail.com> <179802181896.70096.2257902671314865134.it87@gmail.com>
In-Reply-To: <179802181896.70096.2257902671314865134.it87@gmail.com>
From: Vegard Hagen <veghag@gmail.com>
Date: Wed, 23 Dec 2026 12:23:56 +0100
X-Gm-Features: Aa3M54pRb9QSvAPoJPEwjkReO-t4d5DDHSFyv_MyVQj1YmHYp5qdOgNqIWMByNU
Message-ID: <CAP-OWdomyZW4LLne_WdbNYKMz2VSU95YMRma4KgHGwSe36XBSA@mail.gmail.com>
Subject: Re: [PATCH] hwmon: (it87) Select register bank 0 on IT8613E
To: Jerome Tollet <jerome.tollet@gmail.com>
Cc: linux@roeck-us.net, jdelvare@suse.com, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, yahoo@perenite.com, Brian Mak <brian@bmak.me>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> I can repeat the same check with v2 once it's posted.

Thanks for checking. My guess is that your BIOS leaves bank 0 selected,
while the one on the ODROID-H5 leaves bank 2 selected.

It would be very helpful if you could repeat the check with v2. It also
changes when the temp*_type attributes are shown, and I can't test that
here because all sensor types are disabled on my board. All three should
still show up on yours. I will keep you on Cc.

Thank you again for taking your time to look into this.

Vegard
