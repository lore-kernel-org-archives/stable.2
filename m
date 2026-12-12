Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086930;
	b=pWAuH/6imYRWsaqhqCSQs2ppqFtyIlJk1gS5AsAgOYWtfQcNIIArDVouvo8Gjub/ri4n
	 Hcgxw/TEzFbJdGr4YKybZJV2s/w3xtUyDZGXWPdCXjMNeFCxFQaepLbjh5enaTsCv2VBK
	 olsQk41imGWyMhCL7iC2fLqHIkI+8cECKLk/DDJ8ld3sXJE0CbAfzz63eO5PFsQs063FJ
	 WZ8t3G7LdQKQESlJb92hGVbvCLsvszId8J5s+nsU7JyrI0hIDHIJOjNOhYQiT6Ndl3Uey
	 FLiALDOg6f2S8oBPFUVCS+t2Jvf3j490du690RrUDKSB2hLKaEjAu/LXpvypKEfXDDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086930;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=9G9+fyiyVXVElGo7+YFIXFJTnl1IXUJmNnSyj+GztVA=;
	b=Gs7Og0LzUSf/Tm3AKifLirLoKslQiZ2jjLQbg8rGmh6NooYcIpt/NJrpFvg1MSrnd7An
	 a+mYk/pAsdmzrBAZFA0Gz57gHDb9IaZCei1ZTdFnvwLqqBrW7ejTyXVaVw3wGKyKaLDk+
	 /SkDA7d7O34icwkXovSNN0AceWuPmvH5Sj7Ho9FiGJn/mmk2CpKDEsTORfz/JIwto2LVA
	 wI5HZ9kRljZjHAf/vRoe1S9GlHQ3r/infLYowEgk7gxWotSMtUO+SQKD8gXnMUSe/bThB
	 pC5YaNrYHuQbicBajGZUjVIasckLQfwRNG725z2owse85Pl+eeId/+ZXewm2OSPZ0Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KZWH+5pf;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0FBD606A31A;
	Sat, 12 Dec 2026 14:48:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0FBD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=KZWH+5pf
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70b04ee6b;
	Sat, 12 Dec 2026 22:48:44 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] media: mali-c55: set params->mali_c55 before video registration
Date: Sat, 12 Dec 2026 22:48:40 +0800
Message-ID: <20261212144843.3796806-2-yuanfuxie@stu.pku.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212144843.3796806-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa26aba4f0203a1kunm5859d69d120597
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTR0aVk8eHx8aSk0dTBlLS1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=KZWH+5pfff7kzvcEGeeySWU520ePvdIDCTRVkuTHdbuXqp1NM+X2y0yQL8KxOoUn+CbebEyPI61fhyh40JrPHtGwDsawMOLvcqWAbDvBZiw9Hrx0v4tEcWJL8kZCrBNGzmjMYpqXiON/IKAa6rXeiiyXQVWcEVDBzNRT9CFFyLw=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=9G9+fyiyVXVElGo7+YFIXFJTnl1IXUJmNnSyj+GztVA=;
	h=date:mime-version:subject:message-id:from;

mali_c55_register_params() registers the parameters video node and
stores the mali_c55 pointer afterwards. video_register_device() creates
the character device and the sysfs entry, so the node is openable
before the pointer is assigned.

A VIDIOC_QBUF on the open node reaches mali_c55_params_buf_prepare(),
which reads params->mali_c55 and passes mali_c55->dev to the buffer
validation. The pointer is still NULL and the load faults at address 0.

Set the pointer before video_register_device(), matching what the
capture devices do. None of the error paths after the registration read
it.

BUG: KASAN: null-ptr-deref in mali_c55_params_buf_prepare+0x46/0xc0 [mali_c55]
Read of size 8 at addr 0000000000000000 by task repro/84
Call Trace:
 mali_c55_params_buf_prepare+0x46/0xc0 [mali_c55]
 __buf_prepare+0x1c7/0x320 [videobuf2_common]
 vb2_core_qbuf+0x532/0x930 [videobuf2_common]
 vb2_qbuf+0x165/0x220 [videobuf2_v4l2]
 __video_do_ioctl+0x317/0x650

Fixes: 01535ea086746ebc9ba3b0d817285ae89ec5ae0d ("media: platform: Add mali-c55 parameters video node")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---
 drivers/media/platform/arm/mali-c55/mali-c55-params.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

Tested on Linux 7.3 (c03c1a14507d, KASAN + LOCKDEP debug kernel) with
the unmodified mali-c55 module: REQBUFS plus QBUF on the parameters
node while video_register_device() was returning produced the KASAN
report above 3/3 times; with this patch applied the same trigger
queues the buffer until the parameters are validated (QBUF returns
-EINVAL for an empty parameter block) and produces no report 1/1.
Builds with W=1 and the default options add no new warnings. On master
this patch was only applied and checked with checkpatch --strict.

diff --git a/drivers/media/platform/arm/mali-c55/mali-c55-params.c b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
index 16e895e3488e..103083aea2d0 100644
--- a/drivers/media/platform/arm/mali-c55/mali-c55-params.c
+++ b/drivers/media/platform/arm/mali-c55/mali-c55-params.c
@@ -1049,6 +1049,8 @@ int mali_c55_register_params(struct mali_c55 *mali_c55)
 	vdev->vfl_dir = VFL_DIR_TX;
 	video_set_drvdata(vdev, params);
 
+	params->mali_c55 = mali_c55;
+
 	ret = video_register_device(vdev, VFL_TYPE_VIDEO, -1);
 	if (ret) {
 		dev_err(mali_c55->dev,
@@ -1056,8 +1058,6 @@ int mali_c55_register_params(struct mali_c55 *mali_c55)
 		goto err_release_vb2q;
 	}
 
-	params->mali_c55 = mali_c55;
-
 	return 0;
 
 err_release_vb2q:
-- 
2.43.0

