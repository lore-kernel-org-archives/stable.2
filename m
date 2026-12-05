Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433906;
	b=FynFQPf6RKBFo/vzqrCyWs0Hof8OwLCf1O9dn61dmfTRxPsd2D7Ml1o9J0OD1tqMWxYV
	 yeQ/pmIRporc6NGEzkVrOMfq7KkTlS1UsqP+Jp+Ef6n1OJacJF1zTMf/zShQztMkk8N1X
	 tU1mc/ZlIt9h4JXbV1VAGg+rvaSNx475bXRlhuhMTzAAx4oKTazGXd6I/41OTkDuTOJhv
	 Wv6L9HgQ9Ny4uOhQ0VxzE6FY9wgB2GEm4FjgwO2m80wGZKmhKfEn/Y5ibws4kRqhnSVyC
	 humnaH16JpKC1d9IHJE6ZzcXp0xmqvvByR/Rt/bUAHB+bMbpciPgCGWL84qi/Is6r1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433906;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=H0vpOBAZb19f7tCbNV+4nyaZLVAG/NVK+89SMsbOawc=;
	b=NBPzj6z3qYqqjGM+A8CfeFDOxQephazGBTv4wWMcxNFiuqsy2Mi8OGXlF5n7Lf9RwqR/
	 DSeIeLm29C2sN1YVI9Jbc6HFZu92Bgfd0SoGaofj6LCAsdRkONbv8A/Y7c6Ufb7PW0TR7
	 Jo7rYelOusqcScT1XeuNN7OdqXPh/G4MiKpaH85NvGzLZos+ZiZkNwNB0AvTl3V+345ug
	 VDriD185V3vpo7lRR80ZZqvfDwFmiY+FIxx49LiQx7xZUntmHkjIbq38Fl8YSOf5Vi2kv
	 W8hr8ZbJcpZ9eLbk1OtxrvM39Jq29TeMzxcO8xoVGIVjeCeO0cPcaTA0nnvkjiAPWMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kyAqkDZl;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C647606A339;
	Sat,  5 Dec 2026 01:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C647606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=kyAqkDZl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=H0
	vpOBAZb19f7tCbNV+4nyaZLVAG/NVK+89SMsbOawc=; b=kyAqkDZlQS6JSkHg4v
	V2bRzN4WMtAWoCUVAtvY8Iwxy1WL1y9oCi8UJnslCH7mhcWb5HMMTvidTVO5qnFk
	UqJn+GLScIOu4g33mK6AlEOVjvUtByj3kOFcyVaUiaoyN+lFA4iWaCrDLtauS6Bv
	XGsknoaPklk7elXqMESSJ5Scs=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wBXXZblZxNrtH68Lg--.58234S2;
	Sat, 05 Dec 2026 09:24:54 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
Cc: Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH] media: s5p-jpeg: reject zero-sized compose rectangle
Date: Sat,  5 Dec 2026 09:24:52 +0800
Message-ID: <20261205012452.160-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:_____wBXXZblZxNrtH68Lg--.58234S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7GryUKrW8Aw4ftw47WrWrAFb_yoW8JrWDpa
	yfCr9rAFyDGw4kXr1UW347uFW5W3s8JFW0gF47u348J3y5WrnrAw1j9as8ZF1DXr1vkFWF
	vay0vry3GFWqvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piTGQ3UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gay8GsTZ+bd8QAA3-

s5p_jpeg_s_selection() passes the userspace-supplied V4L2_SEL_TGT_COMPOSE
rectangle straight to exynos3250_jpeg_try_downscale(), which immediately
does

	w_ratio = ctx->out_q.w / r->width;
	h_ratio = ctx->out_q.h / r->height;

A VIDIOC_S_SELECTION with a zero width or height therefore divides by
zero in the kernel.  Nothing validates the rectangle before the divide.

Reject a zero-sized rectangle up front.

Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
 drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index 7670cc7..2e8e13a 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -1703,6 +1703,9 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
 {
 	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
 
+	if (!r->width || !r->height)
+		return -EINVAL;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0

