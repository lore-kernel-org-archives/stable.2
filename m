Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268739;
	b=HMoCZc+CKQI704y5dtLxpbuWwkMo+Su16DC1Od5zyd9YWuaVk6qnIhrfXRdAmkJnK4Pi
	 1A8G+fVjB+Cz1VCaiLFX65OmzunX3dUfZVlPxXA7P7QkZssLEK4y47YfIXEr/L20/RiPp
	 totiwcj0SXpi2PfXkNdiTmmnZh3NKN3+a6tPqrxHEG8so9RSuwZRYEyf/XfuzqbYzbjxR
	 YoC/Tih3ODiHOvvx8KmWDiabh3L8VJFOHWSQB6wxPAHYkPpEZlTtF7P7yrIT++hO1JRXv
	 ujvGcWysD2WVHUf1qgmsiHoMtmHDrQa2RsSqi+3eUgVg6g91nEwrhSjeEFCvzHsFl+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268739;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
	b=dBUqu9WRlEIuxziD/0KByjgSmECCGReNDKbqP/IQ+frhy8kjCTlZLGtS1EUxLQli86J4
	 HRX/ERuVaoddcZY9E5re55Y6PZQC9b7StZjDvunTHkkGKBY2s4hSC/GTrQ9jgoNU3ur08
	 gcPvz1WDj7sA2XTOn2hRjOvkYyIme6Oe/Dlzu9u7oXiCtoEBEoASBGDn+fb6M1zNIfDum
	 cz0XBDUXYNqZoeqsg4j2eI24+mFsJYhjdj2z1oKQk2V2Uf39f8M34yWc6idVbB3//SsfK
	 oK1iYWnwwnLgsG04HxF7Fo1AY/6y9sKoE2dDCWEesjtoB4dtjTxxkrtHcNSbf6sy0Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr691y8O;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5DC606A33E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5DC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nr691y8O
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso2408515b3a.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268738; x=1797873538; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=nr691y8O+FmqNCLFnMUDzIftR7j5CfeAtFa5xLpdOHHTZUgyTNd4sbwIU+YLPBFvm4
         +zt7WGChpSA5Ti7gvVmG2RYsHKF9V2iC3qwQkUB4MKJY8VOD0QgQViNFojOhCugO9gBR
         RR+g35PBjoW5qu7kAD0AoiS+PiisL6GteCwP7dRMa2LWj1evqlvkade4DOZqR/8Nve5w
         jYR81xX68f89YkJAVvpTwE4JkraESmMBAvcwFUb4HsDD8ge+ykkr/pUa0fjaUhuFkWQL
         Yi9jNMXAzZ6+/P5S1ZY3F07yCNBAyxfiif0/keW4X5gBKWnNGhH3LddTFjBY4Btx9kLc
         ugBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268738; x=1797873538;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q7VejzluahB413sTrWWLnYe2BsaXRdEWSjCUH8Ei98M=;
        b=gTiGlWfGfgZg9cHA4gNCxjb/PZZXoYOeYhXmjYv79qQG3ku7f36Xnrg36+ASk2QEBj
         GbLPXk3LwA0z0T70cms+4L3A7EQcyYXFH1b76PMhDxha1HOt6zu9EKBtxDjaSFb+clKI
         akvcEFvciwxT4NQba2u5wAhgGfQ6MHxigNQXSDSmXyt7soWkOVUoJrr2A4miPnkNoEk8
         ELhGLd0r7VQDEcC91hHV3ITa0sfv0M7DY/B27jEqvbYO/Ca8b1u7gXpntGXJjzBJICSd
         pudu44pxga8cwgwDHTbkfmsx3tFY+639gEGfcAKSWc1FZGAyuEr13IkkSXfCWxUh9ZYh
         p/mg==
X-Forwarded-Encrypted: i=1; AL+hErGd6JuHWwcDWXOKNysUJzugZwS/32hE1K/XYbRnjXFhvOLCYiYLYEy9A5ezMICzdNET3OkvZw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJ3VT6aDuA+jGdXZ46DuGdWP8ClCDZDgtnh5n9zl3CwnQzXyb
	QM/2Jn+KoZ/f3U2ZSIaw4dAV1vwN+c7rgUCop32lIyzTNd/eYXudMkPi
X-Gm-Gg: AZFdTZcBp/LvhT1K9Xl/WgJCbvNNjGYIFN2JP1YY8cmGfnFCuv0jX05l/UOEGdAsoud
	LffIjUBPRM9cW1hTbDsWlup/h0fuDkAXZve5F8BM4kTomvRhbWSX2HXxIl0fvFLjrles6OqIg1f
	X4E3hsE/3M21eUhAk4uk/DbHAUakcpiElVBWOVK+BcCChS6BP+gou1IJLTk5Vm+N7dpeBNfKMYl
	P6SRS/IhizH3tePWkfCAymrdaapUdWVu500tgwc5euoDseqOfSzJhmv+C9+Yxia1fqx+qPzt/EH
	cKfEw2iDRKZN5/uXnviKuExuBCvtbKTjMGhPEU/6dpJaEaeW3PpdDzAdgoLa8IIXI8Y66hRhBg7
	j7fxO/Rw1f8zN+aAKD9t0jWypFSX6hfiZlQW7JstJI6xUXkenwy+S0AV7UuPTGh4NLCmTWLB/9J
	MsJTsWptBqP1ECusszlylbKjEkGmKAt991Ji+Us/sfGwHZ6IL0Ep1ciUMznhaDXNGhY5NJEGxK/
	WHAz2Dxz5tRhG61Un6IJYJpw63nyN4Q9XV3kku9Uq2WbmRFZ/1k/nBqR6JqNSKTlbO0WgWPHU6h
	WTiNJgsIvu8qTEc6
X-Received: by 2002:a05:6a00:8c05:b0:887:1bcc:3c25 with SMTP id d2e1a72fcca58-8e984bdc80bmr6566186b3a.51.1797268738388;
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff157sm4155584b3a.1.2026.12.14.09.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:58 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: kernel-list@raspberrypi.com,
	bcm-kernel-feedback-list@broadcom.com,
	linux-media@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: raspberrypi: pisp_be: Avoid double teardown on probe failure
Date: Tue, 15 Dec 2026 01:18:54 +0800
Message-ID: <20261214171854.68608-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

When pispbe_init_devices() fails, it already unregisters any created
nodes and subdev, unregisters the V4L2 device, and calls
media_device_cleanup() before returning an error.

Jumping to disable_devs_err in pispbe_probe() then calls
pispbe_destroy_devices() on the partially initialized and already cleaned
up device, locking a destroyed mdev->graph_mutex and calling
vb2_queue_release() on uninitialized queues:

  DEBUG_LOCKS_WARN_ON(lock->magic != lock)
  Call Trace:
   mutex_lock
   media_device_unregister
   pispbe_destroy_devices
   pispbe_probe

  KASAN: null-ptr-deref
  Call Trace:
   __wake_up_common
   __vb2_queue_cancel
   vb2_core_queue_release
   pispbe_destroy_devices
   pispbe_probe

Skip pispbe_destroy_devices() on pispbe_init_devices() failure and jump
directly to pm_runtime_suspend_err. Also destroy node_lock and
queue_lock in pispbe_init_devices()'s err_unregister_nodes rollback loop to
match pispbe_destroy_devices().

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/media/platform/raspberrypi/pisp_be/pisp_be.o`
  (0 warnings). Reproduced the DEBUG_LOCKS_WARN_ON and null-ptr-deref
  crash in QEMU/KASAN on pispbe-tdn_input registration failure, and
  verified 10/10 iterations return -EINVAL cleanly with this fix.
 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb72302997..e87d55554ee 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1578,6 +1578,8 @@ static int pispbe_init_devices(struct pispbe_dev *pispbe)
 	while (num_regist-- > 0) {
 		video_unregister_device(&pispbe->node[num_regist].vfd);
 		vb2_queue_release(&pispbe->node[num_regist].queue);
+		mutex_destroy(&pispbe->node[num_regist].node_lock);
+		mutex_destroy(&pispbe->node[num_regist].queue_lock);
 	}
 	v4l2_device_unregister_subdev(&pispbe->sd);
 	media_entity_cleanup(&pispbe->sd.entity);
@@ -1739,14 +1741,12 @@ static int pispbe_probe(struct platform_device *pdev)
 
 	ret = pispbe_init_devices(pispbe);
 	if (ret)
-		goto disable_devs_err;
+		goto pm_runtime_suspend_err;
 
 	pm_runtime_put_autosuspend(pispbe->dev);
 
 	return 0;
 
-disable_devs_err:
-	pispbe_destroy_devices(pispbe);
 pm_runtime_suspend_err:
 	pm_runtime_put(pispbe->dev);
 pm_runtime_disable_err:
-- 
2.53.0

