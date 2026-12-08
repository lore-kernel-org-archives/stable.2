Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741382;
	b=prPoOyOAZohakXgcMIYUb2qigAhQzXWHdMeO921wHogdiZrkZPwy1KrHZNzX4RrLkzBr
	 GRsJpXeWnAiLixeq32HaWX2Ocd7exPnJQrGVbKmVfSWTK5RbWieLbeVQdzI8FfGb5sxg+
	 8M4w/xUWI2nmHWKJb8FJPA2WLyIGOC5EhkOorNLtEnZbVOIHNXOz7bZkvJAuHEwj0i+lw
	 jt0FsccOk5hpdvNHKsuSEmNVfUUYMfWmfGS0b/CbndFYAK6L3N+IasW6nClPvaAqf4Ftr
	 qyE6K0CGu4fa3Qrv7dI+wCDeDN3D/CSwU07TzZTy3lCCVhAL75ponq9Gmxrcm6oQMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741382;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=MDQYuynpsJ21LDd0fhZg1c+n6OjICEuoFUPsaUHH2QA=;
	b=tZ2d65EpJbKIsNSPwfrfKPdZbGpzgmvfrY9qTIXwljW/NN561vn/TyRG5aEKKSRYmzce
	 b54GDyjw21Vk2khCIn+4aMzGjK4EEZsjYGE0Ct9vslgiYo25NRsLPqto2myV4uOEvmXkk
	 bjvQ17UDTvAA5G4qXkfS3YsKmAs6DNpiIS1n9u2og3hfwkjFt4s9MPWi30kOXP/kQpo0Z
	 z6+IXsFV48L8LZVIYYRcOArrNIJDC+LPI3Zs+x1osn7M33KLZ2l4eUb+MJCYmueFKEZX+
	 9UNeidumvsMUeNkj7sY9IcvKr5fIeA8BdMMXRHFpBHUWsX/Tv7B7uFNvM+61/dzjAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fiwfzs6b;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1970606A32D;
	Tue,  8 Dec 2026 14:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1970606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=fiwfzs6b
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702cc0be1;
	Tue, 8 Dec 2026 22:49:37 +0800 (GMT+08:00)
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
Subject: [PATCH] media: s5p-jpeg: set drvdata before video_register_device()
Message-Id: <7FA5F8F7-BF7B-4ABF-8449-3AE0C63CFED5@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 22:49:27 +0800
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25621adc403a1kunm487d85c44c9a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHU8eVk8eGUgYGklISEpIS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZS1VLVUtVS1
	kG
DKIM-Signature: a=rsa-sha256;
	b=fiwfzs6bOHIYLe/sNAbTHTT2LeJVIN3sbpR5NCYzxgeSXAdSJ9GxFA73BomR85emXzS7tca8fBzVR9olzZwM2uFwBWnKjUo2R0GelVGK1jW9uqNAyEFrn/kfWYQTVWsxm2JgH3zon3UE7ODly03pi8xxDOHf2fykXvJA8MVTU8M=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=MDQYuynpsJ21LDd0fhZg1c+n6OjICEuoFUPsaUHH2QA=;
	h=date:mime-version:subject:message-id:from;

s5p_jpeg_probe() registers two video devices before it stores the driver
data: video_register_device() is called for the encoder at
drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:2924 and for the
decoder at :2954, while the matching video_set_drvdata() calls are at
:2931 and :2961 (master 292ac9b693fa).

Once the encoder registration has returned, /dev/video0 can be opened
and s5p_jpeg_open()
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:948) runs with
video_drvdata(file) still NULL (:950).  It allocates the per-open
context (:956) and the first dereference is
mutex_lock_interruptible(&jpeg->lock) (:960), which takes the lock
address from the NULL pointer.  The same window exists between the
decoder registration and its video_set_drvdata() (:2954, :2961).

Trace from a v7.3 KASAN test kernel with an unmodified s5p_jpeg module.
The open() came from a second CPU while the probe thread was held for 3
s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in __mutex_lock+0x109/0x1500
 Read of size 8 at addr 0000000000000058 by task cat/84
 CPU: 1 UID: 0 PID: 84 Comm: cat Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  __mutex_lock+0x109/0x1500
  s5p_jpeg_open+0x78/0x590 [s5p_jpeg]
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

The lock is jpeg->lock, the mutex mutex_init() sets up in
s5p_jpeg_probe()
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:2857) that both
vfd_encoder->lock and vfd_decoder->lock point at (:2919, :2949).  It is
the first member of struct s5p_jpeg
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.h:111-112), so with
jpeg NULL the mutex pointer itself is 0 and what gets locked is the zero
page, memory that was never initialized as a mutex.  On the test kernel
CONFIG_DEBUG_MUTEXES makes __mutex_lock() first read lock->magic
(kernel/locking/mutex.c:625), 0x58 bytes into struct mutex: 0x0 + 0x58 =3D=

0x58, the faulting address.  Without CONFIG_DEBUG_MUTEXES the check is
not compiled in (kernel/locking/mutex.c:43) and the same call faults on
lock->owner at 0x0; either way the opening task is killed by the NULL
pointer dereference.

Store the driver data before each of the two video devices is
registered, so that an open() always finds the set up s5p_jpeg.  The
patch has four hunks because the driver has two publish points: the
first two hunks move video_set_drvdata(jpeg->vfd_encoder, jpeg) from
after the encoder's video_register_device()
(drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c:2931) to before it
(:2924), the last two do the same for the decoder (:2961 to before
:2954).  Both moved statements only depend on jpeg (:2849) and on the
already allocated and checked vfd_encoder (:2907) or vfd_decoder
(:2937).  No error-path changes are needed: a registration failure still
releases the corresponding video device (:2927, :2957).

Fixes: bb677f3ac434 ("[media] Exynos4 JPEG codec v4l2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/samsung...-jpeg/jpeg-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
CONFIG_VIDEO_SAMSUNG_S5P_JPEG=3Dm enabled and the s5p_jpeg module built
from unmodified v7.3 source: an open() of /dev/video0 from a second CPU
while the probe thread was held for 3 s right after
__video_register_device() by a kretprobe test module produced the report
above in 3/3 runs.  With this patch applied the same test gave no KASAN
report or Oops in 2/2 runs and both video devices registered normally
once the probe continued.  checkpatch --strict is clean; the probe order
is the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c =
b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index fdc9d7e0be66..31a37b3a586c 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -2920,6 +2920,7 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 	jpeg->vfd_encoder->v4l2_dev	=3D &jpeg->v4l2_dev;
 	jpeg->vfd_encoder->vfl_dir	=3D VFL_DIR_M2M;
 	jpeg->vfd_encoder->device_caps	=3D V4L2_CAP_STREAMING | =
V4L2_CAP_VIDEO_M2M;
+	video_set_drvdata(jpeg->vfd_encoder, jpeg);
=20
 	ret =3D video_register_device(jpeg->vfd_encoder, VFL_TYPE_VIDEO, =
-1);
 	if (ret) {
@@ -2928,7 +2929,6 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 		goto m2m_init_rollback;
 	}
=20
-	video_set_drvdata(jpeg->vfd_encoder, jpeg);
 	v4l2_info(&jpeg->v4l2_dev,
 		  "encoder device registered as /dev/video%d\n",
 		  jpeg->vfd_encoder->num);
@@ -2950,6 +2950,7 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 	jpeg->vfd_decoder->v4l2_dev	=3D &jpeg->v4l2_dev;
 	jpeg->vfd_decoder->vfl_dir	=3D VFL_DIR_M2M;
 	jpeg->vfd_decoder->device_caps	=3D V4L2_CAP_STREAMING | =
V4L2_CAP_VIDEO_M2M;
+	video_set_drvdata(jpeg->vfd_decoder, jpeg);
=20
 	ret =3D video_register_device(jpeg->vfd_decoder, VFL_TYPE_VIDEO, =
-1);
 	if (ret) {
@@ -2958,7 +2959,6 @@ static int s5p_jpeg_probe(struct platform_device =
*pdev)
 		goto enc_vdev_register_rollback;
 	}
=20
-	video_set_drvdata(jpeg->vfd_decoder, jpeg);
 	v4l2_info(&jpeg->v4l2_dev,
 		  "decoder device registered as /dev/video%d\n",
 		  jpeg->vfd_decoder->num);

