Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692632;
	b=DSqJ0vsbLjMZwE1xVwWqBT127s5uyV7E1ZZhyzfq8FVumveGgOBxM02H9/gbaGyAsANU
	 bLsvjExq/QyrCKjuS7dtJWxdNsT4qXQbK+tR+dKcACUe1d8Bg5CnSestaxSFc3F/YmIjv
	 Tqf0NSXv5NtpeCE2wJR+UQjkt0GvgFHuolV9Q9WN+QcmNKD3rMYBY3qSfiKNqwq/6wLAi
	 mnH8Jd8YSkNTMyabPVWyuYX5BcgxG/LWQ//UYRqnX3+WR3TkYuClRCWsX5n740qZY6N/r
	 rd6oBaMXWUfPz/rdedV4NSRqiKTuz/z8aWTOMuV1d7x14w6r8/l4goVdSmZAEqOLXGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692632;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=ggGitxfsuxmC65LQ0/P7B3NM2rOQ/87QyIHEC8tQ4Eg=;
	b=4/oYtpCWo3aaJUxVyWlDtbkp9zdYQbVK9u3EEnTgFE5JAYcVMIFo4aDLnotgqjW7dytv
	 DQjY+D/5IplBogQuSRXisQnuE2xvNMzdRzPgTSPheG/izCcnSd4kzKsp4M1r+svI8xsCK
	 IabzMA7wA7VRiuzysq3O8RPWmZhRIO08HsAQSavTVt95rNd+Lbb8qyJX13PVp7RCwMtv5
	 k6hkCUeu+eoOqvlp4dhZYGaeBGfTXW3GRrTxjSv6HcNVPkyUmihv3M+gAxwD3FbW3taQL
	 NGRDIGxUGsKUazbWZt8q6Z+Kpthryb6tvBZ1KmYi9ipn0iByFGsXAsCngtxESgvPLCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=npU0eT9r;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD14606A31D;
	Tue,  8 Dec 2026 01:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AD14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=npU0eT9r
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=gg
	GitxfsuxmC65LQ0/P7B3NM2rOQ/87QyIHEC8tQ4Eg=; b=npU0eT9rtRcgGNZ6n+
	UTgl/ML7HM9eYGLCxRWkYH8bXacqVTKN4CZQ87EcJOptA4PS2eEkfLilRLQsI+b2
	DdirvyXSWDbR5FoEeRzZqCZRPd1ia40F43PPmptUVau5n1CIdYijEu4muMO6Um+i
	GBI+EaUVEFf9NHy48wDwYm9MA=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wB3O8uFWhdrNPeEMw--.46178S2;
	Tue, 08 Dec 2026 09:16:54 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>
Subject: [PATCH v2] media: s5p-jpeg: reject zero-sized compose rectangle
Date: Tue,  8 Dec 2026 09:16:52 +0800
Message-ID: <20261208011652.353-1-shxzhaosr@163.com>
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
X-CM-TRANSID:_____wB3O8uFWhdrNPeEMw--.46178S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7KF15uFWxXryUJF15Ary7Wrg_yoW8GrW5pa
	yfCr9rAFWDGr4kXw1UW343uFW5Wr98JrW0gF47u348t3y5WwnrAw1j9as8JF1DXr1vkFyF
	vay0vry3CFWjvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0piLZ27UUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7gZYlmsXWoY5GwAA3k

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
v2:
 - Return -ERANGE instead of -EINVAL for an out-of-range rectangle, as
   suggested by Andrzej Pietrasiewicz.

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
+		return -ERANGE;
+
 	w_ratio = ctx->out_q.w / r->width;
 	h_ratio = ctx->out_q.h / r->height;
 
-- 
2.53.0

