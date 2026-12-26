Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798313697;
	b=HM7TDVg9TVM672UlO3ak48R1/twIeStcFKujv2e7Ljc8L4vdjZaXNNwOFBP+FuucnXgV
	 LPkV1LES5Eu9kGGveAavrqiyXK3X4k3+RKEqQgtdynuiv3WwltQCsMgXRhWGY4t89iFpJ
	 E1tMlNQEnNe1OcEaVxbk9qr2SO2IEYLsoghZp2IhcTBGOnDdjSFVeCkiYjWN8jJ1itIBZ
	 K/Oqzhugs3muK9KPdBDM+leuaJS/7yEQDpXLSoFoOy4sQiZYntY/J95E1ISAG+yH6A+aD
	 1N+xaPMf33I0fozGSFRxCh7gq5b+gjowzB2pH3DGXbyaCfSKT0BDr+/9XXH2vrcJ0RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798313697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
	b=nwoY3JWOadRlCkURg75awPeZG3x55wULbEYRai5l8BC3JKr6rpIm+NeuXIbU20+7fUDF
	 /tZQyFuuS+VKTil+ffJngNmNE3KCN1xnyja1aIOClSQ/npU1W9HOkhuEDoSuNhvNIX1h1
	 6bdxb0jHoAhIGpx6NmXu9+8rvS6oSYF2gToHGwzDXyw5mPvAI9Pil1drZgeviTVslv5iO
	 8gv8Z4LkEU47fbYdyjPMVhmiuC9tjQHSvzdLP7JBeg7qwixWc2h6GdrqjNc8sagBnavEf
	 MKCtplrkWpSZ9X/qqV6NWRftnCZeB1D3x0y01RDJPoKYjnNBDqZec4LsKR2H/WJvzhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fajul4ui;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF77606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 19:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF77606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fajul4ui
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so29333725e9.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798313696; x=1798918496; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=Fajul4uiSoSeBuj9Vq2zml+NgMEqIFhiSgqi8vmGbtS9PaptFQVBp2XGuPEoG8orxT
         6mxjARuwpmk9h2iuKnxnOO8bsDf5CnbDaGTlZaud9kydfCjVDQHzuB8tIbA8/YRrLTCB
         boxz0eoIe9u0DrkHqRfGtVTUqyHmf7E59PK5hGkmrpTWzHo+WtxPx/VFO4OJyNBY08SP
         MqSWm6tlfUIES9WWYaZVBaI+uKkVIslLSbri0agNDBH1YaZ2/AbHYjdki4+Sy/pWxbg8
         361Fbw3VdvBsbLqGxGnKFzvPnIm2gGZVTIVDT3sc3MMj8dC7DqhvJYLmVICqhFENWAKw
         P1/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798313696; x=1798918496;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tutd3hPIFOlumowGIZH6ss4rfHxsjnKdYkYsbw3XJpY=;
        b=lv/tdIUVKPvkVBxrsPD71nlHgr2Yw90EkI+2JA2wm9VMFWhN09SveKLo7GxSjhL2gx
         fsXOXbLNws7JoCmhA+5ZClzFE1xo+JXvt7meVJdr1Pv+1XEKK4qTXFeN5FObV8DrbCMu
         vEItSMbd28GWLN0fC4bQiDKmri7pLJNjU3OB9PHdSQ0eyxMzdhBM53tAgjxsEE1Q4GYQ
         aPfpeTUo9J890HjU4Dmk2otcQfRiqWnwtzZUlRqUCfaZwQM+TFmw9S54Lmed2y2OhDGE
         /w/XWrL7MJzfMZlXmssn8a5d0KneszbMwH0zC1AWmjwq6U6TkRjj9MsATI6jK4y17ft7
         VHBA==
X-Forwarded-Encrypted: i=1; AL+hErHdoChDkQ6G3v7ilYpSwmR6iP62F4lUxjfO/pxU0kjCfzqSnbwlAkOgtZLrHbpil5h0TBu5q1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlGpQQRRa1vHm4y6179EYDAoXPFF/rSImBQoL4M+swYpetOdUC
	nkso75GQSHhIpvKcLJwlN1KJkMm7Uu6MiBOZhTT6grs/Sh7aKBM0NcJm
X-Gm-Gg: AZFdTZe2G7yW7AjqyzPYBt0VLPKL7a0Kzi2seHu4ZHhhCBogn7LYp20y6rfJ3WUmSm+
	/P8oSw4iAV6iketCmCF9ffoCOeSQQG4O8Q9gtjgG92tRNnWxvRdDKypM0P/OjJJTXbGg27V36xb
	uoaYgSzeTHs1buD7LiGUmiVRQucWCI7MMUmrGoSyDVxjZW9mjCQMHiRLrGIQhNAK/lT0ZEpLb0B
	iWKFD8BqE9ykStya599zYFe7vu7SJR4q/2w2g4KoEdvfY8RdAysXeznkPtkPOHdGZZRirN0930f
	Cd2p2BAnnknLr1nRmIoXKPE8/CBLyoTzSg5pBtLSBUWE+IcRHj5BKmZEL/a20UedYKgekvDrtGV
	BXwYeigV5mosAetqIyVyA5b2EeAsPTTidT9S4q7DYqFGsIrXktfM2h2078wvTA2yPkDRYnud7kD
	gAfk7bTvBCvKCJyopwUbe31hfZIajJuCIG8yWaJtI76JnC2ianCCIAl+ROQgcoSA7gQiHNFIf22
	kgk9/i2tHTwib0JcC3zpHMFal0V54Hm4hWAsewd/2vJuu7Aa/hTKjaDxyUS/FdljV7PATxhkAu6
	6+FZa560Pi1irdUsQFfVHR/FZseBUYqD1oXKTLY+8YNFOyy1LXDmem/jGnegFFeqFasz9yVsSdA
	JIEl44+pc6cQhBt9n/fR7+SGeeUzI/pqqiAWdjfQExCWoY2Be05m1pd3UGGMMBRfqklPEg/aPgu
	E4NmPl+G/XonUAbYf5voTIamCyA9tEdPNX+d1sMwqdzdoy+WRSGeM4jn6+qw==
X-Received: by 2002:a05:600c:8b17:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bdcf8e8992mr256262875e9.35.1798313695313;
        Sat, 26 Dec 2026 11:34:55 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a02-3100-b07e-9101-0540-8037-8ace-488e.310.pool.telefonica.de. [2a02:3100:b07e:9101:540:8037:8ace:488e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm537654155e9.15.2026.12.26.11.34.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 11:34:54 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Stefan Wahren <wahrenst@gmx.net>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Gregor Herburger <gregor.herburger@linutronix.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
	Ray Jui <rjui@broadcom.com>,
	Scott Branden <sbranden@broadcom.com>,
	Eric Anholt <eric@anholt.net>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>,
	Artem Martus <artemmartus2012@gmail.com>,
	Peter Robinson <pbrobinson@gmail.com>,
	Phil Elwell <phil@raspberrypi.com>,
	Andre Przywara <andre.przywara@arm.com>
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add compatible
Date: Sat, 26 Dec 2026 20:34:44 +0100
Message-Id: <20261226193444.71138-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
References: <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de> <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de> <ay5oircIf0RCLGqV@monoceros> <a74b3a97-1aaf-40c7-a95f-f707f924c2a1@gmx.net>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Stefan,

On Sat, Dec 26, 2026 at 09:44:33AM +0100, Stefan Wahren wrote:
> Could you please check if os_check=0 as mention here [1] avoid the issue?
[...]
> I don't have access to a RPi 5 D0 board, could you please test if adding
> the "brcm,bcm2712" (with os_check=1) as fallback also avoid the issue?

Both do on a Raspberry Pi 500+ (D0, revision 0x00e04190), which fails
the same way:

  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0"                  no boot
  the same, with os_check=0 in config.txt                        boots
  "raspberrypi,5-model-b-d0", "brcm,bcm2712-d0", "brcm,bcm2712"  boots

All three use bcm2712-d-rpi-5-b.dtb and the kernel from v7.4-rc3.
Mainline has no dtb for the Pi 500+ yet.

With os_check=0 alone, the RTC is missing on v7.4. The RTC is only
registered for "brcm,bcm2712".
Mainline fixed this in e5406ee19475, but linux-7.4.y does not have it yet.
With the fallback, the RTC works.

Thanks,
Karl
