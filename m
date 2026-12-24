Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132278;
	b=BoVypwsK7ZHj5EEeK+FaMhJH6cpw5mkJY4rFWBMiOHmABpiyByk+K7SYScf9HHDDqbcK
	 3lgs+59Cv4yeqpazN4BTKm5q8nMhWa3GjQez5goZAW81Qhcada0QRKYfYOdCZrM8KIY+6
	 UlnuXsqXSNety10/FiOb4uCdJllxo303bJllUuZmRapnsGrzHSwoYWvIy5Um/VjZ3Xo0X
	 vd040NrfvB9fdou5zLUx+eg/MLMJBL2ABq3MtH3l/4LvSiF+P2n84ihjsrZbtvrosGWy4
	 Z2ZfsDpSSq4wtta4Mlq3cIJxlMps/yyCCGCEU9+O9dzKItb5883XGBUhrgZvTDXmY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
	b=XBuY64ZZxN9pIISbN8C0p6drU3tjRlYYmmdqJoiN0VMN83DCpmHVlEkyt+LFF3rISUus
	 Ih20Pt8mNYGgjMu1veFCFVPMt/A69VRevf3j7DUngjkbst7qKfn+pihsAm9IfKKaC0lXQ
	 gVggo/SSgUOUGfVo9WUmj/ZJWwnzZqmsrkKOjFfqbL3J4ZTBnsEym4lVdq5SZRSHFJkwA
	 tjgsI8WThaNc4c4TKhZUZin3MvYx9dkRdeh0kmjlIte1s1wqpt1FC0bPZiGtw3i0N9sDd
	 DKooi939yE152L9UjqXlQY5IxU6TGCSQh9cem4IM1Hzartct/getd9iCJaK/DYV0RMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVPERAs0;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6188E606A33E
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6188E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVPERAs0
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so20696765e9.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 09:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132277; x=1798737077; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=HVPERAs0QXfW/JSVs2M0npFcwGfEWrKnq7y71aY1YdcL2uAPIiyxD0k01oR/Y65r9p
         KCyphKfh8tkxyolZHgfndALUs15bVdbpqi0RZTag87JdMJxKfWrfXjIBju6HWTZ4ZAb+
         CZt9CRIPfGyX3VrNtk6alQRrly3zWBU9IIeskREYNLC+8DaU4X8z+9D5H/bmnZ7szVdQ
         sfKKJWpN+eTx/r//TyeGEbD8sS5scK0mBkid40TFBqjvIorf1rGC2MCRhi2wYXkBrBoK
         YyEcIP96s1092tSVr4eis0BUFvKX1YKa+RDYqXqIdYzPNVU4pNUx6p7mAS1j6ecSJNx2
         Uu3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132277; x=1798737077;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jFj5g+6mHtYjDTHZ/oTy3bP8u4+pIkLuQ79bFNZCjgg=;
        b=nbKdUVB6yNDytDV20/Mt164q6w6UmHjYflUwOmm9DwCbCKh4w/Gx4nEevTnEaNDlpQ
         Ay5ZQWtne5qa1sWBjU19d8jTar+w0v8Dt3AisZR2plj2dWTgxz3avwQ6pf6XhPUXn1Uv
         7k9wR8R6EffHzFNZbfbyk4YOaqQBSnquLzy8Np+Pnd/NVP5Nh+WaqTjonCO5L6lZd0KD
         UNXHoA3mKS2jrDu7mg3p4N/nE66BGckGUbZjEJH58fBg3xrWOtSiOl8bLhR7l4GWJm/q
         ebUkSmoT2xehsKAW2bTMfHktpbd9WX8XwO8QrpmYRYiecrFHYJx8AAT1A6fGprulZXkq
         xKYA==
X-Forwarded-Encrypted: i=1; AL+hErFH4UGIJ47GbTRxzLmmEwbzIISLnAI18aDeZA8SQTiB4fO44N/jNO9FoU6LaoO6b/j0vS/0wuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE84XB2II4TJh+5FjTDQuLSMNqevkFikcpXYQvHWS0/5vm9R3J4
	q/uShBt10XNlMVaTcSCGv0XOW98LmF64OuN67DCRG+HPJ5ifgHhsZRre
X-Gm-Gg: AZFdTZdPB4P0mIoN2PJcvmKRUWWcbHwizg/PGbexDjMEfjqUc3lDikKEEWotVOyQxxf
	CID2l3DegfUPTWVALQ4fTgkMXi0iTjw1mju4YWuBjYzK1dzhDSBY3b949GLYFxCwNtF1IGKPKxr
	SUZUn4rxlABK+t9mv/EfXtsz4pyZfkmNjtX+8yA01O75TlUm4u+dP5IBcyTm241Zn9jlRpyzPjA
	dq0jS1jR9xwj8gKfMjQGSPhQZQLtn6F9EuTJoRdY4eWGH8XgSmveceQlPbXGcfqqwWLjpwx6I8K
	zTPoN0rbmFK3C5tpViqQDzg0bSf+PMxW6re1vBdtNTd3vsfhwHON/f/MdVhZs+5iNrwwK/CJ4nK
	CJV0xFWT2mEnvPjAkIXr7lM7cucLhFpRFGlj/7xnSRLW2OJbxqpHVo6Uh4EiFXbirdhGJCF0H1K
	yUYYzumok3raQPIpiCUfiw6bFvrvA/9n2Wc+spY4ylOQaWlI8HTseP6gdihd3JErQ5T9OfkREhE
	FLePxfiAkLEx5e2sBlcI9lrjw8XEOs72xwO/jKhGD0DK4xf7PXTdX4eGJnUdUu/HvjEXLaJWF8E
	8yf4YWIzSubok4c4w12ihqH1fD0I3RAKFJT/4kBsw2r2OvAFYoxoLi0VPSKI5/lllPlLlQt/e7/
	peQ==
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr141415055e9.3.1798132276662;
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:16 -0800 (PST)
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
Subject: Re: [PATCH v6 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 18:11:13 +0100
Message-ID: <20261224171113.426680-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287488@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-3-mehmet.fide@gmail.com> <sashiko-outbox-287488@kernel.org>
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

> Can a second interrupt overwrite i2c_imx->i2csr and cause i2c_imx_dma_wait()
> to skip dmaengine_terminate_sync() while dma->chan_tx is still active?

Yes. v7 keeps the NACK in the state (IMX_I2C_STATE_FAILED) and
i2c_imx_dma_wait() tests that.

Mehmet
