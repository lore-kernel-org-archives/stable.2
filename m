Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762759;
	b=1oGcn5KJv2R2S794i2b0juZFS0/C3WPXCRfjiJOo/4RsO25PaxiCR0WW1OyyZj4BGpp6
	 a/8whTl9QZT3kSH9V1jmVbjm7MU4L2PH9GPEpOOD5Jaln7EYGpQ51IrfWAlMxF1VazKmd
	 4+GtHKWK1e+Kfg55Zi3xPgDbv0whVi2vRc79WqmUaaD20Oj9okWR+BBUjZDxRu4Xeiiqm
	 Jo/3nP3mnH7lbIagsq1gP2glq5Ly8DQOUE328+NMQ12g0bDY8CWw6z/viY6sHp7h+YGoZ
	 wVU2CDQDManez+7slxFMGVjJTQIBVv5BomEo5WXf+IZhXCaxlYS3kIfeoWcPiIxLN0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
	b=HxGcJYQHkZ/dda/JKGWV5CwwpgdXfIWJjcOYs3B58AgQhCA7VwqwppBO5dMx88CwfeH+
	 ZJCyK/aKqGt4FTPquC9wTxbjbvCsG6x7z1P8fcACitrxoBRKejrJT5nV7kcFTtEO+ddUS
	 Pa+eLa3cGJtX68PDtOWcnYVIS6YbbZkzCT6ofY9DFTE4hj/I4k3Y+4mk5UAiS3AvhK+Ym
	 qPUccBbvn6s+Pv2OUpPRNLgfk6kDoHiUwTEpEuTM7nFlAiRJ9NsSXv7FKHjbutcSYRo1w
	 XHAXkzAQKFxisvrr7ufUP8w0Xdt5KB9GXLZaSUSaHzCoxpRfwqqU/dH0ffMUTr1XyYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ho7/sIBI";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CD9606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CD9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho7/sIBI
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so56892375e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762757; x=1799367557; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
        b=Ho7/sIBIAMIcDIiSZK2RTt9IPdTczyIhmx4I2PgH/Fy8Hw4vgVV06T4ZT24aq9oGPc
         u4fmX9emSO7mChVePn9jj3XA3NOqAhHv3+hM4EuLVaQgYBt3iqDj6bhnYxefA3FJQx7k
         ikqYfYWzqHJYMm+gDB1u1a/LrjQ0zWEUQygDURZbvHDL3lC8QXYJLqv27Ue6KSzDdUtu
         QgRkmTcFa8Jn9/lWV78XZnut5wnmC4d54wpGxLzdoUoBX1miW1kQZpAp4NacqE881KAu
         WPuB4fBtn6l+LzE+9e5pJAAW4lz+cLrVyFtP1kGOH/lG//ruwi1pMwqlX7nbzHXg9Q8a
         tLWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762757; x=1799367557;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
        b=IYFuaub6gTYvNmQOvlH7gnU4dzkUzT97B5Tiks3Y/VjNOyRwB7mv0/tTWTdqp6uMft
         6f9hp8VWJrfqDl1/dP8RggxejhPMywj+QMtlN+wVrmEWVGu0So2QmcokLCWWPJ4GB1q7
         hidAw+Nm2tLHc8e5ZlpfZ6Xn0PD7i9ksM+cgh3UTtKfZN6oCWbDvySoin/mD1L3w+jEr
         Xukwpn1GEMxN8tKdFwQr+gTnRNKBvVbv2Fuo3l7pmi+WJOHefw4aUtie5RZDQw//M14Y
         y04LUK9X2Itggwv9GygQil0fldS7bR7acrOzGuNogXX/g35I1uPDXlOKFj+7Ch5pdAxE
         BEkQ==
X-Forwarded-Encrypted: i=1; AL+hErGtFnq0jtRbWWL72RZC7AXXIcOLA1jcymerXg5q8ho+Po56RO3v2Q/Lre/z2007QLsoZSY0EgE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLNWQv+kNXOryUgcnlC797nf0WaZx7+Jq7K36PFelZHBTSJ6jd
	sx4g1l/gCT9SeneE6HK9kTAzuUwvuS0aWNpA87fAvhsWrm1Nb7/Wj07KI0rfNi0H
X-Gm-Gg: AZFdTZdkSaY4bzENSmcef4UQXJ/a6AbqqQUeEW3AvylV0FlY/hXeKMxZOUrY4yoP2QP
	RONPLU//FZI7KsXwPw9NumK7cs1736hQjrm8sl1PB/e4TO+LUaLEiOLhHuq6DYEkMYEfe90igLV
	YcNguXLND5p1grN9KPvZQ02zxVZvIbAyG/hq4IyByYnvac2hmsPQjKqtP9kAAVTlJRIj5/BqJJd
	lTBI1RJDaJJWrIi7Wmv7s+wZl7+whvzCXJAhS+//LQtLQOH7nAKzhgzZTfUmhgAt3hYH40nUGZU
	qEabslfx768cGv0YzNiMb7a+0FNhaa0bSpyeYD9IqvYYhrKcx1Mbckn8LFl5BoNHmHfXaLEMIac
	BfB51zHHwpsoRGcNIBsC8FctjCuecJcItsW6YjH2jEdUHhZ8yDlbcwAzXvc9eJMKYDGfdntIwyM
	SCQGIeH4+kMXNyq2jMYGbcQOsDdFdqeIRcQu7ACi/6O/vhGJdTALDGTRsG792pFeduVc+vtVS+q
	qGQI+5Iv/dPLSlCVpha0M+vU01d5Ium0qAskFvo/Ie8vwzCGMH1F8UxtYXIrvUeAR91pMMkSSaj
	Tz2Wtryx3x6XUrA7beTi9UdryfmOclNymRj1fsEePj/94ZK0EbIUTmBX0g==
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr500969475e9.2.1798762757161;
        Thu, 31 Dec 2026 16:19:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm999902205e9.6.2026.12.31.16.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:16 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:10 +0300
Subject: [PATCH] drm/vmwgfx: Check the remaining size before reading a
 command header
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
Message-Id: <20270101-vmwgfx-cmd-header-v1-1-971d4ec1055a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrB3opFCkVykuzORXR9BKUq0g3
 t3YLr/FezslREOiZ7FTxGrJ3lOGlAVp30wd2EI2uZt7iLsLr+O3azfWMXCPJiCyh4OIqtcKlLs
 5orXt93zVf6fFD9DPNaLjOAGe0h21dQAAAA==
X-Change-ID: 20261231-vmwgfx-cmd-header-be2e11ccbc8e
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762755; l=2854;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=+4Ki9ATZ39XcD93q15v3uvUGhCjRrzzsGG9V2byV5L4=;
 b=u1ZpZf/SOaBoYIzv2BATfaIj1U0Js5v5jgcX2///U+B3K4jjPyVL2dIqeO6ujSlbvQq5Fvsky
 LrN7QUy/RNODtJppHkz4c0uFoMXeW2rz30itzIaRZuXHyNmCirJHiP6
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

vmw_cmd_check() reads the first u32 of a command, and for 3D commands
the 8-byte SVGA3dCmdHeader, before it knows that many bytes are left in
the batch. The size check only comes after header->size has been read.

Without a command buffer manager (e.g. on a device that lacks
SVGA_CAP_COMMAND_BUFFERS), the batch is copied into the command bounce
buffer, a vmalloc() allocation of cmd_bounce_size bytes. With
command_size equal to cmd_bounce_size (32768 the first time), a batch
whose last command leaves only 4 bytes, e.g. a PRESENT_READBACK with
header.size 32756 followed by one word >= SVGA_3D_CMD_BASE, makes
vmw_cmd_check() read header->size past the end of the allocation, into
the vmalloc guard page. A batch that ends with 1 to 3 bytes reads the
command id itself out of bounds. DRM_IOCTL_VMW_EXECBUF is available on
render nodes, so on such a device any user with access to one can oops
the kernel this way.

Reject the command when fewer than 4 bytes remain, and a 3D command
when fewer than sizeof(SVGA3dCmdHeader) bytes remain.

Fixes: fb1d9738ca05 ("drm/vmwgfx: Add DRM driver for VMware Virtual GPU")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Based on current mainline (f69035c81d). No reproducer was run and I have
no VMware host without command buffer support to test on. Build-tested
with LLVM=1 W=1 on x86_64.

Zack's 06069d6d65 ("drm/vmwgfx: validate command body sizes before parsing")
covers the per-command body sizes; this is the header read in
vmw_cmd_check() itself, which happens before any of those checks.
---
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
index 435425f1ad..8c70263998 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -3885,11 +3885,20 @@ static int vmw_cmd_check(struct vmw_private *dev_priv,
 	const struct vmw_cmd_entry *entry;
 	bool gb = dev_priv->capabilities & SVGA_CAP_GBOBJECTS;
 
+	if (unlikely(size_remaining < sizeof(uint32_t))) {
+		VMW_DEBUG_USER("Truncated SVGA command.\n");
+		return -EINVAL;
+	}
+
 	cmd_id = ((uint32_t *)buf)[0];
 	/* Handle any none 3D commands */
 	if (unlikely(cmd_id < SVGA_CMD_MAX))
 		return vmw_cmd_check_not_3d(dev_priv, sw_context, buf, size);
 
+	if (unlikely(size_remaining < sizeof(*header))) {
+		VMW_DEBUG_USER("Truncated SVGA3D command header.\n");
+		return -EINVAL;
+	}
 
 	cmd_id = header->id;
 	if (header->size > SVGA_CMD_MAX_DATASIZE) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-vmwgfx-cmd-header-be2e11ccbc8e

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

