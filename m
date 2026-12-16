Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448819;
	b=27DU+ys9t2Yb9Rqx3IF+SAV7zEs/zcbilCSp78ykAkRUmxTcXiKawNqGKYMx4Ju0LBOP
	 tiXzfPpPTAbxWgfYQHNeXaw2Wf0nM131FFGd+S7iQ1oZLdncUDnZyBflgazTNd0Koeq++
	 Uw79jiZ3X24WBHP4DDGAQEhaasph+oRPImYH219Zf5101KQn4Sen9R/LPzsJc1YRP2RBS
	 HSuMf0b0PWnB5k28gBxD5TnWX8rnVNoL2lV30SlWf42MwfDvFGXjbi2YzMrzhkkJfQtpz
	 r9B45UV7lZ6ZqjSJkQzr8mcS9Ib313o6DfX8uz1Ou3ECzFtujF8w17UD++vJempBaXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
	b=SXw82gtShUklUNWHuKEEdLLdpx0yt6arE4bddDC7lv2PDhhvWarYKTIlyK3crNPWmS7y
	 BXeBZDbIO7TOGGDlJJMTAWPh094IJa1DJ+n+pVa49dZ8hIiuPrA4Wsqb8X1jhzIP97/4d
	 zli086+oxSTLQ38yuMkGE1mnNEXKipeYbFw8QQvfOubiL7L4TgDvZirffCBPQ99rbw1Dw
	 KYxQ+T79OSv9IaZh7g8nsydJtDyCnJAYZ5647bm7vd9aS8fjI+GPqD9qEF4VPf7hEmWdm
	 vIEs11Us2au2FKXQFszSJ2MplizOJW06VQu2k3097zabOfRonP03qI8drKwZVJ/aV+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGMaA8xh;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BB4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 19:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27BB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JGMaA8xh
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc28257948so22982755e9.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:20:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448817; x=1798053617; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
        b=JGMaA8xh84GftluSe8vI0W6GwLp7AOiUbmTJtSrwCAnTi/0JOIGiYrGOSaAqHUrxPG
         y41vhyx1WEbOEV9i3s3W5HuX/SO1okABerbXfPYXsYpuAqgVnqrTE4EuMKlkOXcXgNe3
         1YPaVkXmff98UbY+59VrS/zl+QHBDKuXI5ssTZ9cwKKbYEED5IXNMoo/E3sI3C3XKP/f
         D1Rs7jFMK+5sG1zagpfIJMaaIpnlkwu8MGTiexJf9mkcPMo6RToDraCUC4MhdA1GcDNv
         7eVDDkQUq37phYUsqPIJCmbucwTVyuWQ5hv2sFi2L70t9ppisJb2FEWrUNXYhqpf15im
         Gzww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448817; x=1798053617;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5nwFnqvbzlzuT3oCgjovj41sZwSK5r9ESbxLq88RYJE=;
        b=rodZApn3AXW+IhbhtFnCTfr+OnBkDZ4YV5Or0DlPTXmh1f8UJ8bcvgRmhEMTLtOW49
         mL6YiyFniF08ZAVMXIutgQZvLPiPzqnNeTpUGXrrLwzA68QCT27sJNi6Ymn0dVWaId7/
         uyLZgMkBLidokNSKStB4snb6eS2GzGtz2JVLyp1n4ZmzIEy5HSXlFZOcFs8R4M9P51Ka
         uHW0ISQ19gKdkugku8dSY8p0xeU9JHJQzVoTp20tFrNG7jVWRD7xunTZfTq90/ZZgaA+
         2hcEQb2QvZiVCKjSBzrN1Ae2pWFE7cjgy3vSBfGiFQTlvpjR9gtrmiH9uVeY7LTxM8IB
         xlvA==
X-Forwarded-Encrypted: i=1; AL+hErGP+Fz59VLFexemolp/hvDlXBYE2Vf2mWfasPk7JVRtcXB7QGuZ8UpWIqZhP08IivdrbhXOgCw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFjv7jBonBoKKzRlKsM9gu9f4hdMp8aTz4wvXSXWyevM57rYTXS
	3B4BVHtySe3oikotMd3XE7RfW+QT8jJxoX6IkPOXleaa1chjmPaNuGfb
X-Gm-Gg: AZFdTZe0KDDdYQISx2+6CG5OoZ5oqPctAM2NJT26ZqaIxx45iy7eCXWcigO2Rc9eD7h
	+alYTVoR6OTGCW5pJe3qAYTonu6+OCbsM5NLx/5T68HriT1OfMITyKl2uq2EJQkpfLWSutUwYdL
	0jON8U7xEphtuqXxGVdO20MuiExeTUzCV+yU9H/r1da8TksIX+8JqKPz91jrOcYjc6jgw/0N9dh
	Qqccs9QFL44kZKKCa2qkoO0NykB96eU+2JE4fJ8rToqFMJ3cErfFCqjPkzYNfdo9sv/C/sDolIt
	KJQuCsTvf9DdadlW9ShiJCph4NaoIfZBuPQaTZwkndvTWLGKTcFkcxz5nDezInFPrXB8asiO8jK
	brJVGxM5STqf4tRH9nH4mpkIITed7erGL5oUJ+j+3wT0sOWZ8e+pe82Ce/iFgh+W9+VBOD2qpiw
	X42Wjq4TtU+uSm3lRNC0U5XqTs1r3rEEat3IQvJ0qAhrnqlvA5KiyBmUUy3gh9+Viw4MXfXPgV4
	pB2JGvDicDSq1dLECmrWrD48JU3HyALSEHipwCtfRI48nvHqRYkVVnxZDe3/aOI/iR7EE3rTqVu
	wyeXPqkAihCs3LGcu0qJHhIg2swHu/vQ0Pjc1Mb/P+CROQ==
X-Received: by 2002:a05:600c:4f48:b0:4bd:92b9:7743 with SMTP id 5b1f17b1804b1-4bd92d2a937mr73574795e9.5.1797448817446;
        Wed, 16 Dec 2026 11:20:17 -0800 (PST)
Received: from xes-pc ([94.31.78.122])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm181582895e9.8.2026.12.16.11.20.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:20:17 -0800 (PST)
From: =?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Andr=C3=A9=20Wild?= <wild.andre.ae@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm/nouveau: zero new dumb buffers
Date: Wed, 16 Dec 2026 20:18:51 +0100
Message-ID: <20261216191851.22355-1-wild.andre.ae@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nouveau does not clear the memory behind a new buffer object, so a dumb
buffer in VRAM starts out with whatever was stored there before.

The fbdev emulation's buffer is such a dumb buffer. Since the switch to
the generic fbdev helpers nothing clears it when it is created, and it
is only written when fbcon or an fbdev user draws. With
CONFIG_FRAMEBUFFER_CONSOLE_DEFERRED_TAKEOVER and a quiet boot that never
happens. Whenever the kernel restores the fbdev mode, for example
between a compositor exiting at logout and the display manager's greeter
starting, all outputs show stale VRAM contents, usually fragments of
earlier frames, until the next client sets a mode.

Dumb buffers created by userspace come from the same function and get
the same uninitialized memory.

Clear dumb buffers when they are created. Before the switch,
nouveau_fbcon_zfill() did this for the fbdev buffer.

Seen on a GP104 (GeForce GTX 1070) with three displays, GNOME on
Wayland, v7.3.9. With this change on v7.3.9 the screens stay black at
logout. On drm-misc-next it is compile-tested only.

The problem was analysed and the change written with an AI coding
assistant (Claude). The submitter reviewed it and tested it on the
hardware above.

Fixes: 4a16dd9d18a0 ("drm/nouveau/kms: switch to drm fbdev helpers")
Cc: stable@vger.kernel.org
Assisted-by: Claude <noreply@anthropic.com>
Signed-off-by: André Wild <wild.andre.ae@gmail.com>
---
 drivers/gpu/drm/nouveau/nouveau_display.c | 35 +++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/drivers/gpu/drm/nouveau/nouveau_display.c b/drivers/gpu/drm/nouveau/nouveau_display.c
index da07acea6..137aaa706 100644
--- a/drivers/gpu/drm/nouveau/nouveau_display.c
+++ b/drivers/gpu/drm/nouveau/nouveau_display.c
@@ -801,6 +801,35 @@ nouveau_display_resume(struct drm_device *dev, bool runtime)
 	drm_client_dev_resume(dev);
 }
 
+/*
+ * Memory behind a new buffer object is not cleared, in VRAM it holds whatever
+ * was there before. A dumb buffer may be scanned out before anything is drawn
+ * into it, as with the fbdev emulation's buffer while fbcon defers its
+ * takeover, and it must not hand another client's old contents to userspace.
+ */
+static int
+nouveau_display_dumb_clear(struct nouveau_bo *nvbo)
+{
+	struct ttm_buffer_object *bo = &nvbo->bo;
+	struct iosys_map map;
+	int ret;
+
+	/* The buffer is not pinned: keep it reserved so that it cannot move. */
+	ret = ttm_bo_reserve(bo, false, false, NULL);
+	if (ret)
+		return ret;
+
+	ret = ttm_bo_vmap(bo, &map);
+	if (!ret) {
+		iosys_map_memset(&map, 0, 0, bo->base.size);
+		ttm_bo_vunmap(bo, &map);
+	}
+
+	ttm_bo_unreserve(bo);
+
+	return ret;
+}
+
 int
 nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 			    struct drm_mode_create_dumb *args)
@@ -824,6 +853,12 @@ nouveau_display_dumb_create(struct drm_file *file_priv, struct drm_device *dev,
 	if (ret)
 		return ret;
 
+	ret = nouveau_display_dumb_clear(bo);
+	if (ret) {
+		drm_gem_object_put(&bo->bo.base);
+		return ret;
+	}
+
 	ret = drm_gem_handle_create(file_priv, &bo->bo.base, &args->handle);
 	drm_gem_object_put(&bo->bo.base);
 	return ret;

base-commit: 3e35b724b6b352cc8c251014306ed73a968f38f4
-- 
2.56.1

