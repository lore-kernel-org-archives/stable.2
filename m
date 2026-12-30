Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798591328;
	b=3WiHAMaGr3k4xuCXXha72+kPBDTZBJ6zNNIUhLP/4c6ih07k9AR5N9+MFxVdz5Z1rkGF
	 IMYMN1mGUdIdhzWtKHn6jwntplf12AvhLH2ULkIY8GQynLX8Ejhrm6qVZP+mMnm67XQAF
	 Wb3SG/8sl2m19I0Upj0aRhPRvikJsA2zLyiblhYBSPqeliQTNgiMpHvRBCfXvMp/Cmzkl
	 4DtcajrMKTlHuSTjRRrl03JsI+W9KFhvHcraPN6GnJ+i+EJ1HgzaeELWz7R5pBpYApBaW
	 LcrPYjVK9reoa0ZWiWHzazf1n0Eqep4m5MsmqXrbuSc/n05bsOWNQ8TrfmkHPKL9xUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798591328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
	b=tR4/3O4k6TQh3I9dmemI8+76mWu/VstC3diFgezu23q8goX+mfPxl8bHvOXsfU340f5g
	 ouvGCbbzIOzwFfw+/ZRtjQcsj3qSCIL36bj/Ea0S3NwtmI9vqeqdUqXLEASX+UcYiM1VB
	 pc24s/QKiCp8wPM8MeUhvLRr5NLKPYEhlQirjGghiAKOp3DhDp6Tn3NzFZ8IXPJkIJsgE
	 8mzTcHxTqRyPfQ3pvw5/dJgmkKPJs2AHmH5rOCxybg8LtbgHOcI4Q0Kh+wOA4XR3Cbb5o
	 uU26Pet+Sirz0vHQHtwslnBjzq9sIewWejCXuMrCWUyXsYMVx1G+RXmzZfu4+LS/T6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="y/qALKOk";
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66827606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 00:42:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66827606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y/qALKOk
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1ded16011so3493577a12.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 16:42:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798591328; x=1799196128; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
        b=y/qALKOkviKVq6UsbToBsronXkAHgrZ4A/POsXkDMKW8Lu8Z474j2gNxzaVNGhipn4
         EdHtV984tBJV7jV7PiJWIMs76xrykvBCwAhhNSp1VjtsHjNOdoZ7xz/2iOBgQVM8ZTSP
         mOcVH0rLvXfBqNS8U7rmVd+TIiV/IBvERMKIowmtkrwDATrM176fv4s0GzF3AH1fAE49
         4WSrVAk9kwE6WKtG6P7xb2W7L8yXzykLS1ams6LCJaKMQJfltcfAVVn891Q74koIyukr
         vzth+NgfleUyNiJn7OPPxSbwNQeg/2tBBsMw+be0bgDlZCNklTN8jJbR4y1G0ujBOt0W
         2NXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798591328; x=1799196128;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aSGAKDO3tkU3zXZa/Y1uzKf7rbn8qEjRJqNx8ASdPjk=;
        b=K9sgA5WCGFTFLMmvL1QDONt8ZsQGtZ3TDWWvZqVjuj5P0c3D//AEX0h+WyLVNOwZKi
         1aCSsjk9ptP9jDtc0QWz9rl7NmdHeuAU4ZkO0IrnrVXYe4HZOP3MAp8rF+RbqeNn4CRY
         +ffCnGlzqo3vlAhF/jupV6uKTKIihWIr7eSEi52hdwKSxKC3M+2hzZl4JJmxGnV72fwJ
         DWodeTHYD8N7v4xq3N5poc+3agG3h3IppD90kJ7Q7v15ZNWh7bD2AV1TfM7o1ff1sHSi
         MIHwE5ECiMmYbYHvjL3iDXShskJRxVq7EY+gf5BC8De6vC/Z1WpuOWf3mGN8ilsIUIPh
         uPwQ==
X-Forwarded-Encrypted: i=1; AL+hErGGbwUhQtvMl1OCyh/PYrxL3buI1GYN7j552eFte+qN92SWl1FgVynj6jKaJyeHbXXIu9zEym8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpoqDb66hBwDfIXwXeuQmlWZFagKVifkHQLwHqSdYAt60NpcUn
	JWz4mq9xyUhEVb/aI6z5EQpcfhALRKFQUwESrFCbSrMLwVLBKvqmEYjo
X-Gm-Gg: AZFdTZfpC156jXIzJxzRyk3ZSv549rl0UI8pcaP2qfqwmupXRJn+0Uf+qmRwAtTApyf
	i46K/r8Zbxuxsu17ISBtOWS8AG/EbUL/A55018n5cdtMPZnvh58RKim4aCAO4YYq20FIlcx2EM+
	T5sQZOvuX5gx6HjIJFL/IvYUxz4gEP3dySitoxDiRS8UWlCC+qjM41krXEkTdF+BhGFPIG9W+Rj
	eSuMvjXOVWgEXEc5D5w1udL1BBx+y37WTyZ225h3aW6CY8VWIfMBlqbNmrA5HmwNX+tEgVr3tEl
	S1I5U5REgM9QJlqGmqiDuw/TV0Pk+8gy7cbTQJil8RjPGv6WTVGDZDIeZTepi77g/+oVtXn7NUT
	3YIh0IKGWXoUB52zNN4caxH7HkbDkNtbPFT20Cgt+nfVFysnmjwkRxhPKfZXTNAB71QofaKQqvK
	N83GEXVMY9diLWNGvLcCorjM0wN7SfpCHO2PxNNc1Pu5bSpG4B/CNh1cR635RKkdVkLUePUVUCh
	8YnEIILe6vP8fHw1K+aa1pnm+Fs1WA6leYnNWCSU7AkZDGZyKg3aMFpQY68+Pv2U0k2WFuoJqcD
	OF+7LgPdhLieq4KGcufhvFa7vrxKqTNftxpD+g/S6dKffLwQXSNL1KDnmXWnJK3AnamCPxWCULc
	ErZpg5w+cglDL
X-Received: by 2002:a05:6a21:8203:b0:3e2:8f64:e500 with SMTP id adf61e73a8af0-430dda185a2mr22285719637.62.1798591327538;
        Tue, 29 Dec 2026 16:42:07 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a0993963sm2669604a12.3.2026.12.29.16.42.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 16:42:07 -0800 (PST)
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
Subject: [PATCH v10 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 06:11:40 +0530
Message-ID: <20261230004141.3556022-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230004141.3556022-1-wahidzk0091@gmail.com>
References: <20261230004141.3556022-1-wahidzk0091@gmail.com>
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
resume, or which is removed while suspended, does not get that far, so
unbinding the driver leaves the reference in place and the drm_device is
never released.

Add drm_mode_config_helper_discard_state(), which keeps suspend_state
private to the helpers, and call it from virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/drm_modeset_helper.c | 24 ++++++++++++++++++++++++
 drivers/gpu/drm/virtio/virtgpu_drv.c |  6 ++++++
 include/drm/drm_modeset_helper.h     |  1 +
 3 files changed, 31 insertions(+)

diff --git a/drivers/gpu/drm/drm_modeset_helper.c b/drivers/gpu/drm/drm_modeset_helper.c
index cca623eb23e..d78853668a1 100644
--- a/drivers/gpu/drm/drm_modeset_helper.c
+++ b/drivers/gpu/drm/drm_modeset_helper.c
@@ -22,6 +22,7 @@
 
 #include <linux/export.h>
 
+#include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_client_event.h>
 #include <drm/drm_fourcc.h>
@@ -262,3 +263,26 @@ int drm_mode_config_helper_resume(struct drm_device *dev)
 	return ret;
 }
 EXPORT_SYMBOL(drm_mode_config_helper_resume);
+
+/**
+ * drm_mode_config_helper_discard_state - drop the state saved by suspend
+ * @dev: DRM device
+ *
+ * drm_mode_config_helper_suspend() keeps the modeset state, and with it a
+ * reference on @dev, for drm_mode_config_helper_resume(). A driver whose
+ * device can go away without having been resumed calls this when the device
+ * is removed. It does nothing if there is no saved state.
+ *
+ * The caller must not run concurrently with suspend or resume.
+ */
+void drm_mode_config_helper_discard_state(struct drm_device *dev)
+{
+	struct drm_atomic_commit *state = dev->mode_config.suspend_state;
+
+	if (!state)
+		return;
+
+	dev->mode_config.suspend_state = NULL;
+	drm_atomic_commit_put(state);
+}
+EXPORT_SYMBOL(drm_mode_config_helper_discard_state);
diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..d2f3c36eb0e 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,12 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	drm_mode_config_helper_discard_state(dev);
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
diff --git a/include/drm/drm_modeset_helper.h b/include/drm/drm_modeset_helper.h
index 7e3d4c5a7f6..68d8b977492 100644
--- a/include/drm/drm_modeset_helper.h
+++ b/include/drm/drm_modeset_helper.h
@@ -42,5 +42,6 @@ int drm_crtc_init(struct drm_device *dev, struct drm_crtc *crtc,
 
 int drm_mode_config_helper_suspend(struct drm_device *dev);
 int drm_mode_config_helper_resume(struct drm_device *dev);
+void drm_mode_config_helper_discard_state(struct drm_device *dev);
 
 #endif
-- 
2.56.1

