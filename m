Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732866;
	b=pjaF+Dhsm0nQv2Zag9ddisP22j1saolw46Ivj3hIZmeJlJFS0nxVfUTP17VnrzAdwxUN
	 bwATl01rt7sFJKDopxIeIQ0++/RtiV78klNPDHpEKM4IzyZ/Oh4MzHGmDPDNu21E8IgVV
	 A6r/1mtBF5neQ5QglxtDQuDYhDctrhn7PgCyzU1Woj68hQ3JfK8wOK0u0Bd/gFQ70JL7V
	 l7cJiw5SBR2A+HIvN6h6p08ZH6Xdi6VkdMts3XPwwRqJDThXVY7sFLicw66mRD9ISOFhw
	 lKaHFKE0H8cH+d4YATERE53EWCGmApb5iExcNhwz4JnQLifXGfD+A0CZzT1YrPW9aUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732866;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=3p1wQHpSKMWICo6XCZe/JqYxTm/6r3m2XdrwNbmn4Vk=;
	b=1G5iDvfNukWLZHpXIKmmEZorvWTdjIfT174KenpUN3lmLUe7Zk/ovlz92H8yoRAF142M
	 CqWhDfvuFRTpgRE265mZKwbBi4ex3NqZGdO7lvCr1noM0xTlkbqE0q573iwKN1eNXnafg
	 EQIpzvwjeZjJK9/Z0RBjlkKociT3JcKNYbjDov0HLYNuzAtXg8+IfeTt45qY2X+AtUf28
	 zFbrnX7j/LIKkbf7BrSI42gL8KRFYdPs8fOBpz3N8/Ckt2zlFkHzYGQLxC0bHzndGfnuc
	 ADutGNjYmWAjFJXzFHMeQqDqOZuDIGY/5C4Tzv9gXytg86eEMPnooiuswu80gHf9VRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="Cr/2ouug";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B35606A31D;
	Tue,  8 Dec 2026 12:27:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B35606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Cr/2ouug
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029ffd9d;
	Tue, 8 Dec 2026 20:27:39 +0800 (GMT+08:00)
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
Subject: [PATCH] media: chips-media: wave5: set decoder drvdata before
 registering
Message-Id: <47149E28-4F3D-4F06-B8CE-32E78B63983B@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:27:29 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Nas Chung <nas.chung@chipsnmedia.com>,
 Jackson Lee <jackson.lee@chipsnmedia.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2559fb3e403a1kunm75e8e7f7164b2e
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQkoaVkpOT0xNSEwYHUJLSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=Cr/2ouugiJLCcTd9TgC7h0KqvWp9QFNbi+70IoaNN20puMqRPhNtQzTij/cF6P+zMRsJ7Z0IktbcP5JbYcDHiC59/5W0wV01CmC+d+4gKetomB/gyU0saHWhMeG1ArtsL+0ORqXxf5trmo///SVWKRwXbuU96UPJEkxxr7is0Yk=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=3p1wQHpSKMWICo6XCZe/JqYxTm/6r3m2XdrwNbmn4Vk=;
	h=date:mime-version:subject:message-id:from;

wave5_vpu_dec_register_device() registers the decoder video device
before it stores the driver data: video_register_device() is at
drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c:2053 and
video_set_drvdata() at :2057 (master 292ac9b693fa).

Once video_register_device() has returned, the decoder video device can
be opened and wave5_vpu_open_dec() runs with video_drvdata(filp) still
NULL (:1897).  It stores that NULL in inst->dev (:1906) and then reads
inst->dev->v4l2_m2m_dec_dev (:1925), a read through the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified wave5 module.
The open() came from a second CPU while the probe thread was held for
1.5 s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in wave5_vpu_open_dec+0x196/0x570 [wave5]
 Read of size 8 at addr 00000000000000c0 by task cat/92
 CPU: 1 UID: 0 PID: 92 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  wave5_vpu_open_dec+0x196/0x570 [wave5]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 00000000000000c0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0xc0 is the offset of v4l2_m2m_dec_dev in struct vpu_device.  On a
kernel without KASAN the same read faults in wave5_vpu_open_dec() and
the opening task is killed by the Oops.

Store the driver data before the video device is registered, so that an
open() always finds it in place.  Everything else wave5_vpu_open_dec()
dereferences is ready before video_register_device() runs: the m2m
device is created at :2035, the locks in probe and the v4l2_device at
drivers/media/platform/chips-media/wave5/wave5-vpu.c:290 and :369.  The
failure path of video_register_device() is unchanged.

Fixes: 9707a6254a8a ("media: chips-media: wave5: Add the v4l2 layer")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/chips-m...5/wave5-vpu-dec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 KASAN test kernel, with the wave5
module built out of tree from an unmodified v7.3 source: opens of the
decoder node /dev/video0 from a second CPU while the probe thread was
held for 1.5 s right after __video_register_device() by a kretprobe test
module produced the report above in 3/3 runs.  With this patch applied
the same test gave no KASAN report or Oops in 1/1 run, and the probe
went on to fail at the firmware load as it does unpatched (the guest has
no Wave5 firmware).  checkpatch --strict is clean.  The
wave5_vpu_dec_register_device() order is the same on master
292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c =
b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
index 6564cf3ec739..da90d9e786d8 100644
--- a/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
+++ b/drivers/media/platform/chips-media/wave5/wave5-vpu-dec.c
@@ -2044,12 +2044,12 @@ int wave5_vpu_dec_register_device(struct =
vpu_device
 	vdev_dec->device_caps =3D V4L2_CAP_VIDEO_M2M_MPLANE | =
V4L2_CAP_STREAMING;
 	vdev_dec->lock =3D &dev->dev_lock;
=20
+	video_set_drvdata(vdev_dec, dev);
+
 	ret =3D video_register_device(vdev_dec, VFL_TYPE_VIDEO, -1);
 	if (ret)
 		return ret;
=20
-	video_set_drvdata(vdev_dec, dev);
-
 	return 0;
 }
=20=
