Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366264;
	b=rrUG0fY4R7YBhrqVlhq7u3M9ALhRLlmoa4q1PBnvVq7sJl4uqYW0d5DT5hJFlYwhd4gZ
	 PdMu1prvBWCcu+zAwqamALGwUqt6g6vRpMXTj23EbVLBS9BPsPNwN0WcIPxE5yacQo0Fi
	 snMboCE0JwNguO+IZMZdrhMIDqFlxDYfGcAt+crwPJc2IRLgMpQtVxaLhEpfXpZ4fqPuW
	 Lj7qfRMDTMOvTcZsCx/HVzk9oW106DaAXGILTd4I8BIPLG00Z2JwAcVs/LbDrowznsgtv
	 ZGpaLthswsyNZYOsIs4ghIdgC5xRK9PQoDlxMeoLHrui0y53/DrlaOMRFBKNN3s3V4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366264;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=miqAOtYt7nUsLKfuyouQIA3YqZJ6ncQRnH9sOjPLJTU=;
	b=WA9FAdO5r3lY+hQT2vFEyYix28JZCsW6e2iCF9+yWxf6XCYH6bCxtegLD547EKI7+YY1
	 BFgj2Uz1M2husdusVJ8gwS3YisbMyaU7IYyIAoM7fBtniMBOTClE8dZc3eTUZeyQo+Jzi
	 caoMT+3eg7dsj7A8GGHDLe8BLiM/+RiMxw2HbBA7vHrMLUmKPZgUnlXRdJH5Hl+4Imbfe
	 43ML4tMLY9ObExkDN1V617vYoMpD0yUez2LmAIoR+u/0yQKZX7TSPJqNoirBNLNpba961
	 VcxTHlqFIiD2VJxZbdFEZLzpMAjzb6PwTzwC04FD/fHcsdqK6Ke3j0rZWnRuv7Y96/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foBGc45w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82C4E606A339;
	Fri,  4 Dec 2026 06:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=foBGc45w
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366264;
	b=eGpcc4iiIFo6YC5ggX2SxS2oXJQvfIWalZhsu7Mnazz0+cWTjFQhsmYGwQXmxvykllKK
	 aiRBQioGv8SmE2fsoBQE55My4DaLbYieQL33CpdVbGhHMLAy/o6H/vghaYUrWmFIQuknS
	 uM3lnpeXOsEzFR/5p4ENWKgyulmu9ofzPuHxPeLt92yF0+Wb1jaLJNSjVUiOKEvo9C62b
	 kYp6gH7vhmwzQ4j6ZkKZdp9fZkrjHK4W+cgfywbf6Y68O4HarfNAUGdHBSrSJxo+rZ3Tn
	 6VC/Zh4xV2Mgd9+Hn1EtOO6hVg7tYzIDEL2bhjPYOGhZdswe7LVlx1Xu32v3SM7Zw9w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366264;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=miqAOtYt7nUsLKfuyouQIA3YqZJ6ncQRnH9sOjPLJTU=;
	b=W1Vw2vxFvI3uIU7NpsKFr2hAIvrY8/6LSJ+u5K5PD1uHI82TJtWs26HZdjWOc8mZtmFW
	 IgJrnBw0xbB6epNTJ+SJAFYd9O/Blr+CnmUnMbKVBAXAb7N7Gu+EQ+ANZU5Dp2bCDMviz
	 3NYW772qzNV2Wws5J3Rdn86nTql9ZNNsK8YqQVAtEmus9KXfaMs79QKNoxfy92NyTcCGQ
	 9Idd5ug8LM3E/4Wo2eASbD6Fmmwh6ivCrKfbmRtG5Ac0qo2u6P0JI1yOHMF6jEqzIHU+c
	 qSuL/bsolWDU6xAPbgB0rBHbv67uGa2zW0lA6MkK2SsvuPgMDTz1VGvwCZEaEZQYYcw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AD6BB1F00931;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366264;
	bh=miqAOtYt7nUsLKfuyouQIA3YqZJ6ncQRnH9sOjPLJTU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=foBGc45wmDZCjHaKFguQg3GuXRTmttKkbZNpLNaIT44XbNblAR21XLPn/GHEXXpDM
	 mwMaJrJE/Jnuq2IHS1H0YJCobhH3z6aXXv0qHqrIX5wM2h4j7nVD0jcAuZPiw+4Yuc
	 aZxqnhN0py796Lo2HajvTzGefQq7HPlmgWkOJfmbbGjrvRNZ6tmvxMCDPa5rtuHp2+
	 aMYi4pjbrkBWkm4qU8PdNcLMEtjJL4aDTws5fNEGIOG0s8DZNAlnTBQVg2Sxnu8Gul
	 V5CzImG2puVkRjo/6y52PaZSYiNTSpolE0g/aq5+v1WHZ8KBkzwtfvl1ybAPQ+8OHe
	 QnTVEhMXsCJbw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A3564D980;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:43 +0000
Subject: [PATCH v3 3/4] media: verisilicon: g1: vp8: Use the decoder buffer
 for missing references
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
Message-Id: <20261204-hantro-dec-size-check-v3-3-06a758c784e7@gmail.com>
References: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
In-Reply-To: <20261204-hantro-dec-size-check-v3-0-06a758c784e7@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, 
 Andrzej Pietrasiewicz <andrzej.p@collabora.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>, 
 Tharit Tangkijwanichakul <tharitt97@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=2026;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=XQbjPN9CsXXUA9ljz8c1AJSRq79mG7waPJnIxkq+o64=;
 b=V6QtWBR6DoGb1hcOZDDeHdu1HZlQVk/Gqp279Z/T31KuBgdiejteelB5qNyLYpytBprz9x7nn
 Of/SRbDM7fzBktGoi5TmAr1DNcyEVQNok5D8XD3QYxWLGSXF4BTAdBu
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

A missing reference falls back to the CAPTURE buffer. With the
post-processor on, that is the post-processor output, not a decoded
picture in the decoder's layout.

Use the decoder buffer, as the output setup does.

Fixes: 8c2d66b036c7 ("media: hantro: Support color conversion via post-processing")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
index 6db06aca4511..4e50ec804397 100644
--- a/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g1_vp8_dec.c
@@ -378,7 +378,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 	if (!ref) {
 		vpu_debug(0, "failed to find last frame ts=%llu\n",
 			  hdr->last_frame_ts);
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		ref = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
 	}
 	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(0));
 
@@ -387,7 +387,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		vpu_debug(0, "failed to find golden frame ts=%llu\n",
 			  hdr->golden_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		ref = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_GOLDEN)
 		ref |= G1_REG_ADDR_REF_TOPC_E;
 	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(4));
@@ -397,7 +397,7 @@ static void cfg_ref(struct hantro_ctx *ctx,
 		vpu_debug(0, "failed to find alt frame ts=%llu\n",
 			  hdr->alt_frame_ts);
 	if (!ref)
-		ref = vb2_dma_contig_plane_dma_addr(&vb2_dst->vb2_buf, 0);
+		ref = hantro_get_dec_buf_addr(ctx, &vb2_dst->vb2_buf);
 	if (hdr->flags & V4L2_VP8_FRAME_FLAG_SIGN_BIAS_ALT)
 		ref |= G1_REG_ADDR_REF_TOPC_E;
 	vdpu_write_relaxed(vpu, ref, G1_REG_ADDR_REF(5));

-- 
2.55.0


