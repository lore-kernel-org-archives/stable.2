Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797154450;
	b=BDZjZpJLvALM8N5LdcO1z07h1cJRLPoLqThePGrNRgwkqa7Cnr8GIFpQxpQTaqlsVnXk
	 WCRFzH9/hIhBU6XJY36t/ph+t3isenkvYfop50ZlE/pIUauxgLF65uslNzpycc5f5iUZD
	 O1nEao88ZHyxmZvKYwlzeC6UeLq+ln6Kmuab+4UfWFkn3c9M6EFw9xf94UwjVJvsp09tG
	 nQIbzxbdot0iiPPbpKSLgjtCc/5LMTkAeOaBnMTXxH5MbpKdGkdl6cpcPWD3b2R0+CTNB
	 5zb5+O7TzxenOkuZBhWg0JkEwBYoAnMOypnFO6E0mR41ns4PLZ8TJLCcMx2GH8D1n9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154450;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
	b=GqQ4Bj5H2NdngmI5doEa/7kmfojXvJs8h6nrASJpbDE+OmXiDqfupc3VvGzeSRFjt93E
	 32e/AdywWPD4mFF6iWfsswb+HVUkc4fcrcQ2ogyyBrDUvSFXgIx19H/ktWu7eOIPa5ylo
	 oEtD8aRnR+u9x0iGBxC7FgX9JKCft4fC6m9C+Z2ej3V4p6zfxqWF6NW8hLEtYFsB7rhVF
	 aN+ZuutZCfNbRBr3qnIONDlLrr0TZHzxhZE2EJx6dCMwdL3RWvlNhhF/7RrGwQ9J8A0kr
	 m1/kMBS3pW6yKsNyh/NQ3XEnpGfXdRgfOFn6vyiGMwtMnz2Kdr0Lr1f9PvVc5R5CREQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRTeLgle;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42341606A329
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 09:34:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42341606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRTeLgle
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f47a869962so9365755ad.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 01:34:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797154450; x=1797759250; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
        b=SRTeLgleoCGJm+3m57+Pmc1h0FoR5Gym8h0cE1TT76CIgCtY/jj0Wdwy1A+LZxn80e
         OYY03XMj1p8hFCunqYOEdR6xgRtoq3882n8wgh+RI8mVGA4rHrEPrbalUSoS5019js61
         A+n7Q5Xl2D+BhyeEo+uTTZcuCYtWRT0O9UiIszlp/c5CZ0kA0vjH8A1tf/RkHCIUsNSC
         tZ9J/4XGTJplqDjRRnU9Y0aOSTbJxelTSj+VS1IQ7szp0F4ARwrRFv2zMcnq+JaQGPtv
         KGxD3CNFS1jQSpfbesuSRQPRHchTK+R5P4sap1qDrMup191e36Jf/M9bFH64YlHgorIw
         IqOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154450; x=1797759250;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=A6OrChL1qEd/AsJMYMjXJjC026XvMmcYBuCOphzW6AY=;
        b=PREPmX8Y/aW4G7J7yfXnNIl1/NMkh+piR8LQ0Jp5YhLgd1lO4C5PobDPIzQz588HzN
         zIqO/DTtY4Fy2xMCmsF53+cuSpOa4GIEecaZ1WPTA1ss2WEbwmeQZFkRGdo8Zu5fMo+D
         F9qYG6g3fVYL0pRcFmmQMwt6CG7JavFTNCgbzRZ/4ExbSaW/CpqhLQdqQTJJK74F5+CE
         zefwFvTWHwFVcT9JKDKefdN/A8JD1X/r8V0U22eZmzWD97Pl/fXnSby+FzmJR9bsdqxv
         0xCcsXzuUK8LEgVjk7bH0dq2uJJ2XAn6vNo9HMLAJltay2T9nr/FyRWNH01y5Gky91Cj
         Eiag==
X-Forwarded-Encrypted: i=1; AL+hErHPkrf6h4s99B04kgbq1ioehfNxlngU4ccIOXgPPGkRFHN6/apv4LMGUv/3p8ycWakRJNs9GGM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb4iBdxs+5WYz6HGy4INpw4RZso2OvVWl1QMNCwO/St7CqlcD2
	m96GkN47HrY8Qnm4wdk15Xl8EPc/f5E+0vlnB3OXsgeAwWENXQ9dQNQ4
X-Gm-Gg: AZFdTZejmmBKEB6PtqDyPSrqPz5Nf5aoeox4q9l3QHj5da4a6HXPJwVfcO2WUZNdBhj
	emq5M5IIteQXfOiG79wD6Vpfw1cndAnF9iPWJf1h5INmj4TcduX7RnIZAc+el0xXXIedzTzz1HV
	k4O+D+barE6LyeccdJXbVIgXnNbN9ZrZof5Z4uEXIKBXE2DAtGwdNmpHb+mae4adR6mPAnn3EqJ
	PJhrgPB+XFxTnlcRmM5c2l2qNUSNcj3e2vCO6lRZ7LykV8rn3k/nG/al7El24LIqNkpo0Q1RnBT
	HBrDWiUbkOCtr1yTFi7vC33HNI1ILdtZXdtdhYAgD56jqFCNTaP0tPLjOwAFClONvuQmeL0eri/
	TCl9/BTcglt0Np3pqZ+r98H2LjqQWagTSQ2uWwUufaGpqWsLi1hBvN5iGzong+RtnfOdvh2dAZG
	dra+gTfxpULasU+kC70/TP9AM8zvzuFn+TxqAjP+7anx94dBQEQiAWGGqIkOSXuYP9QS0ptEOJW
	icetkBf3kAkjXeIj7Lxb1NzicAD3MOxjC39b+JnJq60hDehKMJg2dc7FH38+F3f87+SUrqIsBMu
	s9K24y5W+NEHIisVqYagp8T3K/V5lwhD73cn/oVmfA701owdRAObiG36Mhiy9gVDlifmcSWtAMR
	Ld4rSG1wUWEPKdnAhLik6tnaQi2HqbaIhJ87NTUd4GIswp06unxFFtNXMf6proBCY1XKr+TylvH
	vTnSwi8kbBg/4V9nJTzWX+dnA1h6rzP0YkO0q0wtSjxTl7XEIrIHUOIkOJnh8=
X-Received: by 2002:a17:90b:4ecc:b0:3b8:bb1f:8e61 with SMTP id 98e67ed59e1d1-3b8e9d2c078mr2076639a91.9.1797154449578;
        Sun, 13 Dec 2026 01:34:09 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc42d334sm5782898a91.3.2026.12.13.01.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 01:34:08 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	James Hsiao <jhsiao@amcc.com>,
	Rosen Penev <rosenp@gmail.com>,
	Christian Lamparter <chunkeey@gmail.com>
Cc: linux-crypto@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/7] crypto: amcc - fix missing DMA memory barriers in descriptor handling
Date: Sun, 13 Dec 2026 01:33:54 -0800
Message-ID: <20261213093400.3369899-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213093400.3369899-1-rosenp@gmail.com>
References: <20261213093400.3369899-1-rosenp@gmail.com>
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
smp_load_acquire() in the handler. The handler can then read pd_ctl
while HOST_READY is being written, so write it with WRITE_ONCE().

On the completion side, crypto4xx_pd_done() reads the descriptor and
result data right after the PE_DONE check with no barrier in between.
Add a dma_rmb() after the check.

Fixes: 049359d65527 ("crypto: amcc - Add crypt4xx driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/crypto/amcc/crypto4xx_core.c | 44 ++++++++++++++++++++--------
 1 file changed, 31 insertions(+), 13 deletions(-)

diff --git a/drivers/crypto/amcc/crypto4xx_core.c b/drivers/crypto/amcc/crypto4xx_core.c
index a2ad8cf1d2d5..3fc30a9e69e3 100644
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
 
-	pd->pd_ctl.w = PD_CTL_HOST_READY |
-		((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
-			PD_CTL_HASH_FINAL : 0);
 	pd->pd_ctl_len.w = 0x00400000 | (assoclen + datalen);
-	pd_uinfo->state = PD_ENTRY_INUSE | (is_busy ? PD_ENTRY_BUSY : 0);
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
+	WRITE_ONCE(pd->pd_ctl.w, PD_CTL_HOST_READY |
+		   ((crypto_tfm_alg_type(req->tfm) == CRYPTO_ALG_TYPE_AEAD) ?
+			PD_CTL_HASH_FINAL : 0));
 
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

