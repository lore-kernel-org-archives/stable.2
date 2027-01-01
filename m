Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762574;
	b=vKcPIA0ER99dtcQ1BO44+OXa+B35vqcfkuRcJqTjUM+U5/QvcOew62JkilmyxGNhaZRO
	 T2W+4iwgXVBWrlqYxJ2ju/Nzkz8Y+aWlW8lX3jgjHaypePnZ0uQxx/Zksk2i0u+fPFmfv
	 2EFcJ1Ruk9W+T0DhQWjrN8VtEofyQV6sBNyqDolo2oU9KN+5zmaYAQ7ZOiEFYZEuSoNSZ
	 PUtW3gEzbmb1xNLbt2nlGsch8N4WvZJdYQEDPVuPCb8LaoNSo9ErY3TX+KyiERS3g1alq
	 bbamNRBhrIQZ/TeMSe8MMw3+oSy2bhY9neeDnWVz66Wed1UJCa4TLyMhG8ttIWpFMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762574;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
	b=g6jO8VqxspxL01O6vVZYJZz64IG8QJQuNI2s66XGUjZTqnJbeW9irlZVVckEmJhcJGyw
	 /zIHqGIiqtfmdkg4mTGrydy+nK2AChKGHx3MtWmUUXIMhCdsCDf51XJ+axsa4MAuilwt/
	 Z2NbcmiusCG67QxTiGR4R3DvrLmi71P5AhG+zVMjezQtBQL8jqTrKfkKiqg/EdJ0rf+DD
	 IP/7z12rxBG5YRibAZvNuaO4K++O1FH3+d58Bjwy4L2Au4bscfQC4MZbcX3LMHiC/Tgvi
	 SKNRFnaY86sI4tNu7G/UjiF4DT8l9CInOiitQBibtOXnth8gCRqyarh32FlzXzee3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRHwQ78x;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1288606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1288606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PRHwQ78x
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efce28383aso5190684f8f.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762572; x=1799367372; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
        b=PRHwQ78xH568BxgAsapc+bI2KSczjesT9o78M4ok2edEx7S6pueq3naCtcdNIwyJx+
         G/pX908Y/mM7HiWSjYMunU05iOseO8YmKkdDe2KNUc0r9d5pH0JI+e2BCUXbE4PEM1Tf
         8LpbKJ7FneG9dKlQecNLXr1UmRP6wIskoAscu676E2+dZfUp/2DF3wnIMCpQcSljhwqh
         oreGFb0KSx7YZWJ84LPPyCi2KBxZN89ROzpRpkO4nyDmp2wscQALEX/MKYBEoXgm/V7u
         MJClr4e7y5KVYgX54jIO4RzEkqJdRst1lCCVgVpFlwpGtU0EuzUP3R/dOiBXMKp/cBNk
         nSNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762572; x=1799367372;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=EyDyb0Fae9NUDpDn6Zt7uhkU3xM3eIhUNZ2OQz0KohM=;
        b=mEN8ky9lTSfoLjBxt93HxOPKSs3ZDaMg1I4TsFrGOQOnn5DHhkDkRdIdNrmshnvL64
         deX2/H286DxO8AL30hsyZMOs6RH/Hyndph5a2DN6+RtnQNVUkTxhXK7HE8A05ubzhans
         Nh0WXBfRqo9NvjuOiZwNvM9l9YLwrDejmMQ8olCUUiaKzFauwORUAu39HDaK5ttmeKYF
         G/xOc9BEm0V2rws0zBi67eigumrQIfwongxjH/jH+m0diGLKBwf+WneJbhKI0PAnUfQj
         YFBzD23NNK2+sA8UVVnp+szDMEMN7KJH2OcaCcouZ9ep7pgaYVPBnI4YicOaEb+qRyip
         q9nQ==
X-Forwarded-Encrypted: i=1; AL+hErETaInGG0GP5SyTR11tf/buPU1xl8GvCuFn/OsFPXUkR9ufNdEhpG684g4koIOcGmBHGa3yUcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH912jkQDXmgLCIe0PB90Zy17BtqhgH4smHgYKZpXQqLSY3BYtm
	dxQ0ys6BLl9peZNHg1O7D49Vz6Nmos0dFtx803cam/73OR+LZx0tMigN
X-Gm-Gg: AZFdTZegvc31DM3Dt/D2XSjjIe75lSglp3Nad2sUAphtHQKlt9kteyC6wpEGIhCOJlq
	gFvWyT+3CN5vQ7z/1s85TrWD67fOlBwSd3l3qbghBE791Pt6FURU5u05n/hPYTpe1NWBlknMSI4
	BP3DjiiLzwV+si7xrp9FVNUGv4e++579BdosCCFBb0n/WC0kdolLHBWQ71MRDB5eFxZQ18AFCXF
	lhK8uOxAt0GjpoR5W5FCKDk9FjKKrO3cRixPAOOgdhk4E7UY+6BeLPH3Ws8p2ZioAfB9VYRsG+S
	yOysz/AYkLBF7y+MptzwZLhKrL1F+S9GAomzJrSb2seMS21C4zBzvzbDwmXorweoLDpR2qJ11Ht
	hvRjQCaxyxIsvMRmzglBRqQJ+Z68hlsTsq9HllFy3wR9+cUOEixAZ+u30R6X7k5V8MGPjbnWKE2
	AFdk7WKJYbzLK1pM7cM41T5ywhj1TbUKq7MlS2KB/rDxnC8Jbmv1lQWNOZ4OlNyM1QLvOdu34/y
	GpNIwcChR4shKPJc8znNqeFxT5f7F+iH6LRQmfkThb+f219KDZ9qVzQ6IYCJ+5LeJ13Bd3V/DWC
	r46lLqrwfsnHFyXqYmY6Y6YzL0itrNrK4zJoe3ktYI5TZA001Z9L3xkBZA==
X-Received: by 2002:a5d:5d03:0:b0:4f1:5e4f:8af9 with SMTP id ffacd0b85a97d-4f15e4f8f5bmr29855934f8f.29.1798762572346;
        Thu, 31 Dec 2026 16:16:12 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a620sm50837063f8f.2.2026.12.31.16.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:16:12 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:16:05 +0300
Subject: [PATCH] media: em28xx: don't release a vb2 queue on the radio node
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-em28xx-radio-close-ml-v1-1-3e52388682d1@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDtgEoilVyldxMmoU9SUjJaAe
 Pem7fIt/j9AOQsr3JoDMr9FJa0V5tIATWEdGSVWg22tN9a1yIu9loI5RElIc1LGZUZniFz07Kk
 LUNtX5kHK73t//K17/2TavjM4zw8Iwze6eQAAAA==
X-Change-ID: 20261230-em28xx-radio-close-ml-31cc3d6e6c7a
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762571; l=1766;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=3ffbxwvVQ7xhY2xaAMGvHW33JCKzCfBsBuhmbF02ScI=;
 b=P23XB1Y+yoc2d1MtZZOCQRrfYBbmf6SL4D+UO6erKT9PjVloHWHlc6px87iyZTKjJsm4ldEcB
 z0rVkeq6YgACPMADyohJQ62l1DV9iUPQB/yLE2/wDmmS2e12UQsCN9s
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

em28xx_v4l2_close() is also the release handler of the radio device,
which has no vb2 queue. It calls _vb2_fop_release() with
vdev->queue->lock, so closing /dev/radioN on a board with an em28xx
radio dereferences a NULL queue while holding dev->lock. Older versions
crashed in the same way inside vb2_fop_release().

Only release the vb2 queue when the node has one.

Fixes: d3829fadc461 ("[media] em28xx: convert to videobuf2")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Affects the two boards with an em28xx radio (Leadtek Winfast USB II
Deluxe, Kaiomy TVnPC U2). No reproducer was run and I have no such
hardware. Based on current mainline, since commit 4329ab4c2f30 changed
the surrounding lines. Build-tested with LLVM=1 W=1 and
VIDEO_EM28XX_V4L2=m.
---
 drivers/media/usb/em28xx/em28xx-video.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/usb/em28xx/em28xx-video.c b/drivers/media/usb/em28xx/em28xx-video.c
index 4537e42b30..6298cc210a 100644
--- a/drivers/media/usb/em28xx/em28xx-video.c
+++ b/drivers/media/usb/em28xx/em28xx-video.c
@@ -2515,7 +2515,11 @@ static int em28xx_v4l2_close(struct file *filp)
 
 	mutex_lock(&dev->lock);
 	last_user = v4l2_fh_is_singular_file(filp);
-	_vb2_fop_release(filp, vdev->queue->lock);
+	/* The radio node has no vb2 queue */
+	if (vdev->queue)
+		_vb2_fop_release(filp, vdev->queue->lock);
+	else
+		v4l2_fh_release(filp);
 
 	if (last_user) {
 		struct usb_device *udev;

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261230-em28xx-radio-close-ml-31cc3d6e6c7a

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

