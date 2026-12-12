Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086931;
	b=T/wGJSb+hmGnddtZT8AmMSLpoN00b5nC13myc88b10vLrFiIbWo7/Kzku3kY1Hr3uy7w
	 AIRP67j+UDwoIEL8H9EncnlcTJ89S1bgJ5/ecoKMKC7VANQHVuFkVWP7ArIKYwzAbSIa+
	 sty5KUHAr5/kl6J0Dvlz+5vYgXALTeJd8fWSrIx4M2aoLciHVQ8W/w5Wfp0KTWC9orQJB
	 GpCtifMuwR9t5EkLZxUkgN232/NsBzYtwiQ8H4CAydNJc3tEnQHX1NZWG98XCgrEuqpNZ
	 xEBVxi+W+NpxfJWOoJdlOqpDrdnN/pNBAfwj1QMLjYBpWFP7OZT44k76iXYBVl6H3rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086931;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9MTJSnOIkKhoRDuuwJ4ikfxvTYxt6EVrWKAxGOopRvA=;
	b=pVT5IbppbZVgMS2P52Ed9bMmRDlrSwNjsE/6hAB4BLKhA+3IrLxn8ztLvEOXDws5zYxL
	 29zFCCtnFMn/DYEE0PBSnjBh9sYtVEK5pmrIvLpjVRAXEk0fRCft4Q5GHSbE7AR0cZu7d
	 IIyUe9OiWsnV5L9gOQ/6S4aGpbI56uQy6PZYZt2xx/NR4bQEx8iaYkUDE381T86oJ7dya
	 VgFplO1iV7SguNBrt22PvO/Q87PUCGExU7adMcF9w2wVvNFl/3lQnjm7IOWxe4z17B8EQ
	 64uhQU8lrnCmDnDShYnUDAHnvmYDzBTa0YdqYBqc7CFUBhiLWVuXf2VqNibib18LoEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Gt0biq8A;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2265606A325;
	Sat, 12 Dec 2026 14:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2265606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Gt0biq8A
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b04f566;
	Sat, 12 Dec 2026 22:48:45 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] media: mali-c55: set stats->mali_c55 before video_register_device
Date: Sat, 12 Dec 2026 22:48:41 +0800
Message-ID: <20261212144843.3796806-3-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26aba518b03a1kunm5859d69d120598
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHR1PVkwfHk4YGE0dTUlDTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Gt0biq8AsV0Wu8rkM1FCkHGJ1BCdN6P1sxC4Cak1Fwk6H38lLh9DzDwyFEG6fYG5m00UitEyYCU2KZi5+hzrI0w2JHns7xQfGGqkHt92eobOT8oUlJRm6HQiK4uaAEeYbI+QhoAAl4K2rZL8kZGvk04FIAKl8h58l5B1KNsXno0=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9MTJSnOIkKhoRDuuwJ4ikfxvTYxt6EVrWKAxGOopRvA=;
	h=date:mime-version:subject:message-id:from;

mali_c55_register_stats() calls video_register_device() before assigning
stats->mali_c55, so the 3A statistics video node is published while the
pointer that the stream-on callback dereferences is still NULL.
video_register_device() creates the character device and the sysfs node
inside the call (cdev_add() and device_register() in
__video_register_device()), and its lock is released before the function
returns, so a local user can open /dev/videoN and issue VIDIOC_STREAMON
between the two statements.

mali_c55_stats_start_streaming() reads stats->mali_c55 and passes
mali_c55->dev to pm_runtime_resume_and_get() before doing anything else.
With the pointer still NULL this dereferences address 0:

 BUG: KASAN: null-ptr-deref in mali_c55_stats_start_streaming+0x3a/0x140 [mali_c55]
 Read of size 8 at addr 0000000000000000 by task repro/89
 Call Trace:
  <TASK>
  mali_c55_stats_start_streaming+0x3a/0x140 [mali_c55]
  vb2_start_streaming
  vb2_core_streamon
  vb2_ioctl_streamon
  __x64_sys_ioctl
  </TASK>

Assign stats->mali_c55 before video_register_device().  No failure path
needs to undo it.

Fixes: 5d1f7403d681 ("media: platform: Add mali-c55 3a stats devnode")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a 7.4-rc6 KASAN+LOCKDEP kernel with a virtual mali-c55
platform device and a kretprobe widening the window after
__video_register_device(): before the change, 3/3 runs of the unmodified
module hit the KASAN null-ptr-deref above during VIDIOC_STREAMON; after
the change, the same trigger returned -ENOLINK and no warning was
logged.  The patch was also built against v7.3 (c03c1a14507d) and
v7.4-rc6 (292ac9b693fa) sources with W=1 and default options: 0 warnings,
0 errors; checkpatch --strict clean.

 drivers/media/platform/arm/mali-c55/mali-c55-stats.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-stats.c b/drivers/media/platform/arm/mali-c55/mali-c55-stats.c
index a9c28b090b2a..21f74716e016 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-stats.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-stats.c
@@ -308,6 +308,8 @@ int mali_c55_register_stats(struct mali_c55 *mali_c55)
 	vdev->vfl_dir = VFL_DIR_RX;
 	video_set_drvdata(vdev, stats);
 
+	stats->mali_c55 = mali_c55;
+
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		dev_err(mali_c55->dev,
@@ -315,8 +317,6 @@ int mali_c55_register_stats(struct mali_c55 *mali_c55)
 		goto err_release_vb2q;
 	}
 
-	stats->mali_c55 = mali_c55;
-
 	return 0;
 
 err_release_vb2q:
-- 
2.43.0

