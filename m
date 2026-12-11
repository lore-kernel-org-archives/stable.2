Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991938;
	b=ZGvoQDWK5pgG6rcRG4vMjTzFAl1WWWVOM6PYsJcNFdeodufJVNlmnD3CAj/3aO6A0r9W
	 Tb2g5TpMWqZSOydE9Y9EjQSxqh+dzOEN1wOCmFQ8B1cwsjhuyFFQuHcj3gMsVP6nIj5Mo
	 rSla68zJR5yJbnrCi2SEe8I6RnA3rJw9Jm8Bns7a0LGmGXQ+kw0cbVTbziX4HvT+gO20I
	 DmVkQGqW+KDfW+Un7Rbl55/3MD8OoHRPwUtSuhem3N8XXif171UWFsK+WQBlY3yXLgr/C
	 zhQ1CyuOETihpNEXI3+IRbc/iJlisC/7R7Z0a8+IFp9huRGZhaj0AWzbo0nOt4YQ9qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991938;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=ImZcpng6QEzZXERXrggQOrpZjNUqUweBLuxIfkjWtcs=;
	b=F+gQJUbGDVaNJTMfwF1OH402v5GXjkIEU9jRKhQoEs/Xgpdg+zTlTELQlNVgkhm0dvgI
	 XOs0xz6m/2n67fuVoz6Kpcb+hRfvmjkTR/x+XrLgzO3Kmd3tKphdRtfqdPiNqZxkXqi4q
	 pr4oQAAMdM1z8+ytpZFFE670q7GS0sjIOmv1xPsXt38R8PuPRr9P+GsnYg1YSXNl99xuu
	 FqoKpysMnKTjgkOusczOEHtgmSDrs++yOo/DcyBi+PRoUQ46YmKdSdNcWnz7iT5RhrEP3
	 RLO7nT7SKQ/F6MIek4mLcSJFsArZ0FcXF1kDSHDAs7yPp2hqq7CRMdcfonX10c/8dwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hSEr3Eix;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DD9A606A31A;
	Fri, 11 Dec 2026 12:25:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DD9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=hSEr3Eix
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709bc1fa5;
	Fri, 11 Dec 2026 20:25:30 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Melissa Wen <mwen@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] drm/v3d: initialize the core count before the IRQs are armed
Date: Fri, 11 Dec 2026 20:25:26 +0800
Message-ID: <20261211122527.1170941-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <sashiko-outbox-263053@kernel.org>
References: <sashiko-outbox-263053@kernel.org>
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
X-HM-Tid: 0aa26510d08a03a1kunm63f64abadbd70
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHUNJVkgdSUtIHkxDTEtIGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=hSEr3EixQuIXNn0hZUSmL6/9OhL5PM2WL53vKWXaB4LKgFMvhUyWtLT8lXxTomvfoHMkC4X2RFhDkQsouFt5Qd9TzQlQZ1BV4F1szNUgEMJerdUQ7GiW2aEpAav6uu2vCj9ZBwVo+ul2HOSbtS85/Uhh3PlyjQRFSiSnDX+bPJM=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=ImZcpng6QEzZXERXrggQOrpZjNUqUweBLuxIfkjWtcs=;
	h=date:mime-version:subject:message-id:from;

v3d_platform_drm_probe() registers the interrupt handlers before the
device is powered, so a shared interrupt delivered while the GPU is
still off runs the handler on unpowered hardware.  Moving the request
after pm_runtime_resume_and_get() is not enough: the first
v3d_irq_enable(), executed from v3d_power_resume(), runs with
v3d->cores still zero because the field is only assigned from
V3D_HUB_IDENT1 later in the probe.  Core interrupts are therefore
neither cleared nor enabled, and a latched core interrupt can reach
v3d_irq() and dereference queue->active_job once the handler is
registered.  Under CONFIG_PM=n the error paths also leave the
manually resumed GPU powered while the MMU page tables are freed.

The crash seen when the interrupt arrives during the window:

 BUG: KASAN: null-ptr-deref in v3d_irq+0x22e/0x670 [v3d]
 Read of size 8 at addr 0000000000000128 by task insmod/79
 Call Trace:
  <IRQ>
  v3d_irq+0x22e/0x670 [v3d]
  __handle_irq_event_percpu+0x115/0x430
  handle_irq_event+0x59/0xc0

Read the identification registers before arming the IRQs, run
v3d_irq_enable() again with the real core count, and suspend the GPU
on the error path when runtime PM is disabled.

Fixes: ffd7371ed417 ("drm/v3d: Allocate all resources before enabling the clock")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/gpu/drm/v3d/v3d_drv.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

V1 -> V2: Read V3D_HUB_IDENT1 and set v3d->cores before the IRQs are
    armed, run v3d_irq_enable() again so the core interrupts are cleared
    and enabled with the real core count, suspend the GPU on the error
    path when CONFIG_PM is disabled, and point Fixes: at the commit
    that moved v3d_irq_init() in front of the power-up.  Suggested by
    the sashiko review of v1.

Link: https://lore.kernel.org/r/20261211091933.557855-1-yuanfuxie@stu.pku.edu.cn

The v2 module was built out of tree against 7.4.0-rc6
(292ac9b693fa) with the DRM scheduler module from that tree and a
tree-out drm_exec module; the only modpost warnings are the four
drm_exec symbols resolved by that module, and a W=1 build is otherwise
clean.  The same forged v3d platform device was re-used: core0 INT_STS
is pre-seeded with V3D_INT_FLDONE, v3d_irq_enable() clears the modeled
status, and one interrupt is injected after v3d_irq_init() returns
(window held for 1 s).  With this patch the injection reads
intsts=00000000, the handler returns IRQ_NONE, the driver reports
"Initialized v3d 1.0.0", and the guest powers off cleanly with no
warning.  Reproducer available on request.

diff --git a/drivers/gpu/drm/v3d/v3d_drv.c b/drivers/gpu/drm/v3d/v3d_drv.c
index 8d914dbc3315..728414ad5f23 100644
--- a/drivers/gpu/drm/v3d/v3d_drv.c
+++ b/drivers/gpu/drm/v3d/v3d_drv.c
@@ -368,10 +368,6 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 	if (IS_ERR(v3d->clk))
 		return dev_err_probe(dev, PTR_ERR(v3d->clk), "Failed to get V3D clock\n");
 
-	ret = v3d_irq_init(v3d);
-	if (ret)
-		return ret;
-
 	v3d_perfmon_init(v3d);
 
 	v3d->mmu_scratch = dma_alloc_wc(dev, 4096, &v3d->mmu_scratch_paddr,
@@ -436,6 +432,12 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 	ident3 = V3D_READ(V3D_HUB_IDENT3);
 	v3d->rev = V3D_GET_FIELD(ident3, V3D_HUB_IDENT3_IPREV);
 
+	v3d_irq_enable(v3d);
+
+	ret = v3d_irq_init(v3d);
+	if (ret)
+		goto runtime_pm_put;
+
 	pm_runtime_set_autosuspend_delay(dev, 50);
 	pm_runtime_use_autosuspend(dev);
 
@@ -456,6 +458,8 @@ static int v3d_platform_drm_probe(struct platform_device *pdev)
 	drm_dev_unregister(drm);
 runtime_pm_put:
 	pm_runtime_put_sync_suspend(dev);
+	if (!IS_ENABLED(CONFIG_PM))
+		v3d_power_suspend(dev);
 gem_destroy:
 	v3d_gem_destroy(drm);
 dma_free:
-- 
2.43.0

