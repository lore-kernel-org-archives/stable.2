Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733102;
	b=X7aqJQdgST+J80+UWIgSfpmigBvwwuvOjM+YVPJHYlOxL4G46Pkdur2ep1j0REpBP6px
	 91Aid79vu+cW6mYXw/baP3UVNX4fP6D5JYhh4oziX5w87UPGkYTWNlg+VGPH2uDWiGUfx
	 ICgRZ+fmTKfcWMChZyo9OdLINOrS2h7fbFq5AXfu23hjOxpJ+lwPP2kscPqDWN08veIlF
	 GE5nPR6aKrR/1Tfher+mOKT9SZq9cWMff9rjItigEq7aZm9pKN7SDo72eReoSfTLlvRJt
	 9ZTSj0Iv0fSgbf3xMn5u80QaZOT3XkShQC2aasjDRtP+DSUavuBgLxCaZcBy1MNCwOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733102;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=l//dT2e59IWYjEvEdo5534DNtnlZ2PU2h4Ve948tUS0=;
	b=Nbf7to+eAnnEqylVLZmXFoCcnk3w+yWBgtd6pEzanczaOuiP87cgVEgAjFz9rDsPghR8
	 s/zKUgpSjfPX51Ox4gy07KRhc9DJHvpx4i+Tjaf0w9nhRMWn4dZspQoEee8upsE0lSK5m
	 w7vHm12EPjyV5jwcCpxeesz460zhHOOpaxSM+odyIinwOMlsnTjwmo/xbF0Voitpy3hrm
	 iziPjjbAbOS/Ogt8MpnNUL3srokXxJtU7RhTjHMsB5RqrcKdfW5U6wImWbKsIwpjt/Gqq
	 +VecT2SndYHIpJgZQwwwpGHQIhn/VxwEfy0Ywp4gRE9vWqoKJE4NUtBSxQmY8pr1ZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LGjbUqWz;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F4E606A335;
	Tue,  8 Dec 2026 12:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34F4E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=LGjbUqWz
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a160f8;
	Tue, 8 Dec 2026 20:31:36 +0800 (GMT+08:00)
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
Subject: [PATCH] media: samsung: s5p-g2d: set drvdata before
 video_register_device()
Message-Id: <8C96B5ED-AAF9-4711-972B-D041CA6CC522@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:31:25 +0800
Cc: linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: =?utf-8?Q?=C5=81ukasz_Stelmach?= <l.stelmach@samsung.com>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a350a903a1kunmbeb81758164eac
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTU1PVkkeQhpCTkoZHk0eHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=LGjbUqWzL66Emgy4QOzTqrIIddtNoTV5NEgcju59K4WU2YA8rvBu0bYrh5WRyC9l+vJWDLdqI5J4gatixn4k5BQd4a+1Jp92Ygb9S6yHkL/4wZhIaWGUfr+h/bNi7sP8Md0N3BUMesNO+Io4GqbnO5xE0F5dJkg13SlD3ffI8hk=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=l//dT2e59IWYjEvEdo5534DNtnlZ2PU2h4Ve948tUS0=;
	h=date:mime-version:subject:message-id:from;

g2d_probe() registers the video device before it stores the driver data:
video_register_device() is at
drivers/media/platform/samsung/s5p-g2d/g2d.c:709, video_set_drvdata() at
:714 and dev->vfd =3D vfd at :715 (master 292ac9b693fa).

Once video_register_device() has returned, /dev/video0 can be opened and
g2d_open() runs with video_drvdata(file) still NULL.  It stores that
NULL in ctx->dev (:243) and the first dereference is
mutex_lock_interruptible(&dev->mutex) (:248), which takes the lock
address from the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified s5p_g2d module.
The open() came from a second CPU while the probe thread was held for 3
s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000120 by task cat/85
 CPU: 1 UID: 0 PID: 85 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  g2d_open+0x154/0x360 [s5p_g2d]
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
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The lock is dev->mutex, the mutex mutex_init() sets up in g2d_probe()
(drivers/media/platform/samsung/s5p-g2d/g2d.c:630) that vfd->lock points
at as well (:688).  dev is NULL, so the lock address is 0xc8,
offsetof(struct g2d_dev, mutex)
(drivers/media/platform/samsung/s5p-g2d/g2d.h:17-30): what gets locked
is the zero page, memory that was never initialized as a mutex.  On the
test kernel CONFIG_DEBUG_MUTEXES makes __mutex_lock() first read
lock->magic (kernel/locking/mutex.c:625), 0x58 bytes into struct mutex
on that kernel: 0xc8 + 0x58 =3D 0x120, the faulting address.  Without
CONFIG_DEBUG_MUTEXES the check is not compiled in
(kernel/locking/mutex.c:43) and the same call faults on lock->owner at
0xc8; either way the opening task is killed by the NULL pointer
dereference.

Store the driver data before the video device is registered, so that an
open() always finds the set up g2d_dev.  video_set_drvdata() and
dev->vfd =3D vfd only depend on vfd
(drivers/media/platform/samsung/s5p-g2d/g2d.c:680) and dev (:625), both
allocated earlier in the probe.  No error-path changes are needed: a
video_register_device() failure still releases the m2m device and the
video device (:721-724), and the probe then returns the error with dev
freed by devm.

Fixes: 918847341af0 ("[media] v4l: add G2D driver for s5p device =
family")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/samsung/s5p-g2d/g2d.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
CONFIG_VIDEO_SAMSUNG_S5P_G2D=3Dm enabled and the s5p_g2d module built =
from
unmodified v7.3 source: an open() of /dev/video0 from a second CPU while
the probe thread was held for 3 s right after __video_register_device()
by a kretprobe test module produced the report above in 3/3 runs.  With
this patch applied the same test gave no KASAN report or Oops in 1/1 run
and the device registered normally once the probe continued.  checkpatch
--strict is clean; the probe order is the same on master 292ac9b693fa,
where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/samsung/s5p-g2d/g2d.c =
b/drivers/media/platform/samsung/s5p-g2d/g2d.c
index a18b13db19d5..2a213eb51475 100644
--- a/drivers/media/platform/samsung/s5p-g2d/g2d.c
+++ b/drivers/media/platform/samsung/s5p-g2d/g2d.c
@@ -706,13 +706,14 @@ static int g2d_probe(struct platform_device *pdev)
 	}
 	dev->variant =3D (struct g2d_variant *)of_id->data;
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
-	video_set_drvdata(vfd, dev);
-	dev->vfd =3D vfd;
 	v4l2_info(&dev->v4l2_dev, "device registered as /dev/video%d\n",
 		  vfd->num);
=20

