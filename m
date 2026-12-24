Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126483;
	b=BTeOkJPAiLXz9/uS2jK8/oajlv4fGSkyn5lDe6SkvmguTOCsYW2NfD1l8td6n7Y3UXKR
	 3V+A77Lsl/i0GAdgJQSl7W/DJ475qGi6xQN/6lCGcfsTDoyW4TRsbyK73zkUSI2JO4TFW
	 04ndqv85x0ZVq28pVeJuGZb+eIjuSn2wSnFYFBvIHfBuGMXTgNySbetOrKSv/WumJR845
	 pi6aw1Xueyj612lJEzHwegKTqh+okj50PnovOi0pFKrxhx7UGHwrh5zouKbfmFz6KPUJP
	 479IySITJqN7K6I1+Oax7bvju/AwDC6HBFDVEW6GqcxCfIWh8hdrG1HpBWtzFXTqFkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
	b=p7pHhEqFMOwGsrJzNICLJIqlaHmcrmYlh7WSwsaiFAYKvLPmv1W+JpQoQXHFdDRi1Ufw
	 OysNF6oeSomSBjWWtU3HoLvhyf3xkLI9Dgj1iB3wGBiV+oT0/V/BVFT2fR0vfxwqzu4IF
	 qEV4qpVzW2C69b4jdf3OYsH6p+m2mWJHRd6dv+gFIIL4EeLqZT+e6l2peHSwSpIEfkIc0
	 s8H87+HA1kjzg/RpwwfXHLuXkk3X4+IFThnWbmsy/HFrJxPGMBS68PQ7tg6KUGVoLNIxo
	 qF8HxvnXL7xSZGxi1qo9jfMSb28pRZgDSDZ47V2pZptyFbN+QI0DcIQ4ThzMUKPigxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp07pAq6;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E9DC606A336
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:34:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E9DC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Jp07pAq6
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso1902759f8f.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:34:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126481; x=1798731281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=Jp07pAq64O7uzrb/7SIHu1AwE8IDEZL2XJ7WGtS9pufJKO87SgTGnZ1M154jyEoK5U
         UU9av9MwhtWuKhWmuf9Uk31vFgs6RLMSoJFtI2zDOGqKMUHEK3w8c/D3caSBBoFYuRnh
         WwKV3IU8/IVyA0Q/4fTjqkg69DndO9LugPd9Ld7mPfFwFn4oZJx7IpKBJQECrGQ1MSVp
         rncFLyt3RgFvVnonU239g6UT+brKxY0YWdvA3MToE7z6PavExRI8+uBR3z5VjxLia2uv
         yRElmwbuMFLAfXgta+EYm7Jtl9PQAM/vkemU0m49mWa7coYjhlO+Z+cjb8hEvmOhDLVY
         pTpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126481; x=1798731281;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VskIClnsDv8HYJ9cURqLUYUdmcypBpWfZoxEJnpVIkc=;
        b=oFXjrMaMMYZ+wcN5x76hLB/HKAVFHhIaWGM9LovOC7J2aE5hpixLL0mQRp0dS+8gjB
         iDHssNldL6GQQZjTIMI6vc5awjmNr6ZQQxfn1O8rTtSj0WYc8oF8yOJ2HcKjeaOXIE9G
         kW1g19fJ+msDo/o/ZIMURh11w8v+KinaL05uQnDgujGf7zRQG3eK/3uq4vFIXT+GSURq
         kr259m/pR+u2VWqKGoSlGjah96o4eS6cCuiZVfQFOfoMwmJT/WTcS0GrVnzsFM5ZG1s4
         CmbxpI/UY3+m1RMl2VbHb41+hpG7qL1owpJMlPu7Z0kt3svaDla/7VFtxagg2G2hInE7
         Gu3A==
X-Forwarded-Encrypted: i=1; AL+hErEozd3FhT03P99OOHM+xPluRd6HWgHMHsQfFp0pLjZWvPlWHFsu0SrnDSTnqMg6c4pjH8XXi1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdB/5PAVx3bK8bTR8QGjfWgntDk0PcU2OBMpgqsIVqta0ac2Xh
	lP9v7DSud1tA0umV8DnuJyElajQfDmEC/NgHJ8U/KAKEx5nUS6zrx859
X-Gm-Gg: AZFdTZc69gAAtbnmxqIuDlyzr6cNN5m7x5XaORiaq+en8dLTATjtEPL6yZsGozTPA05
	aXBABITbTylt7h2XSxQor2HweAm6PiUP9u2wH+LDNM60ATvYbicXGEOZYeYKqRSXNjfR3U0SB5K
	7FgGdZBKwLWsyXmDKgVbvB/eq4zo0LCHb3ywSgjEFcsJILc3WSfjaQF3gumlTYbedF/jG6jMh+F
	3kYn4X0zSRAdLFlugD+9OeNxm8uwEyJ0p9gtGLl9m7cE16YmVWvKYtE88kjtl6/SpRtXELQXZxN
	MGQ3y+MEzkPhqGdnp/mqKa6iqAp/LMPHTpDedYLEfXgW2OUsuTzhv1VKLK8iPdoypyMyvJlGJIz
	InrjkL7AHOzBApS6XQRMSBCM1sexjaizKZogbyHggbUsJu0SCGzl2lIRdGjy3wY2n4UHO3ZmOKE
	yR3jgvaPy8vpQFHzpsvA9rFQ+JGesZ6XzxZb9jx63lFDTppv7eNQECGc69IB9LA1ykylHwjAL2j
	kTKYvifnmX+zMBw1xQBs91eTJYcCK9uL9/bWD8eI4yFnYhehy71qm82yuR79APrHBLid9pjRa32
	KSJq4xqD3TUH7t1Jagay3omySgwz+DcYJ8ECOKa4CFZnAe/uYZM1UdV6
X-Received: by 2002:a5d:5f4d:0:b0:4ec:1f58:3286 with SMTP id ffacd0b85a97d-4effbcc109bmr17604128f8f.24.1798126481338;
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:39 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Thu, 24 Dec 2026 16:34:36 +0100
Message-ID: <20261224153438.320788-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271251@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-2-mehmet.fide@gmail.com> <sashiko-outbox-271251@kernel.org>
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

> Can calling synchronize_irq() unconditionally in i2c_imx_stop() stall
> sibling controllers that share the same IRQ line?

Yes. v6 drops synchronize_irq(): the handler runs under slave_lock and
i2c_imx_stop() ends the transfer under that lock.

> Does synchronize_irq() need an MMIO readback of IMX_I2C_I2CR first to
> flush the posted write?

Gone with the call.

Mehmet
