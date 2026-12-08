Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732995;
	b=FEx5IU/M+AcQusUxU2/OoGr7j2dLuShxQIG3gX116W3YkEYgM8FGQnGGUof1IBgjvU1B
	 M/KteBkN5YfiK5MCvKioNSvUfyaqT2Enn+X4xUZa7AvhKBfNG/Rr3Gw5JaWNxiThaWsjZ
	 Bi6+ZeDnQ0RsU957iGej+HTnYQCKEoiP+0CXY0DB7sWFiLe1SWGXadLDgKYZCP1vkZe6h
	 6blLN7ITBE8Ijj7ZmPyMY/RhUNQ7+dB2xLFKBDyVH0AyLzHQGj4BXChsDqh9p7O7Rkd3N
	 Q5V2qqtloVZ3JI6G0VoybAjSQ+SUXlcHOmkJEMlMjOlApBwwa1x37aFjE8UBgd4Ufkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732995;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=7/rbo6eGBeS9pLLtARyZPhuAYsqWZ8Tz5q7FjDVi4Hc=;
	b=EDniYsqz8eGU4Gyx5roXYmQ4uPblcvKKtEjGuYPtAp0CvO6taJs4BtB0gKLO26jc1S2r
	 c+6QFn8ZeBrLkbC4uPGnWrcSH1O81ceHfWDro37VzKs+LpNqOlgH5rx96TSc3hlxGLllN
	 mEccNmCX/TduCrHVy4t2obYdxd4kaeX26pchxPikd4Y+ZajQMiySJ1C5Jb8zVGQZuKXi5
	 B0iTRDzTPZTNV37yUpRJ0LuQpIRhilulRMSBfr1iHyVw/penZtRuVUrqNYnlPrVcvIzGA
	 iSMr8+Mt4DZ+6vEYc4VajSdL6ZrYYnhmXUPr2CLFWhEB4tSBhTlpNDoq27OeGQVcOcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=EbmgWiSB;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FC09606A31D;
	Tue,  8 Dec 2026 12:29:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FC09606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=EbmgWiSB
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a0b81a;
	Tue, 8 Dec 2026 20:29:50 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Content-Type: text/plain;
	charset=utf-8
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
Subject: [PATCH] media: venus: vdec: set drvdata before
 video_register_device()
Message-Id: <DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:29:39 +0800
Cc: Bryan O'Donoghue <bod@kernel.org>,
 linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a1b28303a1kunm75e8e7f7164d1a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGUweVk5KSh1OH0wZGR0dQlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=EbmgWiSBTuXp86b9x/HgzOgiPYzmRhaZJxLfFNtkjf0zCGCp7eDmNUAC4JqWF6+eQhjTCRS35NacW7sav4mVJPEGyWE7UoNZPN/FAywwZR+RBmIUi0c2HtrD9da3ccCAVcvYc4l+FtRB17sS54QAE1mSPcJEbGH4BNuqalCJM2s=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=7/rbo6eGBeS9pLLtARyZPhuAYsqWZ8Tz5q7FjDVi4Hc=;
	h=date:mime-version:subject:message-id:from;

vdec_probe() registers the video device before it stores anything the
open path needs: video_register_device() is at
drivers/media/platform/qcom/venus/vdec.c:1812, while the core->vdev_dec
/ core->dev_dec stores (:1816-1817) and video_set_drvdata() (:1819) come
after it (master 292ac9b693fa).

Once video_register_device() has returned, the new /dev/videoN node can
be opened and vdec_open() runs with video_drvdata(file) still NULL
(:1682).  It stores that NULL in inst->core (:1697), and the first
dereference is in vdec_inst_init() (:1715): frame_width_min() reads
core->codecs_count of the NULL pointer via get_cap()
(drivers/media/platform/qcom/venus/hfi_parser.h:22) and
venus_caps_by_codec() (drivers/media/platform/qcom/venus/core.h:582).

Trace from a v7.3 KASAN test kernel with an unmodified venus_dec module
built from the same source.  The open() came from a second CPU while the
probe thread was held for 3 s right after __video_register_device() by a
kretprobe test module:

 BUG: KASAN: user-memory-access in vdec_open+0x2e2/0x960 [venus_dec]
 Read of size 4 at addr 0000000000007820 by task cat/88
 CPU: 1 UID: 0 PID: 88 Comm: cat Tainted: G        W  O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  vdec_open+0x2e2/0x960 [venus_dec]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: unable to handle page fault for address: 0000000000007820
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x7820 is the offset of codecs_count in struct venus_core on this build;
it lies below the user address limit, which is why KASAN labels the read
a user-memory access.  The page fault and the Oops shown right after are
what a kernel without KASAN prints for the same read; the opening task
is killed either way.

Move all three stores above video_register_device(): video_set_drvdata()
so that an open() always finds the venus_core, and the core->vdev_dec /
core->dev_dec stores because the same window reaches them as well =E2=80=94=

vdec_open() passes core->vdev_dec to v4l2_fh_init() (:1739), whose read
of vdev->ctrl_handler (drivers/media/v4l2-core/v4l2-fh.c:25) still
faults if only the drvdata store is moved.  If the registration fails,
the error path at drivers/media/platform/qcom/venus/vdec.c:1826 resets
the two core fields before video_device_release(), so that a failed
probe leaves no dangling pointers behind.

Fixes: 7472c1c69138 ("[media] media: venus: vdec: add video decoder =
files")
Cc: stable@vger.kernel.org
---
 drivers/media/platform/qcom/venus/vdec.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
venus_core and venus_dec modules built out of tree from an unmodified
v7.3 source: an open() of /dev/video0 from a second CPU while the probe
thread was held for 3 s right after __video_register_device() by a
kretprobe test module produced the report above in 3/3 runs.  With this
patch applied the same test gave no KASAN report or Oops in 1/1 run, the
open() in the window returned and the probe resumed normally after the
hold.  A minimal variant that moved only video_set_drvdata() was also
tested and still crashed in v4l2_fh_init() in the same window.  The
module builds with this patch and checkpatch --strict is clean.  The
probe order is the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/qcom/venus/vdec.c =
b/drivers/media/platform/qcom/venus/vdec.c
index 6a43ea191da1..75c4bd62cab7 100644
--- a/drivers/media/platform/qcom/venus/vdec.c
+++ b/drivers/media/platform/qcom/venus/vdec.c
@@ -1808,15 +1808,14 @@ static int vdec_probe(struct platform_device =
*pdev)
 	vdev->vfl_dir =3D VFL_DIR_M2M;
 	vdev->v4l2_dev =3D &core->v4l2_dev;
 	vdev->device_caps =3D V4L2_CAP_VIDEO_M2M_MPLANE | =
V4L2_CAP_STREAMING;
+	video_set_drvdata(vdev, core);
+	core->vdev_dec =3D vdev;
+	core->dev_dec =3D dev;
=20
 	ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret)
 		goto err_vdev_release;
=20
-	core->vdev_dec =3D vdev;
-	core->dev_dec =3D dev;
-
-	video_set_drvdata(vdev, core);
 	pm_runtime_set_autosuspend_delay(dev, 2000);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_enable(dev);
@@ -1824,6 +1823,8 @@ static int vdec_probe(struct platform_device =
*pdev)
 	return 0;
=20
 err_vdev_release:
+	core->vdev_dec =3D NULL;
+	core->dev_dec =3D NULL;
 	video_device_release(vdev);
 	return ret;
 }

