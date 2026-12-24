Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132277;
	b=qkha1XeZxoXzb9jqWpkvriooSSwZMluVfA0vPNy7GCY6PmnchcYVNSZlE13mxvNGecDP
	 7lBPQgWZjgfkVZeUbX0UCZ5DdygnbxdwXvAMc7tC43BD3s46y6rTjAJuiJKtvBqrbhOwE
	 PAjrUgxM9NYYrTmZOAvipXPUmOSrE5tbrlkIzwkkyVMwAyjEakunH7sPwghuJkOL4Dc3E
	 mPTb/qtShQW0nL/ov+oKjt7lVP5u9+X4r3eP6VNdOwE3//t/+J2HJlPCwRzfjWaCPAmZ7
	 yHBpwm7uRMG2iH5fN28s+BfiQQEjkUe9zWWryFedTMwN4ZfUn1gqCYcuspUUI2AaA8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
	b=XOUk/40bHMJXzXk2EiysvhMLYSAhCGKQ6GXkyso92I98KHPQvkOgoQ9ai4v+wyX1DI7C
	 9u/4y12+YBnT9t3ttTYNVt0COlvFqQAGpaBoQP8khKGMJxQvSNqi9t8Vjml5a6M8S5dtH
	 YnFAfBFmLUNWaWYD8XL3IhblZCbaJ5kVetyBUTpJKwc3bm5gSnDTz266P/gYQGxmI0llf
	 1ZiVffum3IwX8txLDT0v5CokybqpiGhDFg6nOMG3iBtbt54cyKehR7qQlkJDKulE0s4LS
	 89onpTCt3S0SSBrOY/knRMEyD+LFpyvcRDupt5mN+kXTD+gnSAHKemHYBCHldkZGGIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKd9dyux;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8146606A321
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 17:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8146606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jKd9dyux
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so22037355e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 09:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132275; x=1798737075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=jKd9dyuxbZb6SgRHdeOxwtqiZrzLJZZpyPfClbtUL8gVe/GWXlInH+CseA4QNwqyW1
         2hCOSwnuCSn4P1lsDlsL5F1aHUPEYfVuuYwW4t1yqN8E6ypNLMjeM5Ok0p78M9XcewB8
         hLg41kD/O+TVL1dv5NFIuIprine3PrtQS4WWAO8wUyeIX/miIHcRrCK0o8QQ5Js0uhFy
         N8WMgnA2Jd9Stnc9F5VcWlitoLvneYUqFDEqJSrpk0ZucGobdN9+hRdEMuL08+LVt8nv
         f4jbFQCQSTDYDs1vmlmXuxag5bnh2c2maJuyZauEfYdOArnr+TeNANWNO42jw9oOxxDS
         wg7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132275; x=1798737075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SQQ3UmocmzX/cDuggRNBI9u6+Vx4imgU+4c3THPUP/s=;
        b=Lq3+dpVclAHYG3y2VgubskjMPAxC9db+uMosW6h5RCDtH/UMKn30F61aX9rxZV5UVq
         V59cNn2pePKsboIo28RjXraOn0AbQSvM2p3CtI9uSia0fqVhcOJN4k/97Xie6jPhjV6c
         mXb7YDk9aqQ14fuwhFufzatoxH5PjIEm3UqT4U+bldXE0ffNgPSJHEYMP97OITzQgR3N
         Zoo1WR6HVAU8OWrppV+vFWedpPpewBOS8mRfuHzP0uEVz+ZTZIYh9xDKUL6ASidEKosl
         NSquPmDJjOA9HyKcFiPD9r7xAToaQIp7unCEdG3XVxQcQ07NKutNJkppqOiVrKp2zMw5
         49yw==
X-Forwarded-Encrypted: i=1; AL+hErE96U4KFpd77aJ2v6IWDiSlVqa8dzHXOmJocckmqMofH7Y2A/mL0ktMGkpGi3/ugO+PyUWaNis=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4AdnbTg8KviCFQLMNo79w5ZNHz9oZJ/Zbi1HfOxz8LM0BOAwF
	kUMVYuAkTfb19eMdqw5si6+4S1aMugMRJBfx1zxmnZvlv7cUdpvj44jc
X-Gm-Gg: AZFdTZddKHl0aqMFok6ma9QuxqT0Ch5ug3Xq7pOLX2CbmjoGTCHRLfj4oxeLWop4wkr
	SbdkIfil8+feyYwdNg9qCo0c3vGOECO16LNhW+ahwbRv9o4zM7lNmeNJel6RNY66/0JM2Zn9NBb
	WT78d4APgH07kZiNqznVCPKsb+hH4EodjbFqZ1o6309D1a5ysHJ0WD/zwsq1PloktBIxXhJeYh4
	w693crvPc0CKihQyvaxHgeBTeJYkVYjhAMei39r4N0cD7BYwsciNK8aAhpxPLIlPS36Tcx36077
	93CBLjcXp87kMFLRly2DcPjXeEiq4uAk/F4XDzwIELMIiHxoXLD/KNEU1V5eMxO07+48tKusDyk
	DLu6kWAJmdoOnL465NQpeW3IVxKAjPSrDl0VNWHuN4pdR4DEfd5zuEFbibmrtjszc2ZLcKdIgvR
	s0Vas+JZZWTmRxXknl8K30O5ylqkiZB5rQZRdMmpUSCwVYxIjIXpXIUkO+2uhEk9WwwZ3VCHFdt
	uLc+fgm4Zwk3+3HiPnl1OrkyhQhJS3HiHHV08ejyppaoZ51TPWm454Q7Jy8j08/aoF8kwPJa5hm
	ylZhQTY4qj78frQ35c5L6Va8PV6XqTliI1btJ+NyGYq4DwTQHxgNCCLN
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr132480835e9.9.1798132274832;
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm235276675e9.0.2026.12.24.09.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:11:14 -0800 (PST)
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
Subject: Re: [PATCH v6 1/2] i2c: imx: end a transfer under the lock of the interrupt handler
Date: Thu, 24 Dec 2026 18:11:12 +0100
Message-ID: <20261224171113.426680-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-287491@kernel.org>
References: <20261224153537.321345-1-mehmet.fide@gmail.com> <20261224153537.321345-2-mehmet.fide@gmail.com> <sashiko-outbox-287491@kernel.org>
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

> Can setting i2c_imx->state to IMX_I2C_STATE_DONE here poison i2c_imx->i2csr
> before the first message starts?

Yes. v7 leaves the state idle in i2c_imx_start() and clears I2SR_IIF
before it enables the interrupt.

> Does i2c_imx_end_xfer() actually prevent further interrupts from this
> transfer while I2CR_IIEN remains set?

Only the pending one. I2CR_IIEN has to stay set there: a registered slave
can be addressed as soon as the bus is free. v7 corrects the comment.

Mehmet
