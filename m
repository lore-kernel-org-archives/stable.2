Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745816;
	b=bEnzrd1+HPJp6dbHNWGqlX3PG8QNmvYzZd3k/VDm7HzREB0BLt/Q1I2mzHDQ9zr+G+gN
	 kl03vKk1Z89gFz4K7V8jW0wL26lvTawy33y0/o0+r8txCBGxTLvgJJ3kP+q4QX7Dl4LxJ
	 WEpH0GuZlitunR+wcszW3xHuiuGVVmWbL8lhYZuxevp48iC9PTeOY7H5a3Q51Xo5pm0k5
	 BMHU7G9Lk9DBmahPa8BpsIbHS3Lg0vLxYV+bro83sgpochvn3Bdc3gVoQJ2dPZPXIHUh9
	 p0o6+fNktsrsZFzz4KaLs9taXGhmSrjlv6YerQBwExHNj0g6J6w2sZ3nmu/2B1SMQ7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745816;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=PkaAIMIdjqM//DDlSva+6mB2JLBiHm7D8ktKnDAbUWc=;
	b=09o4vLX54pvkIhELu2gENymuVJ7Q/KnPf8gHLmtgA/TI0axVWc2WnK9cGh3I/iu7Kv0e
	 x1N+z7qy55yu6KUN2s97qFSAnA3AeJfzMNzeO6q3TyYLSNA5jFbYboTPFCM/Jg9RwwfBG
	 s0gUwrl4PEikz46Y7C8sFmsI6CSV2nhC++fHjr8bRJUf3REJAGVzOEQWJWbLnqk2hAfQZ
	 mQypI5HNARxTc7TsXW6L3BkCwn/NqHdglD+vJe7yKaQKmSRYuZROa7Or8LdidCVO7lTE0
	 1bOtG6qHZUsvYc8+0U+Q6Ui6m+aWHVSOrLvfdBVJ/CkAbEIllqEGC3mjDJ5jWiYB2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KGm0l4Ab;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D71606A338;
	Tue,  8 Dec 2026 16:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D71606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KGm0l4Ab
Received: from smtpclient.apple (unknown [124.126.141.224])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702e050aa;
	Wed, 9 Dec 2026 00:03:31 +0800 (GMT+08:00)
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
Subject: [PATCH] media: rcar_jpu: set drvdata before video_register_device()
Message-Id: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Date: Wed, 9 Dec 2026 00:03:21 +0800
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>,
 linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Nikita Yushchenko <nikita.yoush@cogentembedded.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa25665566603a1kunm47a163fe7d5b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHh0ZVhoaQh9MS09MSE5IGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSU9VSklNVUpPSlVJSU9ZV1kWGg8SFR0UWUFZT0tIVUpLSU
	JDQ0xVSktLVUtZBg++
DKIM-Signature: a=rsa-sha256;
	b=KGm0l4AbUtYamaY+/bwixALevFlJs0DxqOAsseC1kLRrI79OU3e1bG88Pse9UXlGaowlyTG4tQcbYptFtR+vCSNY7GiPLER2CciTXroH4J6Oxv95YdSm+sRZ9LLKW9YeLq37SJHSCNaz974wYwukLJuPkHrSVFZv3FpQiuUTNsI=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=PkaAIMIdjqM//DDlSva+6mB2JLBiHm7D8ktKnDAbUWc=;
	h=date:mime-version:subject:message-id:from;

jpu_probe() registers both video devices before it stores the driver
data on either of them: video_register_device() for the encoder is at
drivers/media/platform/renesas/rcar_jpu.c:1639 with video_set_drvdata()
at :1645, and video_register_device() for the decoder is at :1658 with
video_set_drvdata() at :1664 (master 292ac9b693fa).

Once the encoder node is registered it can be opened and jpu_open() runs
with video_drvdata(file) still NULL.  It stores that NULL in ctx->jpu
(:1223) and passes jpu->m2m_dev to v4l2_m2m_ctx_init() (:1231), a read
through the NULL pointer; mutex_lock_interruptible() (:1241) would fault
on the same NULL further down.

Trace from a v7.3 KASAN test kernel with an unmodified rcar_jpu module.
The open() came from a second CPU while the probe thread was held for
1.2 s right after __video_register_device() by a kretprobe test module:

 BUG: KASAN: null-ptr-deref in jpu_open+0x10d/0x320 [rcar_jpu]
 Read of size 8 at addr 0000000000000eb0 by task sh/81
 CPU: 1 UID: 0 PID: 81 Comm: sh Tainted: G           O        7.3.0 #1 =
PREEMPT(lazy)
 Call Trace:
  <TASK>
  jpu_open+0x10d/0x320 [rcar_jpu]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  do_sys_openat2+0xbe/0x160
  __x64_sys_openat+0xd0/0x140
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000eb0
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0xeb0 is the offset of m2m_dev in struct jpu; the faulting instruction
is the load of jpu->m2m_dev for v4l2_m2m_ctx_init() at :1231.  On a
kernel without KASAN the same read faults in jpu_open() and the opening
task is killed by the Oops.

Store the driver data on each video device right before it is
registered, so that an open() always finds a set up jpu.  The rollback
paths already unregister the devices in the right order; they need no
other change.

Fixes: 2c42cdbaec56 ("[media] V4L2: platform: Add Renesas R-Car JPEG =
codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/renesas/rcar_jpu.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
rcar_jpu module built from an unmodified v7.3 source: an open() of the
video node from a second CPU while the probe thread was held for 1.2 s
right after __video_register_device() by a kretprobe test module
produced the report above in 3/3 runs.  With the same change applied --
the negative-control module was built from a copy of the driver source
in which the two video_set_drvdata() calls had been moved by hand, not
from this patch file -- the same test gave no KASAN report or Oops in
1/1 run; the open() reached the driver's normal paths and both nodes
registered normally once the probe continued.  The probe order is the
same on master 292ac9b693fa, where the patch applies, and checkpatch
--strict is clean.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/renesas/rcar_jpu.c =
b/drivers/media/platform/renesas/rcar_jpu.c
index 93d54325e420..e8df1376bfaf 100644
--- a/drivers/media/platform/renesas/rcar_jpu.c
+++ b/drivers/media/platform/renesas/rcar_jpu.c
@@ -1636,14 +1636,14 @@ static int jpu_probe(struct platform_device =
*pdev)
 	jpu->vfd_encoder.device_caps	=3D V4L2_CAP_STREAMING |
 					  V4L2_CAP_VIDEO_M2M_MPLANE;
=20
+	video_set_drvdata(&jpu->vfd_encoder, jpu);
+
 	ret =3D video_register_device(&jpu->vfd_encoder, VFL_TYPE_VIDEO, =
-1);
 	if (ret) {
 		v4l2_err(&jpu->v4l2_dev, "Failed to register video =
device\n");
 		goto m2m_init_rollback;
 	}
=20
-	video_set_drvdata(&jpu->vfd_encoder, jpu);
-
 	strscpy(jpu->vfd_decoder.name, DRV_NAME, =
sizeof(jpu->vfd_decoder.name));
 	jpu->vfd_decoder.fops		=3D &jpu_fops;
 	jpu->vfd_decoder.ioctl_ops	=3D &jpu_ioctl_ops;
@@ -1655,13 +1655,13 @@ static int jpu_probe(struct platform_device =
*pdev)
 	jpu->vfd_decoder.device_caps	=3D V4L2_CAP_STREAMING |
 					  V4L2_CAP_VIDEO_M2M_MPLANE;
=20
+	video_set_drvdata(&jpu->vfd_decoder, jpu);
+
 	ret =3D video_register_device(&jpu->vfd_decoder, VFL_TYPE_VIDEO, =
-1);
 	if (ret) {
 		v4l2_err(&jpu->v4l2_dev, "Failed to register video =
device\n");
 		goto enc_vdev_register_rollback;
 	}
-
-	video_set_drvdata(&jpu->vfd_decoder, jpu);
 	platform_set_drvdata(pdev, jpu);
=20
 	v4l2_info(&jpu->v4l2_dev, "encoder device registered as =
/dev/video%d\n",

