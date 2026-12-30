Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798609866;
	b=4svA+1vAsMHngyj0FjIUGomTPRSrKhMF4byGQHbo2tQOHN/dwlU4cNGieNtHiBI+gvIG
	 4LwaLj2HJ/uwAIoPGLaA3Si8yuOdYBrKvqEITuh2NkWsAp4RtoHYt5dSv8sWiSx4nL5Ph
	 FM8B2Mkq51xsWSls2A9oQ4uFaj+H0sPgIr1XZne42H1OKjam+97/5Fq0dnJIdylh2mWlZ
	 RMZSLjKPOjvJNOfHcmWzCgAjE9Yr9bQ/nGnUmGupnkhot93MrZJdTYTP45t1uiWKXPAiH
	 Z8tZ3IjBF1fkYhpuXh5XP9+qVjRroA74UKh/YIUGEC7caGtgUG4RCpWfx3cpi2xpKew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798609866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
	b=DAQaCNr/6tw0w0Mrnasqq+EmstGyOjPfM58Wvi2zx3EDfmdSZGZlH9kQcno8iK9BXOBB
	 8khfuYW/jhx82v0PNi6NXSEWncEVQVWAVKscvR/kSgTXdDFdQfMG/85nbQ9ckXaIPBUo1
	 tzJAZQJqN+9XXLnxZTjhYhqjjRCG3hSKNpuE/xkzZw7Yu6/aDF9hrsCLoVV+owDg3D3nj
	 2YTfWJO954avW8JypBQboKk57+PesrC7voMVsK92yDYHlFtum5+cnE/HvTVevJ7BnwGN+
	 dsS5xo12Ym5BpPqAlSc5GA+Suwx1vE6RKG5m8AhJA4ltHkIQNFiALeufcSDLPdh5kxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pStWK4zq;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E842606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E842606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pStWK4zq
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c525b413cceso1122851166b.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:51:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798609865; cv=none;
        d=google.com; s=arc-20260327;
        b=Sm0X2L8fyY1Dzio2v3WWtQUOb+2usCmP9n2YTXX54m3Ax+mxfXQF+l0aTlj7CIG7AD
         vS7BEaToG+s5lFmBqKcO3BCFRkaYqoqF5D3grzPz8ixSSU4kdaqJ+iR3FRVF9BqjxPx4
         Be+Wkrot/OvG7yM+Xc+yipl1VzF2o+WnE2Y/MFb1BD8b/qsZ96VpruwJkaXV/jLxeQ9b
         f3TqouRSciJ4Y5HYfV3DUTNu8QzFA79n/3IYxWEPo+hOj5dMLGHAqraj648F+Z21h8cy
         6eXtzMVkw6y8ijkqyTSyR71KwRlXW2NGsOSEoAtf1LSpLPVQtmfG2uyk04+9vOeekzU8
         ha5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        fh=0SdVC5lGtiHdygd5RiM+i1LOdXYU3+aCdbe2+vphbuc=;
        b=mRSjAS2Uyed4Wie2+qfT373W+IaX/7TmAHPZDEzwjJDQp4VjwcraJLv5kJ5q3/yt5i
         AWVy4B1/Q4ffiHki0p+8540BvUpsGqDpCIZLVt59wiZQ9ATXHPs7aUFG9udltFltYLbV
         0ByrPqGlYkbXX4k+mX0NG3BFP9BKF7fwCzqSLL0G5RSYo+OCqvBuQHm6PrI8h5rzJR13
         5HbHHLwRPGP9RA1uxLAjd++B/SAAsFAVrknA4cz6Sbex0SJ0o02hgR7d5ijFn2Okog8G
         bn6brqF5JqeAJwasQdOJjGcO5oPwEcbHiPogMgwsd0HTtbuer9+xcCTlK9VDst6AJ40J
         qewQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798609865; x=1799214665; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        b=pStWK4zqbQo0B0OLAgaZ9eFWZZkiP3fXFKq2j03S2HUEdcI9Z9gDp6awrQO/VPLNxO
         kLudJjlqxhJu7jpjdkuUYyTxM7ZYm/XxH4RyZb1zg9xgS59K7Tynrtk/QQApUIUG8yb3
         qXyAC58vGElja3hWg18AyGz7i7fYvdP0tiWFdqJkkUBlY5H51VDsVXJhKlAtpTqezLZn
         y4cvBS+vgb2mYHVV88LrVWaH1seHw4ktPwVEdxivPvbMzrgW/OMEOfivKnXg0prHR26l
         xo/aTaBAuZ/2yeUEaCtDZNqoZ7YRbT/rc+I5NGrYGX6bige8hlkVkBKvk70eZikpe4au
         904w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798609865; x=1799214665;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gS6DCK7xGgZTlkAT9MusMpBxFZJNfE6I/vCsYYnS3gA=;
        b=JsjQs3ZLormMNBx0Y96XdIde1t1Xylm1YbhejzgYrlDAKMtjXvwuJy5dvYgeIZLmFe
         gthUifpucsKwUye44ODKwI2eqaEE4r/DAr46dv01qs7NCZnQsUBjAwZd8tpWE3KpEL0q
         YXsppteeyAE3pfMYy5V09ZNioQ9qucTpJ3UCQ3Hb/89QTb/zfEduKR7Ymgu6MK+sKDm/
         ZJRFDWConHzucl4Wa0CwnrgRj2dUOdA6vmDP2c4VM+qomojs0eu6KX5T5LWD+uf91mb4
         JankJFmVfLr8OcQ0MsdPWKtiYmfF2Qd2pREaMho0E68A5x8P4QDkyM21OUcQW+79Imyj
         hhRg==
X-Forwarded-Encrypted: i=1; AL+hErEUf7FFKZ/5plLJxOgnj5rhPPp7InM9YJs9coDnVlgxmuNeTN4/4xj6yato++pw/rdE+F20BaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGnRHbo9STtETOoFFk7UTpSmhXl4W7fOnpgXYSt5eO1JauvS5h
	HHKDj/sjNW40SRkaWOsIcFRMrr+LiD6PekG3x7BN2mEjbCMM7yQvcH7SpdkS4dBNcMGzaDvNJYX
	FqLXQPQYOknsXfV4HkYx40KzjeAq3nR4=
X-Gm-Gg: AZFdTZdAbCCGajNBsq3JdViMkrW+LduP59TYrxNAhOhGznk12025M+AZndMAk8MGELx
	wVm1KKEu8MCcx4Kw9iKT9xXOTmp2Ln6QnAaUhVL0aFoOV54kNdBlOBaL5EjnbMI+y3MWmrLIQrI
	uyZ4oX5E95yLhD5IlrhEb1w5rtVcGu2ema3hTbMvqlcQeo7lbBg9IutvtuhNfKx+5RfWiwrmIn1
	VIY3INvEnP620VG2FkEqSBMuPBYZHdDieRaLU2DkWQIOpPZo98nwvUqqP5BqVI87+3RpBSqFpZf
	2NsBjCwg+tRsq7sgqD++Oh3FZ19Lv9zZVoGP60x4Ql/zx9A7pGspA4i491lNqdFgyie3xILtLs9
	lpDW9DIdzQKYKr/3SYjDgkKY9VzRNFhaB4XxMl9GgMl9EcJq45kK2ZXyRTBtUEl06/aqhqgNqMQ
	bTu4IPSM/thOLNLRwKVLNzvnXJ8IWA+C5B5iAlozOMN6n9y6ix6lpGWwBByUZ74x7aPgOxytSC/
	EVyDmIpxH08xKpc2ygVZ6Ga7UZW/dp2x4x1iaPDbd657UE9fiAwvsTKsrhLL+KwxJMPlX26Ji2t
	XrboJPuGN9HSm1jMgoi3WVPIu7a5uaC+Iq4MvmyqL/o=
X-Received: by 2002:a17:907:940f:b0:c56:a3dd:a412 with SMTP id
 a640c23a62f3a-c59ea80ccd2mr1497249166b.29.1798609864556; Tue, 29 Dec 2026
 21:51:04 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 29 Dec 2026 23:51:03 -0600
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Wed, 30 Dec 2026 05:49:28 +0000
In-Reply-To: <20261229042348.2413-1-nckcvckforwork@gmail.com>
References: <20261216143800.461-1-ammarnegm2023@gmail.com> <20261229042348.2413-1-nckcvckforwork@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ammar Muhammed <ammarnegm2023@gmail.com>
Date: Tue, 29 Dec 2026 23:51:03 -0600
X-Gm-Features: Aa3M54oTGCaBnrt-g1Xv1tB29WpPnhVLuZjinovasBD6-_xyf3_bjtJTs5B5GiA
Message-ID: <CAJR9_XS39F0S2oVXUU4bHk9E-GbE4T4hsiU=1oUYc0G1DZtnNQ@mail.gmail.com>
Subject: Re: [PATCH] Input: atkbd - disable event_work before unregistering
 input device
To: Nichakul Cheevachukiat <nckcvckforwork@gmail.com>, ammarnegm2023@gmail.com
Cc: dmitry.torokhov@gmail.com, linux-input@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	syzbot+1e2ef9bcb29af666b2e6@syzkaller.appspotmail.com, 
	syzbot+f8a0f50ead274d8516d3@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

Thanks for testing!
