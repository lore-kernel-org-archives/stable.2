Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029358;
	b=WnrWEqSF4veFf+9qmh7pacIFnTh9bv8rPIjsaBVZR/6pCUPGqUrDop+MDecUn+xSwF8N
	 9BoK1C7z8gVp5tlPMHrzhEqD96kMbjgT1O8VkxBiq197zEEpC05yT9d9/P+lo4QuiIkzc
	 5Nuw9H4yvCVASG0wM/eMST3dgg6LnvpX/1jDW7/OwEAukCW4MwKjee8tsdZBegQ/C3v+d
	 RQvn2rqloqtmaON6/M1ZJ4aSJignztbOzeyUTLg7UZAPtJu4YPIHHLRL3hqogrnQtjkt1
	 yVMEjkS5DppH25FvtRPv+u/SAJNBcAubj4oDWx/7OlHwX9oEm4C56iBcd4OkjX+NX/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029358;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PEN8mGgobaW117Re0mSMVIj6/Bcgnd5Z0WG+8O89SIM=;
	b=FyRpJTx4f3Isfv0xLIRNqYDf+K4mk1LHYKur0RI9IjNKABOVgg+RUSQRdxsx7eO0XKiN
	 T9Cnr3fkVwg9kt6d4vsqU6X2KdN/gVkkKgY2EYC6lEyX+AwyEzbs7i+JsFbEQ4WD12qYW
	 PMn+2zawRagILXUPwV5l1/LYz91uhAcYq9h8ATRujYUqUrGKexoH8xfDNOm53f3+Jk4di
	 72shgg9bs/hanOq80IIq98UKgjnu+WvD1iJnPggcvayMipfwFgOV0lzdk9ESNuX4Yri00
	 ZTj3q/V2GbZ8fKFKXk6SYRnEw8QCj89ieOl3rhOlkP8KnDI0aWVR8VGE3gYCQT9D95w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J54dGoIb;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 954B7606A69B
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 22:49:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 954B7606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J54dGoIb
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so621617b3a.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 14:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797029357; x=1797634157; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PEN8mGgobaW117Re0mSMVIj6/Bcgnd5Z0WG+8O89SIM=;
        b=J54dGoIbKcqRHwQ/DORwPNXz5NNu/SwDhnPm3rIYbmanGKesg8QWqzDAq8vpURhDot
         3DZFhzlEjDedtWhYa/oS31LXxjosHxoQnTteLVDpE9R2RnOeDAqViRS2b2l/fwtEjKRL
         ExXann+Sf3Zl+ZovjtQuf0C1kgE/3qAaLqGXMG/Yv7LNNRBV6yuTuzgnF3bnAHe9LJX6
         plGV8oSCAt+kGdHhIfkpfBF3EajNGxjmdXMhVSYRG0LYnuy+rsYr17FUtwP/Gj7pyV5a
         WpAwWl/xwKLurBUbT9RvccaCkm59he/Nhz+mB/D6kP2QtSkiEYlyxu31mKoFvgb2cifL
         bvgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797029357; x=1797634157;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PEN8mGgobaW117Re0mSMVIj6/Bcgnd5Z0WG+8O89SIM=;
        b=lWUx+nOGUIU4jakevWsWE6ZwGSEac57VmTQY2//Q6yorIgr6L13enbDMpwmQCsMKnO
         eQpRdqno2lfG7ERAflOQzS2fgXyEWK3rcnmHTvpUmcZRT0EbC5xEZSwBprqjQX/tKD0c
         f7dFDo9hsGsqazXsD6SMYfSaJ4/QSJd/J47Aapn7+1vFr6dpnhsG0Aif4eFAedYsm9f3
         YBkym7RPeR3UNc8718LZTNJ6duJEydAhsd/xaIVUUv5zOuEefUnFsnx5k5CwZixmvxGI
         i3Wjzs08ZKaDH0WrWiZuVfmEM9CkxN7GSSpZz+OxkgnF7djMszLjDE62NlYu7toGlldU
         GrUw==
X-Forwarded-Encrypted: i=1; AL+hErGCBH++bJQetSaMx6YZi3qG8eAoNv3Lci3htgjJD9qlAC3ZX4Y4WbWufrI//a2R0ZnMMdEr38M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0Pgj1BWM8IM85tF+7r2EjJTSiyvD5hWMFzzwRmL7mukUYHVHg
	f3D8HCBHD+SVuaSTonsRn+nb6BE4UT5FIKaXdZmNTh4dRwSxR8tesctt
X-Gm-Gg: AZFdTZeUV2sS1Urj79HGdKqlUlu4/aI1USC3LHjzXWk7AymE8KHuypkGbod8czpU1wd
	jw9+L8aEedSp3d9z8MMpYV1cvKcQC+xnsheK5ucLf9RYG9cMeVOQeQpevYRxyvzDwQX9LMwe93f
	EyoRSeIeQ7Fr0UNi1cvaKowhA5wOkdG/VM3BcXBqf4s5ppr0eBtrKYHGuDsTHcq7+v34AraKJVX
	R5+RnvGuvF9paKzSokF0VCvdgTGp/2SaGWDyjDd9SavzVPLt/HSPnMU8YaGV1DPnPIFc3pOQnUy
	r/xRUBbCjCHBE6wT8aCGMHIfuqAuoQMyDCiTSAl7m4L+4aQqNxb0/zgS1zD0iOLgoIu/K0aCCu0
	fMOILIzIpoXaphA4CMp0/esvd9fIZIfS394hCaCDvIWy/k8q3vRMOnn+iMsbfch1iXx6JXLQMYS
	nO7QMEGMRkUpR3TQHvHHIpM/E+RXn0vsx93LIoKr/xozGyiPMDQtnBG3yXEhz17os0/VcHfHoc/
	vPCZYqnqpNk2aBxDbzC0BHQR9jWkOLk2vYlGjo2ACCjaB7NtMIeW8T8j86w9g14M9bnTUhg7bHh
	oJUiYXQILAC0yvRDDcSImFcHf9BD1Jyetm94BFWDYdYiwbglcwcBro6JazWOv7i2P3iO5t9bA6b
	SiZxuOTxcId8KWGLvaFmugAjOeh5G7yafRIzGp8sx6VgDtjf5nRiwTVjJSKTQWK53kAAWMO5vE9
	XY1j/ApNGMJa7oRjSYEPQIuyQ0PJk5tDyeuZBIeA8icLh1lx+umE7vZfyugkQ=
X-Received: by 2002:a17:90b:3911:b0:3b1:b66a:c05 with SMTP id 98e67ed59e1d1-3b8e05e0b68mr46024a91.14.1797029356786;
        Fri, 11 Dec 2026 14:49:16 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f28459efsm2613109b3a.52.2026.12.11.14.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:49:16 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/7] crypto: amcc - fix missing DMA memory barriers in descriptor handling
Date: Fri, 11 Dec 2026 14:48:53 -0800
Message-ID: <20261211224859.570943-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211224859.570943-1-rosenp@gmail.com>
References: <20261211224859.570943-1-rosenp@gmail.com>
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

The descriptor ring lives in coherent memory that the engine scans on
its own, and PD_CTL_HOST_READY in pd_ctl is the ownership handover; the
INT_DESCR_RD writes are only a doorbell. crypto4xx_build_pd() sets
HOST_READY before writing pd_ctl_len, and nothing orders the descriptor
and SA writes before it, so the engine can fetch a descriptor with a
stale length. The wmb() before the doorbell does not help, since
HOST_READY is already visible by then.

Write pd_ctl_len first, then dma_wmb(), then HOST_READY.

The completion handler takes an entry as finished when it is marked
PD_ENTRY_INUSE and pd_ctl has PE_DONE set and HOST_READY clear. Because
the entry state is written after HOST_READY, an engine that finishes
quickly can complete a request whose entry the handler then skips as
not in use, and nothing completes it until the next interrupt. Marking
the entry in use earlier is not enough on its own: pd_ctl is never
cleared when an entry is recycled, so it still holds PE_DONE from its
previous use, and the handler would complete the half-built request.
Clear pd_ctl when the entry is taken, mark it in use before HOST_READY,
and publish the state with smp_store_release(), read with
smp_load_acquire() in the handler.

On the completion side, crypto4xx_pd_done() reads the descriptor and
result data right after the PE_DONE check with no barrier in between.
Add a dma_rmb() after the check.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 40 ++++++++++++++++++++--------
 1 file changed, 29 insertions(+), 11 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index a2ad8cf1d2d5..dd3d946c64c6 100644
--- a/drivers/crypto/amcc/crypto4xx_core.c
+++ b/drivers/crypto/amcc/crypto4xx_core.c
@@ -762,6 +762,12 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 	spin_unlock_irqrestore(&dev->core_dev->lock, flags);
 
 	pd = &dev->pdr[pd_entry];
+	/*
+	 * pd_ctl still holds PE_DONE from this entry's previous use. Clear
+	 * it before the entry is marked in use below, or the completion
+	 * handler would take the half-built descriptor as finished.
+	 */
+	WRITE_ONCE(pd->pd_ctl.w, 0);
 	pd->sa_len = sa_len;
 
 	pd_uinfo = &dev->pdr_uinfo[pd_entry];
@@ -871,11 +877,20 @@ int crypto4xx_build_pd(struct crypto_async_request *req,
 		}
 	}
 
+	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
+	/* Pairs with smp_load_acquire() in crypto4xx_bh_tasklet_cb(). */
+	smp_store_release(&pd_uinfo->state,
+			  PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0));
+
+	/*
+	 * The engine may fetch the descriptor as soon as it sees
+	 * PD_CTL_HOST_READY, without waiting for the doorbell below, so
+	 * the descriptor and SA must be visible to it first.
+	 */
+	dma_wmb();
 	pd->pd_ctl.w = PD_CTL_HOST_READY |
 		((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
 			PD_CTL_HASH_FINAL : 0);
-	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
-	pd_uinfo->state = PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0);
 
 	wmb();
 	/* write any value to push engine to read a pd */
@@ -1022,16 +1037,19 @@ static void crypto4xx_bh_tasklet_cb(unsigned long data)
 	do {
 		pd_uinfo = &core_dev->dev->pdr_uinfo[tail];
 		pd = &core_dev->dev->pdr[tail];
-		if ((pd_uinfo->state & PD_ENTRY_INUSE) &&
-		     ((READ_ONCE(pd->pd_ctl.w) &
-		       (PD_CTL_PE_DONE | PD_CTL_HOST_READY)) ==
-		       PD_CTL_PE_DONE)) {
-			crypto4xx_pd_done(core_dev->dev, tail);
-			tail = crypto4xx_put_pd_to_pdr(core_dev->dev, tail);
-		} else {
-			/* if tail not done, break */
+		/*
+		 * Pairs with smp_store_release() in crypto4xx_build_pd(): an
+		 * in-use entry has its stale PE_DONE cleared.
+		 */
+		if (!(smp_load_acquire(&pd_uinfo->state) & PD_ENTRY_INUSE))
 			break;
-		}
+		if ((READ_ONCE(pd->pd_ctl.w) &
+		     (PD_CTL_PE_DONE | PD_CTL_HOST_READY)) != PD_CTL_PE_DONE)
+			break;
+		/* Read the results only after seeing PE_DONE. */
+		dma_rmb();
+		crypto4xx_pd_done(core_dev->dev, tail);
+		tail = crypto4xx_put_pd_to_pdr(core_dev->dev, tail);
 	} while (head != tail);
 }
 
-- 
2.56.1

