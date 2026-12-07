Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679360;
	b=QLcjJINy/2UyyOlb/iJ6/8zBTQjhukU88LtDlernPYqV1NMZrVcs6vII+t0J+P5VD978
	 A9hjMcoYxGwlctlW+OXAp3pFDcaqPfQgP2ftpHaFOwPTJ6057atfitFEvSmNeHl3IUqsB
	 bKeDF4Glc5ZyzxATTrBOP7l3YzahyEZyWcwGrydKlTKSN509roJDE00dq+BqKRNqDwAmT
	 d3CY4Rjjd58QuQGwkcjSjNvL5BqASoJ282tm4hc8o653r/3XmVdG8w7hsFEN8HjwGU8EX
	 EpyaqSVE3YmverEYgWp/r3xo5iM9vrp6UTWVoqQeXiQfaTlG5ZEDsM/mibwafzPY9tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679360;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
	b=g2Jyvf0GPXpB4/M394MsNcx51GjW4Rx2NmUbJcIcOxB8bzqMS5VeGvM0qW/g/l6gJisZ
	 ef/08BhShP6tjNxcmPvNbGRHa1o0PDXbgG+QGnPCNLXhJHpu25jdYtHsSYCJeIEkuflZ4
	 wO6W9pFqCb3AcyHvO43u2HWPbsbcbzfeNI46kk9OAzGWGQEz4dBEbYjWuissZECzxP2zG
	 fcareac1xuBiGlbSX1B5/ObfffCUAuaJ8LdxU75sO11CXgiQ8QuBts8numRMzepIOPjOe
	 mCfo2Vls7ha9W5lWwK6j2I4LBQ0KCDK1+bSs3TmTmJ7eeciY5yIi1n+ETzZP8zZh8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLHQbTV4;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E860606A680
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E860606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLHQbTV4
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so27375285e9.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796679359; x=1797284159; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=gLHQbTV48/2EfQQlExrj60z7EOX2ILiq1Jzc3TVaSsPSP8yzeuuTPA1RLNBn94I+22
         6NrfU1K0w4udOHECK4NPY4ZxHIatnl3yoSVmYucPkmrqgXSDlS+XZyOy/AHzzimQqsLb
         SHX/2qPtZ1+72QBSqyJB/QzbId2Z6GFm/woOBmXkQGfWWyChze5M4pW6xkHDsnqNJ5Qi
         bi/HRym3J+UM2vQfL9cZa8qMhyO6lCudktmMi1wy24RMOPT6JWPdYyBHt7Zxkd8kXktv
         w/QsdAnONHpfDG6JdBrmPZJGOu0bxBY/RcltLL6x3xKb4Fcz6kLb+uLvws9CZ95Gf49D
         2h1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796679359; x=1797284159;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0E0HVJSHnqfiG54AM1UyLcMbwd3j4dJ3yFjOZ5d9U/0=;
        b=BOIYW2GyQcYBflWqoqGFeWTazAGwNPSlxW3dZYM3iZxSU73QUM2p766EFQWSNpV8Lc
         0GA4sCbagITVHfqEftEVS29QkX5uwhEUZtGj1HTCzaiUfwESSBqbvb1+xLq5ABykUAFx
         NJch/2OfBq5+cWYOjn4ko76WqWSiq5L2GYaVeP1tVOD8wFxpZ7//0ClEh0kgNqKoQ1Qy
         9oqP5r8Ql9YHXTv2nWou4TxKcQd5sE9WW783U3ZyekAmJoG3+kivhIlqP0590XULtPYP
         VtYfTU0VNnfXM6qUDue9zCQ23hoBpK9FJ+br9vn/tYtqiwvmovNY/NmgfLO7qUPw55Mh
         deqQ==
X-Forwarded-Encrypted: i=1; AL+hErErM09cf0L9tCDzsMU6r0bu3zgb1rxtUtun5tAm9fztX3JY2I+5rxQjMTzYnFmwJedGvp75aKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8yn+0qKRW1ryWPkTdVHxgu9kPxZnCoX1+eOGTjCbAwArUv5EO0
	PpV2uQPGsmwMJRgRzMoQ0qhzfiLv0Yu7vntW5Dn0j+hPPLDvLUGr6pS7
X-Gm-Gg: AZFdTZfSIOEhmzMKyjFiKawUBolyJ+pRgdg3JCrzsalNbskr5yvZxh5iyIFZc1uiHiw
	Zz79CxJbuCeF3KGYImO5dObKM1JZqABKvH917ayukD2nW3B7clXXgGIU8BkFSQo+lWloxRKjWoU
	J3aZW/e9MQg8Seyv+aN5n4+rF6SmPryDLotVu2rHZDVFBF1sVtPl9ckXRgccd7B+JoNf67bAcgP
	kvJBLjA6gyQemxHq6FYVVCSDnVIxsoGqvHMWxI4sMBTmbjsWVNae5RBcaSi/Ng4BBQdQmUYD4ty
	ThL473DJQe69QRhE0UQ7msr9BmGIfyvvfNqQpPMiXV066xWeuAzajKdfWY4q+fYt3Swe9HxJ0Am
	hpErqWs1zLZ5dEVwccH6YM/DoMwOLhyUbsvN2MzDva9SB6eTjtlYqYgw2mVBCgHK5pvUkkLw0+L
	MMDglyzxlq+tJHSjn+YR/b6/OQOsNp1gcZRvGVZ+wfCKs51K4DLtqCED1d4kFggJ1+kkF9iV8zl
	0A8CwGsY1kdVxn+/WdjDqA2JGZQ36knvGyhEkjql/0NTR5WiTlZZyP9JRKj79wuukR/MHxPhxC2
	5oIuyZblih5wGVmlKOFoMc2xy2BIdHsXdT8=
X-Received: by 2002:a05:600c:310b:b0:4bb:e992:1dd7 with SMTP id 5b1f17b1804b1-4bbeb8cf9d5mr249046205e9.14.1796679358543;
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4265805e9.0.2026.12.07.13.35.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:35:58 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v3 4/4] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Mon,  7 Dec 2026 22:35:56 +0100
Message-ID: <20261207213556.1093041-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-254925@kernel.org>
References: <20261207172344.3616028-1-mehmet.fide@gmail.com> <20261207172344.3616028-5-mehmet.fide@gmail.com> <sashiko-outbox-254925@kernel.org>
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

> Can this complete() fire after a transfer has already ended and wake the
> next DMA transfer prematurely, unmapping an active DMA buffer?

Yes, with a threaded IRQ preempted after the store. v4 completes only
when the I2CR value the ISR read has I2CR_DMAEN set.

> Does returning -ENXIO directly from the polling loop leave the NACK
> interrupt pending and unsynchronized with i2c_imx_stop()?

Every error return of the DMA paths reaches i2c_imx_stop() that way, the
-ETIMEDOUT one too; the missing IRQ synchronization is older than this
patch.

Mehmet
