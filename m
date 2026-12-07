Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669385;
	b=4YIcInzfLKdENWD7csppqBDx1v2ZnU0AwZj8+sbFtDYWf3Isjm7PFImia6sbl10qHdyx
	 D41yULR+7kGmeINlg8hyDJwGzSYi/4MDibI2joAO2AI9+2EL9W0IBnV/fg66mQMJYuo5W
	 mx2USvCNXwd+Oj9cIkrcfmfgD3BX8WYC+cwuYphprxetlfzS5kGijIUQlGoCJnEGlDx9x
	 H9AMBdzo5QDV/pcEpDTX/F/aS746k8q8EgJ5pd7xCLLMo9m2gBvcEPAgpfYTPykQ37Q7/
	 Mm5Ro8f7SolQvFpZTAtAsazTRMhfiZo8u6IDCWRPP8oO/NqX3Otha04QlJB/5lBDjXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669385;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=huxT2qwxZJPAcKD+lVDDedSZIua/p9f2UhkJ5arRYu0=;
	b=cxfhELTBU0D1U6myplAURUqFBeO2SMslUobOpEN7KvP1/VFD9j4HjwuMrXV37Q3ay0AA
	 JuUX2JiDG+Ihu+UoQK8uRLEJZMDviqzsEehQAyZnr6VzKGDveDw1R4fnJDSRK74QIyPGz
	 SS4majhfDqg0VdKYghgrXnRQK1zdAQqdXMAmHOOhgZZvMDTkTgyCQqo1HBY+D+BotsHE1
	 dFmiCfst8iE+7RK3HVte8KoisGZDFZB3P8al4VecqXZwPaAaEOK0OoeUlwLGeDsNHceQQ
	 wAfTWb4B7t0+XjQwQFX/gEBglb6Ld23gjwPZGsrqtLZk6lahDP/ja6vY+9p6v1EHo8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b="IkbUpG2/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1042606A31D;
	Mon,  7 Dec 2026 18:49:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1042606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=IkbUpG2/
Received: from smtpclient.apple (unknown [IPV6:240e:305:1b9d:c001:b47a:e9f6:978c:2c06])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700a26c7c;
	Tue, 8 Dec 2026 02:49:40 +0800 (GMT+08:00)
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
Subject: [PATCH] media: sti: delta: set drvdata before register video device
Message-Id: <46C5C06E-C733-4D1D-96F9-CF112F51DA1C@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 02:49:30 +0800
Cc: Peter Griffin <peter.griffin@linaro.org>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa251d7179103a1kunmbed6fb24125eba
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDQk8eVkhNT05NGEsdTRpLH1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJT0seQUhLTkFKGUIfQRhLS0pBGU9MGkEeQh1NQUJMQxhBSR
	hLTVlXWRYaDxIVHRRZQVlPS0hVSktJSE5DQ1VKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=IkbUpG2/VuMvVZ1Ofuf/lTTwP5NkK74sUEW94PmRSsTot8rVCGkLdmW9pQNtpuE8oTMd0Jiyz0XxTxiC232hZ+QW6PSFT7uAv7RWaC8CVYmLnkO/GRZmM+Zyi8L9Hdrd5E7NiubiMWwm2f0tbPICe90ecr/h0ZYxZ+GgRClwgCk=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=huxT2qwxZJPAcKD+lVDDedSZIua/p9f2UhkJ5arRYu0=;
	h=date:mime-version:subject:message-id:from;

delta_register_device() calls video_register_device() first and only
afterwards stores the video device in delta->vdev and calls
video_set_drvdata(vdev, delta).

Once __video_register_device() has set V4L2_FL_REGISTERED, the new
/dev/videoN node can be opened.  An open() that gets in before those
two assignments runs delta_open() with video_drvdata() still NULL and
passes &delta->lock to mutex_lock(), which oopses:

    BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
    Read of size 8 at addr 0000000000000130 by task opener/91
    Call Trace:
     <TASK>
     __mutex_lock+0x109/0x1500
     delta_open+0x42/0x4a0 [st_delta]
     v4l2_open+0x11a/0x250
     chrdev_open+0x159/0x370
     do_dentry_open+0x253/0x850
     vfs_open+0x5a/0x1b0
     path_openat+0x96d/0xe40
     do_file_open+0x17c/0x2a0
     do_sys_openat2+0xbe/0x160
     __x64_sys_openat+0xd0/0x140
     do_syscall_64+0x116/0x5f0
     entry_SYSCALL_64_after_hwframe+0x77/0x7f
     </TASK>
    BUG: kernel NULL pointer dereference, address: 0000000000000130
    Oops: Oops: 0000 [#1] SMP KASAN NOPTI

Nothing sleeps between the end of __video_register_device() and the
two stores, so the window is short (a few dozen instructions on a
production build); the race is won by an open() on another CPU inside
it, or by the probing CPU being preempted or interrupted there.

Set both before video_register_device().  They are not read before the
device has been registered: delta_open() and delta_querycap() need a
successful open(), and delta->vdev is otherwise only used by
delta_remove() and by delta_probe() after a successful registration.

Fixes: f386509e4959 ("[media] st-delta: STiH4xx multi-format video =
decoder v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on v7.3 (KASAN + lockdep, x86_64 QEMU, st-delta as a module on a
stub platform device): with the registering CPU held for 3 s after
__video_register_device(), oops 9/9 opens across 7 boots before this
change (5 as root, 4 as uid 65534), 0/9 with it.  Without the hold, an
open()/close() loop against repeated bind/unbind of the driver hit the
same oops within the first 798, 1251 and 3315 cycles in 3 of 3 runs on
this debug kernel, and 0 times in ~6,200 cycles with the patch (same
opener loop; there the driver was bound and unbound by insmod/rmmod of
the stub device).  Builds without new warnings on v7.3 and on master
d14d00a5fea1.  Reproducer available on request.
Unmodified driver still reproduces on v7.4-rc6 (292ac9b693fa): 4/4 boots
with the same 3 s hold, st-delta.ko taken unchanged from the master =
tree,
each reporting BUG: KASAN: null-ptr-deref in __mutex_lock+0x104/0x1510
from delta_open+0x42/0x490 [st_delta].
---
 drivers/media/platform/st/sti/delta/delta-v4l2.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/st/sti/delta/delta-v4l2.c =
b/drivers/media/platform/st/sti/delta/delta-v4l2.c
index f1aeed6fb3da..6382b27d0e63 100644
--- a/drivers/media/platform/st/sti/delta/delta-v4l2.c
+++ b/drivers/media/platform/st/sti/delta/delta-v4l2.c
@@ -1775,6 +1775,15 @@ static int delta_register_device(struct delta_dev =
*delta)
 	snprintf(vdev->name, sizeof(vdev->name), "%s-%s",
 		 DELTA_NAME, DELTA_FW_VERSION);
=20
+	/*
+	 * Set the drvdata before registering the video device: the
+	 * device node can be opened as soon as video_register_device()
+	 * activates it, and delta_open() dereferences the pointer
+	 * returned by video_drvdata().
+	 */
+	delta->vdev =3D vdev;
+	video_set_drvdata(vdev, delta);
+
 	ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		dev_err(delta->dev, "%s failed to register video =
device\n",
@@ -1782,8 +1791,6 @@ static int delta_register_device(struct delta_dev =
*delta)
 		goto err_vdev_release;
 	}
=20
-	delta->vdev =3D vdev;
-	video_set_drvdata(vdev, delta);
 	return 0;
=20
 err_vdev_release:

