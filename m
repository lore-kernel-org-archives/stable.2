Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563679;
	b=NaeVqzbdt4Lu6b8iAG3RxmezCBSKKtDZEMKJymZseB1Gm9HDaJoCwY+cOMcoqTT0nxYh
	 4Z+MMzkDZBMFknYr/kl6tTDVWXMXb7NNggmsLykJO+Pm0K0KPUyBKHqqvUAbNoYaGB6Kx
	 BCooCcErMTExwIYt1USRXUeavOYs3zb26RCU9ih10QPqbnvC7OR6JTzfGZiuWYJwJcSt2
	 tv/hVjzg3Ew+KkOCAGNhtUxwd++UaIc8NdWByKfJtOnQI2G2OqMoVwQhCXXW9lk4BWDN0
	 vVH8R9rwVyd2YBa9WUVsRH4VMgOcF7vHHrAOvC6MoEDkLjMzLnabPtqXMqjkp61QvzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
	b=ikBwQJG9r75ZriDh0ZVWVjuhXqQrnxYdA2L3kG2IWntYd1hahJauuvS49MbLzPpHWETl
	 vQfke6RrqCGPV54AIx8/WB2Tsl+MtUlJpXQgH6NuNGYXOx05OhWdszy37xv3RIIPV3g8x
	 zaL/kPymwwIabD4VSsEp+xZmaRl9wPsP05SAFc3bExORuUaMpnaMdotHIoPc6Ndt1qGKm
	 gyc4hhl9wScqqas6v2pXLEc45ZqM3a45wLjQdBkgPM1Y3NJuNjiMz8ENc2jygqKiC6Qj+
	 I72xppuAcbXmM+B6VF8ELtoxTxWsM2kRIcjiixsFnmrP/3ubaTf0v8MydCLSZ6CeBWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3fNiKWl;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B962B606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 17:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B962B606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3fNiKWl
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2561482a12.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 09:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798563678; x=1799168478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
        b=K3fNiKWltoRLjNOw3jqs+7rNrAsJHOo9skTOKJxfvTi9WkGoXBbncnSZXcTyt8nvhW
         L+ZZFWOxcKXr23u45LLfPHWR1xwjw+cBkuUBVocDLGvqFXAGzAOpwQ5Lrs25pNFlicQh
         5w92KXEnoENZOisM6Ucd9z9KQYGRM/AOti/Rs3PFieN3rkjCHPC8U2N64UwCN1/MYiUK
         d/UgHnX7EZGa4DpVRoyDQwCD26FFjsX3y6Ct6+qHWK+cNLrRikpoRa04a1IEcy8yYpOC
         UYpK9CC6AlIdsHIRwcq/sE7s1ywqfLpWlVKxxouZYzdefwIvnEt7VFzvnJXzL/LwZJUd
         FnyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798563678; x=1799168478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3MV6B5KKjdySpdcEu/7mUcGpGbtifaHWg4nL/nn10UM=;
        b=TYqwalymEgmWzeXEJoI3wMhxOugrs+tsj+wC8KRFrlwDnXuB/gm7baUBHg3kDDW+Cv
         UPFmUe6ESimqEaG75EOleJQNUPHCW6WH0VlugP1yOrqya+Jh4FkYLMAQNMlLTS4bMxTO
         avVnpGIvjIaFHREZr24L3B+BCWC/Gv81ESJSfVxFkRMffO3T6fUX0nK/ZLSC9V58wi0J
         bmu9xfHOE7tn/1GpH0t6aGd3akyTuJEI9kpVVu9wn0vWCKMpiu0JQqejDUqGrbmjh96G
         VerO1sz9WQ+RputQ35IsmQGCl+Ryptzi8ucmfZ/udzRdvoXIOm+zTz6bCaulwdWM6lnD
         GbZA==
X-Forwarded-Encrypted: i=1; AL+hErGGHz6RcgfIAjgxus0cKj+q25o7qB3pt8ZXd9WWFHrpy8GqYlaE4yKquX1Wrn1Ng5Ns3WVPAO8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEsJaisRVFPFbX4HsnWdrki6xzJnowFllSR/p/i0PDkd5mtEHfJ
	yBN9WpKOD0hUYkaT4AHo6+OFrr2R4b5URhjxSx2hWURWil9u+afMP9Ar
X-Gm-Gg: AZFdTZfC/9d7w+iD+utZA5XOrnHEH/3ft9f2SsA69PpP0I4HGsBB3KoErDXJDXFiiqb
	nQhVgESgiFuyV+olYAEH6BlE+3cP+5R7V1XoEb0005zOWNk3M+Q/S0I8fTzWeHO1kHDJWyuaVm7
	gLCZUogGvQL5D/ol4LcRrBaxBiLtMG6Zq/p5srRsZUqyP7Yv3rEjTaeVS8FXL2aL4/zunMWAJiD
	gslIYlrzfT05sc0qrTvBcXy0/rkp0Lz82maH46W5e/z1vcYhEBea0nmukp3VdvcRR/0zHIXM9J/
	5WMOsJXo191eDORFph9jobvR8prvbmYpLQ9gBmp2cviVDx2WuPtvAu7dPdPZaBI9+uFDcwNqyXW
	c28kW7Gpzal9uAAZluNHayFbo75iiNkijc7At1hQwwN7nupot9Kh08EULc+shNfTMeKTVF993FX
	e+EQsWRnl2XB5BNONbzeIKclj2MC7MFjsXahdR88nEqRxcMIaaI9fgjS9iotwJbp4mLCZFvontK
	a4hwqFyhBNnhKi1nRGzG4ZAhVMzBr3Nim6amAXhsorYGnCkUSp8VpvddOPBfS1QJgxk40Ph8c4n
	UxULfMwyvgVwVfy+ovIrOOUaTTcOa5FYaiWdNa1DjW+YvdcyUfoy5zB2uzPx95hwcRiVV+GbJ8d
	tMlEszWFIpsoj
X-Received: by 2002:a05:6a20:10d1:b0:3e2:86b6:9bf4 with SMTP id adf61e73a8af0-430dd31dd1emr24371587637.14.1798563677878;
        Tue, 29 Dec 2026 09:01:17 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm22173201a12.23.2026.12.29.09.01.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 09:01:17 -0800 (PST)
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
Subject: [PATCH 3/4] drm/virtio: release the suspended state on unbind
Date: Tue, 29 Dec 2026 22:30:48 +0530
Message-ID: <20261229170049.3268035-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229170049.3268035-1-wahidzk0091@gmail.com>
References: <20261229170049.3268035-1-wahidzk0091@gmail.com>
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
it. The state holds a reference on the drm_device. If the resume fails
before that, unbinding the driver leaves the reference in place and the
drm_device is never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 1b5ca5e3ce1..b16020cd252 100644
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

