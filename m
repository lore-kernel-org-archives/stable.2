Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796879387;
	b=JZWCUEpa/WGPMi76r9izE0RvIGJbCOv74n6jzpOvtVAiaIfxLVFUhKPuki263odX4omO
	 JmAEl57iLIZJg0YTa5kzh1hwxUL6gtBi20b7X9amyTYAMt+EwXq63IO2MXsW7wLdbpIaE
	 Z0iKr8FXDI5Hoby7hdSTN2zQNNwUNaMsDgJqkpFrqew6Y2zCwKnaeinL/bQZO4QzqMzDf
	 210Z7YTo5nU4ZEp4GroGPfAxzA3HHgCrfoBU6TyWz/XNAJrVs4MSTU9JxYqaUWwCD0kgt
	 yrTlIOFSNHZtH5YvpAAtx3Ru/zoi4DxYaywJkvPy3gIvw0d5hpk0ZQ4lkOKpAdAnk1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796879387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=feB0SNzgO8mZfa60AezTC3SqMcknsXxZmvVY2c442Wg=;
	b=PwS7IziycqjgUA0Ma+c0O6LKx43t48YYKv8MbCJYyOnta6tYQagIwBKAwIVjYzy43wwC
	 NP13n2HfpFGlFI+d2ToTBKzKixVUmrbpVbCtkIici2EdIFMXyQErx4aJwNpYIEba4GKRu
	 6gq/GkU64xGIWmXnfmHiKNQkb9Y2Q6o+xuzYjaOmnfCGueX5qGFZbOiaEeXZFOr4KPrIx
	 W/aiv9RTYDAGR1QzJ/rNf4WmBOoOSvNum+evKrYEZkQ1U4v+36q+XaLdPKOf/c2mOrqla
	 RGGJH8sD/s/IWMib5b9VbEHSW87f/KuVW3vfMb8oi6Kpgae8j1UHydKTUdD42ndC5Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7P6+Ihn;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E170E606A323
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 05:09:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E170E606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7P6+Ihn
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso165060a91.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 21:09:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796879386; x=1797484186; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=feB0SNzgO8mZfa60AezTC3SqMcknsXxZmvVY2c442Wg=;
        b=K7P6+IhntntRYDP3f79RfvY43CJE+tWqUOJe0P7kqBy3D1YmJ1MTfEp9eSs+WSNiv5
         8RvkrMN+gL+GBUVi4h3LXACm7faONyljNfflK4G9+nBhOLtvx5VtREjxzgECF4zG0YxA
         BSoaNLE8dv31B6iRtuDtt6lkGLe+ov4OrbufGzRAiUc8wyHeNmFHUfZvvRZ5Ixa4dKx2
         qGnQkWFG5g+9fhRmQpkVLDkUeRrIy9aScoRBUnTcGX3R+wCP7QKFlvyph5cpQkyd/N1p
         0VjoEW54oTmr5ATU1Vh8TjkqCvtz5OeoJWigPHi5SYjWFH7ElDy8tyCW+BqeKxU7cZjE
         IGmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796879386; x=1797484186;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=feB0SNzgO8mZfa60AezTC3SqMcknsXxZmvVY2c442Wg=;
        b=ZlHFzmEdrMBFIuNLMCAam5dKNZIDqQ6sv+4ylzDTQ+GVFqNHEuKHBH1wpK2DPfGtXC
         kHeJG1g9VPn33+MMlQ4Sl7H0siEPmAlEs7Bx+q3OcWP9XaZtAvnBJCmdIv07XCJ61XMA
         1N/h2wQhBAPprdbJme7j0XsVq73DfNyz+Uqeg00Mp2wrDYmGx980tv3iPomw302m28C7
         QthHbI/xLnlpBPGaUZn/dC3VtoE33sTr+bCST4DQSYvkbdVoa8bzC3iIuUEwzGlHMDsn
         ZjeZP4dhDH3OpllJV2EP6XtGIeTx+m9ALoyn5jjzXpN/614TzYCls8Td2No8uzXXKsfZ
         MBpA==
X-Forwarded-Encrypted: i=1; AL+hErGCBGARJ74pS0Oo02P3GcbYOWBSvV+hFyfCYNxDaF2am5aglWuxXXMAHWkHNRCOHvXDQJKVr3k=@vger.kernel.org
X-Gm-Message-State: AB4q+uF8CpcUFsRAF80DDepAZ1+16+nwpRqwFh//NMUZi/NQYeNe4gYl
	+NRVTIOKEwNKTUvVnPqsED5xB+1U0nlebhSBJV5LV2qr+taqRMvRFxvl/yPyifUcHeE=
X-Gm-Gg: AZFdTZdNSaS+EUz0AnKoPRiDM0aaByADqVQ148VVb6ZpTQlJ0jYrUzRtHM9xhq1re+L
	COWeQcJ4OoAQR6lJPFkgblHdJTI4WYyyqpFVx0xL+pJWyPtkvmU/+Y2rBBXLJfT0HHRAJkRPnYx
	mFbB63s7P7m21R1ftp9kBTKZ1hHQfuudBbjni3DwyR00UwFWUOsyVuXHxXCPmIO91dTAcmP8wtU
	XcAtOkBe/JBubnFn5yeY03hyH1Jl/fnOkYM9+SNpMKGCtlW3rnKukj6LZ9btJtJf0MHB9/rhkYX
	aCO3RRDjNkT+0X05PWsUQdLNb7xwFw++mw5DIQJbrwFCcPjWDWIlbOHlt7l4IRY+5FtupZLj1Ad
	xQLaUxtAHmwXQW1BQazw/shlKXzE1dyVush2y0TEdaEnVnXG1pEICQ5jLnfS14tvHKXv6FsQFUd
	5Bj86a1CCyXLy4D9fd0MHcb3r6wx+Tz/PkCYgWPZicfKv1CVzc/8hJrDBg1UrAp1vxFIX9ZpdPl
	rHQJC5y4h7/hzvGbsCguD+qqkyybu2sgGllXWvhfpBLb/EJEdIq+QEEE/XG2ypKnLsWGlvzzTR6
	0aNGaOzJQU7yNq97yya0A6ZgP7BZzDOPu6ooRT9st0M95/4z+F62pA==
X-Received: by 2002:a17:90b:4fce:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b86f36175emr4979268a91.14.1796879386296;
        Wed, 09 Dec 2026 21:09:46 -0800 (PST)
Received: from kurosuda.i.sslab.ics.keio.ac.jp ([131.113.100.7])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f5f2c04sm802413a91.0.2026.12.09.21.09.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:09:45 -0800 (PST)
From: Hiroki Nakajima <3na7nanana@gmail.com>
To: Binbin Zhou <zhoubinbin@loongson.cn>,
	Vinod Koul <vkoul@kernel.org>
Cc: Frank Li <Frank.Li@kernel.org>,
	Huacai Chen <chenhuacai@kernel.org>,
	dmaengine@vger.kernel.org,
	Hiroki Nakajima <3na7nanana@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] dmaengine: loongson2-apb-cmc: Set num_sgs before populating sg_req[]
Date: Thu, 10 Dec 2026 14:09:38 +0900
Message-Id: <20261210050938.252491-1-3na7nanana@gmail.com>
X-Mailer: git-send-email 2.34.1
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

sg_req[] is annotated with __counted_by(num_sgs), so num_sgs must be set
before the array is accessed. kzalloc_flex() only sets the __counted_by()
counter when the compiler provides working __builtin_counted_by_ref()
support (GCC 15.1+ or Clang 22.1+). On Clang 20 and 21 (20.1.0 <=
version < 22.1.0), CONFIG_CC_HAS_BROKEN_COUNTED_BY_REF disables that
automatic store while __counted_by() remains active, so num_sgs stays
zero while loongson2_cmc_dma_prep_slave_sg() and
loongson2_cmc_dma_prep_dma_cyclic() populate sg_req[]. With
CONFIG_UBSAN_BOUNDS, this triggers an array-index-out-of-bounds report,
and with CONFIG_UBSAN_TRAP, the first store to sg_req[] traps.

Move the desc->num_sgs assignment right after kzalloc_flex() so the
counter is set before populating sg_req[].

Fixes: 1c0028e725f1 ("dmaengine: loongson: New driver for the Loongson Multi-Channel DMA controller")
Cc: stable@vger.kernel.org
Signed-off-by: Hiroki Nakajima <3na7nanana@gmail.com>
---
Compile-tested drivers/dma/loongson/loongson2-apb-cmc-dma.o on x86_64
(W=1, CONFIG_COMPILE_TEST=y, CONFIG_LOONGSON2_APB_CMC_DMA=m) with
GCC 13.2.0, GCC 15.3.0, and Clang 20.1.7 (CONFIG_UBSAN_BOUNDS=y,
CONFIG_UBSAN_TRAP=n). Clang 20 disassembly confirms the num_sgs store
precedes every bounds load in both functions. Not runtime-tested.

Found by static analysis; drafted with LLM assistance and reviewed by
the author.

 drivers/dma/loongson/loongson2-apb-cmc-dma.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/dma/loongson/loongson2-apb-cmc-dma.c b/drivers/dma/loongson/loongson2-apb-cmc-dma.c
index ae5f2afee54c..6b8f4e53a02e 100644
--- a/drivers/dma/loongson/loongson2-apb-cmc-dma.c
+++ b/drivers/dma/loongson/loongson2-apb-cmc-dma.c
@@ -396,6 +396,7 @@ loongson2_cmc_dma_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
 	desc = kzalloc_flex(*desc, sg_req, sg_len, GFP_NOWAIT);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
+	desc->num_sgs = sg_len;
 
 	for_each_sg(sgl, sg, sg_len, i) {
 		ret = loongson2_cmc_dma_set_xfer_param(lchan, direction, &buswidth, sg_dma_len(sg));
@@ -418,7 +419,6 @@ loongson2_cmc_dma_prep_slave_sg(struct dma_chan *chan, struct scatterlist *sgl,
 		desc->sg_req[i].chan_reg.cndtr = num_items;
 	}
 
-	desc->num_sgs = sg_len;
 	desc->cyclic = false;
 
 	return vchan_tx_prep(&lchan->vchan, &desc->vdesc, flags);
@@ -456,6 +456,7 @@ loongson2_cmc_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf_addr, si
 	desc = kzalloc_flex(*desc, sg_req, num_periods, GFP_NOWAIT);
 	if (!desc)
 		return ERR_PTR(-ENOMEM);
+	desc->num_sgs = num_periods;
 
 	for (i = 0; i < num_periods; i++) {
 		desc->sg_req[i].len = period_len;
@@ -466,7 +467,6 @@ loongson2_cmc_dma_prep_dma_cyclic(struct dma_chan *chan, dma_addr_t buf_addr, si
 		buf_addr += period_len;
 	}
 
-	desc->num_sgs = num_periods;
 	desc->cyclic = true;
 
 	return vchan_tx_prep(&lchan->vchan, &desc->vdesc, flags);

base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
-- 
2.43.0

