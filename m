Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276103;
	b=LRD+oSJ4p4MWF5eejnnQn0LMBPcpETPDUDiQ0vGn9hZIMFF/kSBBqIOEBYBNq6SXQ7ck
	 VpmkZnEWYAcbZmpgmN/HSSQApRV0QN4gq5EHj638Xmf4DgTUpxfuQ0nO4GmuGvdJAtS6L
	 hygb23jDeMT3C7QYmqcFTORsPcAfZL1pfH9x3by6hhttEKvSfemblBF1rEVDPN9jVb0jZ
	 TuuD9WQGzKs+SlVtJt7JrHaN5mIVeQlvDZ+zM5aQHkmCxotPfGtXqAw99nD4LatWthBEE
	 6nTRwzj4Nj3oaNhMyv0ThUF+rmTCG0cQ3QAw1ZcdCEK/Ny3wNKMIE/wTvYGaRTOJYQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F7bxjD7lSpPX76n/LmHNrDrrtydR7HRdIHbcbzKz1SI=;
	b=LZoBOzyG83RjLAaFl9kjIK5MQK720zKwWoaA7JEBR4z5S23uIm+vCvCH+jPvCiJ+4rpy
	 6Yf30SO1/2mYJfTznR5Dq/4H1zKzs9WEmWhmvxja7UM9V6yW/zCpNBeCCPmpvQ0hM6acb
	 /mP/VDsFiKr7NR75KuQbRj7xJcmKO43m69X6wg8VMknxrauZ/hbM6NpW6LjnQ2K7XjjZ6
	 U6/An5IHXEfkuprHb5op+hsefS0A/yi08GX415FZ9GUPoXuq5xlbbbiUVfyCK7qnNfcxy
	 M2stDQ1Cfjrj5/iVh6e/tvBuZJdnu7A8E4/jMqSD2ggdscJJK97+KmQPV4kT5JsA3Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7iNbgiw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38BF606A33F;
	Thu,  3 Dec 2026 05:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m7iNbgiw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276102;
	b=kfxE5Wjoj/Utlgu5kG1N+DwhiDCYX0JU1C5ET3c7EqHHxGwsoUlVbeCBWf8unbIUblLs
	 k5i1Xh4uL0FrniNlYgXvbPhn13uuACE6Dd/oaFq6HqUJXzSR2+ijrXtLXr8Q05dg1DIVy
	 hfJhW+yJadYXECf5pmCc2TDbomPmbho3tj/YtVBxHjQeCGGECsSGinDLYV3F5td7m9sFY
	 6txAEZ44I4jwrrvq4hRuxDIiKap0x7v/cNm5YYVHPszTFjHllFcREsRp1/Ltb9cb02CYQ
	 Z0t7BaPAv4c71rjRIcJtA0zCYaMpg4yXxg1De3GV0zSRu1qPH3OQtK/6jipmNH1n7hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=F7bxjD7lSpPX76n/LmHNrDrrtydR7HRdIHbcbzKz1SI=;
	b=K3Dl2ILQzZUadqBKueVurws8RkksOLT3Ko6X9Chwt6TeKx2oQDRroNYItq4NWt2zWzQ0
	 L7UWncUKuTZ2q/KtnRl3Hz+ONUpEo6Dv8oM4L6VDdV3Zt5sKNofLHAu7NJxurQQxWTFQT
	 J9Dj46Buviva8dB4cBYNIVpookty6OGD1x5EC22/R03I7vSv200R1PCMR/R7dz1ROhXaG
	 FzrSRyyIipyFeiPI37+5N8exoTQJSz2l/MCT1XYmlqJQ3/oYXOOfZKgzv1e2TCfbOPfuj
	 ZwM8XGrIpcQygvGVmjAxh5C9sgNV6TwYLR7cVXOgU94h6dV2UdK0xF2LZfpsgnmdvhw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9249E1F0089B;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276102;
	bh=F7bxjD7lSpPX76n/LmHNrDrrtydR7HRdIHbcbzKz1SI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m7iNbgiwG71TG0etB/AbszPQMOTM2NZ8S+mjZDaq3/ke2kyIKJixPVrR3sDRelBeK
	 zYiGCx+cfl/LsIg/gmT/NKm42PFza1my+7g75n0CDKT/kVLaJXY7BY7wH/d0FijcoY
	 OGkthBTT3zXyourjovNdcHwhgWCfyLzuWUgfvwkTlpbLDHW7WYPl3tTF1AmxiUCSTq
	 LIVi83CWoP5sDSpMY6wwh3vI2+2tUkQme6oKcyoqI36fOCWrBHQFfdhcDi+t/DeuiY
	 95aWc4EMuFdjQrVF6GHF07/rKtib9jD1Y1jxHlyCFHl9zNzPmlb7yJZqGTJE3WXu+D
	 WIksscRB9K+dA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1EB814F803;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:35:01 +0000
Subject: [PATCH v2 3/4] media: verisilicon: g1: vp8: Use the decoder buffer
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
Message-Id: <20261203-hantro-dec-size-check-v2-3-94b63c6251a4@gmail.com>
References: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
In-Reply-To: <20261203-hantro-dec-size-check-v2-0-94b63c6251a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=2026;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=yBXkH7SYnNnlLetWfy1eT8USz2jviGFYkC91nFCCI1A=;
 b=o1iYQNbuAb+VpIL+7VOUFqfPBx8lrtcnAOsAcmlq5f+ko7Pv8Ps78M77vWBvUQ7Vuy1+jGl8R
 aBaikpDYbUwD+u8S6SoNrf5gENvGPoIYChV8CWnLzvaHhVfJG+w4N9W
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
index 041723fd4c91..d344e8dadadd 100644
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


