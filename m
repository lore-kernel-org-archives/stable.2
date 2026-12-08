Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732324;
	b=ASlh/ksolxCwfNQUKZ3XHezmQVl+x+2TKlh8ZUI9avs+gmI6uQE0kagCUQF8Bb3vkNAj
	 fO/CQs6SeOHuc8gFOLgQm9QBfjQtjKOMfRlrGDOr23iCWR73djWYtPr5JsBZD+u3W+vpR
	 NS4Vng5mEgvrlB0TY7lICGKX/LorUFC2bwPEPosV+x7/BmI2l1Ucfryy072BNFO5Jp4Bk
	 QbHOAAuQb3CRFPerOaQP7MEIteXzdzECrUEy7w7IaxRVYxpwjbwjCWORwTjP5ksqYKRCB
	 R13xkAU2hvez5xoSdSrna6v0EvpoiY1E5jMGh+Ogak7/Nra1gE3MUxX98BPZGk3GswQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732324;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=XwQMvmhhGf3Hb7vI4nabz5O+X/Qtxxby6IPU77lTAGk=;
	b=Dt/8R+QucMTutk/edubOaiJg2WZtJ6gHWTAGDBlCnnyw95waQIl04P/RTiaO3ywRw4tb
	 LJ4hQ7dfpO0445u/4RStW9CZkggNn0p8tAJsgiD2CCozRZ2zitanqbAaNgIiIb21ABjnV
	 P1aiAGA7oU9pvtnNZz4+jmq31JUkFmQwzA2n59i8NNjF6boQeOQ4rruEqgV834KOp4VbY
	 TfmLwY+ml671BmnDX+f93K2M4fG9M5ULSoes3o6Bg9MR7hDsLJNQbhf91x/fKByzxbmRz
	 l3mdpxx3/Bev09ScgcOvi8uCWDpCNRA0wST+287rwQ2nOZqRR8r7JF7gmF7TMOsYt/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iAbuVzxG;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBF33606A31D;
	Tue,  8 Dec 2026 12:18:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBF33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iAbuVzxG
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7029cf02e;
	Tue, 8 Dec 2026 20:18:38 +0800 (GMT+08:00)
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
Subject: [PATCH] media: m2m-deinterlace: set drvdata before
 video_register_device()
Message-Id: <4A223F34-7C9C-4B50-A4C2-0725B7450B1C@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:18:28 +0800
Cc: Frank Li <Frank.Li@nxp.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil+cisco@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25597734d03a1kunmf6ae918e16435d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTE8fVk0aTE0eSRgfHxhOGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=iAbuVzxGNLjxx0yjRs9xr5V2ShNIll+OxSaQGBCZhF6wKSqBkXHxaXZVthko+TdUABquyfTiWN2ZwTfEoQjv9Ypvr/cRJF+3fGEGrWHWwSC1AcNdPc9STvhifga611VauNrmSFxKrDb6hMYSM/SQO6aXkIl6x5675rRJ4FJkcnk=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=XwQMvmhhGf3Hb7vI4nabz5O+X/Qtxxby6IPU77lTAGk=;
	h=date:mime-version:subject:message-id:from;

deinterlace_probe() registers the video device before it stores the
driver data and before it creates the m2m device:
video_register_device() is at
drivers/media/platform/m2m-deinterlace.c:946, video_set_drvdata() at
:952 and the v4l2_m2m_init() call at :958 (master 292ac9b693fa).

Once video_register_device() has returned, /dev/video0 can be opened and
deinterlace_open() runs with video_drvdata(file) still NULL.  It stores
that NULL in ctx->dev (:842) and then evaluates pcdev->m2m_dev for
v4l2_m2m_ctx_init() (:844), a read through the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified m2m_deinterlace
module.  The open() came from a second CPU while the probe thread was
held for 3 s right after __video_register_device() by a kretprobe test
module:

 BUG: KASAN: null-ptr-deref in deinterlace_open+0x99/0x1c0 =
[m2m_deinterlace]
 Read of size 8 at addr 0000000000000828 by task cat/85
 CPU: 1 UID: 0 PID: 85 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  deinterlace_open+0x99/0x1c0 [m2m_deinterlace]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000828
 Oops: 0000 [#1] SMP KASAN NOPTI

0x828 is the offset of m2m_dev in struct deinterlace_dev.  On a kernel
without KASAN the same read faults in deinterlace_open() and the opening
task is killed by the Oops.

Store the driver data and create the m2m device before the video device
is registered, so that an open() always finds a set up deinterlace_dev.
The error paths follow the new order: a failure of
video_register_device() releases the m2m device as well.

Fixes: 8f0755c06b90 ("[media] media: Add mem2mem deinterlacing driver")
Cc: stable@vger.kernel.org
---
 drivers/media/platform/m2m-deinterlace.c | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
m2m_deinterlace module built from an unmodified v7.3 source: an open()
of /dev/video0 from a second CPU while the probe thread was held for 3 s
right after __video_register_device() by a kretprobe test module
produced the report above in 4/4 runs.  With this patch applied the same
test gave no KASAN report or Oops in 2/2 runs, and the device registered
normally once the probe continued; the negative-control module was built
from an earlier copy of this patch whose only difference is one
explanatory comment.  The module builds without new warnings with this
patch and checkpatch --strict is clean.  The probe order is the same on
master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/m2m-deinterlace.c =
b/drivers/media/platform/m2m-deinterlace.c
index 878733a..5c22300 100644
--- a/drivers/media/platform/m2m-deinterlace.c
+++ b/drivers/media/platform/m2m-deinterlace.c
@@ -943,29 +943,29 @@ static int deinterlace_probe(struct =
platform_device
 	vfd->lock =3D &pcdev->dev_mutex;
 	vfd->v4l2_dev =3D &pcdev->v4l2_dev;
=20
-	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
-	if (ret) {
-		v4l2_err(&pcdev->v4l2_dev, "Failed to register video =
device\n");
-		goto unreg_dev;
-	}
-
 	video_set_drvdata(vfd, pcdev);
-	v4l2_info(&pcdev->v4l2_dev, MEM2MEM_TEST_MODULE_NAME
-			" Device registered as /dev/video%d\n", =
vfd->num);
-
 	platform_set_drvdata(pdev, pcdev);
=20
 	pcdev->m2m_dev =3D v4l2_m2m_init(&m2m_ops);
 	if (IS_ERR(pcdev->m2m_dev)) {
 		v4l2_err(&pcdev->v4l2_dev, "Failed to init mem2mem =
device\n");
 		ret =3D PTR_ERR(pcdev->m2m_dev);
+		goto unreg_dev;
+	}
+
+	ret =3D video_register_device(vfd, VFL_TYPE_VIDEO, 0);
+	if (ret) {
+		v4l2_err(&pcdev->v4l2_dev, "Failed to register video =
device\n");
 		goto err_m2m;
 	}
=20
+	v4l2_info(&pcdev->v4l2_dev, MEM2MEM_TEST_MODULE_NAME
+			" Device registered as /dev/video%d\n", =
vfd->num);
+
 	return 0;
=20
 err_m2m:
-	video_unregister_device(&pcdev->vfd);
+	v4l2_m2m_release(pcdev->m2m_dev);
 unreg_dev:
 	v4l2_device_unregister(&pcdev->v4l2_dev);
 rel_dma:

