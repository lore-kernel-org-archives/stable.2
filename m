Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148187;
	b=3UP48+IF+v8Io3J3vJk69Xk5bH+XKiCPRU+nAaBmOkyVfWI5MIVexLo4oqvPCaIzSTTr
	 0Kwc0cFGDRvWZrzS4KUyIV3p3REMwsbRWInkbpi+nOoa7FFK2aBfI7T7sFjM+7UXHSZ8A
	 wxB2OGWmgSY/6hKypQiSlGdJUDXuPVrehln1AaFcUrTcpxdccmN2ml5ThRHLZ/Ae+QVh4
	 fG4ZqwaNSGbkInbOjD1DPR8z+QvPVAKE1PslMhayuWY+b4BQyoegKNjyBLX61yQWLeWfp
	 uAvAJUOx2AfGg7++U1PrabOEjDlLvVFBvhQeYk5k+rDp1bHK/EBRqZM4StkIYEx57MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148187;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h1p3ml9tDhiFuFO1hS+pesDTnYSpGpLTVGCroVZGgKk=;
	b=nlr1EGZwUC9oo2Yan0ZMMBpRZQHn0JgPMMvwbRzOaKzxsphc0unQVv720jh9hs8gv1YB
	 pdq9B1vw8tBoEjcLkxGnxp55Qa/iTkMuM0QEE2jeZcQJbSMkJGLIIVsTtxg2Z1dvMN7o6
	 K8q2MRTpFZjiqCuAiZdeAmVm2YDyPb1wDDb8Nzd847Nes/PlBTKB5+qy3lzMjhJqyA6jG
	 j59rxSB0Q4qhfhsKE0rWMvwCVb96EtqRn8TtTWiq4nWYDl3jsEEUDMharqU6msi5BreYG
	 NTyFabRJbDRRIEBrRV59nMQeeIjBrm13eV8nNOjc4EMhxn6TGFzDRNuWpIBKtfu29Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAPLUj1G;
	arc=none smtp.remote-ip=209.85.167.49
Received: from mail-lf1-f49.google.com (mail-lf1-f49.google.com [209.85.167.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5E7606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:36:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F5E7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kAPLUj1G
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c5c1897e69so1603993e87.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:36:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798148185; x=1798752985; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1p3ml9tDhiFuFO1hS+pesDTnYSpGpLTVGCroVZGgKk=;
        b=kAPLUj1G8NhvfuQ2RTMjPZV1p4X/OD/Ey9WS3K7H2mPMrrbKhpcVqjpP0MwQaC+WUo
         b1D5YGc8TFiq7tOdZFa4JMBYUCSuKcCQoKITF3HIeb67qjXfKaM+jGn043MOhz+CT7ZR
         IutBsfVKZi7tMX8C8v2Rg9u8uWYJFYHe+pW2uW/fBJAzATmSX6zOQWGN2sqe0/RfkEye
         K+cRuUMU29GWWhCqT0JHgXFXnpmPeClU3nhToK4d1TNe+KjTt5jYHv0PsDQlM74lyXCC
         ucvVc6/UlblwQESiDaK7SkSNByiJozohMSoDEsrh4ZYUyZCiUhR4VZ/3+Q4evyd/7fGm
         9Jjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798148185; x=1798752985;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1p3ml9tDhiFuFO1hS+pesDTnYSpGpLTVGCroVZGgKk=;
        b=dkLSQk+b3YZoyUc5KLk9N8oemuOv6ZVke585dpKCeGecbZ2+7NUAEKVeKJfQC27PuU
         YJLuePaNWnClZb4ZB0SKDb2207rwN33IvENFa8HjQ36Z/w6Bx6JsSq0WT8ajS0c9+R/I
         5rdyuAxjRLpPQON8oAm+9zqzqUju1mB1hTeg8pAovMiMpCxO3VBjtG+yV3pWqlboOv1d
         R489w+6GpafmMc+B18FhspJ+lb7rwg2Hhi0+5x56Wmg9jF9R4i35hmwRyNYHhJIIpsfr
         dTx50gh+/ifNntPx1bQwsGxwj/k+NRb+EDxbqWqxE03K+u40CPe3GVw0zOLoBBI7nz8B
         wMCg==
X-Gm-Message-State: AB4q+uHhxQFCtFGhb+D5pL9ygoVeFR3XvRWiUlZr1CS+boB25fXIoX4A
	fTtXk+sETV166MJSYJbkGlkan9XzzJDEI3QWH0XagDgD5dM0QDbzBLckLscj6fLb
X-Gm-Gg: AZFdTZe4OExPs7ZvXzeY6yeqkd6mSQT4/GzrBMRq8/d91siDixBuCfSHPwSHESlkKsg
	dK7XjLOXM6jFLbZeFqsUCx3fQl5IA56zPbGKcN1q+95jceNq2mKnDToDZDGUjRlMkAX1lCig4XD
	FIXu+xA13I6Sm+Do06sGHz5nN/lVejSFZRSIXeeM9hHK7oLUZw+0f4vUC5EVYKyl4BxmFxcCrOK
	TqHtsEQ+miy/U05EzrIxEr0DGCtnKf17uFZ+SSsj7lKG40M4crjxKil7T7ilTUHpyyElWKQAwCE
	68X7wcPwFxN0kiuqSj9rvFD95j1KbxOE9+Sa/OvLSiLVi+Dc9Nbikrtc/VGMIFxMwb2mqVgY6wM
	AyW+4858mK6vBPkW6tA4KpC9yMlLgILUXrDieBWC8wPfiltwuQhbSxmD58x6uIJok36xpe/UR2S
	I52yWNUN6cslTZHq3DFP0Cvf/QjIDxd2bLSPWN7Ti+eXRKuqwd/1bXvj8NfhmiWqMpvwPICzieD
	8oxOPlgShkZw3R3kLlvyDk2RoWMRQ99N4J0KOKwV9Jcxq/dSfM9m9C+9A/JbxAsO5bhViRX+g1e
	RcNcv6jwm9D5asltoTJK8Miz3TcQ/rEfmFZeZTr4675J58P9xNH9Y4OH+zlsSZxEOoSFSIOHu8o
	ZaGoLN+CFa8QNQQ==
X-Received: by 2002:ac2:4c51:0:b0:5c5:4ed4:20c4 with SMTP id 2adb3069b0e04-5c5a3ae5c35mr2294346e87.8.1798148185192;
        Thu, 24 Dec 2026 13:36:25 -0800 (PST)
Received: from sc-mac-012.corp.sbercloud.ru ([188.191.29.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5a8ac11f8sm1552277e87.47.2026.12.24.13.36.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:36:24 -0800 (PST)
From: Dmitry Kandybka <d.kandybka@gmail.com>
To: stable@vger.kernel.org
Cc: lvc-patches@linuxtesting.org,
	linux-media@vger.kernel.org,
	Dmitry Kandybka <d.kandybka@gmail.com>
Subject: [PATCH 6.12] media: saa7134: Specify rc type at rc_allocate_type()
Date: Fri, 25 Dec 2026 00:36:20 +0300
Message-ID: <20261224213622.12310-1-d.kandybka@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Sean Young <sean@mess.org>

Changing the type of the rc device after allocation is ugly and
this will also break in a future commit. Ensure that the allocation
happens with the correct type in the first place.

Signed-off-by: Sean Young <sean@mess.org>
Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Dmitry Kandybka <d.kandybka@gmail.com>
---
 drivers/media/pci/saa7134/saa7134-input.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/media/pci/saa7134/saa7134-input.c b/drivers/media/pci/saa7134/saa7134-input.c
index 8a0f26d94d1d..037c8e274180 100644
--- a/drivers/media/pci/saa7134/saa7134-input.c
+++ b/drivers/media/pci/saa7134/saa7134-input.c
@@ -768,8 +768,9 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 		return -ENODEV;
 	}
 
-	ir = kzalloc(sizeof(*ir), GFP_KERNEL);
-	rc = rc_allocate_device(RC_DRIVER_SCANCODE);
+	ir = kzalloc_obj(*ir);
+	rc = rc_allocate_device(raw_decode ?
+				RC_DRIVER_IR_RAW : RC_DRIVER_SCANCODE);
 	if (!ir || !rc) {
 		err = -ENOMEM;
 		goto err_out_free;
@@ -792,10 +793,8 @@ int saa7134_input_init1(struct saa7134_dev *dev)
 	rc->priv = dev;
 	rc->open = saa7134_ir_open;
 	rc->close = saa7134_ir_close;
-	if (raw_decode) {
-		rc->driver_type = RC_DRIVER_IR_RAW;
+	if (raw_decode)
 		rc->allowed_protocols = RC_PROTO_BIT_ALL_IR_DECODER;
-	}
 
 	rc->device_name = saa7134_boards[dev->board].name;
 	rc->input_phys = ir->phys;
-- 
2.54.0

