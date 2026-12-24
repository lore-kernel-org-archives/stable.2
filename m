Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798126540;
	b=uVkPPDI06uXdVJnZpLSu83gUFqB9DDG1Tka5YGdtAW+54FksHtEbWWOCC8/2333/fWf2
	 EYGzMychmHvLKIzh8Anw5z+1eR7Y9GAyIQRP8DQ11oQrNb3WyEYs7+M1wlUBkoyuC/HBD
	 JFYkCnlsOP/NtVJr2gH33jNfmD3UZ3/TfOCQy4ev6pu7Qu4lQFJyBB66Bxs5ENrmEwG1+
	 13bhHZwzx1AuFqx4+t1GpMdbrjAiOt8AEzM2GI4BO9NNJ8RsfpDVVmbyMqvFA34Vj8CUe
	 Zo3xVgQmhA07nFueEMvAqvCk1VSKw++W0cOWS1OU2TR4coD+i4a7TEkam5n0m5E8atA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798126540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
	b=SRUbxcvpRm4HpK0sDt1r5HihU/Tyd8lkekAcFrwTpzhpOUeyM9g1ftqrtqOoJaXwhphl
	 sK4lerzigOp/s5JBx5IYjHo3HmVhINy5A8Mq3c4awg4zfTEul/1pSkOCuYDQ5zMetb4ej
	 d8drpiRddZb1VveSvIp6Gfg6Jhn+g2VPvIC9sgu9aV8AiuQb4DCrnSvepxUnDzjESrh8T
	 jt7rekaBNPnNyOse5Bj2g05PuxFb0vND3ucnEgk29UWL2gUfHWEx2o1wB+UEammEfUPbb
	 +S5rx39Xis5+2rb4nQA1+ybLA0TBXwdS2dV1vJ6AGCSR25fnww29inz3qc5ta5kEgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZNPTq9S/";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F2D606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:35:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F2D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZNPTq9S/
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so2298286f8f.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 07:35:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126539; x=1798731339; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=ZNPTq9S/iieyTKVJMwWtDHQ8c8/SuV2t2wQXRwWw7SXpXCSnwN4d6gDCXtbSZHxxEy
         PBQ5Xk91tCe7F//v3+NMcbXXLnCgvBtgNQtnTX1i+x43VSdWWXXOny5C6Iv6OlS45iCG
         SyCVGQT08wJ4eDCAfKeB9qdHD9gzi71QWFEaHG1v/p8msaLRd57zsMG0WmEA5tTbjrBd
         hnNYCe7Nl8mlN86Lbrk+J0XcZe8V3qKbspa4AZQayqQGyt4uMuANsC+WV4oP5FuUi1xI
         /eg3XyhcCOJ6nlytsjReHBvvq1vgOA3WAENpkGdA9CM9dAWLU+SZktbCdKc2Lbg8mrOt
         QaUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126539; x=1798731339;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vg8GdqthJhN3BC1A3gtpH7UnNiDy3OO3QzX1s4AUUYo=;
        b=MfKHRZAeLwSdUwTelgnNuE6Uf21UbSNl5yWjQopsrXQ/X8JkaNNbblBMOGw92QexK3
         tTgo+ju6XMitWhkgOCXnPp2FanF8FWGrBNUJW/CW3B8rkXvKEQc52hCtPGD/yKthXTEh
         OL8TnixZHs4GCSsgftgvqQjoxNKIhjOeibkBG/Wq09PyoqbXF2x/Js3t5OfPOQA2BQ4z
         GtymdcffmvH7zqiF1rGu3QKVMzS1fMP23Yy+8j2MgnB69UOITMzlJde9a2J8OvPpTfaS
         5x/Mm37wTo01So4TybpEh1qnNNxMOl3CiXbsx3lXVoD4j49FpC/ZM6lECL4wthU7Kf4a
         Yg/A==
X-Forwarded-Encrypted: i=1; AL+hErGIfsSGCIO9FkFRnJWOQX5KuGfx1VVpjxmDiZSER1cdjZw3LPWgRuvafFZurdjHfOeU6g+969k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGflb25u6QSoF2zONxBk7bsJLVk5j9am1VXD8+XHnkbvRI+V7u7
	HSFSZbRvF1FG0gwEaX1pGcYOn6KTtUZnQ93k0DTUsFZGSyByQ+qlg9cF
X-Gm-Gg: AZFdTZcJ5rmOtXegbKnEMdkinM7+UwdLW74ghtKCNLb3O7GNy4b6C6xWn6IMmDxb0YL
	gtUxGQ68nLJFkI5NKWBJrumH/omKYfdP8MI84lvj2O9J6yS48zxWTQckOoA37dCCuXr3PRff/wC
	WAtzQz0Ty34TFYZELsQmHIY5gbUUbbduNHVfefQerkyCb5KoCnhWoSMRBrTsaHex6Exbrek6XdU
	C+8IrWNpuiPkBXrv3TaN7tx6QuMmqTHnD0vZm/feKx/X/eepVIYZiB6tPc0KhvvlBfJ5tXEFxtN
	4LLRurPU2pCVbbX1vuLXtT5N1G5MAA5QWNPleFMwc0tCGk9Fixjjc22pA+OhI9maavtYqyGWgBT
	xTY9pEzbgGA6ucDtHmOVZf63UKzG1qIrkQmKPiQ+Gl6pDlG426rIXHqiql40C/+dOt8Ud7Zsal3
	nw3UCbi/5nwQQis7sONAbSRejfUf5V9oA6UVLBMT5R6QRr3RqpO+GDQRiawrB2uUJD2tltbZzk0
	6QRal6FY4eFZaz/Zi9eZMaVvkI42Znfq/PV52BlFuFvZu2NlbVlNL968HG/rMjmSZ9gr03L5MdZ
	VSAREZckBtEOouKxhc2f7ePGG/LrE2EzR9HGrEHzbTxpu6LE/JaITW6PuZlrNFvdt6qA+LXWPM9
	LMA==
X-Received: by 2002:a05:6000:40e0:b0:4ef:f30f:28dc with SMTP id ffacd0b85a97d-4f005ffb7c2mr16111342f8f.26.1798126538821;
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm17846705f8f.41.2026.12.24.07.35.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:35:38 -0800 (PST)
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
Subject: [PATCH v6 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:35:35 +0100
Message-ID: <20261224153537.321345-1-mehmet.fide@gmail.com>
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
-ETIMEDOUT after DMA_TIMEOUT. Patch 1 ends a transfer under the lock of
the interrupt handler, so that a late handler cannot end the DMA wait of
the next transfer.

Tested on a Colibri VF50 with PREEMPT_RT and with lockdep.

Changes in v6:
- 1/2: handler lock instead of synchronize_irq() (Sashiko)
- 2/2: read i2csr under that lock (Sashiko), Reviewed-by dropped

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

v5: https://lore.kernel.org/linux-i2c/20261215182952.2883404-1-mehmet.fide@gmail.com/
v4: https://lore.kernel.org/linux-i2c/20261208181036.1795541-1-mehmet.fide@gmail.com/
v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (2):
  i2c: imx: end a transfer under the lock of the interrupt handler
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 77 +++++++++++++++++++++++++++---------
 1 file changed, 58 insertions(+), 19 deletions(-)


base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.56.0

