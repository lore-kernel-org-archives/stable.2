Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797150075;
	b=qekqK+593lWjcTen4IPNvLDEanyCFXjW/QWWDsb1rYDOJJERQn4NnD7MiQfGwyWvLmtI
	 hgLsszVKtTPzCUjVjjD0cxrbruPTSsTsBHrJY9jF6umYw+IWy3LX8zaKw777yBzJErJoT
	 3XQtmQ8v/JdmfDEVxqcHJgF68tmAciH86M1eBqFbEIzlP9jey8x9c1vRHopCJY3jFO2/H
	 j3WfkBW7iK+tY+bYiapEibaqxaa+u6Z5YS8BH8MxDtFqEeA64fmVByOmnEjMbaqfwexz0
	 TmZ3Tm5aMiJ5TfWgQTFkKrCAeR97bGTlPidafa8+JsQHO9wjPRWqRO/L0H9UqttMeAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150075;
	h=DMARC-Filter:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=jDHskTxYMpBX+ym6z/I1KdPm4qV82VAOunzXnd0+IaY=;
	b=c6nX1X+0VaJHHU75aR+F5jLGlDF78GlG3Yf3wrydq+QCOSjiHHojFw1IaNjtpYst0H1A
	 JXIkBq6KO/aBqR3BC8wb2u59jG87rKoQmtKJDOPzUUx5p+H5HhQA3umLNSTYMJ53cizzP
	 RrALPU+7iXh0lqkTK7VSDJKh5STT7oZVF1a4Za4K/bcP6UitXXeLQ8/DNaw4cMzf3DM/9
	 p8zAg8SmVOV1PgsbGXoG/2PrXwxkfRjYJ8Y6vQzWIhb9NPfSGJMCNleDFS4OABtYIyl8b
	 UYNACG4/YPFZ4WmxFJc2V3TYZ4PY0///ErlwDNwLH8f4limL+8BfEHTQhH1kZo8MzMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YHQX3rAU;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 813D2606A31D;
	Sun, 13 Dec 2026 08:21:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 813D2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=YHQX3rAU
Received: from [127.0.1.1] (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b842088;
	Sun, 13 Dec 2026 16:21:07 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Date: Sun, 13 Dec 2026 16:21:08 +0800
Subject: [PATCH v2] media: qcom: camss: set vdev drvdata before
 video_register_device()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261213-b103-v2-v2-1-e7f26aee4d2a@stu.pku.edu.cn>
X-B4-Tracking: v=1; b=H4sIAHNVHmsC/zXMQQqDMBCF4atI1k2YmbTFdOU9igtrJjUUoiRGF
 PHuTYUu/8fj20Xi6DmJR7WLyItPfgwl6FKJfujCm6W3pQUB3ZGQ5AtBy4WkdgjOGuuMqUV5T5G
 dX0/p2ZYefJrHuJ3wgr/1bwDS7aprhQAGSEuUW+6Cy6vnJs1ZTZ+s2GbVB9Eex/EFeEjlcaMAA
 AA=
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org
Cc: stable@vger.kernel.org
X-Mailer: b4 0.13.0
X-HM-Tid: 0aa26e7dcadf03a1kunm3e1303e314af9f
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHx5IVk5NTx1PH0hITE9NSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=YHQX3rAUo0bZd7IZ3VTjnlVqq9ilL/SiyqUnb71BIJ9TTm2XrrjjkTypkLwEfsIPFczRJDwqSea7a1b4FOs1OALU3Nd3yaOoIWiNB+oEyiYEjqtAOmxNrxOkssbf1a4Zkkua1v7badpi13wDxq17tejq0nnsgqKsiw0ADgSUt+o=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=jDHskTxYMpBX+ym6z/I1KdPm4qV82VAOunzXnd0+IaY=;
	h=date:mime-version:subject:message-id:from;

video_register_device() makes the video node usable before
video_set_drvdata() runs.  A user with access to the video device can
trigger this during probe, causing a NULL video_drvdata() dereference.
Set the driver data before registering the device.

Fixes: 0ac2586c410f ("media: camss: Add files which handle the video device nodes")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
Fix the probe ordering so video_set_drvdata() runs before the video node is registered.
---
 drivers/media/platform/qcom/camss/camss-video.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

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

---
base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
change-id: 20261212-b103-v2-3f10fd9df998

Best regards,
-- 
Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

