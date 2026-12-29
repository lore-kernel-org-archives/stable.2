Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584726;
	b=eZ7hyRrPbK5Mm1hdTTMMkBWOVYLTrL6nLGoBgYfjWn6c07/lU+0BqcXIgK3ITv9wZWXB
	 OycuM8DLzZ7rA+M7CHQE2zs5FHdaU020Oz7I/8pe4yfeLMhq/RnAOLwdxct/5LYonnke+
	 0WW2+G01R31vkplBaYPAUnw+9yOqMvubPmugihNOy018nBnEcNpqyzYJLMcCN4rttTLUX
	 yLpmFUnG6L3H/+iHg9pYzeGrBPyO6ChxfCUUQu3yzD5qWPGkg0710EUc3rvgVvmS8M7bL
	 1NinO13MwFXw2DX6R2H3i36cN2IFjVhG3QY9FXpA99zcg0Ste4KFl4s9WBmFp9eIlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
	b=FCkcM2bnDQCFvLMTg8aDU2HWLuvdJW0ocihiquil9mYHaNYTwk+0W9uHEHYE/15724co
	 XBDeqILuqetHaGvELlkCXWJE7PLbNjppGovbT8myzzqwuV/TbrKbGjJlBa6ctL5pfyvwo
	 uqq5MYrGgpqAPytuNFUMjm1QAtVZ1YF6u/CwfT2T0UTpvs1KXqpWRNOOETVzoFJIRSICY
	 Ch+THYT974gok1iYfWbgX1sHYBpM7ghC6b9QgiD1/E4RFRO939yB2ZHAaCJkIEBOOzwKp
	 y9lPEy4HfK1CSh20O6xvkRB+rlBeMd3vyVP0YtjmT2cnn//acm8Zjy3o9PLxG9AvcTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkmVbXwm;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B47B6606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B47B6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkmVbXwm
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e647b688a3so3576952b3a.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584725; x=1799189525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
        b=PkmVbXwmsAPcZ51dpl2ui68U144c7EutS3r3J1vzpVXrC8YbSw5xlcelrFaZF+1UuY
         VTks3iLwoWP3yigIz2UcdgFsaMWbZd+4XTDaO1NiCVy8wS3aLPM0YWk3Ij+3PjuVKuJS
         WgIVm9V5DSwROCFTA8oW+5fqhF9ooZCSv0gQ+sHjmiIqmt61dMZRNSSYYCaWOBbbD7FE
         z/oIcod1HDoL5s9yFz2/g0Nd5Gvv/dAxHesA7Mn783YFTnwydpYELza899Drwx+9XLDR
         MIexfF1qKkqgJu/X1j7LQ08HcrUmeF2rmRJB6qEaZktEIWMEvm/k9ATFkL4OF9Ktoi9X
         mh2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584725; x=1799189525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
        b=BEan6NZvx0t8kQFqWH9ZD3H0es1h972gyN7l1RpBvzfRL3VobzEnbrYWleMrsaOMmT
         QifSebDUHPdNR6xF6jScMUkx2PeZGu2Yjc22Z9vyM66+2uRxSbcV2dExXsAd32EmeKYD
         c4mC5azoBag9dm6FHPMrpqWuLlVFfL/f12DWvRt0oRBgeGdc+9olFNWV2TexRQ7M8C2J
         hkDr81VunT6ywzYvJdP0rGOlSmNEDwHwsgudPFlYbsx3hI8CJzSNGjtwTxEnLjkHXxdb
         IFaKXR34QXGF5OJcHiLQbKOtbejbpF0ja5lbUvqpcPEZ6LpJBn438fzYtiUry9N2z3nz
         Voig==
X-Forwarded-Encrypted: i=1; AL+hErEzpkKmGrXwQSSMoetmQPCKFs0ya55NQZ/VT6+AfkM1oXmSnPQRM956wqq7Ih8/H7jZQq5oivs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHdRwG3NvFHhjIlcVewCOk2zzSsQ+Jj4DM/Eq07Byacy+fL5VV
	3v/H0KuaJ9DA8E/Gm55uCgxEaP0mCITEquV7LR/Ug9etNa5ZBqVHvG8c
X-Gm-Gg: AZFdTZdDWr/o3NKTyq3rhQO+j72B/GeeA1qUbNXMOMLqoc5Z4COPHyErMTgjVeX6joM
	4WtUB6/rUMy1bdKJZzR4N9wRirTRTKilbUSkANascZsBSNp4ZzQZtjoWGEVv57kvzeRbFZdCyV2
	o34EkK05ZOs6GF5c3EG/rfjlFgOT3iKUDQnCv2xSRp7E0n0ghr+TbGXkMjYvk/Ny5NLkFJvbRs+
	sZPP0z5YCVjmOYt8ni7xMZh2uvNiizBkqFTPx/ZSbkitqHqglJcsjbUbzZC5GJivMCTJydlsI2A
	5Pd96wA1BI2AFtut42FvVd0e968weRq5LKqSj9snoWOk5fosEmjAm0GubfbY7X9XSZAP2PtH1zH
	G54boj81pHWggt1V3Ja2L3AX7IBEW34ZEM3PHQmn9sJkzbxunCWN9oFuqXvObytvte3VB6dzBpv
	dNBZLSbwEZnF1cBYqOfynYqLw0wxZmeAp2nLOenYh2B+0E8P0HwIa2K5qAe2y81v7Q+ogi02yWz
	bdxHPXi6z0pvTY9+hSAUEvnNsbllnQibwMQsmWrmc3CGK9E9Pbb+i6ciI0tfovH+ORjcVDf/V0W
	T5Cwf10ICLu1ImGEqys75oIWAXD29snwotoTw/paZb1wuzR2jck7rX9lB1B5THUeRnc/xzlwj0G
	w9Wao5tQ7rbmS
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr12266853a91.1.1798584725008;
        Tue, 29 Dec 2026 14:52:05 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:52:04 -0800 (PST)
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
Subject: [PATCH v9 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 04:21:38 +0530
Message-ID: <20261229225139.3461470-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..1eb8154be0b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

