Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907314;
	b=gAz+Kn1VzJDVMXr6T580feG6Bb6WJ1102Ma67ltCF9TjaNeLCFk8AwRNhGmQisxnUPaM
	 C+LXnS/lLn/Izt1awyLyyKFLeuWX+3WCWD2jKGgchEJUuvlOEywjfCmRTX4JwxgDviElD
	 xlKfOtY0xOV8IZDFVC8yNCy30qKaE38vHD2g67VkCc8p7pWpCubM3ETZhFmLJVZe37WRi
	 2TnVNRSsIA/ypyGepk2B8E43iafK0AmuiMQvWHXS5iSYj1SmQGJn1iKTLDZ5E6HD563LS
	 m1mMVox7+5kiSE6G2J6QmLNG8SsmbL8VoBtTh6RSM5ttL+uGcVUAZp1qEohUA4Tbtcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907314;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Ya0uo0yVVH89U6AzZvRudisfDLlLWScZy4/HiJBikh0=;
	b=aWZIZiH/PyuJZpmJA6Zz4bS6B0XJdKJOYMofZuWrNw3kA3MJhz6KWs4CnLLlNUnmT3E6
	 imJfX+qd+tAvp5FbG7WxhxP8g09rPHDxjYohGZ1YYynHivD0nKtXN9wTs8tgxMmv2stgT
	 6nm1xGGbV3p4PhXCLgfxwgHj0VZg/K4K+RGmYX/u6a9I6hDnOIUAF9+vaSk/OyCVco62U
	 KD09e29jduHqYWa5x/j1/7KEnVEM7oSaYy4LyeTriAVPc28GBcgtRjhzWSqM0yRdM7F2Y
	 u9WkQS8LBVC9KE3idBMvgrKHPRZnLguAqCM8At3WJ4RR3qJnQ3/AMVw7aJAotxL2+mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GrYMAJ2I;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDD9606A31A;
	Thu, 10 Dec 2026 12:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDD9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=GrYMAJ2I
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076d640c;
	Thu, 10 Dec 2026 20:55:08 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	bcm-kernel-feedback-list@broadcom.com,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: pisp_be: set video device drvdata before registering
Date: Thu, 10 Dec 2026 20:55:05 +0800
Message-ID: <20261210125506.1012149-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26005951403a1kunm86b0128b93bff
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDS00aVkpLTEwaTBoZSxpPTlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWUtVS1VLVUtZBg
	++
DKIM-Signature: a=rsa-sha256;
	b=GrYMAJ2I/Gyatn8rb/48HOitRk5mU0MiyMIeHdReFeKmvjwMfRWuduXQwcGE8E5a6u0kZ+CA4seAdzJ80KHDdPVH2kEGeOvkCyjB703YQ0KuwnyWs89jY3XLDfUoY/KjkOcnz9sog7kNuYHYh/lc/3JfFRYRcgzjHHONpfgcyvk=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=Ya0uo0yVVH89U6AzZvRudisfDLlLWScZy4/HiJBikh0=;
	h=date:mime-version:subject:message-id:from;

pispbe_init_node() sets the video device's driver data with
video_set_drvdata() at drivers/media/platform/raspberrypi/pisp_be/
pisp_be.c:1456, after video_register_device() has returned at :1449
(master b83b037f934e). __video_register_device() runs cdev_add() and
device_register() and sets V4L2_FL_REGISTERED before returning, so the
node can be opened and driven with ioctls while video_set_drvdata() has
not run yet. In that window video_drvdata(file) returns NULL (the
pispbe container comes from devm_kzalloc_obj() at :1689 and nothing
else sets the embedded device's driver data), and
pispbe_node_g_fmt_vid_out() (:1012) dereferences it without any guard:
it loads node->pispbe at :1016 and reads node->buf_type through
NODE_IS_CAPTURE(node) at :1018. Nothing serializes probe against these
callbacks, so an open + VIDIOC_G_FMT racing with probe faults at
NULL + 8 and kills the task.

Trace from a v7.3 KASAN test kernel with an unmodified pisp_be module;
a test module held the probe thread for 3 s right after
__video_register_device() with a kretprobe, and a test program opened
the node and issued VIDIOC_G_FMT in that window:

 BUG: KASAN: null-ptr-deref in pispbe_node_g_fmt_vid_out+0x34/0x90 [pisp_be]
 Read of size 4 at addr 0000000000000008 by task qcap/84
 CPU: 1 UID: 0 PID: 84 Comm: qcap Tainted: G           O        7.3.0 #1 PREEMPT(lazy)
 Call Trace:
  <TASK>
  pispbe_node_g_fmt_vid_out+0x34/0x90 [pisp_be]
  __video_do_ioctl+0x317/0x650
  video_usercopy+0x3a2/0xa00
  v4l2_ioctl+0xd6/0xf0
  __x64_sys_ioctl+0xc6/0x110
  do_syscall_64+0x116/0x5f0
  entry_SYSCALL_64_after_hwframe+0x77/0x7f
  </TASK>
 BUG: kernel NULL pointer dereference, address: 0000000000000008
 Oops: Oops: 0000 [#1] SMP KASAN NOPTI

0x8 is the offset of buf_type in struct pispbe_node. On a kernel
without KASAN the same read faults and the task is killed by the Oops.

Move video_set_drvdata() before video_register_device(). Setting driver
data on the embedded struct device does not depend on registration, and
node is fully initialized at that point, so callbacks always find it
set. The failure paths are unchanged: the assignment owns no resource,
and video_unregister_device() already ignores nodes that never got
registered.

Fixes: 12187bd5d4f8 ("media: raspberrypi: Add support for PiSP BE")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/raspberrypi/pisp_be/pisp_be.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested in a QEMU guest on a v7.3 kernel with KASAN and lockdep, with
the pisp_be module built from an unmodified v7.3 source: a test module
registered a "pispbe" platform device, held the probe thread for 3 s
right after __video_register_device() with a kretprobe, and a test
program opened the node and issued VIDIOC_G_FMT
(V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) in that window, producing the
report above in 3/3 runs.  With this patch applied the same test gave
no report in 1/1 run and VIDIOC_G_FMT returned 0.  checkpatch --strict
is clean and W=1 builds with no new warnings.  The register/set_drvdata
order is the same on master b83b037f934e, where the patch applies.

A reproducer is available privately on request.

diff --git a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
index 8fb723029977..06eaf9bd51fd 100644
--- a/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
+++ b/drivers/media/platform/raspberrypi/pisp_be/pisp_be.c
@@ -1446,6 +1446,7 @@ static int pispbe_init_node(struct pispbe_dev *pispbe, unsigned int id)
 		goto err_unregister_queue;
 	}
 
+	video_set_drvdata(vdev, node);
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		dev_err(pispbe->dev,
@@ -1453,7 +1454,6 @@ static int pispbe_init_node(struct pispbe_dev *pispbe, unsigned int id)
 			NODE_NAME(node));
 		goto err_unregister_queue;
 	}
-	video_set_drvdata(vdev, node);
 
 	if (output)
 		ret = media_create_pad_link(entity, 0, &pispbe->sd.entity,
-- 
2.43.0

