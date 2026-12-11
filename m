Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999499;
	b=PYJSuxvp+yZfSn1d2i20MZRrA1Qc8kLrqeesgTXVEepyG4o3bhIMOObgkYidk/ZWI2CX
	 lhd3uiiRIeWVz27UljqqIEE9WbhcPt0SFYIzu7WmUqRbswTcAWNNSCgLqjsaoCbmuPk+n
	 r5yuXFiCMFeO2ZjBfNW6evQitFHVhswqxVgEMVJJmTyAFIuwHpdReoVCjgy7BDCSR986s
	 La5XlnmUU/IfvxAqpP81Yn27wLoq6LONsQg5YZWMpSgPjxHieRPcOnE7Ahh7gl11mFNWh
	 MVzjqJ2rALKwNcOh6baB7OxztIcqf0J8Ae/Z4cCcqnC1+wZIHQIFdczQ009vjjG2saA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
	b=OXg4PkR5yllxBqLeM948zOgftVCxNkmWv/Vbgqgq3T3Fm+EOi7opn8lyDDU1Ine1RCcn
	 gC+3u9LFVZzuSZrwqgUbU0Yr3/PMZF7tkm63CFhA/+i4s/vjD0LJcSFfTN7rH1LTFMEgg
	 F1xNMxmrf1VoThhF4i+8BF13e6xvKm/Pz13qxljPcYg/Rfw/ageTflpF9BQp70HWh54YX
	 50dOTUeStjTRt9IZnMc2rzbXl2mYkDFECxaUpaOyarzJ4w3VAhIanQ4NLnQT/gGkg0BPv
	 S5i4z8WzUo0stxKoaekEfKKmRRd+GQk9vElsT/+ZjPPppPYPMt6UOrmGVLNHOAMkKVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Dyrkib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BC5606A32D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BC5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2Dyrkib
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-67db35e7953so901098d50.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 06:31:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999498; cv=none;
        d=google.com; s=arc-20260327;
        b=hiY2748Tps3cgpPS4S+uBolVCEG4u/GiMlS3PuL3+pD13sh30tuQqhUxg97mQ6WvyJ
         2L/8grIaa34iuswor477U1NDxy6C2HsIZn0L2YWup1LsIIw2I2xiJqcoWrhBwCHfxQvX
         EUXN9mVPVZYX6Cl3EBSpMXbb+gZWud1EYELj4HDkGvi0FHjaeYrBzlfsY/sfwTO0Eqhd
         gev/n7v36hH8dkszSIMiQ10e50jTESywrtQJa8HbC/mEfSfoyFfdehs8r74wn0m3aHoG
         Z5jLIbG5u3xXn7AmRzAImy9e80fPL1eaym8Xi663SxdMDn3bt8qv92CvLZBwKg29fQoG
         jZ0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        fh=g2mUBunRZxMnlKXKlFbMVweT9wOmg8qGiCM8bDOUFWw=;
        b=Qx3Lj2CZhdt7iQdi4YlsFM1kSOT97bSqzkEi/EALLF6JtoR0IIE0PK9rkB3A0vCBrv
         S6XYiok1TnBc1r4ztr/SMODCT9sIH37vS8oObEMW/SZ6LWskD3oD3esr71KJLBNpOZ3m
         /r1ystljBQgYA9GPfKRpbhEjmnyvWxWtm1qLSFlJhrLLyMOhqGIjrmL3Wf2FjL8wDao2
         uD/8AyUj0Rdf3aECbKWgMjhorSoiVVwUxAWvuAPj2xGTDLqRpi8HJwReBCLyygb44oyT
         7O06heTCMOZM33IBLBm8izZaKHJLVFxl95X5rbE8ZcI8hH//Jra1sdu0MqSaP2WAfPyy
         N8TQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796999498; x=1797604298; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        b=Y2DyrkiboXPgCX+f7jMFP26blo6M5kqUTepaG10KZQ8hjqiw6aofGYlAjZ3TYR2Oln
         ZuFU85lL4YVpeZZ7oYJJj5Ir/U/86LUE33CcVZeo6NWxz7iYcLgaX+Iodve6NA6Hf8sH
         1qmT+qrzcnd6pdYgvYrMeXpBZ09iHxtrOu7CuVtijpSAt9iKwV281pi0+rXreU/pjC+3
         A+3W+SWcoNST/bMBEg1hzY7qGCGNpdmVVVLD1yIqWmNmCvpEtJpFQn8qc7XuAYgwojpG
         iFdqUu7Htd11vxNs3QSnGMQD/TwjrWqNCJHrIfgI4JRNIx7Weysuu872yn+9MmHXRHQ2
         dEng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999498; x=1797604298;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BD9C+d1toiHwVHFWNk3EQpQ1zwZ06ZgA2g4gMbflP7c=;
        b=X2RtqQzYH618mdGY57YVLmT+A7UCpnlxrsaMQKPc+LqkKMwkDmay+dv+rslvfgc+o1
         wZe0zcXK23NeHOP/OIqdbuU491PaN7SW85ZS1VqvbwgdRN8eDyPTkKM6is0cAbTxuxpq
         klOc2WIOHlFx7/4afAUaKSu68VsE2E4QBK1ZjTmhMKjiUfVNQaaP3VD5B+O9WJL286p1
         TG3ch2nzJj26e7DgimmRGWyxbhLMC6Jk9TnfcnI8Vcbh++29XMmcBeFT49w3FLxlo0qi
         pbP9LGX/a5mUZyPHtSjxm+ZsHLMAPO9lvMDoU77ejX5WeKyxXhUBXRTY2/Ko8K9xg5HY
         /Mjw==
X-Forwarded-Encrypted: i=1; AL+hErGZH5o8a356Gw49lhpc412SoL3HjRVcNsXuXBDx3eM/7NJuLNJnVkt8w8b6a3zF/6oRO3d6Mug=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgA3RVnjD2MEOTu8DhaVwTMVYtOHYkOwHb9/oCmuUoLCBljNeH
	Y6/JUtJDHuTBFVWFyI54dDOKIxStgMphljjRgLvVcbKRTDMEMaTN57Qk3j51xGri8hwkTHs0XeV
	FHshXLkGfiyln+aYOBB+WljLuiZRB2Fs=
X-Gm-Gg: AZFdTZdi4IBsboRnv7Y4JKYYCT3FMI7ptr6XslkAxx2CZYlrDaO4GpNFkTm2+JpmJgL
	ilSOi7rnB510Oi+UGciritGmKSmQvu83X0KCpJXuS6s6AAwCe5Te4psiw4Kt43ir/qKGWXoEG7M
	6mXMpNxbMhcuaYgLCWnEQLdrn7GVa+86uSUuRvs5qNtmnihNMw84AUf7xgbMefbg2hc+SFFJB3V
	iSjMBD/UI7bAZkUYIGjnlhusi9Fdj4HhV5d+Mk/8dxdh+MRz0w+M/h9Uac9Oct4PqKLAe6z6WeE
	U9d9K33dyfmZIHBQefl+8Z4O5kZAVkRTbRq4GSmlBlUeIBeLfpWbgXlUrRLwEa90JfkkM/32SqT
	wMmRnsyMohk0/BQaXoOHV4rkpN+JhNulFF8oVchi5kb6CN8DTL1ZmZ0BTy3ZNBFvkXnjJkmO+Rb
	o0JIqU7gS2zGx9pp3ooCRt9Co/Iml+lwP+jEMth1FoTi2sV2gZTqpZ9w/+hPkJ32E2bBkGHHaOH
	9Oct2p6CFcx+whYQIsGZKR/U8F63JFdDyFp/46yTDZ/fSrl6LEc+8zZb5EJOQ==
X-Received: by 2002:a05:690e:14c4:b0:679:c29f:5989 with SMTP id
 956f58d0204a3-6805009f744mr1616586d50.35.1796999498019; Fri, 11 Dec 2026
 06:31:38 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
In-Reply-To: <20261211-upboard-pinctrl-add-intc1057-intc105e-support-v6-0-fbc3c9808073@gmail.com>
From: Andy Shevchenko <andy.shevchenko@gmail.com>
Date: Fri, 11 Dec 2026 16:31:01 +0200
X-Gm-Features: Aa3M54q1vRrE0JjLE0RNv09a6fQMcVmzUlaRjSViJ2UvUqdrS0H75py_025_wxU
Message-ID: <CAHp75Ve6qnEaXewR4ax8s=6dwZXYoo4zASmwXbcAEhsfCwxL4A@mail.gmail.com>
Subject: Re: [PATCH v6 0/3] upboard pinctrl support for device id INTC1055 &
 INTC1057 & INTC105E
To: Gary Wang <is0124@gmail.com>
Cc: Andy Shevchenko <andy@kernel.org>, Linus Walleij <linusw@kernel.org>, 
	Thomas Richard <thomas.richard@bootlin.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, Daniele Cleri <danielecleri@aaeon.eu>, 
	JunYingLai <junyinglai@aaeon.com.tw>, Louis Chen <louischen@aaeon.com.tw>, 
	BillyChou <BillyChou@aaeon.com.tw>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 2:55=E2=80=AFPM Gary Wang <is0124@gmail.com> wrote:
>
> Add support for "UP Xtreme ARL","UP Xtreme i14","UP Squared Pro 7000",
> "UP Squared i12","UP 7000" and missing groups and functions data for
> INTC1055 & INTC1057 & INTC105E.
>
> Fix pinmux-select set CPLD GPIO OUT not function mode for I2C pins
> on the AANT0F04.
>
> There are no compile-time dependencies for each file, all pin groups
> functions data will forward to set default when pinctrl upboard probe.
> It shows an error when run-time dependencies are not mapping to right
> groups and functions.
>
> The pinctrl-upboard is provide additional driving power and pin mux
> function through native SOC pins->FPGA/CPLD->hat pins for flexible board
> level applications. it's probe from ACPI device id AANT0F01 & AANT0F04.

Now all three look perfect to me,
Reviewed-by: Andy Shevchenko <andy@kernel.org>

--=20
With Best Regards,
Andy Shevchenko
