Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498139;
	b=bsoTPbP30/bImoTuKuSUf1MTWRNIzXe3DuqPHTwbFaVvZWmlaKsxDueD7pSvIRbjbm3G
	 VLLbbxoBRq33iWfQevTu51TQkqcI/Hwr0ycKQmGb3B46C8OPx2Qg8He4mm50hkgEnyIlf
	 F6HYZuCvlf9Dvt1nvH99KsY+RnF2IjQBg7fAAjMG1W/aO7fuVx/ADnG6Cc6tKHUOvFVEj
	 XQ6PgYGLzqunZzIcIN60AEJTj7uxLoMU+X+clH61/vqXooxlqSCNAqraiayMzPmzxyVUM
	 XctONbBhLSY/ztCz8KqOvYQZF4fZI//MRsR9eAJrJZOOPZY91jx/rWRyGFQYEqNZUfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498139;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
	b=eBQvg7v0YBrQ2CcxPmy87XTa00fcTu/DqZYt6eJhkXeKSLJTIGfd02PivT90tKDpBBF2
	 qF3XdzyXOVLlD4k2bqVQQpXHozz/IdnhJiPZAin7OpJJ0iyTNzIC3dlZpzOHL5uHi0feV
	 Xtj/eQVI2xTEmlGVT3XJA3GD/XuMMwCm9Tcltr9cSTxyWbvj9VlysVKHG5x1TKLaF3v/m
	 qywVU42Sf5SvaJ/bpPB6XJNkJI6PfiNF1FWnzvDAcUm4IsV5mOxoKBvhoV2RT486HSUbc
	 kxX6AkDB0wRAu281D8LmR5MCrAqdjEccAx0czJEX33eEl0ujBHilBnXXj6DGBqGaIDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dHa0AJtE;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D36F606A69B
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:48:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D36F606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=dHa0AJtE
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f59c999af7so39473455ad.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:48:56 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498136; x=1799102936;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
        b=UOBFD14JxcqC7Zija2M3LBYVIHP/DPXaq59dU0iV8JCbgvsYLotN5lOHORDWhaUkEM
         8DH/5oBTs5otAkUl27S5x46hmmzpQPTTnGBrbNrZkjJRL1MUiYHYisD7C42jCxh59Xk+
         E2M/572A5OSYTYzBQlJRzYzxeEk5NUN5kjMUnGBM/aU+PXQLhd8Ka8Ydo1eXlmBDUPXh
         hABjVI+phR/Rdj5NBF7vA9PbvMDS6kaR+vT/PaLRKqkLIoi4xFFuZxoHFDXYwY/oo98Z
         UZpt23Jhewua+JPU0fJJ93aQxaDCW3xFZx8JW+bKp9UvRsf3e+duwJoZVc4nTh2UbKkN
         TXtQ==
X-Forwarded-Encrypted: i=1; AL+hErEB83iLITt/El+Z7URRqjyTym5e4CL41fURV24emcsWmENRqrWh9TYbBlHC5vQTSkJxTJHMQLg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFndRVk922sMalB8qUIDf424HlC7gsQnVVbserE1cZ/3SXlkzZn
	rbbQF4psvpkZcG0Lq6izOjdcwLDXARI1DiK3y9EA1yA2j+YuTRMpjiZ8MVS1gi2Yoz3kdyj8qm2
	Dzsm6np80FlinVX6nmbBvqH32gzvVcnAxoig50txmqj5AKKPduEpRyFCjxT3jP0OoKxOYQ3Nwdn
	PPZ7xZox2ArepKGaBQnosqlczvATbhspCZpdqqd+yROLxqh2geXiRB0cLhaq3Z1hUQFz4SZzPco
	3zVetHt
X-Gm-Gg: AZFdTZeb4k971bpwh6jlLyLqtoXUQ/se5AzximDYDkUlFTwuMbSYKD6LaUAuBGaC4zn
	D+8Po6vZ2BEWbfy78DqiWlvG+Khu9Z19eoyD0pfNbyiJw63YeXCKJO+oqqDLYSUKt6SBuglGAXN
	TsI1P+MrFEeqR+tRq+lEZH5OKPYWuDIP1Jvz0VZIrbaaKyDRcDbJoAo0yQ/BMlvv9ZUKIKXNvme
	iJNAnp1p1Q/E8JrxOqQmJGNsDUKyCX9RjETofYY4Wo0XBQeXBETRtywr53KgUHLLw2n7vA2JGFS
	HPxQ/mnZsFnVO5hkq2dcv2dgqka7ManXq4dPo5KiF+cmqd48f/RB4IX7ZNLkKrV3Vpr/oDceL0l
	9GsszgXtxWaPdB0nrool8K1nDAfbu5Ba8X+yD5w880OksGAWYoB/DrnRe3va/7iOOa0OKy0Zj/s
	ImGcfwtsNCWA0DpYprTJn2BUCIsISyyEfvRUPWGGKCfVVXeQ==
X-Received: by 2002:a17:903:244f:b0:2ef:dd60:39c0 with SMTP id d9443c01a7336-2f7722e8943mr174361595ad.9.1798498135985;
        Mon, 28 Dec 2026 14:48:55 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-122.dlp.protect.broadcom.com. [144.49.247.122])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f58a20d97esm11142165ad.37.2026.12.28.14.48.55
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 14:48:55 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91256a7b7b3so68312846d6.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:48:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798498135; x=1799102935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=77xJ9yTJT3zglBr6zGSZSHM359RS7x39g8cNMOkx6gQ=;
        b=dHa0AJtE0fr8m5PSiZTiBrBX+2BEl5bg/lXSFVOP2Do5AIoMx+nYUCfaWPdJlXUF+0
         fXO7tDxM0OZYLaHQSDeM9e8iVvmR4qxMGmyrmeTgzkaOAvmxJPoRvWjyKX01O2EXNqX4
         DHuqihkjie/PRi7LyRTKs/gkTYuWew7K9g/Fw=
X-Forwarded-Encrypted: i=1; AL+hErFzEMSzZWSSHDVMpx+yliIvgYyeJiI+FuVrErNLVVgzDdcPcwnfckVZelu9bVqkX+xXoJQcLzg=@vger.kernel.org
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id 6a1803df08f44-9249fccef6cmr351537096d6.32.1798498134638;
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
X-Received: by 2002:a05:6214:5544:b0:924:90bd:9d with SMTP id 6a1803df08f44-9249fccef6cmr351536866d6.32.1798498134256;
        Mon, 28 Dec 2026 14:48:54 -0800 (PST)
Received: from vertex.localdomain (pool-173-49-113-140.phlapa.fios.verizon.net. [173.49.113.140])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm106961516d6.7.2026.12.28.14.48.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:48:51 -0800 (PST)
From: Zack Rusin <zack.rusin@broadcom.com>
To: dri-devel@lists.freedesktop.org
Cc: bcm-kernel-feedback-list@broadcom.com,
	linux-kernel@vger.kernel.org,
	Zack Rusin <zack.rusin@broadcom.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] drm/vmwgfx: Check the new plane states for the implicit framebuffer
Date: Mon, 28 Dec 2026 17:48:46 -0500
Message-ID: <20261228224846.1197321-3-zack.rusin@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228224846.1197321-1-zack.rusin@broadcom.com>
References: <20261228224846.1197321-1-zack.rusin@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Legacy display units all scan out of one framebuffer, so
vmw_kms_check_implicit() has to reject states in which two units have
different framebuffers. It checks the current plane states instead of
the new ones, though, and skips units whose CRTC is disabled, even
though their primary plane can still have a framebuffer.

So it accepts a commit that gives two units different framebuffers and
then rejects every later commit that keeps both enabled, including the
fbdev damage updates. lds->fb, which holds no reference, can also be
left pointing to a freed framebuffer, which vmw_ldu_fb_unpin() uses.

Check the new plane states, and every unit with an attached primary
plane.

Fixes: 9d9486e43728 ("drm/vmwgfx: Fix up the implicit display unit handling")
Cc: stable@vger.kernel.org
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_kms.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
index fed844ccd789..0a93897ee20e 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_kms.c
@@ -909,14 +909,18 @@ static int vmw_kms_check_implicit(struct drm_device *dev,
 		if (IS_ERR(crtc_state))
 			return PTR_ERR(crtc_state);
 
-		if (!crtc_state || !crtc_state->enable)
-			continue;
-
 		/*
-		 * Can't move primary planes across crtcs, so this is OK.
-		 * It also means we don't need to take the plane mutex.
+		 * Check the new plane state if the commit changes the plane.
+		 * Otherwise use the current one, without taking the plane
+		 * mutex: every commit takes the locks of all the implicit crtcs
+		 * here, and a primary plane can only be on its own crtc.
+		 *
+		 * Don't skip disabled crtcs. A primary plane can keep its
+		 * framebuffer on one, and its unit is then still active.
 		 */
-		plane_state = du->primary.state;
+		plane_state = drm_atomic_get_new_plane_state(state, &du->primary);
+		if (!plane_state)
+			plane_state = du->primary.state;
 		if (plane_state->crtc != crtc)
 			continue;
 
-- 
2.53.0

