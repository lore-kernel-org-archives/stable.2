Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050344;
	b=JVQ5yN0YC6LCIpzFu+ttLwjd3sdTIGy15sWCLo0KoHZkqB969KXa3YEeBq3FdFS1Ql4y
	 QurJAsA3RAgp3Bgnay7C5f/fHpqnACmxFAk9avtEtEwhq4hAH5kxqOn1NefY81nGnDU94
	 NXNpW+ER59YbUIaITR9xFiTsK6zICcK9NYNDMyW13fCP1/qmtoEmA7pMJy6+YOE10jW3K
	 0UVyBX/9cgttU/dKXRBl5xoUybT+VQDK44fcrwLF4/gaXFejHn64yobgSNekO4dyUQo+H
	 UjQG+BzF3BvKhHgyNH9p45yDhJn+B8c7D/81vDyaFaT3LQhJBIL9QWZyfQ2PzeQuXvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050344;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=pKgwwRoyhjk1FVud9AiUFItJqi8HcbiKXO3XL881TFg=;
	b=T8kXIs+bMr8MuPCWqRfLXxz5OR+OE6ScmAzdhOQ4481x7Yg9TeEjljX3CVP8qfPNKKYd
	 FcRTdOKOWDJ5uOHkoV3NtV4h3/6Q1FQ+StxTbsgSSXf1c0maxYa0Wy+jsew3wAKIBtmUb
	 DP3+YMigv7/pI0WP87ftCEQJcd/YGUeyRK5Uar96TYUt2rSdKB1nr5XXgkAk2UtyZfpnd
	 DolU9QRxKW30lhcYZ6SDe00WZzZYhq/UDZxXg/RZmXHlJoHev05TdmqkhyKZo6oc7WpMi
	 wRqM5VL8ZkAtOEe+yA6roomjgtiPAXblGp5Xzpy19cf7zPzrvj73JrLV+KfsOlkQ/wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=brilbldN;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB908606A31A;
	Sat, 12 Dec 2026 04:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB908606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=brilbldN
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa18f8b;
	Sat, 12 Dec 2026 12:38:59 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: niklas.soderlund@ragnatech.se
Cc: mchehab@kernel.org,
	geert+renesas@glider.be,
	magnus.damm@gmail.com,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: rcar-vin: set drvdata before registering the video device
Date: Sat, 12 Dec 2026 12:38:57 +0800
Message-ID: <20261212043857.2933026-1-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa2688c0f9603a1kunmbfa000571032ac
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaQ0pOVk9DT00fHUlKTkhOHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=brilbldNofpKMLZUFdmK9BRWPvxLY5yA1JmfWeD7NQIehsdmM52LcqlDm9aTOcrKHLSuj2SXSqQ2bsDHcbhoY31C9urLFf//rphC7IQbX1b3vU+Fmg+pRECmTWzHn8DiNbb6hkr1OPr+cUsmTYqwKGA5ZIrJaLKbyBHa7gx62xo=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=pKgwwRoyhjk1FVud9AiUFItJqi8HcbiKXO3XL881TFg=;
	h=date:mime-version:subject:message-id:from;

rvin_v4l2_register() exposes the video device to userspace by calling
video_register_device() before storing the driver data with
video_set_drvdata().  video_register_device() sets V4L2_FL_REGISTERED
and creates the /dev/videoN node before it returns, so an open() of the
node during registration passes the video_is_registered() check in
v4l2_open() and reaches rvin_open(), where video_drvdata() still returns
NULL.  rvin_open() then dereferences vin->dev, which is a NULL pointer
dereference.

Trace from a v7.3 KASAN test kernel with an unmodified rcar_vin module
compiled on x86_64, where a stub module registers a minimal
device-tree platform device and a fake V4L2 subdev so that probe runs
through the async notifier complete() to rvin_v4l2_register().  A test
module holds __video_register_device() for 1.5 s while another CPU
opens the new /dev/video node:

 BUG: KASAN: null-ptr-deref in rvin_open+0x37/0x130 [rcar_vin]
 Read of size 8 at addr 0000000000000000 by task sh/80
 CPU: 1 UID: 0 PID: 80 Comm: sh Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  rvin_open+0x37/0x130 [rcar_vin]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_sys_openat2+0xbe/0x160

Move video_set_drvdata() before video_register_device().  The assignment
does not depend on the registration, and on the failure path
rvin_v4l2_unregister() only unregisters devices that report
video_is_registered(), so the earlier assignment has no other effect.

Fixes: f00add9655e1 ("[media] rcar-vin: add Renesas R-Car VIN driver")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Tested in a QEMU x86_64 guest on a v7.3 kernel with KASAN and lockdep,
with the rcar_vin module built from an unmodified v7.3 source
(CONFIG_VIDEO_RCAR_VIN with COMPILE_TEST).  Stub modules register a
minimal device-tree platform device and a fake V4L2 subdev so that
probe runs through the async notifier complete() to
rvin_v4l2_register(), and a kretprobe module holds
__video_register_device() for 1.5 s while another CPU opens the new
/dev/video node: the report above appeared in 3/3 runs.  Three earlier
runs with an older build of the stub showed the same crash signature
(they carry an unrelated media_create_pad_link warning from that stub
build).  With this patch applied, the same test showed no report in
2/2 runs - the first open of the node lands inside the held window and
the device registers normally after it.  checkpatch --strict is clean
on the patch once the sign-off is added; the code is unchanged by it.
The register/set_drvdata order is the same on master b83b037f934ea2bc,
where the patch applies.

A reproducer is available privately on request.

 drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c b/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c
index 4961d28f42c7..ae562c3a2861 100644
--- a/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c
+++ b/drivers/media/platform/renesas/rcar-vin/rcar-v4l2.c
@@ -762,14 +762,14 @@ int rvin_v4l2_register(struct rvin_dev *vin)
 
 	rvin_format_align(vin, &vin->format);
 
+	video_set_drvdata(&vin->vdev, vin);
+
 	ret = video_register_device(&vin->vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		vin_err(vin, "Failed to register video device\n");
 		return ret;
 	}
 
-	video_set_drvdata(&vin->vdev, vin);
-
 	v4l2_info(&vin->v4l2_dev, "Device registered as %s\n",
 		  video_device_node_name(&vin->vdev));
 
-- 
2.43.0

