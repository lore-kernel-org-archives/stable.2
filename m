Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733038;
	b=D7Uuoh9+Gfc8/k9y2WRMH+wlUVBzVK/HaSGOKrXvatS9XOMA4dP70KIU/WNbeBE+P/zb
	 hTKv0OqSoqIz8IlTUDpibxTlw/ydwYmLUBbb9bs5aHSE67vWsEZNOyVAUn48fbDqss+Sy
	 RZgvRLc4+iD3lMuq4hbcuFN6f865zBuXcSYRJQla7QDfAnSUK2TKB+3jQNFpgMY5AeLoB
	 dQYpyrayydja/c4zI8EeFMah5F19j8SFtwB9NNQJq56/OSrj6eT3Nya0bcERnjXYqSPVM
	 LfHna3rtiAOzZ88PhABnRP0ZQfC6ad1feZA+ROLz57Zux6I8bFSwlXGOVGVUK7ltsbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733038;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=uknn3l4bziB47nFCluovS1ioSF4r1YgU45i3kKlwxUY=;
	b=y85McAafwcaev0uZCzjld0yL2ySNzmjbUnO5z8cDzcYXStKDF/JYOiLxK8aYid2JPhm2
	 ESpTbGl7VcaKl4zvWAXhfHvSA34gkdYJRzKn3pJa2Wf9zjn3Lri+1Tg3wq1oLw+kB2OnT
	 9GN8nizd16f8T4aXNduUVWQUEz/HDRplnJdD3ARfstCFTlF6g7qgS2FbDaZ8SjBZRsRuA
	 c+ZFZEiyr5TZS0W1ZR+GQPczLDrNkPwyHhNVY7pj5zDUlA3EOTXs96xe9yqKH/hEpnz2w
	 oTxKGTFP640pg2JeqdirA4BzybSyrs84ymakgH1L3LH/s+yW27R3JY98i4VB8Tr1LAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=JqDSktXn;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9B1606A31D;
	Tue,  8 Dec 2026 12:30:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9B1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=JqDSktXn
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a10cd6;
	Tue, 8 Dec 2026 20:30:33 +0800 (GMT+08:00)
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
Subject: [PATCH] media: venus: set venc drvdata before video_register_device()
Message-Id: <6D3CB609-5A14-486B-A482-CF7B58CBF46D@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:30:23 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Bryan O'Donoghue <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a25b8103a1kunm75e8e7f7164dca
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGk1PVhlMTUxJGBlDQ08fSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=JqDSktXnYPoW876pB9rLQ0nks7wICxa0W53FGuK3g5lF41uEJTUmemCKhzb/KWSHpxY8ukjjI8WctgtXX5MFL2Z18KciEjRiSqbSIUi8u5WUv5UAzt5W9TVki3BiRuAbQ3khFxUZFJC/0LzR9TkDV2JGG4IP+3/fJoZssJSWtVw=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=uknn3l4bziB47nFCluovS1ioSF4r1YgU45i3kKlwxUY=;
	h=date:mime-version:subject:message-id:from;

venc_probe() registers the encoder video device before it stores the
driver data and before it fills in the core pointers that the open path
reads: video_register_device() is at
drivers/media/platform/qcom/venus/venc.c:1588, core->vdev_enc is set at
:1592, core->dev_enc at :1593 and video_set_drvdata() at :1595 (master
292ac9b693fa).

Once video_register_device() has returned, the encoder node can be
opened and venc_open() runs with video_drvdata(file) still NULL.  It
stores that NULL in inst->core (:1479) and calls venc_ctrl_init()
(:1490), which dereferences it at
drivers/media/platform/qcom/venus/venc_ctrls.c:685: IS_V4()/IS_V6() read
core->res without a NULL check.  Further down the same path
hfi_session_create() (drivers/media/platform/qcom/venus/venc.c:1512)
locks core->lock and v4l2_fh_init(&inst->fh, core->vdev_enc) (:1516)
reads the not yet set core->vdev_enc, so they fault on the same NULL
core as well.

Trace from a v7.3 KASAN test kernel with an unmodified venus_enc module.
The open() came from a second CPU while the probe thread was held for
1.5 s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in venc_ctrl_init+0xa08/0xbe0 [venus_enc]
 Read of size 8 at addr 0000000000000190 by task sh/88
 CPU: 1 UID: 0 PID: 88 Comm: sh Tainted: G        W  O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  venc_ctrl_init+0xa08/0xbe0 [venus_enc]
  venc_open+0x1ca/0x420 [venus_enc]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000190
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

The faulting read is the read of core->res in IS_V4()/IS_V6() through
the NULL core.  On a kernel without KASAN the same read faults in
venc_ctrl_init() and the opening task is killed by the Oops.

Move core->vdev_enc, core->dev_enc and video_set_drvdata() in front of
video_register_device(), so that an open() always finds the driver data
and the core pointers in place.  venc_open() reads both the driver data
and core->vdev_enc, so the whole block has to be ready together.  The
register failure path (err_vdev_release) only releases the video_device
and needs no other change.

Fixes: aaaa93eda64b ("[media] media: venus: venc: add video encoder =
files")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/qcom/venus/venc.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, built
with CONFIG_QCOM_SOC=3Dy, CONFIG_HWSPINLOCK=3Dy and CONFIG_QCOM_SMEM=3Dm =
to
enable CONFIG_VIDEO_QCOM_VENUS=3Dm, with the venus modules built from an
unmodified v7.3 source: an open() of the encoder node from a second CPU
while the probe thread was held for 1.5 s right after
__video_register_device() by a kretprobe test module produced the report
above in 3/3 runs.  With this patch applied the same test gave no KASAN
report or Oops in 1/1 run and the open() returned normally inside the
window.  The probe order is the same on master 292ac9b693fa, where the
patch applies, and checkpatch --strict is clean.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/qcom/venus/venc.c =
b/drivers/media/platform/qcom/venus/venc.c
index 79acf7c1ec9a..f71c0256c602 100644
--- a/drivers/media/platform/qcom/venus/venc.c
+++ b/drivers/media/platform/qcom/venus/venc.c
@@ -1585,14 +1585,14 @@ static int venc_probe(struct platform_device =
*pdev)
 	vdev->v4l2_dev =3D &core->v4l2_dev;
 	vdev->device_caps =3D V4L2_CAP_VIDEO_M2M_MPLANE | =
V4L2_CAP_STREAMING;
=20
+	core->vdev_enc =3D vdev;
+	core->dev_enc =3D dev;
+	video_set_drvdata(vdev, core);
+
 	ret =3D video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret)
 		goto err_vdev_release;
=20
-	core->vdev_enc =3D vdev;
-	core->dev_enc =3D dev;
-
-	video_set_drvdata(vdev, core);
 	pm_runtime_set_autosuspend_delay(dev, 2000);
 	pm_runtime_use_autosuspend(dev);
 	pm_runtime_enable(dev);

