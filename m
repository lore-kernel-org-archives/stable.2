Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907287;
	b=Yd7tukg7QRrOuAY1WF3H/l/sbLGH3UQigf5j4Q+4zRPFRc9LyVScz+fLFZolNzzTpsUW
	 w4dJSuYFBtvYwVFP7dxW930uNpj7moLUm2/MWpkVGVs/az/W2LZT8rIrPOWiW173Q1JXs
	 lNoBPKz35JeTi0FSnkzE0HGAkRb0brBTIyyfPY5OH+BsJsl2KTsFtopPFaRZOkPqKeoMA
	 1h8/u5wBT3hUSn3AvLUguxmWoRqAKw6cTgvW3tWBNFjH6blDmnnhD2ewKqAZi2qccuJgA
	 Wi+uTT37Ogt7JCXWYS5lH/K8QgKSB/TSiT76c3qFKqFiTurZM76V8fm3rtlZxXIuL7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907287;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=dx0KNylxllDxD9rzfKFCCAgbQLN49+LWlRT186X/FG8=;
	b=RfTwVtHytqkMLUsOREAU2Is4kEeDg8ZUiJ+dHuXq2+IaPj1wbE2F0awMGw93B+uU1Ycd
	 TJ2yl1tdK30CeDjcze5ZhHgs+ZRNF6GQkRJe34KexgbrgeUK5KzmL3BWnM2d0UFgaxMab
	 AOhlfwwFWKz4/JJ/L2tUjQwx5KuRU7mg0wIH7OFn0sbyOYBF21mxVi3UF0b7jTE1oZAzT
	 ycfhPs3HYmc8hncI6f6mzqjieUDlnIHYHlTdkkSwAJ3kfPT/ntLkZo4OmjynebFtxVHu4
	 PQWgtmYtSv1XdLkyWF59xXlBwsWmK1ALQYXvreuc559q9pChSYcBYe2JcRikPlHUOtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SwFqjqBK;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3768606A31A;
	Thu, 10 Dec 2026 12:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3768606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=SwFqjqBK
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076d4375;
	Thu, 10 Dec 2026 20:54:39 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] media: qcom: camss: set vdev drvdata before registering it
Date: Thu, 10 Dec 2026 20:54:37 +0800
Message-ID: <20261210125438.1009023-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26005262e03a1kunmb00037a493bae
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHUxJVklKSEhLSBhPSE9NSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=SwFqjqBKd2xDC2j5Fm/0wlkOGCdQOv42COpFuavVZxNch5iOCVluNMs8ijEZbtLGKdpW195kXJ0EkdJhCOvnZ4LLk2qFRNfS3meqI4b0FkBWryqORRbvN6hlVX7x6RewxcFm+i0ns68fu71Dd+vKMp1dUjG//X2Uan1KBVNFBCU=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=dx0KNylxllDxD9rzfKFCCAgbQLN49+LWlRT186X/FG8=;
	h=date:mime-version:subject:message-id:from;

msm_video_register() publishes the video device node with
video_register_device() and only afterwards assigns the driver data
with video_set_drvdata().  As soon as video_register_device() sets
V4L2_FL_REGISTERED, the character device is openable and
__video_do_ioctl() lets ioctls through to the driver callbacks, but
video_drvdata() still returns NULL until video_set_drvdata() runs.
An ioctl(VIDIOC_ENUM_FMT) arriving in that window reaches
video_enum_fmt(), which dereferences video_drvdata(file) unconditionally
and reads video->type on a NULL pointer, crashing the kernel with a
NULL pointer dereference:

  BUG: KASAN: null-ptr-deref in video_enum_fmt+0x5f/0x280 [qcom_camss]
  Read of size 4 at addr 00000000000009f0 by task v4lpoke/88
  Call Trace:
   video_enum_fmt+0x5f/0x280 [qcom_camss]
   v4l_enum_fmt+0x115/0x22d0
   __video_do_ioctl+0x317/0x650
   video_usercopy+0x3a2/0xa00
   v4l2_ioctl+0xd6/0xf0
   __x64_sys_ioctl+0xc6/0x110
   do_syscall_64+0x116/0x5f0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f

Move video_set_drvdata() before video_register_device().  The vdev
pointer and the video struct are already fully set up at that point,
and video_set_drvdata() only writes dev.driver_data of the zeroed,
not-yet-registered device, which device_initialize() does not clear.
This matches the ordering used by other V4L2 drivers, e.g. vivid.

Fixes: 0ac2586c410f ("media: camss: Add files which handle the video device nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/qcom/camss/camss-video.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Tested on a v7.3 KASAN + LOCKDEP x86_64 test kernel (driver built via
COMPILE_TEST, probe driven to the registration point by a stub platform
device): with the unpatched driver, an ioctl(VIDIOC_ENUM_FMT) issued
inside the registration window crashes the kernel 3/3 runs; with this
patch, the same ioctl in the same window returns 0 and nothing crashes.
The window was widened to 3 s by a kretprobe on
__video_register_device(); it is a few instructions long in an
unmodified kernel.  On master b83b037f934ea2bc only git am (clean) and
checkpatch --strict (clean) were run; the touched file is byte-identical
(blob 0852eb6f1315) on current master e844957d87c06463 and on v7.3.8.
A reproducer package is available privately.

diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
index 0852eb6f1315..22c03be7849c 100644
--- a/drivers/media/platform/qcom/camss/camss-video.c
+++ b/drivers/media/platform/qcom/camss/camss-video.c
@@ -739,6 +739,7 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 	vdev->queue = &video->vb2_q;
 	vdev->lock = &video->lock;
 	strscpy(vdev->name, name, sizeof(vdev->name));
+	video_set_drvdata(vdev, video);
 
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret < 0) {
@@ -747,7 +748,6 @@ int msm_video_register(struct camss_video *video, struct v4l2_device *v4l2_dev,
 		goto error_video_register;
 	}
 
-	video_set_drvdata(vdev, video);
 	atomic_inc(&video->camss->ref_count);
 
 	return 0;
-- 
2.43.0
