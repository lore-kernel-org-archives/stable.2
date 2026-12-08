Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745772;
	b=qTQfjSUvxeas5VOtGJSh3TcNqWSKbFlQswzcQXeXhqzXOhamgY9GP9amwfxDD2FU/1JE
	 5JgG7JbdD4DuJG97bYYxsxwt8pdY9RH43KUSrrAmABui+WR/TTi8XQ9kDu+MluDD/EJNT
	 IqrcxpSKs5gFnkmoG6D2FC3adlVh9jY0aJOHWJD1wMyV7R1sz5JYw0NtzSY+FF6Xd6rc6
	 6QN03wyYbXJmA0SqftrapTlJx8GTy2pqQNpOwwBCT3E70raQ754LaLJasdTiSaXusjxgK
	 pupaKioIsoc2LOG0DnwrRwC8ZJO7jVSSWyFfTRhZdg3YNM2y4e31LzEaqukKHQz1BDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745772;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=dL3BqdHvbBRoGamu232ctnIxgOjo876bL+rlT/S8evw=;
	b=oNewifB3Tlb4ivUqHa1RTG6czT4sSo79RvB2t8/NznCoSo28UFKTEwGetPeSAl0DKmQC
	 hO6QAudT4UQ7ay54XfiL+juf/GImlUDi3FO2cuExtY+Dgi0bAvbJcYr3Mj1kCZm72Y1zB
	 Dw7zM1pCRcVKz+/XrelJw8Xn8MwswVzX3Q2Hi+IEvnpT/gxE9ve7VT/CE+p5pfSn+us8S
	 mHyY3ZyNXchn2502vOkLlsuRNHVYRmD6ed8W7Ic0aLqBD5L9RsNKxy5gLLeLUtrs++51y
	 +EVOXjxyUESCHcYVWG6I+ckC5WFcI6qPtnTB3nLcmHp2lnHW85sibcQfWxUZSZdjoUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BTCX9rWi;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DEB1606CFA9;
	Tue,  8 Dec 2026 16:02:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DEB1606CFA9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=BTCX9rWi
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702e02135;
	Wed, 9 Dec 2026 00:02:47 +0800 (GMT+08:00)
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
Subject: [PATCH] media: ti: vpe: set drvdata before video_register_device()
Message-Id: <3AE7D118-7E8B-4E0D-81DD-32AD6D23FCC7@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 00:02:36 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25664a91503a1kunm47a163fe7cb2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS09LVh1CQx9KGEgdQkweTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=BTCX9rWir+o2wRO7JzZxqD995b6vZY1/Hppf5TfUkffDTONgNrjQKcnvmky6/egjsRpYLnOrhQZJ8QYJyZHPmApensTrFsSm/pIt2Jc1JqgU2ncIItPz/nY7braQ2rIACRdVMIqeXyR5CbeS3lSVQgkF4nK66oerMUMAWMQ8rus=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=dL3BqdHvbBRoGamu232ctnIxgOjo876bL+rlT/S8evw=;
	h=date:mime-version:subject:message-id:from;

vpe_fw_cb() registers the video device before it stores the driver data:
video_register_device() is at drivers/media/platform/ti/vpe/vpe.c:2495,
video_set_drvdata() at :2508.  vpe_fw_cb() runs on the firmware-loading
path: vpe_probe() hands it to vpdma_create() (vpe.c:2603), which ends in
a request_firmware_nowait() call
(drivers/media/platform/ti/vpe/vpdma.c:1143), and vpdma_firmware_cb()
(:1082) invokes it once the firmware is ready, so the registration is
asynchronous to userspace.

Once video_register_device() has returned, /dev/video0 can be opened and
vpe_open() runs with video_drvdata(file) still NULL
(drivers/media/platform/ti/vpe/vpe.c:2266).  It then evaluates
&dev->dev_mutex for mutex_lock_interruptible() (:2281); with dev =3D=3D =
NULL
the address is offsetof(struct vpe_dev, dev_mutex) past NULL.

Trace from a v7.3 KASAN test kernel with an unmodified ti_vpe module.
The open() came from a second CPU while the firmware callback was held
for 3 s right after __video_register_device() by a kretprobe test
module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 00000000000007c0 by task cat/97
 CPU: 1 UID: 0 PID: 97 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  vpe_open+0x90/0x960 [ti_vpe]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000007c0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x7c0 is 0x768 past NULL, the offset of dev_mutex in struct vpe_dev,
plus 0x58, the offset of the mutex's magic field that __mutex_lock()
checks first.  On a kernel without these debug options the same open()
still dereferences the NULL-derived lock address in
mutex_lock_interruptible() and the opening task is killed by an Oops.

Store the driver data before the video device is registered, so that an
open() always finds a set up vpe_dev.  The register-failure branch needs
no matching change: on that path the device was never registered, so
nothing consumes the driver data.

Fixes: 4571912743ac ("[media] v4l: ti-vpe: Add VPE mem to mem driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/ti/vpe/vpe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
ti_vpe module built from an unmodified v7.3 source with
CONFIG_VIDEO_TI_VPE=3Dm enabled in the build tree: an open() of
/dev/video0 from a second CPU while the firmware callback was held for 3
s right after __video_register_device() by a kretprobe test module
produced the report above in 3/3 runs.  With this patch applied the same
test gave no KASAN report or Oops in 1/1 run, the opens in the window
returned cleanly, and the device registered normally once the callback
continued.  The module builds with this patch and checkpatch --strict is
clean.  The vpe_fw_cb() order is the same on master 292ac9b693fa, where
the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/ti/vpe/vpe.c =
b/drivers/media/platform/ti/vpe/vpe.c
index 81bd1f9cee30..a0e9d45a66e7 100644
--- a/drivers/media/platform/ti/vpe/vpe.c
+++ b/drivers/media/platform/ti/vpe/vpe.c
@@ -2492,6 +2492,8 @@ static void vpe_fw_cb(struct platform_device =
*pdev)
 	vfd->lock =3D &dev->dev_mutex;
 	vfd->v4l2_dev =3D &dev->v4l2_dev;
=20
+	video_set_drvdata(vfd, dev);
+
 	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		vpe_err(dev, "Failed to register video device\n");
@@ -2505,7 +2507,6 @@ static void vpe_fw_cb(struct platform_device =
*pdev)
 		return;
 	}
=20
-	video_set_drvdata(vfd, dev);
 	dev_info(dev->v4l2_dev.dev, "Device registered as =
/dev/video%d\n",
 		vfd->num);
 }

