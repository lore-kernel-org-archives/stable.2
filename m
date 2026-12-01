Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796120486;
	b=Vf8c0nD5/YAtZODVn+nG7bg/WOjwCHrR1kVb0ielHER82hcrgPzGZz9IE+I0paO7Fkux
	 iRgCMQ3AW3jG50Nu8+ecXaBPslpTzYMV7bRrLV4O3k+ulF86FEdLWLQ3XIxxaTEIRTudz
	 YfbdkAbO8M8LDGOiuax+fzq2CKPKWpZUoOnOym2XJyV23J7UVX7BbUTKvAcXC2H3x5ohr
	 +PjTiFBCUucTKWeJ0Zt3iPJMJsBvMPvHTGxgdkl5pIkQ1bKDxlUQ2TlW9GKNBFZgFIqUS
	 YCZ0Se6AvcL9j6V9IlTpPEO4f2BexCCsykRrsNGYwX5Y9uGm1nAYpyIYrwwdf2sDm0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120486;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ew0F3BARGbwIJmbDpmWXQky4LwWJiKKdnm6NkLE9uPQ=;
	b=FeJwPxzfFwKtyW+poGbQzvpnLCz+BuUdq3S2Xb11W2Mc999AIw9UkmrLB9HRfDdyw6bV
	 3tM1cI4+5F5kr8Ea8q3nx3p4cJWsjnyoCP3er3EMMJ9sIx/sWn7an55YEd1M8pwJT7kpA
	 v1MMhObn5yBcyx8Sj5VttBN+CjwZ8+O+/B3NsokWcENX2t9A7k8n/a8PPgtNrJk3zR36j
	 Va9tY1P0Y4wOmtDl0Q/XyLLSYJ+hHmIRO9mmtGgAeK9pAz//oQdBNoWb1rCixGach7xha
	 +QXGkyWo6qem/EBhGQCmaqV5eGw0XWirqBw0j0lcI8tNtCAxUzQDRDZ9JLUUC7c4GAA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+hJLbNQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9871B606A31A;
	Tue,  1 Dec 2026 10:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g+hJLbNQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796120486;
	b=hKJUiDUO4yiOtashhU1kfPeTndHfz6ts/LpoN+dRzROOk9+i1XFqnVvu6MI2s41Dn0HC
	 km8xdpZecZojAUc9nP6G17Ck1a91UeZw2cxVjnDPFH5GPmZW62KzA/B8Fv32nhHdDn2Nv
	 Vd3LqLq7JLVWmbDWHoln7oIIrigYPpEM1htUHvIfL6lEejq+xnWnvb5bm1zin1O8BHsy5
	 HCbQNcMHU7pJ78I4hwhWEcWjsNhnnQe51n8TavZy6F8LBoi2dWPivA99APMHipOT4g7ZW
	 TJcieVBOoroirtXzUncMAbIKnpw2p9UceDAE75Lvvsbn1vlVQrjAk9ewnfWgAHLU0tQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796120486;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ew0F3BARGbwIJmbDpmWXQky4LwWJiKKdnm6NkLE9uPQ=;
	b=eMPDm4W34uTMgpqJrrPEhqjH9EL2KSoM5OD7PdZPbpFvAgfciGEMfUpxXEurFpYI3dBC
	 cBNSiHWl37DxYdpwsmAiQO/OJOtl3hTwRyRf0ztIWzOvodzPYitYOuS22sTuMbkOzvPy2
	 hjz5eeULW3F7Hwr3GW1oLkJTeukP3zUZq9KVRH4BqC+g4+giUvtpD1EGy3vvnSfKNBkSL
	 XbRFlKPtDRIvVBlTLoZYg+5M0WZRRg1SAyFZji0hpJSHk+esM6TDD5o+Ycxnw+vr5KvfP
	 dOoxqNi6cxPpVuPHSt6TNKda6Pfo+7N1S+VpAC9AWTB+JQ6Q3Rw2Vn77GYIte0y5z5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECF5D1F00924;
	Tue,  1 Dec 2026 10:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796120486;
	bh=Ew0F3BARGbwIJmbDpmWXQky4LwWJiKKdnm6NkLE9uPQ=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=g+hJLbNQvQCaajPELhGvEbOfvfqP3ybwLRmvAzLUNWpG3eSoUAQA77MFrbDakNOwD
	 CCs0iEbHa6u8uDBzkeNG1dT79+aF4eYGbKwDIa2y1Wd85fdkmokBkLUrMlrlDq0rpr
	 j0H44EMBsgNjdSj4V4o1U4yOBEYWg44NgAG4zw7rqAno8QUI0r4auSibB6Uc8ElUZH
	 3SOa9WUDR4mJI6f3cKFF/bsjCMpzZmBs17QcLJZ261OmFiQ1YyPZSpMNNyXE+TJ60P
	 lhla5LkuifxW7Km5nVQHJOGah9qvckXkTojo23DszW3hqUhYad1YeMTRrLwDDlN8MY
	 1F9XS3nKiZQ1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7CEA94ECEE;
	Tue,  1 Dec 2026 10:21:22 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:21:22 +0000
Subject: [PATCH v2] media: verisilicon: Only accept formats of the queue's
 kind in TRY_FMT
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
Message-Id: <20261201-hantro-fmt-role-v2-1-58da5029311a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNwQ6CMBBEf4Xs2TW2YgVO/ofhAGULa4CatjYaw
 r9b8OzxTWbeLODJMXmosgUcRfZs5wTykIEemrkn5C4xyJNUQgiJKQzOopkCOjsSXvNz18i2LLR
 uIa2ejgy/d+O9/rF/tQ/SYdNsjYF9sO6zX0ax9f7bo0CBdClVp0xeyMLc+qnh8ajtBPW6rl8P0
 cNIwAAAAA==
X-Change-ID: 20261112-hantro-fmt-role-743da2b98ccb
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120482; l=2238;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=6p1bUOCNg76TSkeJYV4Vwte60DXAbVLia6SQlVHZl5Y=;
 b=qXl6x6O7TdKNthO/Y5Vf2qyb+pPfipRBgkhqWGgRmg5Y7hUcksrXsotMbV3spsH2vpx2KPtSW
 XC0BKjtiFsJBMGPZDt2somhOfb4caavwLDIj31UVPFRVFeCcWQJEVBA
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

S_FMT accepts a raw format on the coded queue. sizeimage then stays zero
and REQBUFS hits WARN_ON(!plane_sizes[i]). Use the default format instead.

Fixes: 775fec69008d ("media: add Rockchip VPU JPEG encoder driver")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/20261110-hantro-jpeg-enc-fixes-v1-0-fc4dc7e985d2@gmail.com?part=1
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Sashiko listed this as a pre-existing problem in its review of the JPEG
encoder series (Closes link); this patch does not depend on that series.

Orange Pi 5 (RK3588S), 7.3-based kernel, unprivileged user in the video
group. Before: S_FMT takes a raw format on the coded queue of the VEPU121
JPEG encoder and the VPU981 AV1 decoder, and REQBUFS logs the warning.
After: both return their default coded format and the log is clean. The
coded format on the raw queue was not exercised. media next: build only.

Developed with Claude (Anthropic), which wrote the code and the commit
message; I reviewed and tested it.
---
Changes in v2:
- Shorter commit message, code comment dropped. No functional change.
- Link to v1: https://lore.kernel.org/r/20261112-hantro-fmt-role-v1-1-e596d6f4828f@gmail.com
---
 drivers/media/platform/verisilicon/hantro_v4l2.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_v4l2.c b/drivers/media/platform/verisilicon/hantro_v4l2.c
index 8d9545423c65..65eae7293f2b 100644
--- a/drivers/media/platform/verisilicon/hantro_v4l2.c
+++ b/drivers/media/platform/verisilicon/hantro_v4l2.c
@@ -337,6 +337,8 @@ static int hantro_try_fmt(const struct hantro_ctx *ctx,
 	vpu_debug(4, "trying format %p4cc\n", &pix_mp->pixelformat);
 
 	fmt = hantro_find_format(ctx, pix_mp->pixelformat);
+	if (fmt && coded != (fmt->codec_mode != HANTRO_MODE_NONE))
+		fmt = NULL;
 	if (!fmt) {
 		fmt = hantro_get_default_fmt(ctx, coded, HANTRO_DEFAULT_BIT_DEPTH, HANTRO_AUTO_POSTPROC);
 		pix_mp->pixelformat = fmt->fourcc;

---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261112-hantro-fmt-role-743da2b98ccb

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


