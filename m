Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796733188;
	b=SbxKuVZHy9mHRy5U8Y/sBO3fsdBfy5uuXCqK2lokR8lhVgkEG/GI2GvysGGwSkj60bIw
	 kecS5wNoyEmJvAuSfyTxodaKtKtfGiPPglwkr4VVfM47cqXzd2j0xkBsmf5PWQQg2qEdL
	 /u9uTnAYZWY8htdlJxw8Z3VYCyMwVbCNGb7npTZfazY00kdo6/ID3hO0mQpGO5UAuM1Vl
	 sNxMcSDCnXU7ANrfo66t1mhf3xIosfH13zFLZ82e5ZShsnKygrKTDeaV25my0lYyL5Aai
	 o1c+ZJQTruwabwIuTQQ3MoivOd6fSyrqD+rktLf+V5kWYDsa+86Rx3STimgRrJIMWnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796733188;
	h=DMARC-Filter:Received:From:Content-Type:Content-Transfer-Encoding:
	 Mime-Version:Subject:Message-Id:Date:Cc:To:X-Mailer:X-HM-Tid:
	 X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=/o9ThMLYB8AcpfG1J9QXHfyH5+lC3xNLb5yXsVqeUEc=;
	b=tvePiUk//JJMGyxUKu3M8LeVVEMQe2i24vczGPCPay2+qmb4GrBCqc64QCYpgV2Lc4S+
	 f0FakE2oerTnFsEutxppRLygmCI14jx/M4PNoKk1Uaz2EDbva49Z1nehZuitdEORAR2D9
	 yseJF1O38toIyc+dFelTCUoUtvVlfP38I25bvRuQFetNlfioKXwrFdkwoAkfRaGsuM5nN
	 LnkBsMv2FrdBdFcT6p/aSgLlUPus169rWaXfel/eZsTP31jjq30NROpvOwqSZwXLz4oMm
	 QxGN5vZUQnXQQk3mYKUXTZs0B8O/fSnHNRx12crbCdSGZuAZkrSqynOavLoe0t/v6Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DQTrYE8m;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26650606A33F;
	Tue,  8 Dec 2026 12:33:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26650606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=DQTrYE8m
Received: from smtpclient.apple (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702a1e1cc;
	Tue, 8 Dec 2026 20:33:00 +0800 (GMT+08:00)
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
Subject: [PATCH] media: radio-timb: set drvdata before video_register_device()
Message-Id: <FE980E57-34F0-4E86-9B89-7D6B91F26D63@stu.pku.edu.cn>
Date: Tue, 8 Dec 2026 20:32:50 +0800
Cc: linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
 linux-media@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-HM-Tid: 0aa255a49af603a1kunmbeb81758164fd0
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHRkaVhgfT0MZGkxCQhgfT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=DQTrYE8mVXpuf7MPqejheFtS7zzRYE+jK+pWrocopqgX4CYNkav0lbD7WQWqB7Mk3Gt9ue/JlA9/K8olUvZKLL/uEiReXqJTTEaq4/PlkNZ3tBhDVPsGa2maddFOWiU62x0spOuRlqIfbnzar/rvF9qZnPUOwygie0JAasAA+d0=; c=relaxed/relaxed; s=default; d=stu.pku.edu.cn; v=1;
	bh=/o9ThMLYB8AcpfG1J9QXHfyH5+lC3xNLb5yXsVqeUEc=;
	h=date:mime-version:subject:message-id:from;

timbradio_probe() registers the video device before it stores the driver
data: video_register_device() is at drivers/media/radio/radio-timb.c:135
and video_set_drvdata() at :141 (master 292ac9b693fa).

Once video_register_device() has returned, /dev/radio0 can be opened and
a VIDIOC_G_TUNER ioctl reaches timbradio_vidioc_g_tuner() with
video_drvdata(file) still NULL.  The callback reads tr->sd_tuner (:44)
for the v4l2_subdev_call(), a read through the NULL pointer.

Trace from a v7.3 KASAN test kernel with an unmodified radio_timb
module.  The ioctl came from a second CPU while the probe thread was
held for 2 s right after __video_register_device() by a kretprobe test
module:

 BUG: KASAN: null-ptr-deref in timbradio_vidioc_g_tuner+0x36/0xe0 =
[radio_timb]
 Read of size 8 at addr 0000000000000018 by task trigger/82
 CPU: 1 UID: 0 PID: 82 Comm: trigger Tainted: G           O        7.3.0 =
#1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  timbradio_vidioc_g_tuner+0x36/0xe0 [radio_timb]
  v4l_g_tuner+0x70/0xa0
  __video_do_ioctl+0x317/0x650
  video_usercopy+0x3a2/0xa00
  v4l2_ioctl+0xd6/0xf0
  __x64_sys_ioctl+0xc6/0x110
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000018
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x18 is the offset of sd_tuner in struct timbradio.  On a kernel without
KASAN the same read faults in timbradio_vidioc_g_tuner() and the task
issuing the ioctl is killed by the Oops.

Store the driver data before the video device is registered, so that an
ioctl always finds a set up timbradio.  The error paths need no change:
a failure of video_register_device() still jumps to err_video_req, which
only unregisters the v4l2 device, and timbradio_remove() reads the
device data back with platform_get_drvdata().

Fixes: d44d1f3bfaef ("V4L/DVB: radio: Add radio-timb")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/radio/radio-timb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with the
radio_timb module built from an unmodified v7.3 source: a VIDIOC_G_TUNER
ioctl on /dev/radio0 from a second CPU while the probe thread was held
for 2 s right after __video_register_device() by a kretprobe test module
produced the report above in 3/3 runs.  With this patch applied the same
test gave no KASAN report or Oops in 1/1 run, and the probe continued
and completed normally.  checkpatch --strict is clean.  The probe order
is the same on master 292ac9b693fa, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/radio/radio-timb.c =
b/drivers/media/radio/radio-timb.c
index a6069b106fd3..779e257a1bc5 100644
--- a/drivers/media/radio/radio-timb.c
+++ b/drivers/media/radio/radio-timb.c
@@ -132,14 +132,14 @@ static int timbradio_probe(struct platform_device =
*pdev)
=20
 	tr->v4l2_dev.ctrl_handler =3D tr->sd_dsp->ctrl_handler;
=20
+	video_set_drvdata(&tr->video_dev, tr);
+
 	err =3D video_register_device(&tr->video_dev, VFL_TYPE_RADIO, =
-1);
 	if (err) {
 		dev_err(&pdev->dev, "Error reg video\n");
 		goto err_video_req;
 	}
=20
-	video_set_drvdata(&tr->video_dev, tr);
-
 	platform_set_drvdata(pdev, tr);
 	return 0;
=20

