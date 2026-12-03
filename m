Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276103;
	b=nWd8p/vQEWJwaX9Fe64zWL8qD4KzZtNqrneDNUzqFlkNlyajCCqzX6sgSSKztNho8Fvs
	 kyP4GjYD9LD2zK2WSKqPVcnozFS9K667S1RfTxCnQdRzlVvxiDl4XqV3PY4ThsXdTxKVl
	 tQV+AsLhNxmL9qXuiFQZ9VtxDABiWL26Vhvj7bTzPOVz3C80v/PPvENcdWoc+bhTxND0f
	 OSfPUDNKV9lmIrgLRWF9BWQAeHSYb11G8gVpbyYm+7EJ1EZgCKi7QxRmYiMexF6IJQyU5
	 GL0fcrOoISHOWHwuCkynSLV0Q0AjVBeNh451JF/9K64iBdMpTH+c+jJ12o5JGCn/cSQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276103;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	b=pDg4AHM0EaST4QjJhUkxHxTOEsOiml+3s/Sg3R3Kqx/lwMMquSpLQisvN7G63mgGtvX/
	 FH2CIdv6Ga/J2QvqQlf+Yp83oJhQL1E1zOFl/uCrVz1K5zjUI3icyES04YLQyc7GmcA2V
	 MkDNTqUEhBDTLK4Jqv7L6NYtjbGdxmZyLd/CeALnsVIAZFLE9i1CHWSJMQnux3V0qlZHR
	 nhfKCFobaeNVehEAdiP8XriPIr/Rziq4MOfODV/WKQYMXpLfFVUlomHvkfs6Z6jwGUoiB
	 r+ENe9oLQXmBhMFU7HoeQbAB3NurRUC60jSInA3pM6Jz5l2Wy+ZTjqSB21cBe01KqfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CV34mYWG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E38D8606A681;
	Thu,  3 Dec 2026 05:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CV34mYWG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796276102;
	b=SPPqXQn/UY5Zq4+96cTQPkL3ymkMEt78pYZNG9Hjt6nd+hewuboZn/+Gfz2Y88WzAbXR
	 ogz3Dyd1hEkREYM4+JHmnIaJ3kz2yk5PKDI2cj+JZZ5X/aPIEVpzrEOYP2tc5AcNlotVD
	 DMBkl6MomykWs/xkE8RUvBG94oFtvIVyqCLULKW4oD67VQUYvM3ZuGCXImMiFP7zhpEin
	 e7EmnC/q8IuTXwteWFtdfjhyONy66fX/7TtvLhh24m/UzgU+EszlFt+vO3OPTauOVntJQ
	 WSJzjEfufAl/WOvunWhaXfKFTjpCG1GLBaeGGt9bQnSgjnvLhBigcp/BcxElotuBJPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796276102;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	b=Z45zpQ9fgypLbKJauQSrTFAz2t5N5t+t+1LzAzj9z4ACPay6aimS4mhbxOL5/goyfImz
	 krruHmppTKRTPun8KgP70Jwk/Vk2Ar9uzEf6aoZashbaGqZocYaJgNoa+9fUXwyVUh+6b
	 C4hN9QxK1SUs0SpCpRboYsQq29KWzvYvjmhfTCoJsRvksigxfmhG7RULJZb4dxWhnmtmY
	 TcDGRkvsktYNmWiwL+yCo51VwycJKzav9jayVMUJynvTRvyWKRXRZl4GLy45e7b12EwGs
	 +M6e8dSLJ6+PJg4L+E7AHTC/60VH/tZ60CPUVN86PKl3AUr0y1IlutabopR/rcdreug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1F821F000C1;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796276102;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CV34mYWGkIG1lt9nubhjTVfAEzrEgHB46vaEq+9mZmP5OY9oyxX8tnEAkZepog/yb
	 S8NGgGPFpcGDpHthUEiMMsMXH9ztV1Eze2hQRlrNz6DyrkC8OamSKHaRccjEIm12pe
	 XhwWbj+2Bqz0q1HRA34wNMs1OM3R/EdoDB53H1vf5nQJEErlQ+fTiFmbx/5dzqOAku
	 N4PHnsSObuoHrKTzis+/DvceuM3R+IPjuPglCX57aT4Ml2Ta36l6AmNhk65yIS9pcj
	 dQbKYUMrCyEMDH0C7TMvq2wn9j+skImJepzsVdtxlxSha5Y/CYnHe8EFVMcRSzgrrC
	 vJq6QF8DkvzVg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 424A54F808;
	Thu,  3 Dec 2026 05:35:01 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Thu, 03 Dec 2026 05:35:02 +0000
Subject: [PATCH v2 4/4] media: verisilicon: Fail the job if the decoder
 buffer can't be allocated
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
Message-Id: <20261203-hantro-dec-size-check-v2-4-94b63c6251a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796276100; l=1704;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Vi1t4idhv9DIH5hqO8lI3K7m3s+QBHKnjrtFAuMLRuk=;
 b=5H7s+W+pVOfoNeHV1zsMtLSPaen9mUaZVt8L5kI36ZYtZlKZc7kIVw0Bvxyx10ptyKbKkSP3+
 0oTXWBv5YyxA729ODtr0ICH9KjdP63bwiFYJQIDgGZFZxThdkknrLi3
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

hantro_postproc_get_dec_buf_addr() allocates the decoder buffer of a
CAPTURE buffer on demand and returns 0 if that fails. The codecs then
program address 0 as the decode target.

Get the address when the job starts and fail the job if it is 0.

Fixes: 26711491a807 ("media: verisilicon: Refactor postprocessor to store more buffers")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 573818ecc9d8..986c7c722ad9 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -146,7 +146,8 @@ void hantro_watchdog(struct work_struct *work)
 
 /*
  * Fails when the CAPTURE buffer is too small for the format that the controls
- * of the request set; the caller then calls hantro_abort_prepare_run().
+ * of the request set, or when the post-processor's decoder buffer cannot be
+ * allocated; the caller then calls hantro_abort_prepare_run().
  */
 int hantro_start_prepare_run(struct hantro_ctx *ctx)
 {
@@ -160,6 +161,10 @@ int hantro_start_prepare_run(struct hantro_ctx *ctx)
 	    !hantro_dec_buf_fits(ctx, &hantro_get_dst_buf(ctx)->vb2_buf))
 		return -EINVAL;
 
+	if (!ctx->is_encoder &&
+	    !hantro_get_dec_buf_addr(ctx, &hantro_get_dst_buf(ctx)->vb2_buf))
+		return -ENOMEM;
+
 	if (!ctx->is_encoder && !ctx->dev->variant->late_postproc) {
 		if (hantro_needs_postproc(ctx, ctx->vpu_dst_fmt))
 			hantro_postproc_enable(ctx);

-- 
2.55.0


