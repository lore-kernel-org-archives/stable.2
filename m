Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199440;
	b=UdmulyhadfeqmoTBi+uaZYHRz+s5Fi+TVTiWCvO/Q8p3EIIuW+MIPyw5M1IpdC6oHgjT
	 KDUAoRUh+qd10I0XAIEeRHsvv2ZfVsYC2FdN8qZwjK+cd6bp3uEixZrU1L3TtYsk9ukXX
	 svzQxcXrELoIHQByUuI4qbTghDyPMPKguHmL7uRC8Eo5NLo9jQUYAOXOgcl1aLigYSVmx
	 u4jTBAncm3c+D8bnefC7WEH3So90lOcrTYQWqUrMNSj3NLT82ZW1C5ucur21S/ni4OTdO
	 GehrZ7ymdzZvPAVAmh6CrMH0J6PEVJu8qAFU1amORcpzVKFiqGWUgUreB+d0FsD4N8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/gMm5iqe8CmngnV9blYCAe6WpHGJ1yUpBLv77u/GcXs=;
	b=fYx2BGzgfECw4OR2NILt4u4uPqhDoP1zVVP3jE4h0FPMrQib77KlpIhRilRq0mYr2ljI
	 FEizCMwLUkcSI1LyXmXowGxz8Tn14wAMLrAaj2cDLAqXVfW0nUCrmKklcxDsDr09CqQO0
	 nVgCx13Z4XHfispmIilTnn+gifibH45Ue75F8j4xoAPpb8CdtmyPAB6wHWKKCRXCbv0Vl
	 fM8Nco6s5uF+rqgIep1ViMMEOmZuZlqzE7KpDy9LcorFGHeY9S3UrJxr35NkW0ot7j3A5
	 k3+DcLJWO79VAlOdyyr7k3Vv2UGHUsKwUMdyewU9aBVRBB+ySCKWnqTYXMeje+7DzAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JZeA+C8A;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BED606A32E
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 22:03:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=JZeA+C8A
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71c60b5442fso759361eaf.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 14:03:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797199438; x=1797804238; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/gMm5iqe8CmngnV9blYCAe6WpHGJ1yUpBLv77u/GcXs=;
        b=JZeA+C8ABjk2/GHWEUmkM1VGrS/PpQOREdOXcNvl+01rPgotQjOULt+kezzzyJbYm1
         QWtvlayqWeEY5SO16CXPb6Es1nmhLq8TrjeplLO7oEQjjYJmc5mVLTEMGgjdVk+PT8u8
         NBmAgzhjx4ccJsQ1yy1Q2aO2pBgFsBwyPOiQ8QIT6mTTbkWbrxAuqX3+Az/P4RgREzJs
         iKti5/S9BNRp3zQh+2Cxro2+i3mM2A0DUgMp30Ld9BhER0vaTBj1cyCdVNQDDDxpV4m/
         +IMj8vOMMzOdQvuhlA2IAl4O+rdTRHTnUGylzv+3S3J9QnUGZlLq5lzWX1iCNwp8m3XC
         E4Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797199438; x=1797804238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/gMm5iqe8CmngnV9blYCAe6WpHGJ1yUpBLv77u/GcXs=;
        b=OnpzyIKYvHXgYVJIoHQoAzcUm2fshK1ewtJ1d8vf1mxhebKM9n6Pjp+os01WdHjwxf
         7hdsXCV5vLl/bC0Aj7AWxl8HYt1tZJJSsU95g3S1aALf364rkyTZFhEr7XmaqU9ERL7x
         v6xbUP/Q6AT9w+FF3+PiaeetLmaG+vFrfvuLTGthpu6U324UVtUExJ/TBzPV1Fqh5der
         FaY/fxYLT46LBT7QJkz49vCYEcL+ddIn8dvEblyLi7TtYNWNbEiJ+7rBWz/gxbuq3ozG
         qa2/qU/AYF60vxoccC4FR4CZ1PaeZZsbfzPL4Z3E2FTHJVBzTh8juiuAkIhITByly4+k
         qcSg==
X-Gm-Message-State: APuU4Z/zPCgWLWsMRpUcRDPrr5ykn9Y3/526DsXDBYTwCdrpjWon4iJW
	Th8JUL8erv3Eb54Vh7+zhGfByyozRTpuxmA+s16sKikI5/58sXmOeNgwsRj0GQBH4pGBv5tEBpm
	oP2OPAII=
X-Gm-Gg: AZFdTZdty2CowiVocmKTfCmQvRC39epht8Vo+OLkXg3aW3YT3TYBUchsF4XpDbmIwDA
	mynduAGs2UOZ7wm4+lc9DOv+MbcdzzA1BDKunjek4kRX025DzJNCDmvcUiATUY83xvrmdhogctm
	xOJyXBowRnXRokO3/B6/CN+Vk+6NKuKNfFzcr8GUGHOo5vVo2w51kNXdxxr2r3tG+AD410rEXD1
	tHcX6Mzl37+lpWaYhMecr94M6t//zrEjpu81Ppio95EC/mHG8wXlhvWj8a+bTY3a/0gLCL1RH4j
	qShAwCu3LSvm7Wc7HVnlkQx0P2+stIZrPkLcSoZYimF5x7PjgB4ULC92vdKKzjrJHIRSEhtWj5I
	VYHNo3jCwiNoUDgXZSlKejH27o7TuWd5WJa90WZqDgeRybL/yUyR8E1BtUevTKv9pQU3C2Ua4Yp
	DFVo29JKzDtsi9W+6wCaxk6MLGzUqfRk6PgrZaWOWHni5XPTVSX3OxymBjM5wtmX3yAt3S4lmIM
	nffcvYFTaXlCKDE85TYmSOCI3XgbGDt9Q7cfGkZ3SzPTr828Xm/XuUdvWGR3psVktHfTCOtDtVj
	EEci9MgA2d0NJp5dqy07FqJicyWyXRiboNHeMjTsf5CCutEioejQ61wsuhmCJsSJ7UovaGw9LAZ
	TjCYO7oahGwSEbmgFgSwRjrWkrvxWYBazLZQESwEpcaXR5GnoNC92vkc3DA==
X-Received: by 2002:a05:6820:828:b0:717:866:abde with SMTP id 006d021491bc7-71c5fc70425mr5373614eaf.50.1797199438193;
        Sun, 13 Dec 2026 14:03:58 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5dc3fa77sm5871865eaf.10.2026.12.13.14.03.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 14:03:57 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 1/4] io_uring/bpf-ops: only let the registering link unregister
Date: Sun, 13 Dec 2026 22:03:51 +0000
Message-ID: <20261213220354.2621924-2-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261213220354.2621924-1-axboe@kernel.dk>
References: <20261213220354.2621924-1-axboe@kernel.dk>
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

Commit bdaa32b0ed9d832ef27486d3ddd6599503003c0e upstream.

A struct_ops link stays attached to its map after the ring it was
registered with has gone away, as ring teardown only clears ops->priv.
The BPF core doesn't stop a second link from being created for the same
map, and bpf_io_reg() looks up ops->ring_fd again each time. If the fd
number has been reused for a new ring by then, the map gets registered
with that ring through the new link.

Store the registering link in the ops, and let bpf_io_unreg() only undo
a registration that was made by the link it's called for. Registrations
that aren't link based pass in a NULL link for both, and ring teardown
still ejects unconditionally.

Cc: stable@vger.kernel.org
Fixes: 98f37634b12b ("io_uring/bpf-ops: implement bpf ops registration")
Reported-and-Tested-by: Tuan Phong <phongforwork06@gmail.com>
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/bpf-ops.c | 9 +++++++--
 io_uring/bpf-ops.h | 4 ++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/io_uring/bpf-ops.c b/io_uring/bpf-ops.c
index dfa93144b090..419a515a3a0d 100644
--- a/io_uring/bpf-ops.c
+++ b/io_uring/bpf-ops.c
@@ -180,7 +180,8 @@ static int bpf_io_init_member(const struct btf_type *t,
 	return 0;
 }
 
-static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
+static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops,
+			  struct bpf_link *link)
 {
 	if (ctx->flags & (IORING_SETUP_SQPOLL | IORING_SETUP_IOPOLL))
 		return -EOPNOTSUPP;
@@ -195,6 +196,7 @@ static int io_install_bpf(struct io_ring_ctx *ctx, struct io_uring_bpf_ops *ops)
 		return -EINVAL;
 
 	ops->priv = ctx;
+	ops->link = link;
 	ctx->bpf_ops = ops;
 	ctx->loop_step = ops->loop_step;
 	return 0;
@@ -214,7 +216,7 @@ static int bpf_io_reg(void *kdata, struct bpf_link *link)
 
 	scoped_guard(mutex, &io_bpf_ctrl_mutex) {
 		guard(mutex)(&ctx->uring_lock);
-		ret = io_install_bpf(ctx, ops);
+		ret = io_install_bpf(ctx, ops, link);
 	}
 
 	fput(file);
@@ -231,6 +233,7 @@ static void io_eject_bpf(struct io_ring_ctx *ctx)
 		return;
 
 	ops->priv = NULL;
+	ops->link = NULL;
 	ctx->bpf_ops = NULL;
 	ctx->loop_step = NULL;
 }
@@ -241,6 +244,8 @@ static void bpf_io_unreg(void *kdata, struct bpf_link *link)
 	struct io_ring_ctx *ctx;
 
 	guard(mutex)(&io_bpf_ctrl_mutex);
+	if (ops->link != link)
+		return;
 	ctx = ops->priv;
 	if (ctx) {
 		guard(mutex)(&ctx->uring_lock);
diff --git a/io_uring/bpf-ops.h b/io_uring/bpf-ops.h
index 0b6d7894915e..0e27927ac860 100644
--- a/io_uring/bpf-ops.h
+++ b/io_uring/bpf-ops.h
@@ -10,11 +10,15 @@ enum {
 	IOU_REGION_SQ,
 };
 
+struct bpf_link;
+
 struct io_uring_bpf_ops {
 	int (*loop_step)(struct iou_ctx *, struct iou_loop_params *lp);
 
 	__u32 ring_fd;
 	void *priv;
+	/* link that made the registration in ->priv, NULL if not link based */
+	struct bpf_link *link;
 };
 
 #ifdef CONFIG_IO_URING_BPF_OPS
-- 
2.55.0

