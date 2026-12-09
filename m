Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787332;
	b=fMi7yX3xxO78V4R8+v+6A1lOcpSLy0lIO6vQ5w20COOJwAnDURE+kJ0A1ZaeawNo2Sn7
	 ou8dEnA06bkJqgMDavtA3ODE0D02R5OksOkbnQt/5PXQg9KuX5857lPYRbPHpG4HWpp8X
	 Bzk5t+aRuHQ0kE1aDQjjM80KCo3U9MLWy746vVesFuw+viK96QGqknDHxjhGbeXhfMnwX
	 0ccQJm3ZdZTssZ790SYS5NzlDFVOIeQGYc1rqWINXQUMhuO7PnW/H5BaD2NDx+W20EfA9
	 m/u6lPLNeaRSR/rDIAZnFidIA28CQ7k0Kw/nn8cgU7zuAtjW0ijn6E5dxSGjxW9BTqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787332;
	h=DMARC-Filter:Received:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=rvZqZEDQCKeG/pg12z7sIeK7ohsgOvhISkUekw/ywR4=;
	b=X7osZLzn79IhH2bZLYYEz5bGkbXbuWhgdGjsqRyKfU+0f7JxPgVMh5kAWy0retTThkR+
	 hb9tKDA21NjKbkfGphgH5ys3h1zIHZsy2vmkXDBRBRjXhplbe3drZhYWylyQI0ArJ3QST
	 DOgUMGciRzK0VZj3TwPKeU9igV5oYTg+mgsipkBEtWZsIXJMd2GLoNgBuOAn72yK3nvSO
	 SsW0NjhWdc7aTu1xb0glZtPho7WlKVw+qILRUz/gU8dLs+TLIOCK7nqIZ1RHjLJQPB0Mv
	 08Vzmfoi8d6qhOUvWxSs65Y47LrXiWLrnxqsl4/Py+m5ELKDyJqsnkaxANXjgueSRww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TLwyfoRs;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2E1606A333;
	Wed,  9 Dec 2026 03:35:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2E1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=TLwyfoRs
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 703daf3ad;
	Wed, 9 Dec 2026 11:35:25 +0800 (GMT+08:00)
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
Subject: [PATCH v3] media: venus: vdec: set drvdata before
 video_register_device()
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
In-Reply-To: <6165e9cb-413e-426d-8bf0-f784a6423807@linaro.org>
Date: Wed, 9 Dec 2026 11:35:14 +0800
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <0AD3852C-EABE-4097-9AB9-9ECF7492D89F@stu.pku.edu.cn>
References: <YraVAWAyfTibuxduCNHcDez5cUyaW1cYFcRq5LYn3dT1CsO22Xy9w56hWha09J_z-jiyqlrqs9thxSUC2d2Rcg==@protonmail.internalid>
 <DA098E51-D50F-460F-ADDE-C29278385775@stu.pku.edu.cn>
 <919d351e-400b-49c3-8bc9-c429840ebec9@kernel.org>
 <rVdGrrhRcuWwbsok_iafHu3QCY9QBgy0MZExeF3HGfc8uLGYHAlm8hlSJKIp1k0z1fAVS_z43IBBzuOZnz0hVA==@protonmail.internalid>
 <F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu.cn>
 <6165e9cb-413e-426d-8bf0-f784a6423807@linaro.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa258dec8c703a1kunm759f164e285e2
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTEodVkhISUIZShhPHkMfSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=TLwyfoRs/UkvxO7Hjo98eSe+la/f5uKJnEmHXJms0rRjHLh9HuAJwhax1OY4G9ZvYU0GSFYAQveFUMMG19LDh4QTkIK6wkvlUQmrM9+B1g0s7HeaW85NbT4zbAO4qKv6YFG0M19x2PzSIGk7jsGNl+oRw4JywjlPeZgeqYxVQxs=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=rvZqZEDQCKeG/pg12z7sIeK7ohsgOvhISkUekw/ywR4=;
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
faults if only the drvdata store is moved.

Fixes: 7472c1c69138 ("[media] media: venus: vdec: add video decoder =
files")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
 drivers/media/platform/qcom/venus/vdec.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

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

Changes in v2:
- Add the Signed-off-by line that was missing in v1.  No functional
  change.

Changes in v3:
- Drop the reset of core->vdev_dec / core->dev_dec in the error path of
  vdec_probe(), as noted by Bryan O'Donoghue.  No functional change.

Link: =
https://lore.kernel.org/r/F6C9AFEB-4A21-425E-A809-B85FA636EE22@stu.pku.edu=
.cn

diff --git a/drivers/media/platform/qcom/venus/vdec.c =
b/drivers/media/platform/qcom/venus/vdec.c
index 6a43ea191da1..0b51b633b5ab 100644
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

