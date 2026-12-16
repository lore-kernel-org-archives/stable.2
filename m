Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438201;
	b=hQHQWUpqbsfxWKCZCXlHW5mV3Y8Qrh30/TEv9V7YMZtNQ29RA4PYJXoa+S99F4JtbFBC
	 wCVE2RLT0q2dPsmCzfoTlZbR+w47dpk22nlrTLjxu1laNTTgjicslZ37VbXwCWeGmUuKw
	 Sy1gENXBvhm35yL3Y008o5m5pVW9ODRFsW6KAoAs9xfklgLpHyTtwrTIj3+vJV8CPHdNC
	 t/cjRIQ88bu9d5HUw9FOlhJIuDsVdVY0xc8IpzkmWFfe7Kpmm4DYCO0EK5qpSI1VG+74X
	 gKK86weugv42BGgyVJj4FpBid2gS0o/E9qW797RNRdCSsWIdR0hQaYCBjC857owwngA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438201;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
	b=EsG4EYdVdS5RPmTZjiCSz0AZEFHUgReCZ2B6TZt3leIcAylL9K8Cp8f8Lge8+iYDJzan
	 2qRUO6+o0e1DTJYfVkBg5yb+DyfsThhGhmuvPC0nVN6KvFu5Y/POuw1hhKidGFMoTtD4E
	 fF9bIu5kGMYbegFx/JoxBlov/X8RHKkyckKSJU8Hs5759mwnWyHXBpajS2woiX4IHyBBP
	 0GmMo76H45WkmB9n6XBYOMNCM0FiJa47CCWzVEONj4+IgRg6mfodYM+64nHqnLitXq0yS
	 zEp8pLH8hMmyWUoZ/I1Wp4YYUw4FS6ji+Q3tpjLKhdCcPVB/8lQIOyX1WXpeBzikcIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUki6aOa;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6853606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6853606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UUki6aOa
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so21751685e9.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:23:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438199; x=1798042999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
        b=UUki6aOagmbXyO2vQoBAysPFs53zm3pHYRRnKL+Pcobrmrr2eM5du3jiEwEhdBmQjJ
         DR0gXdNhZAAb4JDSBY0Au2ZpbNl25kcetklydN03KPk+2NiRiNR2rcFoly7z3voTBCsZ
         61qEVYqW8xBeAAEudqFxepWAW8NWqit+ufnTDfCvatGVwKibZnhLG+7WEkmUM+fc1zi6
         rI6pt2gO0JAcsDQbfTx4etAZgxjgYQ7pnVqGeEgULJzHfGBH4WmKpjQafmTcjgAZhSwj
         EqL8wEL9lOvDyZAp9E/X/N7rYMn7e843J88Ql+mvdopYZVPzlwdr5eUJ6H0ZwAQbUJYx
         dPJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438199; x=1798042999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T9GUbVN4AcHdjfKr/r3sHYfycRAkx25/Z0hWtt55Ghc=;
        b=z4TmZ/uxNwDQtD3+8fzwt0y0HCDabie6ZTbOmzVp2zfFEfLe9Lx9+oj8rHZ80IROwG
         VcgSJk0Pue1j8yZgeOLuObvES6OKhJqsaOcyqn8SAlDhxuzvCXna1HW+2jLtdIxEiTu/
         LnxV94hALDTN0/s0DK/Os14PM8ApAqBUMgObOanIiM0LgjtL0f/j/vRhH1i1RqwQorEO
         fZUrgN6ZjhIE2qltB0H2H8jcvPbzkgMQJvFGR3ofevLnWn49Xc8vHenZNU5rQad68bgN
         zChWMggXL7rtYmrDAHxl9bdiBzXqVOVKNzhp8xX/3VME8Us/2o30UvPXgtiGxt/gcJcC
         bMmg==
X-Forwarded-Encrypted: i=1; AL+hErE+xoU7Iuo2PpwFkU60RVxiaHbfFQ9TOS6/vmZoFh+7ZjOCLbcyaNvXpAcd/daioi/pAz9hvYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDz0UR5E2spixkf/WXfx4R7hMKKt5b1lw52biVNqUwAtiTEqCO
	PLDQKADh5N+CP8VMm5ob6NDWuBfL4X1leTSGVAzdF8kCOtLUsHWqWOQZ
X-Gm-Gg: AZFdTZeto/uxiylUAd/cCkuFLHNsarcBsdeDuYKkc0tbRxTLbSFV3VIWuu6ALyiH2MC
	d2QzEQGy7R8ZtbpsaAY2zhjtnzuJ0wGWPG/xjRqnhQSyRO8rh76BCN/4aFWded5lcG/HaDPHufa
	jNUXA7oFBaFmvXLK5Ul1ZsC82FG+4rzdh84QjEimDiyLbwqpATTivMKR33nmgCz9uIR/2x9xsRu
	7gjdhD1gA0Yti6oXxHHAIYgETgn/Le1KHOzYK44Bx7ryx2/Z1sHp+M02jcajPcVBrUQLAWe66Wh
	TitBjUlja+f1t+iSYRhx2QYGkRKNKgCVDS1RBjU0AT7O1TRWkc7cF4UX3VfLUoCnuOwBqHjR8hH
	qcyvnC3G9Kp2CrzB2R5EhqGcrpSY9lCBYLxBuL0S9xICT7pNP/WkkvuLg3D2js8vCo5oU3fi+Kz
	DDlNPHwZYyia40B4QvgucVk12zGn/OOhlcKSIauMzUfInmfNgwdCOln5oBm4UnAbZyuxX/gztdQ
	aO3Yg2RTARni7r+BzhHO61SVxfgeCKBLuKJK2YDtE6A3B31GXqP6BfzzcBChp9ywqLCvLz+0InN
	RrA/55WHbo7c4qc9R0exAQ0TPnc4CDbjdbHNWj2wYGtUVL9tiVkodVWStA1mV4J5RJY+wFT2
X-Received: by 2002:a05:600c:468f:b0:4bd:811d:5862 with SMTP id 5b1f17b1804b1-4bd936afabamr60150905e9.6.1797438199055;
        Wed, 16 Dec 2026 08:23:19 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c8d4sm204730855e9.4.2026.12.16.08.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:18 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 17:23:16 +0100
Message-ID: <20261216162316.3209205-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com> <ayK5Ol0vfYbNjlWq@ashevche-desk.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 16, 2026 at 06:15:54PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 04:35:55PM +0100, Angelo Compagnucci wrote:

...

> > +/* Set by the driver: autoconfig() keeps them */
> > +#define UART_CAP_DRIVER_MASK	(UART_CAP_RPM | UART_CAP_IRDA | \
> > +				 UART_CAP_MINI | UART_CAP_NOTEMT)
>
> Doesn't this meant those should be split from UART_CAP_* completely and be
> driver specific ones? In such a case we wouldn't need to mask/unmask/handle
> the mixture of the two.

Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
uart_8250_port, with their own prefix, that autoconfig() never touches?
Would that be the right approach?

One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
and autoconfig() can detect this type. Should NOTEMT stay in the table for
FSL64, with the em485 code testing both fields, or do you see a better
way for it?
