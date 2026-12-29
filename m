Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798569785;
	b=2s/kPrqMaryRLcJslxLeMmR7JG47aVvIbgCmLU5Kc7BCREE0o8lbPczed9k3Isg5Vuqs
	 o8MBM5qP1CHFPWTdsr7yeluV4WUpOcSl7uee1UzwFj3oSVb8aZZJBRTHdRQkrMEfTQwau
	 mtFH62EXWaeJaij64kd0OESPMRcpFml9Vuj3+qE2kTLOPiTslZ5s1zwRUAqGyLKB0wV2m
	 cJm79Se/rvhsODKrpiuMzayKkX258gg6TlHFXu7/VpccridDhjc/WFxH/jetUW2uklTDb
	 JQeS+g3NaR1Z1A37/HGOCPYLHJIoyYSBo078So4Q+Me6Cj0IJJaXYoRbl2TDOaoOU6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798569785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
	b=bxUwApe90Sg/kH32brI5EuZ03hBJCHlLTC5syvB0jrnI+xB1WwnXfMdS/khV5B4yaTzY
	 71n5gd7ioNaPUStZ7ix5WovZr+h6CHiGTHL4zBDtF48jJ3ioBZ0/oZ7HUsLH4Q6v/IR2d
	 Fhgi60YW3DWqPTSGOS1DxTqpXmwqSlT0GTFBQLfhe9WhG12ni3GJm36U2xpEUMClqcuLf
	 42oe4E9PFqZBjqsOsauzO0XXEwFm6fy/xK1CfE43AEhuPDPIJA2mJ7KbkmTz+n+Lu1nb+
	 ch1Umds5YWTGrW0KawgXZTZ/t8XCp1hyceBlKb2wOzoNAE9bDid21326XnLSaI9xiQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Vso/CtVU";
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C5A9606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:43:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C5A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vso/CtVU
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso11667318eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798569784; x=1799174584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
        b=Vso/CtVUK0N21ZrcQIzCw9gayTo7F1Lf4/NVkPpSxJzCwRShzH97eertFPrGCT18QB
         4qxSOLh3qpyDQ/zeBSlulDFyoe8w02UjtiP1wQszAqr2jbzloR9zR70Z8aIwFsw2PdYe
         YscK1jkYWOolls7j8p1Uyl2vRrO6Cug1FPx1538v0sYFKPCleX+BbgdKdw/N3h+tZkPy
         ELmGEi1u0P7MDr30FDEAuYOxMXC7Gc5EPwGet1MPLR0A/CqfumF4mQdKaxNdC5XrWEFE
         xAA4l1FB5f8czIGPjtsbmDZ8XYJVwAuOmdWcGkPY5wEopLT/DnibN4F9DpLVH/GgTZe+
         Ea2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798569784; x=1799174584;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v2A633SkHX3D+x9Mwx2b9jF5JFB8hHitNl8bhW4q050=;
        b=HH/qZqesvkzseangfZA8pizZBIcOXlMNyUqPnlrRI3Mc79KLwefY1rvKpyeliw9T4x
         /9vT3yQFXwe+OLpRf9GBI8PL39pNJICJBbVE+I4opLfvEJ18HkVvuKIJhkmQF08msWSL
         yZ1GxCR921VrIrxyK0FWry0RVc3wniAPy0ZeXQn9I0Lvpf1+k8Qy3KuyUSKmddBiaZRD
         rTTu3Edb5edM04a+MTU++g7sH5EuvDI9uEyGp0VLjkxOB7xYsy2GIeqfyHDpmjklHn/1
         g4mvUeogagBiqlYR7nAptfllWUlpYJUdw5IiMJpwOWKbOu7i9iN2rBW+elCHXvlg0AdJ
         q64g==
X-Forwarded-Encrypted: i=1; AL+hErHpRupWaqlArX+yBJNiPTnGfwFMCRFWN6j2gSPSs/MXgsw0Ba9zfkWD6AVgCwUJRSrQ485v4AU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGl1udnihZN2JB/8ZK8VoFoqZBiFqK3tfFZC+9uQqJz98Ym3maN
	yGsD584AP0KRdiABr3reHOIUf2s/XbnEvciSJ6blwalXNOoBAAYhfFT1
X-Gm-Gg: AZFdTZcAzCHpQSM6FaBwqNYCxUrf+Fue1zIowwGpouyaU9yPp6YRPEwF7sSZQhFSvt6
	i7s4LQgZFUchacVwSeca7QfmO+881nfFRwsyzBCQwLAVQR1Rs1p9IjnGaEK4WFQxNR8LmWbeIaK
	FwJY4phD3plxoRvTuQUUyMUwnPjqAKX1gFbUNzRWQzyPUzvcr51A0h6yeSEIGyWHZk38ykO9zH+
	ZAE+3wfyewFxtITsw0gnRJjyVCtnP470eUdw9PV9g77ungJhycVeRODRSI0bFrLy+aSrBYvaH5O
	YmOiEo/wzsfymcUniK1qRnNk9BOHKbPkscaic7UrbEJim+fiBbQd0Uwv9Pm3K+svM4itliySQqG
	Xuh8nCWPfiU2ZoXuRXbAN5+Q3/9KwfrWW6Oc6GtLXMi3yB9zdNaLPpYe3T09STqKjLhx86vV5NK
	zOAl6YEzrlDue2cw69s6wQa2uL7DtrEJLPAWj8BnNeFK1ROiXo8WS12p9lRQrhYgyUtlPWEz9cQ
	qmZPhDhNmmbiEVmtLizv+CPZykU7qGxRJ/BYhCbOMsAdlHr9cE4pkIjBxTTXw6SmP9l4Fn+xZkl
	CqHz6e5kUCcvXEi3IXsvcy1mP/5ZvMPXkY8KImjuhIYWnuUMmBBPHfe2ytXwvI+vCF8c/dGEKrC
	qoTd5QmHr0HXF
X-Received: by 2002:a05:7300:1913:b0:378:314:4042 with SMTP id 5a478bee46e88-38b27893b4fmr37570719eec.14.1798569784219;
        Tue, 29 Dec 2026 10:43:04 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm22381291eec.5.2026.12.29.10.42.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:43:03 -0800 (PST)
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
Subject: [PATCH v5 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 00:12:36 +0530
Message-ID: <20261229184237.3310076-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229184237.3310076-1-wahidzk0091@gmail.com>
References: <20261229184237.3310076-1-wahidzk0091@gmail.com>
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
index 09b0d1bf5ba..969cfb0a7e5 100644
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

