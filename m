Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798111411;
	b=E5aYZ0jKZlAq2PI5U+/iYKsUQb2qvZ+gkKXL6ux8dI1uAR4d9dFcJKwDpWg2AFZv1fdy
	 aeSInGYdCOGHD2GDOaodNJ9yHm2GluoxzSXeT1DtA5G94EwHduTX1hNrQbs7MnELsgHya
	 2/p/0SK81CMzm1/Hi1UBV8OBqg1cKWJ0C1ywvjVuHJmU5u3GnoJPcfbA16kLU7PV6kxwU
	 L7gEtpbT2IePuDDoiat2QlX7s7nXLbXBCkUVGsD8zmpLvEForP2SxSY9ejKG4PYM5UnxL
	 G8Tg+UUI1ZQe+uMzWa1QR8YtlwHN9jm1SBqcKUp2J0gjotJz3yZUzK9a9Jmr8kFbEdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111411;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
	b=tQnQwTkB8bbJELmiGydK0kMfuzwoNQZWTzVFCaRp6nUiEXATaTgU1WS75EB0N6oNUVH5
	 tN+Yy1RidZM9xJOIOutWbXTkqQCKtcVth48pXud5ONFwzJ38Gq0JpkeUKMdavNkKOGtR8
	 rgTt0HK2/446nGxlkMuK4NtEo7hjc2d8b/LTwoJS8nxUa2HIz5jT4bnzwHkRZXha2NQpa
	 VsjAlcWw/aAEjziIu5wDRxSYfxeMMS4MQ815A0NhHQe5f/+7w7eSS5yFkSKTpV4QOnHu0
	 CUgsatKdrcpsGwjo1/PDbR2zfhngRO10CT3UIAd5TcoFPDkicymHLpyjl72ZI+2SYCA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXcKG0Dn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E855606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 11:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXcKG0Dn
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-721201be263so1294402eaf.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798111410; cv=none;
        d=google.com; s=arc-20260327;
        b=EUCseYXJc0aMK/niqvCgWOtnzcaAOyrKfp15GxkTQwktXksbhMBgwwa+jGx0dmKKyD
         4UUYs5+TN1vbdk5Gg5zVj1C1UMVWmN+1TowVGEeEXrss/lkQ/KCM+wKPNQ7bqcL4i4Gx
         wJCmqirhM7tE41RZLR3NLdD0ZiUAJ3XFKt4gKPXEodOZiAK4K0ztFABimAcFkyfqsO7u
         Vp7+VaFjn/lLNbaCeK2FUHPTlh3m8SPm/aak3NG/LUI6Y+rXdTsuZhPs+dFFF0guNYRp
         0OWl9yRLQYSGHKUP3X6HKjQq+I5wMmEcI7pCAMHJ5BkU0MgLA7pkE78hbV5SSHjcgE8Z
         YetQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        fh=+Zgu2466uA8tfwiymTvIFA46+8NPasykJpdpWjUbobw=;
        b=ijkMeUZRyqlRXayzsDt8n/lIPatrrFVneApn/XuqC+/oDsG/zI5TtDFzB4Jvh/uLDj
         MH+Ry5rIWQJCJLr9/EzuOMwcHhz6Qllw2DuqSl3Z2rkawYaPoFjEY09rLy6PyP8sC6dG
         c/eOFUiqET6vooslzjkT3/9lwF/tHb8F9K0s9I7guB04WWjpj64+1X+Ot5ZE3rT2ZRVI
         wfbNiQpeL1gIoRjDWSM6v7qSU3Vs6JV3JmstiB69aGPhQJPCZqRWLF0xTZUQpGPjz8X+
         U0Ug9e39UBqNOc9LWYr0r397bTSo79FndfbF7bHG4zkVlcJ6DEASFXAtxujJoTveSCq1
         QZXA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798111410; x=1798716210; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        b=sXcKG0Dnqiq9nG3H2D3rlQq2rfQcdRyGiDISfsy/b5JA++VCdmtCE+OJt68rMFrIo+
         72ZfaZhci3v8FvL90c27hxeeaCChcQ3VX77+jtOBrH3Tq9SpcOz+iU4EFxwVzbyMr/z1
         4gudoyM0T7rWeUylEpCR4rYPXWlHOPEXfDbh9cGCUeU6VQiKLsPpSV5Bk803wQafwuaI
         hgSucsNa7SgGWAC1vhr6BBtJEb2eiNBHUHo9jQbx+68jkugb2F+BVjFcZoLXXt0Lm8NF
         F00tN/uTPLwBmaOs6mcT8IdXzDQSRm5uBK4UJS/FcEIJ3TY8yCLkidHWdRvcS7OdgAya
         mTFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798111410; x=1798716210;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lkxJrA8y8jV37GL+ij5brKfnZifCSQRb4M7RkH1r+Ow=;
        b=TMMC61ssDTlGDjjXeNIVgejxs3cS5yYU/m4BFRog3Pr4o6rD940zBklnMNg9zOsDCf
         Gv/abI9RjzAM265HMlAmDuIz7RRkhI+HmVPyVRKJNptKkSYh2QZo7G1PVrxQ9Y6BhVTy
         dw8FTCv4xvAhIf6bVbP31Q1mgPl+th/lthJ08kcFLof4BVdkWtKvPRGMqmgbMXxPPO16
         PNa40ZAzRTJNiU9i6xBtn1+qaUIrSHv0AIlYxkm/SkMb3dYWIdDD3oq5HfMXNCBR+isw
         5xyYlflRn3IEDU/jzUwjGxoYDMqSG1MMsvrxSvBwf4hBsrPhkt+/1HWY0R2TKjPvuRGH
         6gFQ==
X-Forwarded-Encrypted: i=1; AL+hErFmBd/ofGg//sO0V5bxGmJ5dhTkBPx56eqsDZ3VE3r15ek9KxA0I1P3p9YpVmDCqPGN6wS5g4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdbArbJX0HPcgV5VPwXUtx1pfp3s9Heixp+c4qHZ75tqdnLc4F
	1cJLdm/kE9Cxu5udFL8Ib58mc9/z1y6nTIylS9U8quLLYpCj60hJBctsrM0na9+du2VaqdkpHg2
	ogos8TlCRL+Z5ehUIUawAHQ4ZA21+RIE=
X-Gm-Gg: AZFdTZds89/bxMOMVp6foPf1YJEqpyw1iGMAU5Xo8itL+ccU9W9W1iEa6AQvchtcWQo
	xb3burio9SM7Q6Oy8cPY+p24bOkCL+Y2UXMJy2tg5sMnjdC5kk/9hlsNP5FWsJeA84YN3ZlO004
	9qKr7x5HeaazfSjWF+8eg4jjqDYTV8xvIF6th84SIcm8UkE2NfRu046ffkEVXVqdSf1GcERtHjm
	wA1OvzVhJEmBmULA0hEvhshCQOK5B+knYd1JtZT2XDF69IFBqIjXhFUpLGlxCXFJSauH5crWolC
	ZEE4PFxKW19BGWWhrnGs73Yc6q6Sz7b00syYnoKJLJ3OT6TsnCMA9J24ntmB33DzqAFrJxt2fO+
	yhtV6MNdx9ic1qL2XmaaNrpSmGmGkuNUfeNzzetukuREcWi5eqnSq517rx8jmnrPU8Yf0sMjUDy
	/513+EYAG8fL0udTk6zOhb7Zc+1XT4xpZfrTVmZgiMKhElH/s=
X-Received: by 2002:a05:6820:c86:b0:740:3e63:3628 with SMTP id
 006d021491bc7-7403e633cd6mr3173156eaf.54.1798111410257; Thu, 24 Dec 2026
 03:23:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102630.1988169-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102630.1988169-1-luciano@lucianonery.dev>
From: Vidhu Sarwal <vidhu.linux@gmail.com>
Date: Thu, 24 Dec 2026 16:53:19 +0530
X-Gm-Features: Aa3M54r12QVDEpozRTRlH4lM3E5QiFJfnH7irDLGhP_cBs-N6q1krrzJjZa8oFM
Message-ID: <CAFqz8L+RjSX32Qa2wGVqmBAiuSv8MG8Y1APD_1KSTKQWOE+xQA@mail.gmail.com>
Subject: Re: [PATCH] iio: dac: mcp47feb02: fix powerdown state read back at probe
To: Luciano Nery <luciano@lucianonery.dev>
Cc: ariana.lazar@microchip.com, jic23@kernel.org, dlechner@baylibre.com, 
	nuno.sa@analog.com, andy@kernel.org, linux-iio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Luciano,

> This happens when the driver is bound again
> while the chip keeps its state.

Can this also happen on a first probe, if a power down state was stored
to the EEPROM?

> - data->chdata[i].powerdown = !!(data->chdata[i].powerdown_mode);
> + data->chdata[i].powerdown = !!pd_tmp;

Looks good to me.

Thanks,
Vidhu
