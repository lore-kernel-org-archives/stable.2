Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126484;
	b=kGA/THM0AW4TregUgwHFVD/zJq+EwXtFEP+o1WVqXQhBpDmsSvU+bQHxh1AHpW3XuvAK
	 vrzt8JB05pNHkBX42j9Xg+UorCIBGNSIIapVCCoef4OgHaK3blJlZp/2jRwAbBR83E03H
	 jW63o2d2EedSEv+0Piwj0kCIMD+govn3nUFOZhM4jGvW6a/Babiwe0DmoYfgtPZzngMvf
	 fr8I1dzA82rN7gloNMyj5uCaYG3jxoYB1IdZyAMrTKH0l57A1Y/fqemg7q6LUyh0+wOLB
	 ATNLx2UKCsfyJLn9IwjiVcz2B61bHVEAaKz0vt51t3fMVTVtoAWoKIq8XO8TIESBEaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
	b=RFhHvbbP91YIUlwRFyqfy6SWOVix6WIo47RA8zRPXltibesuqnBnj8M/8FGZE9nnHauS
	 Nsb8UenoyUy1gZZMr9BB0TTqlwrFZk3FKGKZp3izc6MWe0J3qzpYPFkLNRiDo77PuXWeF
	 h5W/T/hXFsTD4tChAiCzyLu8KAXNWMHoYIVZlOPXtKoZVUPIE6ZQs5wL6OMSjAucgsJzL
	 1TXQfC8NJOnmQ25PZ7xZz7R6+DZidbSE/ZJVQquBbFV1HzB40sBCtnPyhF8KwFNTMzbQK
	 VmlWUziU57lO4xM34w7y39DfVhW9iZURH/u1i1tnbFZ6N4B2wAs6OY/3HiEtD9ICVUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjDyTlVW;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D82A2606A33B
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:34:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D82A2606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cjDyTlVW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso1628138f8f.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126482; x=1798731282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=cjDyTlVW+fYaCRz46/8rpAofYI3LPm/cBeKEfbIvI/bysMkD9bcaEyyM90QUwefJv9
         7rcy7pi6Xrq7t2ClFOckl5UrujgZN1OxQagbBAQQadx/xoXrseMQpeOu/0Zssy7HEgKX
         LR/eugCck7TUGWqE0la8duxBllH9oQAfJFD3SVpQ2mMsjp0LTHP6aJfu6VZcJVOb4shG
         7HAf8Jlu+mDcsSr7ECJwWfY/YPSOlGzvjQrg3jVElMedKUtMOlAON69xWUYD5hIu6E3I
         hV8ck05NpKXhqnCb2mP8Ua01LbX59iWfrit487oyJZn/hWfP1guqv5Dxz1c7z96YR5sP
         ZMYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126482; x=1798731282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=AWHs4LtSpzThmyBI2nfatFzovY/9ebjIIG6roWcGzuaPL1vfrC6dgEUtw4laPQYGsk
         qsnWj6C4NDRS1MGlMK7nduWXGtG3teWOLbYABmh20jzDs/I4/mlEtcftWu5NckfqZTGi
         nDfXvcwArj58Zkm4aloE1BpkEU/DZF4/aGHmuO86kcSrsk6C+zmHw3fBm3rnElaVfFhu
         gPjfLNxHoKbIAncdf4cPvWQMz8CHbzhemJgzgtlS0HOgRigN9dnfpSoYQBDPcqHMT4OB
         yLynaXZ6NGhsJqe5ZFlCiS2jurjb4GRmTWo99fdWcCsqOf+W82cJyatQZ5QrjGMrgY0s
         f9mg==
X-Forwarded-Encrypted: i=1; AL+hErH8f56V6sTeVw37ujGflhoIL2ZFSFG9dU1UGciklhKMx3GbUPLZTqMt1RMKGyE8jthQP2cCgGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSeUYr2oC4FzxjK3GiPPemlgs6Xhm7tAK2LY9Rdeu2Q+AllirL
	srlQVHBtpdSq7QGoryVg4MwZdtxVLiq1efwqYypCHltdkMRYp1Nggt1n
X-Gm-Gg: AZFdTZetEIUcIx/EphCZzehQroky4mfs61EEn8oYXmaMYKsKBwIR8BSHOFnPdIDYm28
	3F8LVd1MOcXEzTUp0TuV8k1R0hWyg5VVcvMzsZKXR2SifXflnTJwJdXqXBkSLtAnl/KwEjWYwkZ
	tP/5OwH0HbjFKIuMjHCzhdEwyZMiGSnhb+49Pw2RQR9E4ziz1Q3OY8PeI/tL01g4LCkiUY1EWIT
	19KpPbI8SW1syyTx7bBoF/9en8xKleM8iGJE1qBqkQksJgrcVWl/hTI9/4+CLVXlFn0eZNoFm5Q
	de2crTGt/j9mZNO401b0nZK+jeqiGllvrleCOAzz+4fR9ceh4rbdWmn3OQE3fHWEFpl8SiEqYLc
	d0b7JVegPYPq9r0Ypa5iGy5gfYmHHKtH/qhd+tJLGQ+ftnL5IpdzRZK25RTpWXvXw2YuWtwFNSY
	YG8vd8lUFsVaDONQbsfV4pBvWz3TQDPkZEwmTHe1BvzCsh5gxCUkF8u5MP6TOyeeK5pPhfrHM9H
	FTWh1RrDF9tMLgKsEb0H4LUulTB0ItTGqeiyRDbhdvjiFPPnlYWDKbjHRC71yuBjx+tir++cjgR
	sIe8idwJCZMWe+PZZCHxgDvsgedq0sXP+PY4OPVZUyONyVg4+u+9V+Q9B6N55aL2/ZS3m2Nnk7Y
	zNw==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr16841225f8f.51.1798126482320;
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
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
Subject: Re: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:34:37 +0100
Message-ID: <20261224153438.320788-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271258@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-3-mehmet.fide@gmail.com> <sashiko-outbox-271258@kernel.org>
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

> Does returning -ENXIO directly from the polling loop leave the NACK interrupt
> (I2SR_IIF) pending while entering i2c_imx_stop()?

Yes. In v6 i2c_imx_stop() clears it under the handler's lock, in the same
step as I2CR_MSTA.

> Can this read of i2c_imx->i2csr race with i2c_imx_master_isr()?

v6 reads it under the lock.

Mehmet
