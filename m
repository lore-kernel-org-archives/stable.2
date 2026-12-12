Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797050276;
	b=D8YV/Wvr7z8FSdY0Pz2zrFjKFoiL9N6tQh+wRgw6nn1UCd1Vdv4R9KKuefOETWZNDLY/
	 gT/+u787LLwLVgm2AI/fFJoIse6IcFrIHvzeCMAMdfalkTAJ8uwJG8/F8Ms+Ves6Kvhph
	 R+wYPBKL58c2j+f9Q4fjP6FZdYJNrq1nw22fBWDLVejZYKUOF+bH9DlruVSq3thD3t6nB
	 PZM4RhDvurmBGDIL4FsobG7gNnLchskoH1biaGHT8wPmd5DE9nSI0tvTaLtm+oysAL8z/
	 U3S0GvPi/M/ROgp91XFAP8Sp0eZSYFB7YntqAv/6iqyVXKuEyk4icXLM293jGsRWblA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797050276;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=xXwluXmvQzwYB50dmVrlw1deDp4xwl0ym4ki7+G+QpU=;
	b=2YcR2G0wpjZ+NSztgDka0mVNvOOl8JxIqdT227d3GOXk7QuttwtOM9xm3NvlVJsIPFbR
	 h+x7wf0LxefSdn3dPJd/+PLONt0hNBhdUnDLy3sAo0x1at235mX4G/Z0QIND61YJpjSZN
	 AjwHoInZufggS3zk78fZVz7yji9/ned8jzTb6B3I2/0ABnvAyxpD/DFSJGBQXZVZ7UO1O
	 m/jqXlZghdvwvMWnEhM+qjyjd4sA50UupFOXlEsA6DDqRwfY4V1QDs+yXOsrd8oxm9EV/
	 SdZz9WeNVHCuh1gijQE0EefgZmgNZOnSp5opSjwszj7BliA4yda2DXqLRZzGGSECrEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iYDiFv1J;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C73606A31A;
	Sat, 12 Dec 2026 04:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=iYDiFv1J
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70aa14e46;
	Sat, 12 Dec 2026 12:37:49 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	abhinav.kumar@linux.dev,
	mchehab@kernel.org
Cc: linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: iris: set drvdata before registering the video device
Date: Sat, 12 Dec 2026 12:37:47 +0800
Message-ID: <20261212043748.2932141-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa2688b001403a1kunm467655851031ec
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCGB1JVkhNSxhLTENMS0gZS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=iYDiFv1JfFwZj7vDpbk3p5Oze+N4Nz8B0YrY0wVhpAmyVTgyRaiwlYxhv0cSAbbIPRENJqjHH/VbhbkhKdUVeDPvjepmID6FlSf11k068L9XvKiO/RUHzBDqus/KHPHfU2jxmAHfuLgVNPK5wJBFm6Vw4jQbySJ1U/cHpjNrK4A=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=xXwluXmvQzwYB50dmVrlw1deDp4xwl0ym4ki7+G+QpU=;
	h=date:mime-version:subject:message-id:from;

iris_register_video_device() calls video_register_device() before
video_set_drvdata().  video_register_device() fully exposes the device
before it returns: the char device is added with cdev_add(), the device
is registered with device_register() (which emits KOBJ_ADD and creates
the /dev/videoN node), and V4L2_FL_REGISTERED is set, so a process with
access to the node can open it at that point.  The driver private data,
however, is only attached two statements later.

An open() arriving inside this window reaches iris_open(), which
immediately does video_drvdata(filp); the returned pointer is NULL
because video_device_alloc() zero-initializes the video_device and
nothing else writes driver_data.  iris_open() has no check for this and
passes core->dev to pm_runtime_resume_and_get(), dereferencing NULL.
Opening the node inside that window gives:

 BUG: KASAN: null-ptr-deref in iris_open+0x80/0x780 [qcom_iris]
 Read of size 8 at addr 0000000000000000 by task cat/90

 Call Trace:
  <TASK>
  kasan_report+0x96/0xd0
  ? iris_open+0x80/0x780 [qcom_iris]
  iris_open+0x80/0x780 [qcom_iris]
  v4l2_open+0x11a/0x250
  chrdev_open+0x159/0x370
  do_dentry_open+0x253/0x850
  vfs_open+0x5a/0x1b0
  path_openat+0x96d/0xe40
  do_file_open+0x17c/0x2a0
  </TASK>

Move video_set_drvdata() before video_register_device().  The statement
only depends on the local vdev and core, both already valid at that
point.  If video_register_device() fails, the device is released through
err_vdev_release without ever being usable, so the earlier drvdata
assignment cannot be observed on that path.

Fixes: 38506cb7e8d2 ("media: iris: add platform driver for iris video device")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Tested on a 7.3-based x86_64 debug kernel (KASAN + LOCKDEP) with the
unmodified driver built out-of-tree.  The race window was widened to
3 seconds by holding probe right after video_register_device() returns
(kprobe), and the platform device was created by a helper module since
the test kernel has no device tree; the driver code itself is untouched.
An open("/dev/video0") inside the widened window hits "BUG: KASAN:
null-ptr-deref in iris_open+0x80/0x780 [qcom_iris]" (3/3 runs); with
only this patch applied, the same run produces no BUG, Oops or WARNING
(1/1 run).  Applied to torvalds/master b83b037f934e and checkpatch.pl
--strict is clean; no runtime test was done on master.  A reproducer is
available privately on request.

 drivers/media/platform/qcom/iris/iris_probe.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_probe.c b/drivers/media/platform/qcom/iris/iris_probe.c
index 343e44c6b9c4..da26bf5ea2c3 100644
--- a/drivers/media/platform/qcom/iris/iris_probe.c
+++ b/drivers/media/platform/qcom/iris/iris_probe.c
@@ -229,12 +229,12 @@ static int iris_register_video_device(
 		goto err_vdev_release;
 	}
 
+	video_set_drvdata(vdev, core);
+
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret)
 		goto err_vdev_release;
 
-	video_set_drvdata(vdev, core);
-
 	return 0;
 
 err_vdev_release:
-- 
2.43.0

