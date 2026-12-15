Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359396;
	b=0atbO6M1a1LQsVMI1+TC5v4TdYj1JaHSYNqWvPMQRdFvKlQ1fmUDH8APNos+XMlwAw8H
	 qdWnbJ6gE/bWc3VORoz+KCeIQsy03Y3CXpIKQ13JSgfNthpZRn7VGSzA0riY7P5P7Hi2N
	 RlKZnxtqL40RQGNuhTqV8bVugg+J8PZX5U44XAtN70IQF9bUSa1+Hmxa1LsasQ7pdC+uR
	 KzQEK2kgpAbJI9vdO2XLBPZ1xbNI3lqpe/C1B24u/TSMA+EQGKx98OmxuG7m0kw9rJ6wl
	 NnUORGxeb0VVz7G0vEEB3lmW6NzAVIGArmqISkFMY53fvdXPwDqwajus5csWZgF3ElA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
	b=vpBNguQelIqyVVD3QCTLeyzrdAY0rJUUyOxHJROy5I58/TS39YGe4fT00ZK0fahtgusv
	 LngriFsifa110d3vEEtPZDuZiDv76fzxVeDIh1W2gwi9VE7jqasOA6JK/+JyZaCn1OGFQ
	 BV/4Rw912Hul6BvdrWgxrUCvelXQfXyYHDyzP7onpTHJT67AbpF3VSlqo1RbNBRcqRwTB
	 QX+hIYEwRqYnpzsaM8HOdAMGBlsHxdZ6lrUKxj8PO2HvE/WuU3zfh5xOYWbYAjmMrrMFP
	 L0w1pr8cMiIE5oXDavi74HyaoatzItMsWWWM3vFHp6koWuxvEixxohwbEhAzt8lzxHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaUmGMMF;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F910606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F910606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jaUmGMMF
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11365215e9.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 10:29:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359394; x=1797964194; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=jaUmGMMFXzNEXwoXgl4C952GRBW4N1tQVkW/roznigv7tbLsjJ2ghHR5GNUfj4Qh4e
         k5lxyo84FW8p9gOVKLnjxMefxjge+d5hT3A31tUKuhMBPYwkp2WjEp+53+TXbdAW8fwD
         u4zJ+JDREzQDM8vEVHW3e3O7MOG2cx4n6/WGHosGDejE/3zZDmohldDLqcbhgvYhjJyY
         8ZUY/Z79qXbnbY8u2dkvJRBb9Gr4KLtahhM9R4etxMNsFQ+SYeS639Q62RB1V8ZU+Kn1
         ulBERefWGQodZSk6B23EUNxxhrvZmw6dK559H/jbvWm13adTltzo0Qf2f4+95JyTiAY7
         xcBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359394; x=1797964194;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KW+SMFEJd4+19L3LPIuSmosGf9A6D0+F+0aoC2/oWPs=;
        b=IDcfKMA41jx3fdwaqz2PULYbqZndsahp/Usf3/RMtAkwN8+y4bZO8x6+q2TW60x7Dp
         XR8m4qiS/4LUR5y3YD5ONavIJSRlhsdPcawXoUrQ6w3OieihPe24j5pSSnyxgBcRn67D
         vfDy/gOu74E2+Kxof7FcL5tbsY+YVDaOeSdoKZnDiCwQHYbW4nqaOKSDAYyhRc2G46or
         qYDIBBLJm85ZX9ur7e+3yxctoXvEHwYlce930DAfHBcrSFKg8u/X/5BwyU7MQ/WPEg0n
         VJkSrMFMfMjVDYDdaDEdMSyXfbkliNfi86o5/u+B/qGppDB9pry03iUfeXhVeCHbukDZ
         kCOA==
X-Forwarded-Encrypted: i=1; AL+hErEQfZGPDSSNFT6l5LGJVXQ27sg5nkjzyzaLk4DwMO69rWGzDivN+I1/J9o+PyNH1dwMo/Y92IQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+HBJrfO51hMvf7LZSJu7e8NXTqCXXGuG8SBWqlWLZ3xx7GVwB
	UjrDXOCKvuabntev//IivgDlS/YT+9fnrGxHjsnYu47CRwsi/ImM7F7V
X-Gm-Gg: AZFdTZcebhNY0Ig2zhrvMBRZRypUv6z3a5jhyHY7NTFJvuk1L0tUSoLK3JR1i9ffrsh
	sRxfEAmgpgh2HBAbRoW/C7Dp37ErBmt2mtbYw+g2jvKVDRmfbyt90xuQxLjuY8HMW38hpzd70R5
	/zT3j7MmGFOokKvkFAyUhN69uCXPskKYiezXyImZ5q1KXM+L7ENs7KPfiaM16p0dlYWXhU3S72i
	TLeNURiTUSs0hJxamB8ZgrjJ91zHE/apqGvFhsCOOSuTRJIf+0lRWv98Q04+VFXxbEbxUpPr+76
	/teC3PsWS3M0daAhNTg8J+r7+xghsWvgLq5NGCbFb5Qhzp/+4xmdie86u+aadw3GVN58301vgci
	c72f7haUAlz8za1U/5KRtQZ0gOtHsXGKxVJAercFQUjxrs/Uag/a3BqTqk+OLnjhAUgXXqAp4Po
	NLKArbmUS1L94urWES2mruZGQtaAZfkLyHRaY5IZsX99VYbuwe66PZBCWJp7EkVSvMwzG5xR8j6
	3zR85ccN6v0TCWPribDWci8moz/VYT4pLvPsZBrrB8nfpLwvd5m6S7IBIetOlV2Z7YZSSQGJrbD
	0yV/FbcZ+cGSAKdxd4snSKbD+XPFu95WX1Q=
X-Received: by 2002:a05:600c:8b28:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bd92d0b145mr1878135e9.18.1797359394500;
        Tue, 15 Dec 2026 10:29:54 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:53 -0800 (PST)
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
Subject: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue, 15 Dec 2026 19:29:50 +0100
Message-ID: <20261215182952.2883404-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

Patch 2 makes a NACKed DMA write fail with -ENXIO at once instead of
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 makes i2c_imx_stop() wait for a
late interrupt handler, which could otherwise end the DMA wait of the
next transfer.

Tested on a Colibri VF50 with PREEMPT_RT: 500 NACKed DMA writes failed
with -ENXIO within 31 ms. A handler delayed by fault injection after a
NACK failed the next write 300 of 300 times with v4 and never with v5.

Changes in v5:
- 1/2: new, synchronize_irq() in i2c_imx_stop() (Sashiko)
- 2/2: was 4/4; 1/4 to 3/4 are in i2c/i2c-fixes

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: wait for the interrupt handler when a transfer stops
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)


base-commit: b707db9a2cb2c808f7012ad068941184eb4383e0
-- 
2.56.0

