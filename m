Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798581227;
	b=xZKUomUvWq6gDvanCiKkAXNVTQmgP+A7ZkesBRawZRN3TPwg+gjaB+Kr7Icxsici+WpK
	 PQIFuW6Ll9XJ6434dXRrpi702SPGqxXN7O2yOIvxQbP3xZAhN8JbSpjuZ8LwlDYPvzXjJ
	 JDXF/ohCUKVBOKUKvnVnG+gQSK7Ik4uxEmL4/lruAyikoizPMAjsJhWEn7/sa1txj3djt
	 u7v7KOpvUS/1GqENwe3EgxteAXEDp0Ytc22ZseK2dZLzd523EPOjd4yjM8MFvCA1ABKiL
	 Zg8Omh3McmtFtGlIno1fsfefWdr6sowEVC2Y4b8DLCwURDt5sliHdXCCCildwBybs2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798581227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
	b=dPd5m0OJ+Zti8gIFsz0rtZqOZiTfUdTpqiQCwvP7AfuC2w6keZaqhzPw5Z93ZPwpeXHH
	 jmrKohnGd9G03xrODPiWCaYg0O3lxgAI4dTgqka58wtZ5FmPmD1+6PvVoVQKvcgqUeoXT
	 2RJXK1U6+DQkUuv++6KdEnJWFyWlGQzenKV22LMnDtHlyfZMttXDrd599bRO9vnpFDdNQ
	 UPHnOAghMYzf0MfoP6febDHq6PVtgOhorz/zTtyt1iFisIeOL9iFviUXA26MhQuJiT8wO
	 sszYo4RhEO7eJjj9Fac5An+rSwfHQ7Cem04UppWZF67stZ+/tcjZZcFxkqLfLgtnZrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLPcG0aP;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ABB7606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 21:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7ABB7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RLPcG0aP
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so8729066eec.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 13:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798581227; x=1799186027; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
        b=RLPcG0aP8SudHpmlMj8xEC55zzmxAYWw6VJRqPLddC4Jrd0ZhI/PIcqpHb4Zytgtxa
         gUth1KgzBfpeIHpW+KNxkheng9xLTo9aOKwqU/BnqTqRU8vOCWr+kiL6Hk3wWJeIo19J
         0wVSL6TM79i8lNXaYzEiXTkNmmDLVnR4mLzJ89k41UBz2qIiXlqEpoJKahlXWHupP4TH
         zY7I6HH9yI75qEYTWFm1ryeCLykv2JQR4IHC06snTu3uZgMNAghk9W3r4aaoD6WvRsfz
         1k/9EVfVF6+3SGiqZbvJkngOWrsNmIDW1ErOCK/IO3jxqfML1s3XGp9hASI5GxdP/sOz
         A58w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798581227; x=1799186027;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=McDqBv/nLdVnwFo0HxUwpazxgEOryXRH2HF+FjvRzAQ=;
        b=B9P5dGCoRuUhe+QcI3jkT2JnvfIMlArG2QkNXvEkO7s8nf8OtOMHM28JcSsxs1rBqL
         QHf7s4RSHoboOQ5DtUUk0E0eLjdo9M61UiaiL3t3c0+8ADAWhv+e1isdbfJO1HkPy4Nq
         nvPzcBnwGpiRAThlHWUjHoGVXG4LJ4qzV6hZavhZ1zVHUBbt6mJ1PQdjlwTO/YkTY0oj
         mtSxHhuIdWzA5MEOyNwrdosJxR2tEW/HH4ZKaq6C3tTrU62UgTBPhht/df/m2NgvMxB/
         D94LICMgk2nvRR9XBqY9cUtpZnoXEUjNI8O5GH83SiRB8qKyP/Sg5teQMxwBixWbuWdh
         imRA==
X-Forwarded-Encrypted: i=1; AL+hErGmuYjCzmFSf9eJ2q0slJeWBbit488/anZfWgkBTU02nGjnB6yBcwUysvKerOroJbj3FelB3g4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGO+1bEyI2ZyU1zaAfREOHyz4GFVyxgW4JRcxdjooEVsov4XUdB
	2bzN5DG45v5Hj1/eT/sMe5Tli479H4a7LhceZyYzzcN5ve1HGf12RNM4
X-Gm-Gg: AZFdTZce042Vsf9hVzRXwyEGVPnGqao49pY4nSdNbKhZtoqvlUajv0irZAPGSYAFK2m
	5oytbgIhoL/erHCMygUZUA0METMcOy1o8euybHaOevauW31vgApfE3ZMauzA0tFL7+uJjVdUh06
	DIdxWR3SxMKBwbUSkh0LFo2Q129yUTI03aSo86nK9Y7HgwpwlV7AQdAPgNkcyBDvf+haUzM4OI5
	sDXUMpu/81Czzn35L9YW5gKLKEhU+6cYpikdnuVywhHC/ojr261xpj3WEmC5YAPym5nHm9T6K4F
	kc9yOWdj7jnxXGomxQyqtBP/+6EWddc7+RiAXPrbie0dvrYgmyt1z2zEYdb7Jyj5PJ0QaIaH3SG
	KijZMTLUrIM7IzjrU3+TLyMEQWH2C4nwYP1NpMRmiPFmR3HBwCddcGURnPiTLenPX8Bo4gMD2X0
	pao7U8uo3W+6hCkh7fKVakuCfIOdCr7nFpyWGKoRgdhJDsp6wc0c8HpRSkqrVMJm1bU3bXoMoYs
	Pc2jpUFHyBN3d/JUO+WPtAQ4KIzXTT60OveD6m8upIe/YbN3XfaQidqTgG6GYf4sQzk4nSKa0qL
	OzCGVZr3d4U/bBWkoifymKHI03VbWLkdUNZKOLcyWZMcuJremRxyBHAxTJmE2o4if/gAeaJ0FJg
	zq5x0OUqtwT9/
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr34519969eec.6.1798581226405;
        Tue, 29 Dec 2026 13:53:46 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm66359840eec.12.2026.12.29.13.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:53:46 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v8 3/4] drm: release the suspended state when the device is unregistered
Date: Wed, 30 Dec 2026 03:23:18 +0530
Message-ID: <20261229215320.3412961-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229215320.3412961-1-wahidzk0091@gmail.com>
References: <20261229215320.3412961-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so the
reference stays and the drm_device is never released. virtio-gpu does this
when it cannot set up its virtqueues again.

Drop the state in drm_modeset_unregister_all(). Both drm_dev_unregister()
and drm_dev_unplug() get there, so this also covers drivers which do not
call drm_atomic_helper_shutdown() when they are removed.

Not every caller of drm_mode_config_helper_resume() is serialized against
unregistration, so take the pointer with xchg() on both sides. A suspend
which runs after the unregistration still leaves a state behind, as it
does today.

Fixes: 4e076c73e4f6 ("drm/atomic: Fix potential use-after-free in nonblocking commits")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_mode_config.c    | 10 ++++++++++
 drivers/gpu/drm/drm_modeset_helper.c | 11 ++++++++---
 2 files changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/drm_mode_config.c b/drivers/gpu/drm/drm_mode_config.c
index 0d814424c69..ec786ff6a9b 100644
--- a/drivers/gpu/drm/drm_mode_config.c
+++ b/drivers/gpu/drm/drm_mode_config.c
@@ -72,10 +72,20 @@ int drm_modeset_register_all(struct drm_device *dev)
 
 void drm_modeset_unregister_all(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
+
 	drm_connector_unregister_all(dev);
 	drm_encoder_unregister_all(dev);
 	drm_crtc_unregister_all(dev);
 	drm_plane_unregister_all(dev);
+
+	/*
+	 * A device which goes away while suspended is not resumed, and the
+	 * saved state holds a reference on it.
+	 */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (state)
+		drm_atomic_commit_put(state);
 }
 
 /**
diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..bf28cad7ea0 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -24,6 +24,7 @@
 
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_fourcc.h>
 #include <drm/drm_framebuffer.h>
 #include <drm/drm_modeset_helper.h>
@@ -238,18 +239,22 @@ EXPORT_SYMBOL(drm_mode_config_helper_suspend);
  */
 int drm_mode_config_helper_resume(struct drm_device *dev)
 {
+	struct drm_atomic_commit *state;
 	int ret;
 
 	if (!dev)
 		return 0;
 
-	if (WARN_ON(!dev->mode_config.suspend_state))
+	/* drm_modeset_unregister_all() takes it too, when the device goes. */
+	state = xchg(&dev->mode_config.suspend_state, NULL);
+	if (!state) {
+		WARN_ON(!drm_dev_is_unplugged(dev));
 		return -EINVAL;
+	}
 
-	ret = drm_atomic_helper_resume(dev, dev->mode_config.suspend_state);
+	ret = drm_atomic_helper_resume(dev, state);
 	if (ret)
 		DRM_ERROR("Failed to resume (%d)\n", ret);
-	dev->mode_config.suspend_state = NULL;
 
 	drm_client_dev_resume(dev);
 
-- 
2.56.1

