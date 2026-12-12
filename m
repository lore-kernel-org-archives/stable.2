Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050322;
	b=VFAdziIKR9zGMWM1C6A4a7LoA1dyy3A1v5mal0wG0D5OLooaRi63Y/ByXGMTpTUt1bsE
	 L9v1S+aNa916IgpgOwXaBsSSeUiKhfeaNgRiwW5uDQB5JsC45VZXxU4IPqtWZdfiRqho7
	 0rvJGqvoE8lX1m0d7P+u6MpgNH2zcbq4t4BEjf36Ld2saeGne4eE4lGR1Ftxrby89I6GP
	 Xf+46C2t908baGFpSEsyQc4aCqVqDFU68t3jP8KMqfzkKVvwfEI1GLcoS3J+lCmom8Eby
	 JPpYVL9HK7zs8dt9Z/1oLZwBBt77H0NGQHMeaN72Z0hEWCOePtYHE9dRWww7hHvvvHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050322;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=yTXg50sgfH17FvnbvJVD2O9nSbHsawnUPsgGPDesAec=;
	b=khzxlgyjBFZazsnmbNiAHgbcqDAeAxpuRzgnumSOycR1C+B6a8GQhhhe9gVDjpWBzjGp
	 OcW+PQ81YPzfu3TniA6qdAD1nohEeC6WTsPtPqzg6q8xJj4HiR8ejyfzuBdVK6AMOpO8M
	 I1Qhv5Jr1i2atfdD4DDv/zruOm6kXTGug94IwiEdRgpwtkHUrWqUatmafaj0ZuyV+YfeT
	 3+SDds1YiPjRGp4eiYQDi6XGLzbaO5i4KFnAoOMv7LzYhjBF6REYhEkTgZ73citqv1k6o
	 dJovpqO6rEt95mlu/80IMIKPkaRZrCVs6Ji+hsfM6Bv//vJILjiz695sjTjuHhAqQFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="di8H/UHN";
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EA94606A31A;
	Sat, 12 Dec 2026 04:38:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EA94606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=di8H/UHN
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa16a98;
	Sat, 12 Dec 2026 12:38:37 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: rcar-isp: set driver data before video device registration
Date: Sat, 12 Dec 2026 12:38:32 +0800
Message-ID: <20261212043833.2932630-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688bba1503a1kunm6b714139103279
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTBhIVklKSB4fGBpJSBhOTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=di8H/UHNEecl6fLl8ugVE1hAVIg2gLIeWXndHqq5jK7V0SPeilvyZqCgj0WrL99cL2DcnoEFGJ4l8m9+d2y34DOuSUb8jpqTiV9hRwkiomWrAnfnk0EA10z8BE0NkPYfjE+tLV7+hAa+axE7UGluRL+d+Z8QzsnyzTTggUHo1O4=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=yTXg50sgfH17FvnbvJVD2O9nSbHsawnUPsgGPDesAec=;
	h=date:mime-version:subject:message-id:from;

risp_core_io_create() calls video_set_drvdata() only after
video_register_device() has returned. The device node becomes usable
for open() inside __video_register_device(), as soon as the
V4L2_FL_REGISTERED flag is set and videodev_lock is dropped, which
happens before control returns to the caller. An open() arriving in
that window makes risp_io_open() obtain a NULL driver data from
video_drvdata() and pass it to mutex_lock_interruptible(&io->lock),
causing a NULL pointer dereference.

Trace from a v7.3 KASAN kernel with the unmodified module; the
registration-to-drvdata window was held open by a test module so an
open() could land in it:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000060 by task cat/87
 CPU: 1 UID: 0 PID: 87 Comm: cat Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  risp_io_open+0x3c/0xb0 [rcar_isp]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  do_file_open+0x17c/0x2a0
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000060
 Oops: 0000 [#1] SMP KASAN NOPTI

0x60 is the mutex magic word of &NULL->lock: io is NULL and lock sits at
offset 8 of struct rcar_isp_core_io.  On a kernel without KASAN the same
read faults and the opening task is killed by the Oops.

Move video_set_drvdata() before video_register_device(). The value only
depends on the io argument and fields initialised earlier in the
function, so it is ready at that point. If video_register_device()
fails, the stale driver data is not consumed: risp_core_io_destroy()
returns early for devices that were never registered.

Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a v7.3 QEMU guest with KASAN and lockdep, running the module
built from the unmodified driver source: an open() landing in the
registration-to-drvdata window (held open by a test module, as described
above) reported the trace above in 4/4 runs; with this patch applied the
same trigger produced no report in the negative-control run.  Builds
with W=1 and with default options before and after the patch with no new
warnings.  The patch applies to torvalds/master b83b037f934ea2bc
(git am) and checkpatch.pl reports no issues there beyond the missing
Signed-off-by, which the sender adds before sending.

A reproducer is available privately on request.
 drivers/media/platform/renesas/rcar-isp/core-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-isp/core-io.c b/drivers/media/platform/renesas/rcar-isp/core-io.c
index b60b91f43d42..310861ddcd58 100644
--- a/drivers/media/platform/renesas/rcar-isp/core-io.c
+++ b/drivers/media/platform/renesas/rcar-isp/core-io.c
@@ -967,14 +967,14 @@ int risp_core_io_create(struct device *dev, struct rcar_isp_core *core,
 
 	vdev->device_caps |= V4L2_CAP_STREAMING | V4L2_CAP_IO_MC;
 
+	video_set_drvdata(&io->vdev, io);
+
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		risp_io_err(io, "Failed to register video device\n");
 		return ret;
 	}
 
-	video_set_drvdata(&io->vdev, io);
-
 	v4l2_info(&core->v4l2_dev, "Device registered as %s\n",
 		  video_device_node_name(vdev));
 
-- 
2.43.0

