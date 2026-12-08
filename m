Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733139;
	b=22tCXLopKBxzL4LAf6n+0nEAg+sIx1laBb+i+kdcn+Ui/I1sLir0hR/84Ul0YANXeCbW
	 5pYUN6MSjBHLVclHlqiR15ibMBgDGWzEp4sf5Lb+bxWK3NP6Eau4r0wVZj6Pn8NhpJXCe
	 Ovs3jz3+ZuUnChzFMFGCfB9vKPVrYmEUpUCCAgp2p6H0qNVRMeiLdLMP2Z8vYfGCWMdJZ
	 Trd5wEcr5lxoImpSOxF3daxYDyniKERYwEnDGYoccPin4A18Am/ZGYs0mp4+0qn3NQ/Pd
	 zc6hXDkdGQsj8ahvz+UP8uOL1NCY9dxMxXJsY9SBOLp6yALF1+0AUezJhASjZmOKYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733139;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=RZ1/2IH8e4VmPnIAOWe5e50jfHjEdGKj2Tu6ovSfFSc=;
	b=BJewXzsm2qpomffg89z/UNX/G4CLW9XluCZD3zxPySeUJBIuYn9G4bEhxsnfvxgU/djI
	 r9lYGqiqzSb/GbPZ4fXYJTtmAi+v9dysHliN2tFOqIx6VDGKLOSbRwn0Def41R2TjIblE
	 WtZ5AZE9IbLZ3FgdohUcEL/7fMHYODrs5Rr/EN0CvDC67Y9m50sW4SZSOO6AjKos0/umw
	 jc2jK57yUQyu65olZr9vmnl45p5vi2eOSdDHLW31os/p++gwvmDoZKLpXUTAfovcCsbKF
	 7SsaeUt7dYTiec9oY9I1nkMEn9QRBpmARvtEoVeSDO6AYgCsXCQR9jxmHSfGYXjb6tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=OC8CrYgI;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10CC4606A336;
	Tue,  8 Dec 2026 12:32:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10CC4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=OC8CrYgI
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a1a6ad;
	Tue, 8 Dec 2026 20:32:14 +0800 (GMT+08:00)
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
Subject: [PATCH] media: stm32: dma2d: set drvdata before
 video_register_device()
Message-Id: <3C4009AA-18F2-4662-A137-90DAA92A2FCA@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:32:04 +0800
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a3e6c303a1kunmbeb81758164f13
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDThpLVkpPHU4fH0lOSEIdSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=OC8CrYgILY+r+GB5BMf3HZ7T/V5KeROf4AXCmQjkdxLJkCPC6zi/LIz2GHsSot3XkQq0ppB4LqW5ukArZwPq2L6nyG34uds2E86qgszXQ+7LeHxZ5Zeh+GRmAMXfVSt0QBGz3HgjKO7Rkp3+qWKUDfqHUs/GMtdsxKPfjkGmfsw=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=RZ1/2IH8e4VmPnIAOWe5e50jfHjEdGKj2Tu6ovSfFSc=;
	h=date:mime-version:subject:message-id:from;

dma2d_probe() registers the video device before it stores the driver
data and before it sets dev->vfd: video_register_device() is at
drivers/media/platform/st/stm32/dma2d/dma2d.c:666, video_set_drvdata()
at :672 and dev->vfd =3D vfd at :673 (master 292ac9b693fa).

Once video_register_device() has returned, /dev/video0 can be opened and
dma2d_open() runs with video_drvdata(file) still NULL (dma2d.c:279).  It
then evaluates &dev->mutex for mutex_lock_interruptible() (:293).  The
lock is the dev->mutex that the probe initialised earlier (dma2d.c:609),
but the open never reaches it: with dev =3D=3D NULL the address is
offsetof(struct dma2d_dev, mutex) past NULL.

Trace from a v7.3 KASAN test kernel with an unmodified stm32_dma2d
module.  The open() came from a second CPU while the probe thread was
held for 3 s right after __video_register_device() by a kretprobe test
module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000120 by task cat/89
 CPU: 1 UID: 0 PID: 89 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  dma2d_open+0x23f/0x380 [stm32_dma2d]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000120
 Oops: 0000 [#1] SMP KASAN NOPTI

0x120 is 0xc8 past NULL, the offset of the mutex in struct dma2d_dev,
plus 0x58, the offset of the mutex's magic field that __mutex_lock()
checks first.  On a kernel without these debug options the same open()
still dereferences the NULL-derived lock address in
mutex_lock_interruptible() and the opening task is killed by an Oops.

Store the driver data before the video device is registered, so that an
open() always finds a set up dma2d_dev.  dev->vfd moves with it; it is
only read by dma2d_remove(), which the driver core calls only after a
successful probe, so the failure path of video_register_device() needs
no change.

Fixes: 002e8f0d5927 ("media: stm32-dma2d: STM32 DMA2D driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/st/stm32/dma2d/dma2d.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
stm32_dma2d module built from an unmodified v7.3 source: an open() of
/dev/video0 from a second CPU while the probe thread was held for 3 s
right after __video_register_device() by a kretprobe test module
produced the report above in 3/3 runs.  With this patch applied the same
test gave no KASAN report or Oops in 1/1 run, and the device registered
normally once the probe continued.  The module builds with this patch
and checkpatch --strict is clean.  The probe order is the same on master
292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/st/stm32/dma2d/dma2d.c =
b/drivers/media/platform/st/stm32/dma2d/dma2d.c
index a3ad19256859..e5d562d45a31 100644
--- a/drivers/media/platform/st/stm32/dma2d/dma2d.c
+++ b/drivers/media/platform/st/stm32/dma2d/dma2d.c
@@ -663,14 +663,15 @@ static int dma2d_probe(struct platform_device =
*pdev)
 		goto rel_vdev;
 	}
=20
+	video_set_drvdata(vfd, dev);
+	dev->vfd =3D vfd;
+
 	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
 	if (ret) {
 		v4l2_err(&dev->v4l2_dev, "Failed to register video =
device\n");
 		goto free_m2m;
 	}
=20
-	video_set_drvdata(vfd, dev);
-	dev->vfd =3D vfd;
 	v4l2_info(&dev->v4l2_dev, "device registered as /dev/video%d\n",
 		  vfd->num);
 	return 0;

