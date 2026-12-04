Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796366264;
	b=JqmXr8VeMfg1IgP8qV1+ad4RymvPzUYs+LRJM4FmOzPZu0fZ6UTIH2JrfSZ7P+XdQ4V/
	 qHsibKvcq23p1Rw75vmyxMhhVxBASwvBWmAqlQHc52LceyEyhg4TkWoZAZrd2f40Jiffa
	 uocsirKZBJUxbNOEHPQTHqoB2/WvfJU/9H467RpOaDXVu/SU7tzcxYEjzr6K36TceIaKl
	 VMZcHo4PAvMXsbNo5sZkLXwBYy1Cu0v4T3elpYYW+EjDHWDWqUv9z0X0ng4j4fv67bFnC
	 bfUz0L0Xtze2Zi4hcCS+6NDG/tbgg+ix4vPNXo7GlR3cxdsFfW1826jiRxXGAahnSkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366264;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	b=zNw3cX5t22wwft0CVpc4t7ntdWm9Ha0f/v/sL5mZj/cX/IZOpKUS3nWcfNaXEHv5cmse
	 UvSC2SXJ6JUu1JcVHldV1XchjVpPhCk72cAcwL+QUCXZkAhQP8G6RJtHaNwCcR93EG+Kr
	 6d0/HPCtevu/RRCKpFooRH9LUBsgUw2eZ2Vcoiv95VbaVg8bOfmD9BXY3Z1sfSNqdSGj3
	 n5TRWEIb87ZlLv7aBnE0HP1ycuXMJT4mzlfUSYM+ThAW3nW8H0NAbUqB6mQa2Ziy7oSAK
	 NehNIxo85w2e4COHAkh868Z8Aut/cGblowTHAVaw0ZFwfjeFkzZzrFUugpKP0KNCiiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Qd/7+1EO";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47318606A335;
	Fri,  4 Dec 2026 06:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qd/7+1EO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796366263;
	b=ZIcLw+L1LnW5hxZ5G6II1OznK8JposbFjG1eT6Vo4IkYCPlBC21CTgZRZ85hOYWWbYeR
	 uqnU2BFPu67nf3tm/PdiiDFnySZ0iJdueqTyiVC5D2ZQMxpeW4+y9vl087HFAhHRKeD1d
	 W55yJr8Q+iP0immnnlHgEMEmbY8nWVHEo4x7tadVaJzUyDNyXy6nHXxl/AZLAQ4xA23LI
	 +dAnl6DDH2D28cQYcZCgS2P6l13jYOIsp0/2EqC2fLBoSvPIbpChILhhfXLfp/i+ZnQxx
	 oULFG/uCmNNwjQlxzxLCQJk1zfOsQqEwzIjKRHmrJhLOQpMHq2KlxwWg+v7hiuRK2MQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796366263;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	b=BiqZ56mc73nFARSFgSVYAgr4mfcUtC6zG6vFWZf2ByNJYzQUiltWOXiSEQBwUFijNTly
	 u9XepBDXrpis3lK/bIWAnxjRwQ4kG0BgOOAVaPinGbLOk21DKXznHuLKNHhMzwGm/nDP1
	 IvnZtqbQnJEvUagjmEQaZyEle/A9HrB8K2q0i84CnenGhgfzlsMVqOQ0nQMMamgZDAvkc
	 ZK79gdd+5kW7aeUTuXGIYTaq3VQpxeSpGUrX+IDFOdeNIdxi0vdPCzNM1gyFR010h6UJF
	 bN8WePrziQzFMlbQD5W4sCFtRec8+oF8sXTnKraxhn7Svx0PStlJ9Cz324cDpecPV3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D36401F00933;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366263;
	bh=WCFvBRrj8a8HSiHQdXe8+fqttxUTi44JjHH6k0htsm4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Qd/7+1EO8dSaBz4b3YYIxSdCM5gPkkrqMfmu40gSLgBZrgP8GOyH9tcYA89WPz4xL
	 tH89v8sualOxA4gs2VExNtkuFXspl3EqtWEsjwG5fGKWQHV2yQVsofwdCd1QsOL3eV
	 G65RgKOy89TU7sAXurirp5UeIibQES9ZtrPnubphGHfG6suC5hexQXQvskxKjr7K1n
	 xc/yVabUr0cAJfTrMBRJzD4EWZQD9MID3ScrIbrPNgve9220owSHwNFZ2xURI5i6ln
	 tDJIbJ2wKvz3DtvVZSNP5RvZPNflCob5Krmq85+OCewd1gYtsg4kal0tZmndsC52NG
	 IOnIUuZUkACew==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 605AB4D984;
	Fri,  4 Dec 2026 06:37:42 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 04 Dec 2026 06:37:44 +0000
Subject: [PATCH v3 4/4] media: verisilicon: Fail the job if the decoder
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
Message-Id: <20261204-hantro-dec-size-check-v3-4-06a758c784e7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796366261; l=1704;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=Vi1t4idhv9DIH5hqO8lI3K7m3s+QBHKnjrtFAuMLRuk=;
 b=3fNl5ZiXKIfJQ72ogWxLZIAs1ZykBoDu20R2yQ+YDaVe1CzlZCnTI+vcfmDu8kFw2gZeknrDd
 7G9q5kNv6hqAbBCk+BmbKHoocXPa44NKCMJE6e2DmRbMP5ywKSTvMld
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


