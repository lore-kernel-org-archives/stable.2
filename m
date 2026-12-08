Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732909;
	b=KaprqLJj9/FsI1fa0aW4deN+0Rz6M7lFJ3R9JDSl27BBBa0pWmmY2CMTAhcc5rq69n2S
	 GsZY7Vgk9ulo4COLZQiI/r1WKbbMH18VU3j8HJws3nj5nI1kkVYZZxYPemOvZV6V6OMy+
	 ZfaZ6gwjQhxrarLreFpRYG5ORY+Ez9AD9XrL0fVxXmxaZh3U6vriMTSj/T5QJ4AyXiQwm
	 S8hKJ8Go5Cpx/5ibWUueAdVP+YmhcQscdaxErxLdcYKIU1ak0KGhqZMYFILVJ7MunNMwZ
	 Nu4JCMf+iWixvlNm+mCWkid4NxHUgk/stVWABj1+yMjyIGJVCsbXY0wQOXVviIs8OfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732909;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=K3iLjDjDCa8dU4VwUe6E05Rat2TUbLNTHeUa0Y/H7/k=;
	b=M86/1TYuhk5hcwQiWdeGC5uzHpsHlrs2ESoJUEXsrI15jAFaMr4Jhdgp/7Zb5qnEUXKE
	 J9+rAuXjaqURgnF1DxGgLqVJTqXEbhQTpYR2/vaKKC6fUQPLEU1dySOf5eyUQW9m5tTFF
	 ul9o6tGF7gDk0GiF52yCLJ3xvVQ/j+otUQRu4mT6oQWgpkCtkO1IcEAPjdMm9sC22hMCl
	 MWSwcyXPIpdXbX+Md7H3TSgFqMLZQGfF4HdxY1aUQGObOp8GaoVkig4rgi8gYw9gObaHX
	 4rxcFr6we6XBqQXsN4mw7ZJfOz4QCqjcIVsPmyMMBtdw4ZeAURHYgfS9YVsVT8rJTYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WHp3Tk2F;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7801F606A31D;
	Tue,  8 Dec 2026 12:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7801F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=WHp3Tk2F
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a04943;
	Tue, 8 Dec 2026 20:28:23 +0800 (GMT+08:00)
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
Subject: [PATCH] media: chips-media: wave5: set encoder drvdata before
 registering
Message-Id: <714C8E67-C302-4AE0-A781-3F368DAB13A6@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:28:13 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Nas Chung <nas.chung@chipsnmedia.com>,
 Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a05fc703a1kunm75e8e7f7164bbc
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSB5NVhlOGhlDTU4eQkkeT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=WHp3Tk2FW642HJBNvnus5BZ5OEHj1c3zEffO9mQd1YBYRRBmhiNHBQrOub7SpB/qNEYcgd+O9QzuTAQkTxIzOf/YTcRlDdX1wUpnnbxA32gCa3wk3HrcNHGaHZE0K+zSQxdE0g+QfTFNWuPq6/B4kKnqHo55jH1EG1VVZiRgcJc=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=K3iLjDjDCa8dU4VwUe6E05Rat2TUbLNTHeUa0Y/H7/k=;
	h=date:mime-version:subject:message-id:from;

wave5_vpu_enc_register_device() registers the encoder video device
before it stores the driver data: video_register_device() is at
drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c:1856 and
video_set_drvdata() at :1860 (master 292ac9b693fa).

Once video_register_device() has returned, the encoder video device can
be opened and wave5_vpu_open_enc() runs with video_drvdata(filp) still
NULL (:1589).  It stores that NULL in inst->dev (:1599) and then reads
inst->dev->v4l2_m2m_enc_dev (:1614), a read through the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified wave5 module.
The open() came from a second CPU while the probe thread was held for 3
s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in wave5_vpu_open_enc+0x14a/0xbb0 [wave5]
 Read of size 8 at addr 00000000000000c8 by task cat/1530
 CPU: 1 UID: 0 PID: 1530 Comm: cat Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  wave5_vpu_open_enc+0x14a/0xbb0 [wave5]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000000c8
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0xc8 is the offset of v4l2_m2m_enc_dev in struct vpu_device.  On a
kernel without KASAN the same read faults in wave5_vpu_open_enc() and
the opening task is killed by the Oops.

Store the driver data before the video device is registered, so that an
open() always finds it in place.  Everything else wave5_vpu_open_enc()
dereferences is ready before video_register_device() runs: the m2m
device is created at :1838, the locks in probe and the v4l2_device at
drivers/media/platform/chips-media/wave5/wave5-vpu.c:290 and :369.  The
failure path of video_register_device() is unchanged.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/chips-m...5/wave5-vpu-enc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 KASAN test kernel, with the wave5
module built with CONFIG_VIDEO_WAVE_VPU=3Dm from a private worktree of =
the
same unmodified v7.3 source (the shared test kernel does not enable that
option): an open of the encoder node /dev/video1 from a second CPU while
the probe thread was held for 3 s right after __video_register_device()
by a kretprobe test module produced the report above in 3/3 runs.  With
this patch applied the same test gave no KASAN report or Oops in 1/1
run, and the probe went on to fail at the firmware load as it does
unpatched (the guest has no Wave5 firmware).  checkpatch --strict is
clean.  The wave5_vpu_enc_register_device() order is the same on master
292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c =
b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
index f9fcdf4c224b..66553f7d3499 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-enc.c
@@ -1853,12 +1853,12 @@ int wave5_vpu_enc_register_device(struct =
vpu_device
 	vdev_enc->device_caps =3D V4L2_CAP_VIDEO_M2M_MPLANE | =
V4L2_CAP_STREAMING;
 	vdev_enc->lock =3D &dev->dev_lock;
=20
+	video_set_drvdata(vdev_enc, dev);
+
 	ret =3D video_register_device(vdev_enc, VFL_TYPE_VIDEO, -1);
 	if (ret)
 		return ret;
=20
-	video_set_drvdata(vdev_enc, dev);
-
 	return 0;
 }
=20

