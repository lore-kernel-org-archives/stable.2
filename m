Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796741095;
	b=atYHBmNw3CR24eyx+1R8FvBuBO/779govJTTO21w//eQ1ISQMlmLCT0azsTY60BLL5QS
	 lYNl3uIRZ6CdT62ZaMbhEWOBXjgVjtlGtv3934z6cX7Kk6Xjxf84YNYT3MifSOfkdc18h
	 AJb6jCN+vhaWX+Xc4++ycUZOBVThZT0EXC8tdMkMw1taVv2C03yIfASprNmsgRgeZKuE/
	 LHHzrT52a3QqzCuhzD8qsp/DA4gwqIXIlaqKVQEdOlcLa6b7q+7P/OQOLoq64ADSgPMW3
	 rZi/ekWDAzFZe3Ua3XgpG425z7PjqgD3DnsnyAw02tbWhQ8hOgX2t2a3M/MZOnpFyEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796741095;
	h=DMARC-Filter:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=Eoe+sxYih5D8EF8fTzMJy2Gj5LA8QwLbZRas+AMnolY=;
	b=VNDwVLx/EpsdUsz8BHA3hbOhqpX+zzg6JpNpB0vAW04ptC1cLyMJyXDTiQyP3Ht9YPCc
	 3Tf5hd0s+cOT4NWgwPdanZzY91Mk09xQ7njaRw3FLhYnRVLajzix6tHTKoRo14+Fv+Mr3
	 J1H66JD9E6GJlaaUnaAiGRtTp4ntXD+C8MHYcy9hcDEmXDzWIMdQUWfgNhG/cCRxzODA2
	 kTBCt/scBxg8egz2PzodZLaODhVk350rzKGrVUpwLJWqYXgB7pE8a81n1GadPT+NHZwHP
	 sGL3OJMlDDpUTfffbstPr+DeNFGmvTwB/mllkIPDEFaNdJ/WBFmTQ0y3NWRlAKY8l6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aNLcpPSk;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92063606A31D;
	Tue,  8 Dec 2026 14:44:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92063606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=aNLcpPSk
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702cab822;
	Tue, 8 Dec 2026 22:44:47 +0800 (GMT+08:00)
Content-Type: text/plain;
	charset=utf-8
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: [PATCH v2] media: venus: vdec: set drvdata before
 video_register_device()
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <919d351e-400b-49c3-8bc9-c429840ebec9@kernel.org>
Date: Tue, 8 Dec 2026 22:44:36 +0800
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu.cn>
References: <YraVAWAyfTibuxduCNHcDez5cUyaW1cYFcRq5LYn3dT1CsO22Xy9w56hWha09J_z-jiyqlrqs9thxSUC2d2Rcg==@protonmail.internalid>
 <DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn>
 <919d351e-400b-49c3-8bc9-c429840ebec9@kernel.org>
To: Bryan O'Donoghue <bod@kernel.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa2561d3f6703a1kunm5093bff74978
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHktNVhhDSRgeSUMaGUMeTVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZT0tIVUJCSU
	5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=aNLcpPSkkcPZ5sCuTT+y78757Sz9yUy7dk2neV4njnA1X/Yrx3PjquT47eFo3V/80xY+KckmLtGQTL7VqGLLE/Su9ilfXLltVb2th/taZjr1UxupfjMipCl7OExPBE3Q2yKVFld5r/KzoBk6EkEBHeWR2DqN4yY8wV0GxorfJLc=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Eoe+sxYih5D8EF8fTzMJy2Gj5LA8QwLbZRas+AMnolY=;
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
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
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
---
Changes in v2:
- Add the Signed-off-by line that was missing in v1.  No functional
  change.

Link: =
https://lore.kernel.org/r/DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu=
.cn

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

