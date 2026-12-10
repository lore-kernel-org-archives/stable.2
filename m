Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920510;
	b=G0P8sEiy5oeNZoI7wCHeqcQBLqSpLifeG2MTlsWmh57/e3c7XiIk+iDUsijS9b19mOCu
	 auWaNBrkUvTn5ip0Tk4sFwbowtuQaGakY024PQx0kUAdk/AC509FBJMMy25Cyllg1e6cr
	 6qbcAWZ9MpXkuwqBaF080RZ0OyKB1TucLeYjgu6E17zZ1kmU7ieFeCZjhD8qFUROGqRRa
	 1fajajJCwKHPJA1YPJslDBjjEP6Niso3NbsPRTX9OSrOSm5JqWDc1n2p7KnQSJlVj8exT
	 PWBb8UkgWsSMZUN8T3K1TYPBO02Jp87Wvbd0dCVfPwrIxtK5v0iAKg6w5G6G9l98/vA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
	b=qlGDQQiGCjK7k89YEiX7x8Hgd8pcPD7bVPQtBYIUewkGaPxbdzOG3ZseG2KVyGZMzDqK
	 eSeiAv30GgRf0T25deSFF0MnRhpgYSP6qd5gBTxOrotAmz3dcdNl4DSN38KGob+jn0StU
	 /fxjuzhlk+MlE1jqWpCdEUWMB45JsxPONrF89dVSIrucVhNHnTWTWBlu8I6VEsHDZpz5S
	 jVMXesaiKhhI9idCBoj+HK++FCZmu0j9Ytc88dpwJJkXhhzUt8hGLJmCoi26b5Twp1GLd
	 LMoL25qRj2EUfquOfDlpYj8QOQh74JbNoWAKQQqMxQHOoGoXqsjDMa6NPky12+02i9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AD9606A33C
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 16:35:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AD9606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBJjbYK6
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-389abda70cbso3150671eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920509; x=1797525309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=sBJjbYK6cwiYusid251aWpdyzccSQPXUG6EgTtkZ3wNcsMQhnvuZIQxw+X6p/UVO1N
         IvZFf1ek6LWkuXvf0yV5bbyCh2FiFdfk+U1K0kym7FeEqa+joyvgrmSBtJXmom/86BNz
         HGzkydkvkHi8BMTXC6QXjrC6+Sw8xUg8AAHZU977NUmtEfj3yrs1H/EqdUaLTEWdqBmo
         W1dX8fG3Ab7fqMaIQv7Pog1wwfQ3s47FtaCtXilYYYquchEUtU9B7n3PxlbFIgy9FLLB
         JZaqQnjAY3gdwgEhPaQx0pCFyxxZOFdVluyten0xY9IzWpS3OkkMsRco5MBMkhy7lS4+
         T5bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920509; x=1797525309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0afMtNspxb8LPI7lqZRv/BtNJKKx45QEE4VDEAq4KU=;
        b=KBo8wHo8cwq8A/FqFpA/MTojHVlu81m9yVOxgQhswMsWA8KcjWx8iWizaIwyaN6kLq
         e2bu34DZ6JA7fahvu+6oUp+Qa0QSErsmbvpSsAobVGWGVgQSbk89kMpDTtc5kH7taYYt
         KRAOFfh5xkGxgChyfMbD4bze+j1BbsnQwY3Q0KCtIKuPrAQoFzz2Za5SNzWQ6UDZvKkf
         HY3CMA1hwNhGN5aEpa1Skp7oRVbdA7O1qRZMWEmqt4MSMbd/5AvYm2l5qWDcohkf/Zo3
         yo/jwhmzlU4H3hMUtyyETDkT4gu6iPVOQh0wV1uc+/+cm3EsTntkL7ryvxXF6sQNhFb1
         5Q/A==
X-Forwarded-Encrypted: i=1; AL+hErGpeSLZ52o/V6/1U7sRBs97LmKVXIHOSnbepPdhzC61o81x9gE1qNXPM6XHmvKlgPj1zTEYw7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHI5nlFNhyPbyRontynSnfLkzVC1WJoh3JEGvhfSvCix6mOZGoX
	rrAZ80XPhyo4GcFHCxALNxL7pw2qpFpM+7WizTuRdfgDbNFfYIBek1HV
X-Gm-Gg: AZFdTZcUa6tq968QwtfRGgGFxf5CnBDG3Eqhnhq1o0Xaa+kczAcCRcudou2xbE0mI01
	y/8TBXcex2+Ze/DkSbz6Hy1oVixHKEv9Oq1BC9LTolXI2kN9WN/HtrgOD8utW7IobeV+sXpjAYJ
	76TP6aTnX3zq4zGlYhoTzBY+UBrXc/m4C3hj2R670Y9bNUJfb+sXxOdcEoOGFl5gUAkxKhXHL8V
	Szc6Rbe3boYhNZPQY8civzYFnh/sNjvv/6miUcZIjLCyEji/Q3/TnfDf82PKyebXTI/7+eIpVGI
	loCuxHQvivyKSGZ8YiLtXsfO+/gfsD5rTxD1e5NKOeV4FpJBjaVuQOsCAnZPgZJjZaFgbCNa3fN
	W18PJ11M6JsZtTnWSjxg/5+A1SuML8SGGEMMp3m0j3cjdL9QxUWOP15aoh1kasiyjNwFZ6ryqOP
	XUq7Ui9EejPjCAsqwBPOUKgki9p9DLMnhzSNWaqDSXFoP4yKaP9onU6j9K+9aRscK+xgQpqshrn
	uVxn5vN1HxdMRQ+qZXUP1y+TtxZs2K9y3vFqGddsbvjGXsw44CYXbQJOp7nEIup/6HUgwrBrl6w
	n6sb7VVZm9Sw2SwLkPiVolWZp028oXH3Ze0aYHLttj6LzeOOim21/+PFK9PBYerpQU6nIEVwxtY
	=
X-Received: by 2002:a05:7300:b08f:b0:387:4b48:637c with SMTP id 5a478bee46e88-389bc5ab929mr6375682eec.8.1796920508852;
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef931a7sm22636391eec.15.2026.12.10.08.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:35:08 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Jun Yan <jerrysteve1101@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 7/8] power: supply: bq257xx: Add platform device ID table
Date: Thu, 10 Dec 2026 16:34:48 +0000
Message-ID: <20261210163450.1573095-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210150003.853955-8-jerrysteve1101@gmail.com>
References: <20261210150003.853955-1-jerrysteve1101@gmail.com> <20261210150003.853955-8-jerrysteve1101@gmail.com>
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

Hi Jun,

On Thursday, 10 December 2026, Jun Yan wrote:
> Add a platform_device_id table with MODULE_DEVICE_TABLE() so
> the driver is auto-loaded when the parent MFD device probes.

Tested on an RK3588 laptop whose charger is described as "ti,bq25703a"
(an SC8886, per its vendor device tree), on 7.4-rc6 with this series
and CONFIG_CHARGER_BQ257XX=m: the charger module loads by itself
through the platform:bq257xx-charger modalias, with nothing in
modules-load.d, and reports what it did before
(constant_charge_voltage_max 8688000, constant_charge_current_max
2496000, input_current_limit 3000000, charging). We had carried a
MODULE_ALIAS() patch for the same thing, as the module didn't load
without it; it is reverted for this test.

Tested-by: Weihong Guan <weihong.guan@gmail.com>

8/8 isn't covered: CONFIG_REGULATOR_BQ257XX is not set in this config.

Thanks,
Weihong
