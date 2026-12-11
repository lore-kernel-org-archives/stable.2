Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002656;
	b=dyR+775Io/+jVo+X4i+Cswmh/xmVNx0tSGxdH07v2M5khdIHkaizjEUrn1hz9ZDuIZxH
	 zcr7i5DjXGf7ylBl6rlw9fFw/VMWIslqAunIAQIdfUW7iIOlaNy9rTGxQJSuDVo5hDK67
	 UX6zNnwpXkq4bRSrcb3YoXcLUVr7kPyFyhbbonh4V2NutOj2GhwQmv5RlEfv3xgbElJ45
	 8FY11T6Hw3ZdHK5RdXBqyr8ROmpZPZ50JSzZEPPhApVPBug9z91kMazBeJCTEcubQYOgv
	 vwOu11YDCL9CHkPV1UN7vH6gJnQ2j2tRofwW2v6P5ku8X677jrbt+q29VK1G8ob5DpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002656;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=OQEAdKXi8D1IukuShTR64YLEMBoV92d90MOuL5l/3Io=;
	b=WoDgJEVCBxIIOtUdwCjiVBTgbpyxv6uj++Q5PJpTJ6HOwGvIMAISW2CCGzuUirmt1SYy
	 NQd4PAYdL+rbYJyrpx4C+2+Ne4ZXO9PaM2YecpbGSNGjwaT3vinZcjpPpFmQKu8feh5Sg
	 A2HELOVi6fo3r7PsF5HIMLNdc8ra4M9mWriEnWCZjIipKiHKo4ibHTHIvZwhviKyr16cG
	 3YHWYJlwu6SlUupv3Zrgem9GgBtjGCXCE9BBTptZgVLJODwlekh+WGRA+/6SWTB89Up3v
	 SGhtHGpYOdRLi9C98EdTxWiJf/eiLQ4BazZUH3RzentM7ypDtXeow6xuQllEStm1Z2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UQsvmK1I;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8704F606A329;
	Fri, 11 Dec 2026 15:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8704F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=UQsvmK1I
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 709f23570;
	Fri, 11 Dec 2026 23:24:10 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org
Cc: Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: tegra-vde: init m2m before registering the video device
Date: Fri, 11 Dec 2026 23:24:08 +0800
Message-ID: <20261211152409.1718101-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa265b4649903a1kunmadcb1d31e3e08
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEMYVkhJTRoYHUhDGhlLSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=UQsvmK1IaNs8jLdKSu+wsdsfa057mbJzIuiNnBZJazBaTmagzGlGy4KCHo2Sbci1dAxeJOYsVTpVQiXwZ/0KtHRR0nekmdjkbMVKBSCr482UjkqpiS/5gSPgt7Ainlzu/8JKBOKZKkc2BJrqcdpigzJEj0dPsDWjALsZYjJSpEA=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=OQEAdKXi8D1IukuShTR64YLEMBoV92d90MOuL5l/3Io=;
	h=date:mime-version:subject:message-id:from;

tegra_vde_v4l2_init() publishes /dev/videoN with video_register_device()
before vde->m2m is initialized by v4l2_m2m_init().  A user can open the
new device node in that window.

tegra_open() calls v4l2_m2m_ctx_init(ctx->vde->m2m, ...) with m2m_dev ==
NULL; v4l2_m2m_ctx_init() only stores the pointer and does not dereference
it, so the open succeeds.  When the file is released, tegra_release() ->
v4l2_m2m_ctx_release() -> v4l2_m2m_cancel_job() takes
m2m_ctx->m2m_dev->job_spinlock, dereferencing the NULL pointer.

Move v4l2_m2m_init() before the media/v4l2/video device registration and
release the m2m device on the error paths that now sit after it.

Trace (v7.3, opening and closing /dev/video0 during the window):

 BUG: KASAN: null-ptr-deref in range [0x230-0x237]
 Oops: general protection fault, probably for non-canonical address
 RIP: 0010:kasan_byte_accessible+0x15/0x30
 Call Trace:
  <TASK>
  __kasan_check_byte
  lock_acquire
  _raw_spin_lock_irqsave
  v4l2_m2m_cancel_job
  v4l2_m2m_ctx_release
  tegra_release
  v4l2_release
  __fput
  __x64_sys_close
  </TASK>

Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/nvidia/tegra-vde/v4l2.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)
Tested on Linux v7.3 (KASAN+LOCKDEP debug build) with a kick module that
calls the unmodified tegra_vde_v4l2_init() and opens/closes /dev/video0 while
video_register_device() has returned but v4l2_m2m_init() has not run yet:
before this change the close crashes in v4l2_m2m_cancel_job() (KASAN
null-ptr-deref), after it the same sequence completes with no report (3/3).
Builds with zero new warnings (default and W=1); checkpatch --strict is clean.


diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index f2ca1c7ed9ba..f74b356bed5f 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -946,31 +946,34 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 	if (!vde->wq)
 		return -ENOMEM;
 
+	vde->m2m = v4l2_m2m_init(&tegra_v4l2_m2m_ops);
+	err = PTR_ERR_OR_ZERO(vde->m2m);
+	if (err) {
+		dev_err(dev, "failed to initialize m2m device: %d\n", err);
+		goto clean_up_media_device;
+	}
+
 	err = media_device_register(&vde->mdev);
 	if (err) {
 		dev_err(dev, "failed to register media device: %d\n", err);
+		v4l2_m2m_release(vde->m2m);
 		goto clean_up_media_device;
 	}
 
 	err = v4l2_device_register(dev, &vde->v4l2_dev);
 	if (err) {
 		dev_err(dev, "failed to register v4l2 device: %d\n", err);
+		v4l2_m2m_release(vde->m2m);
 		goto unreg_media_device;
 	}
 
 	err = video_register_device(&vde->vdev, VFL_TYPE_VIDEO, -1);
 	if (err) {
 		dev_err(dev, "failed to register video device: %d\n", err);
+		v4l2_m2m_release(vde->m2m);
 		goto unreg_v4l2;
 	}
 
-	vde->m2m = v4l2_m2m_init(&tegra_v4l2_m2m_ops);
-	err = PTR_ERR_OR_ZERO(vde->m2m);
-	if (err) {
-		dev_err(dev, "failed to initialize m2m device: %d\n", err);
-		goto unreg_video_device;
-	}
-
 	err = v4l2_m2m_register_media_controller(vde->m2m, &vde->vdev,
 						 MEDIA_ENT_F_PROC_VIDEO_DECODER);
 	if (err) {
@@ -985,7 +988,6 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 release_m2m:
 	v4l2_m2m_release(vde->m2m);
-unreg_video_device:
 	video_unregister_device(&vde->vdev);
 unreg_v4l2:
 	v4l2_device_unregister(&vde->v4l2_dev);
-- 
2.43.0

