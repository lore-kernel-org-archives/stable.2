Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732959;
	b=iOSUtFnOqfYMhdJp2BV4PM0MFFgxIgPTOxSX0jyATbhPkGw6I/eceqkpV2UMnSBBLOpC
	 94moEm4paKmS7o0x0qIDfOaPIh9POrXoo2fGaYdDc5aOHZWreRp+SfBAZMcu/haTgNk17
	 bdcothHVSAugKMPIobxwchl0PUey6XI2/Dx2JnVHfBXnKPGVGoSq5mWlnHwuHVhOmy0o3
	 MhS+8iUAakDZ+JVO1a1WLukdFpfT3yNx7xCfwlPcW2Rzz6jdSJ0fZGy1R/AWy70G++k8q
	 jDBhjm9NB2gd+A8mX8QjScHE0fAcSZN35nK1TqMemoGcZlPDIjDp9bu71BmBPTtetjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732959;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=4eB3or8b46SSDSVqpM6l5RptBzzQkNvXoTGq2UT47Mk=;
	b=gtjFjUz69/htt5YwgamjfV4WYDr/DasFmFlNGs4vWfIAhbUSmgQYy7z7PoYYackiRVdG
	 835JbVp9ix6I9/376tFuaLhBaW3Qt3vCpsuxOm+rPwFax3tdqMxoUwedS4HJ8xVG5b8Hx
	 DP8T0T7bV9U03V2dfn5G2O2fWy4L87aguvaz51t3rZBwMrf9SgzB4ivfREdkJxOWs3udi
	 tM7BusLkX+NqbcdfhyTpHz4C3uApHFTQhDBkMDSUN882fMV+0NVzjjXodIGfmn79r29sE
	 guEu8IFbeOn7aWk1DnSVn7m7bERnD/oPfHH6ws482fHCs6hTAhjCaKf5vYpYYsnFacA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cxW0bNFl;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DD0606A68D;
	Tue,  8 Dec 2026 12:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6DD0606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=cxW0bNFl
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a07a31;
	Tue, 8 Dec 2026 20:29:13 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=us-ascii
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH] media: mediatek: jpeg: set drvdata before
 video_register_device()
Message-Id: <EDB16F7B-DEBB-4AD1-B960-F93E369B4388@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:29:03 +0800
Cc: Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Bin Liu <bin.liu@mediatek.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a1256003a1kunm75e8e7f7164c6c
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZH01JVk0fSR9ISUhKTEpOQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=cxW0bNFlUVTKrHk9iUlPMcI5PzJPz7nYTBUOBZq2drc2zquDnUGGvDPO77W9701COoU8NxZAHGZ3WDUIzWE8qFfgUkabrh+sthrHIunsylfSKq46zpEszYv9m+koK5uBVG3w2tw7ovC+hc671JbmNBQ2gst1bWzj7Jrt3RWflnQ=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=4eB3or8b46SSDSVqpM6l5RptBzzQkNvXoTGq2UT47Mk=;
	h=date:mime-version:subject:message-id:from;

mtk_jpeg_probe() registers the video device before it stores the driver
data: video_register_device() is at
drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c:1374 and
video_set_drvdata() at :1380 (master 292ac9b693fa).

Once video_register_device() has returned, the new /dev/videoN node can
be opened and mtk_jpeg_open() runs with video_drvdata(file) still NULL
(:1149).  It allocates the per-open context (:1154) and then calls
mutex_lock_interruptible(&jpeg->lock) (:1158); struct mutex lock is the
first member of struct mtk_jpeg_dev
(drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.h:217), so with jpeg
NULL the mutex pointer itself is NULL and __mutex_lock() faults while
reading the mutex.

Trace from a v7.3 KASAN test kernel with an unmodified mtk_jpeg module
built from the same source.  The open() came from a second CPU while the
probe thread was held for 3 s right after __video_register_device() by a
kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000058 by task cat/92
 CPU: 1 UID: 0 PID: 92 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  mtk_jpeg_open+0x78/0x5e0 [mtk_jpeg]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000058
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x58 is where the lock->magic !=3D lock check in __mutex_lock() reads =
the
mutex (kernel/locking/mutex.c:625 of the test kernel).  Without the
mutex debug options that check compiles out and the same call faults on
the first read of the mutex, lock->owner at offset 0 in the trylock path
(:111); either way the opening task is killed by the Oops.

Store the driver data before the video device is registered, so that an
open() always finds a set up mtk_jpeg_dev.  video_set_drvdata() only
needs jpeg and jpeg->vdev, both set up earlier in the probe, so moving
it above video_register_device() changes nothing else.  If the
registration fails, the error path at
drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c:1390 releases the
vdev together with the driver data, so no additional teardown is needed.

Fixes: b2f0d2724ba4 ("[media] vcodec: mediatek: Add Mediatek JPEG =
Decoder Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/mediate...g/mtk_jpeg_core.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
mtk_jpeg module built from an unmodified v7.3 source: an open() of
/dev/video0 from a second CPU while the probe thread was held for 3 s
right after __video_register_device() by a kretprobe test module
produced the report above in 3/3 runs.  With this patch applied the same
test gave no KASAN report or Oops in 1/1 run, and the device registered
normally once the probe continued.  checkpatch --strict is clean.  The
probe order is the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c =
b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
index d147ec483081..b37ade38e66a 100644
--- a/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
+++ b/drivers/media/platform/mediatek/jpeg/mtk_jpeg_core.c
@@ -1371,13 +1371,14 @@ static int mtk_jpeg_probe(struct platform_device
 	jpeg->vdev->device_caps =3D V4L2_CAP_STREAMING |
 				  V4L2_CAP_VIDEO_M2M_MPLANE;
=20
+	video_set_drvdata(jpeg->vdev, jpeg);
+
 	ret =3D video_register_device(jpeg->vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		v4l2_err(&jpeg->v4l2_dev, "Failed to register video =
device\n");
 		goto err_vfd_jpeg_register;
 	}
=20
-	video_set_drvdata(jpeg->vdev, jpeg);
 	v4l2_info(&jpeg->v4l2_dev,
 		  "%s device registered as /dev/video%d (%d,%d)\n",
 		  jpeg->variant->dev_name, jpeg->vdev->num,

