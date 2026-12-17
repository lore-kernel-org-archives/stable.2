Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797498926;
	b=bT+5CG5nLAsYipa/C+lcp55Vdg4AIOZBNlskqlHfsejd6NF2sEfGLm154wB1WFTKGw1n
	 FlKQjZk5qGqMimuRVvMXc5K8/7lHyr+hvV4SgyvshoQT9qKoFWTQ1b98/6VMyiwO4DGhX
	 U+eLMq5iRiEY1ckLGyeQBsYVlOnRhMSxf9Qx1k/wwuKEFByfJo4h4M+5vg1vNXQNF9OXP
	 o/zeWSVCcPihq1Gaz7Ffas6stg8EtIIr6Jo9ETnk8/kbB4UTB0jDCCCqbfGgLaq/Ego1u
	 22mEmyNB3v7jvFZCT3xXkE+FsEv1CdgwSs2LetylUrk5clyP9jRJYEHuksJoPpSmPAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498926;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ohjo2sarWi9nxapsm1S2mz1am9a9vvWB389gOjRWCYs=;
	b=X31hn/iP9IMPGbZ7p1EyTWg+CIKqN0pxsNTB+qzi+3ftFzkWO1p/sIuswAD1cxwGOrVn
	 qxpK0oigGOoGYvuzEU8nAoicuJIGd/CqLBwH2sJYKXdtdCNiPhlz/fDl86DY3CAx68Mfh
	 O5jOpt/4EUivF4xYKVJjy6mbJk+/BWBDqwe2sTtOXqaDQ3hnBj53aEi4nU3j3S8H6ZsrR
	 MaWfChkcN011YN6x59SNnh8hioJI4kDyi4EdfzjIyqlxtM5X11jv86FEtnx02fHpTEU89
	 TpIS/58Ziwx8XAgrnN2MCboZutBRsmIZeeR/z9Fc8TPP4iOUZ3XYwJHaRUjNxuHb+gw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mRIvRB8/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5664F606A329;
	Thu, 17 Dec 2026 09:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mRIvRB8/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797498926;
	b=pAzxffDXWMU7Uz8MN4O3060voq1lPxTAgupVu6+3+9DPmOjZSJX32DskEFL7sBho4ueV
	 xmgIdHiwScd/pYeByc50TiANfDPG+NzDfiRE4aY/Hnn/zzin8mQ3ypSsx2MJjHLwd3cVu
	 lTmzCBcU0Oe5SNN0F40N3HuFOU0xW9ALOajceh3vBX1VOpxZVfIqK3Ew1L+TDk0Qk3d4Q
	 Hmj8mypUDbA5m7c938C9mXiYJVJF8hlFDPnCkDXBzYHKWKMPC0RKEaoAWIKGBvyHRhyZX
	 nhuvU8c1Sbs8Fpy8EJuRpyt/DbCBLqdfGd59lz4ihhDIAzFvhUFR1NKUxbxCsdf4ayA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797498926;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ohjo2sarWi9nxapsm1S2mz1am9a9vvWB389gOjRWCYs=;
	b=psA6q/XgGgqa+ollcxtY3Kj+2vLZfk8SjF9K9Btx3E9HthEOOPN6dI9ydMy3CSq4x6sH
	 U0437e7wqPGn32+sW6VbUXssq4IFowBUclIALlHiJoJnPB2r2llhu/8zrq0RlfJ2bLblz
	 j4QrHTOnNyOUNqzA9CFPUJzPr3d5S2VNXHajZAuAKPgRPXGOkQsKleI52bO35KPOiWlfA
	 Ili584bJEvPajGQIY/Jsc8A3YzjS7JXHKgskSYlG2/ALTf+XomEP5WuQg32oAc2zg7biv
	 uu9LFckyIuml2lyCntMHyWy8o5bM9RA1ZgROmx4aRWM47SAdXofZtPKTksEcr0K1Avg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A7CD91F00936;
	Thu, 17 Dec 2026 09:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797498926;
	bh=ohjo2sarWi9nxapsm1S2mz1am9a9vvWB389gOjRWCYs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=mRIvRB8/fULdgNBf3nb9AvDnpqe1+lm6G0eLnKNXfaCNlvdk9x1/6Dqhnbbn7We+j
	 VowuV7B72b1vrUmO+TYU6gmFPjS2YT31SlFmhuvh1Ic24j2OXiIQ0bwmU4PTgPneK1
	 9eAvB4MdTzrzTOvACWikoJMIixsSqeqxVDyaml+cUSgJKGgM9qRGRPTe+GaaupVfFX
	 H+jy/N8wwtz9TSjbPZ3hMhxzF04JywHVGKgEkxQAfglZhZh8Sntw+4sTITppHfPY1a
	 KftYsFOhxox0bqxYcHtpT8lqM0A0g/xcXDc2qTCZsO9Dk3gwLnjeFda2nZqhs4n94Q
	 +DNobqCad5MKw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0861854B3D;
	Thu, 17 Dec 2026 09:15:25 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Thu, 17 Dec 2026 16:15:24 +0700
Subject: [PATCH] media: ti: vpe: Clear motion vector buffer state after
 freeing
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
Message-Id: <20261217-kbug-l2859-v1-1-568b01c71f0e@gmail.com>
X-B4-Tracking: v=1; b=H4sIACuoI2sC/yXMTQ5AMBBA4avIrDXREb9XEYu2BoMgLSIRd1csv
 8V7FziyTA7K4AJLBzteZg8ZBmB6NXckuPEGjDCVKDMx6r0TE+ZJIbRJlWzjCBtN4IPVUsvnN6v
 q327XA5ntPcB9PwjeZRhuAAAA
X-Change-ID: 20261217-kbug-l2859-bc6a1f302dbe
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>, Archit Taneja <archit@ti.com>, 
 Kamil Debski <k.debski@samsung.com>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797498924; l=2337;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=SJmpLHy0iHvVvD20sEUmZVAfcThO0YwhHbC0kqM6hvU=;
 b=WVKt+LvNDANP8uqewQDGZpuIiNOCd4EZVuMN9bHa8QidOclEkqeB/DnRA/b6s2n6ROqyqteSv
 N3OtzGUHnNQABBYggLZO8UoEoV1gDhVaFVseDArwqLuqAB/C3jPk55y
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

realloc_mv_buffers() frees the motion vector buffers but leaves
ctx->mv_buf[] and ctx->mv_buf_size set. After VIDIOC_S_FMT switches the
source from an interlaced to a progressive format, the buffers are freed
again on close(), and setting the interlaced format back keeps using the
freed buffers for DMA. The allocation failure paths leave the pointers
and the size stale in the same way.

Reset the pointers and the size once the buffers are freed.

Found by a static analysis tool.

Fixes: 585e6f010b1f ("[media] v4l: ti-vpe: Add de-interlacer support in VPE")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Not fixed here: when the allocation fails, set_srcdst_params() returns
with ctx->deinterlacing still set and ctx->mv_buf_dma[] still holding
the old addresses, and vpe_start_streaming() does not check for that.
Streaming after a failed VIDIOC_S_FMT can therefore still program freed
addresses into VPDMA. That was already the case before this patch and
needs a separate fix.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/media/platform/ti/vpe/vpe.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/media/platform/ti/vpe/vpe.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/media/platform/ti/vpe/vpe.c b/drivers/media/platform/ti/vpe/vpe.c
index 761aa40a066e..569fe4135815 100644
--- a/drivers/media/platform/ti/vpe/vpe.c
+++ b/drivers/media/platform/ti/vpe/vpe.c
@@ -563,6 +563,10 @@ static int realloc_mv_buffers(struct vpe_ctx *ctx, size_t size)
 		dma_free_coherent(dev, ctx->mv_buf_size, ctx->mv_buf[1],
 			ctx->mv_buf_dma[1]);
 
+	ctx->mv_buf[0] = NULL;
+	ctx->mv_buf[1] = NULL;
+	ctx->mv_buf_size = 0;
+
 	if (size == 0)
 		return 0;
 
@@ -579,6 +583,7 @@ static int realloc_mv_buffers(struct vpe_ctx *ctx, size_t size)
 		vpe_err(ctx->dev, "failed to allocate motion vector buffer\n");
 		dma_free_coherent(dev, size, ctx->mv_buf[0],
 			ctx->mv_buf_dma[0]);
+		ctx->mv_buf[0] = NULL;
 
 		return -ENOMEM;
 	}

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261217-kbug-l2859-bc6a1f302dbe

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


