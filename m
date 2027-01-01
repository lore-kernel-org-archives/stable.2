Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762809;
	b=W9TGQ6LjjNIGH4L6EOtfXnbeuHW2nesdBMh9sNL7o3ue6Lsqm24S+M5zhRH6dpBeHwGN
	 CWUPlGTQUa88/53CpLy8AVGwWZ/ICrITb+q8g4QunNoFOSVp5UOj09pbAHq2nedb8UGiw
	 0RvcmfY9aBQN16yCBKZZ5MAW25S+/c6hM2Oj2QA+ScjN9lWRi/9wz5u7GoEtubLX5Km5b
	 gUMAx7gMeuwhVUjt4FU7yyXLxuVFmEVleasPfSeNhdo0tnJEXExqSdysYwf70GEAehfID
	 wXssyK1vFXILd7JTgNcV1y355JBjafNwSBdhx+dASUuffB/0jv1umW/GVB5Qnx01HLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
	b=hicOmHFu8/OrnV3pezAnvyR15AARUWkVyi1QehpC9wdLe2p2xEVNHDsj5wiJwQcEj87R
	 GnNfkm0pEPJh/f9uSaQWhvzyKb6cY3I7ODcajG+FOfGKpY3q+YA3AnWYoQeUsNOfaTY3i
	 qTHNALSoeZqlJjmXAnWNhWSy6VUwfYyLDLcLAH6oY5+yvdKzmZKcpGzfnppUK38Ka98SS
	 jG2KB+IyyDyQTS9Zkt7BTnJglpyVkpO1Vk7HDCgF3y0SMBmtA11Xaynd6pd4TrJ5lAFU8
	 s8ocuMjO3SNuYcBGgTLj/fzRi7eZSoRPj7kPjqnOsW1ui0D5Ram18BNGCFtLWNdb8Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stBEsm6I;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BADF8606A6A2
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:20:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BADF8606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=stBEsm6I
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bf4883872eso5793205e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:20:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762807; x=1799367607; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=stBEsm6I1XnVie7MH4OJRxDwVL9vpuKNSR04Otz1WzZxvLZkFL3vBQSxxgaC6YZOtz
         kJkG2/YrLyQbsIJZPZJJZaycDgAsddNAhFTKYf+F17iZyos/XlovqXlJ9azObTn7nSEh
         VNZyf3CLcnZXXfGAX0V2w87+k4wpHMpqPQyXQbXuuZ8vGqeMcEhBCly8DtP7ld34wO8v
         VuwGkhf/N8u0yMpOImkCHpPW74AItnPRA9giIiyVR7/nzy+g43o5PiPzRN0BrLoiMK6e
         wxNa0iaPeEmHKhr2Feup1vOT++ZKZRn1rDBx1HqFbILy60kzoO/SCA6deXBBosE+ATIN
         wasg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762807; x=1799367607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHr7h11hRpw2sy5oL6tXnfhyzhUQDafaNKifv3C0vu0=;
        b=MUMx8pMsAz6InDC9y9cAOTjLu+H0EoB0EkPvcvGQYunGFoHRklbRZWMWJlfRPdHDTN
         WGmolAtCGv9AO8NwUICi9KPp+wnIRCC4LCodIeB9jsaF1tmIfybE6qbCIUXPpVAONvyv
         42uQ5+ORIGee9dohA0eDPVGlZlWJjWp4kCrCpr24JdbPp/wdrRDo2L1RSa06Tx7X1YNZ
         zw4EUK6uIOBcrFJaAcor25mrqKb41c0W9EFPdMNGx7qUF4NHgCpXcKNDxwXLAEPtcVOU
         P4UCcMaXJYYOfXPS+kyZik2xsGVgCKprl4/RHCf5atcUziijBP3x9gAJYBNzMyWcssqP
         buSQ==
X-Forwarded-Encrypted: i=1; AL+hErGyY15eKbZ/P2XWceVRgcjcvbuHQKaZBH45wfzi4lO+D/agdfj228mP7FK31UY3ug3BDxDCsds=@vger.kernel.org
X-Gm-Message-State: AB4q+uGYvmRL7++soWROYRvII349BOey0sJR8fwsBI1nmOQpf1eBFjHP
	/6Yw164khMxAstpmDT1n8o7iPUcBLNPB65dCf1paP3RJ08W3SDyUFq3+
X-Gm-Gg: AZFdTZdz6ULRNvu89oKGkhe7nQ57VqUaOiDDq6lL5P3YUUfJKjyc4N9G1Z5ij2ltVn9
	tb/zZ1OulOqzk1+IWZoejBJdZ6gPI+/9XAGP3qfbXHRR0PMAhQECgxCnEd7mDaiU/ReC+MmitQJ
	woF7EEhW5Xwzgz6FMKAOifnSvVZhea1iLbYQp2C1zkY3Fn4dnIKLDa6+b7X3eIPebTKdSykvzeG
	2cEjWYEIYuGEAGGtSEMHXS2GAB42LdKEjPc3PWzZrlmf8GGT+oSt4t4I5AgKuUFXvDwLar7xLHt
	pImNeP8clvc1vI39H2IwPq4xBFEPNRr67csONHxvDdfJILpAXwtmCRl1BBeVkmQu/dB7t44hOcQ
	3e8FZkExvkyy1hhHZ++RKmi+5VnmqaRUJVBPGHynefgb4fUi7c21oh6OlCECG6miLeka6inOdEQ
	zYEFdr0A1TlynxIS9/p9Y2UoYTHDfyNs9/4C3DvsMGVbddB8gTiIFnznuwstmwb/swJJ88tMKE5
	YIikpfbNtmmzGY12URSxbSgy8DT6b4xHxGvK6WSBU5MWTh3GeYoau5LZ43uhfIT9zx9UxglNI0w
	jACKEdinfFmHvopEtJFQsOu7Ug36D4Yv/eHCIczsIYshA6i4tObin19BPA==
X-Received: by 2002:a05:600c:699a:b0:4bf:4898:2f17 with SMTP id 5b1f17b1804b1-4bf48982fe4mr47270425e9.5.1798762807242;
        Thu, 31 Dec 2026 16:20:07 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e93f2sm994453755e9.5.2026.12.31.16.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:06 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:59 +0300
Subject: [PATCH 2/4] media: verisilicon: Reject G2 VP9 frames larger than
 the decoded format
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-hantro-hevc-tile-bufs-v1-2-d4670d050f40@gmail.com>
References: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
In-Reply-To: <20270101-hantro-hevc-tile-bufs-v1-0-d4670d050f40@gmail.com>
To: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Arun Iyengar <aiyengar1990@gmail.com>, linux-media@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762803; l=1870;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=CWtNptMAiu4d15T8ZuuRSEGzZsPiDUpE97b/5jPbQgE=;
 b=vWNVYqs4kaOnMsBZ1MgBB4uPHk8zRJdOa6Ar4H/d5Z5F6/+wV0yKr5vG3F/TgPASUu/rW9sob
 L/kj6NMPeMQBs+gvdFI7FuhK3YPr1pTiRq5BzfPiff2IJH8K+bKt5/p
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

frame_width_minus_1 and frame_height_minus_1 of the VP9 frame control
are not checked against anything, and the G2 decoder is programmed with
them. The chroma and motion vector offsets in the destination buffer are
computed from the decoded (reference) format, so a frame that is larger
than that format makes the decoder write past the end of the buffer.
rkvdec rejects such frames; hantro does not.

Reject frames that are wider or taller than the decoded format. Smaller
frames, as streams with spatial layers have, are still accepted. This
follows what was done for AV1 in commit 02b3ccdb74a7 ("media:
verisilicon: Reject AV1 frames larger than the CAPTURE format").

Fixes: e2da465455ce ("media: hantro: Support VP9 on the G2 core")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 78100d1c7e..e2639acaaa 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -39,6 +39,14 @@ static int start_prepare_run(struct hantro_ctx *ctx, const struct v4l2_ctrl_vp9_
 		return -EINVAL;
 	*dec_params = ctrl->p_cur.p;
 
+	/*
+	 * The decoder writes the frame into a buffer laid out for the
+	 * decoded format, so the frame has to fit in that format.
+	 */
+	if ((*dec_params)->frame_width_minus_1 >= ctx->ref_fmt.width ||
+	    (*dec_params)->frame_height_minus_1 >= ctx->ref_fmt.height)
+		return -EINVAL;
+
 	ctrl = v4l2_ctrl_find(&ctx->ctrl_handler, V4L2_CID_STATELESS_VP9_COMPRESSED_HDR);
 	if (WARN_ON(!ctrl))
 		return -EINVAL;

-- 
2.98.0

