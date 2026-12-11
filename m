Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991319;
	b=4k5qWhkNhxli4c4J+RDoUNtW1ut8+7bnMcLcB4MPFk7tTkj4komSFtqx6zQ3MZr33gPE
	 24ZVNcwympE0ccev6bk5RL/4bX/sGZefSs3jKNE3TmK7RPkekDaY5Kyss0+Zx3E9NYlyt
	 +7dLYDY6MktGf6hvErZOvqmVinq8/E2CRM1LtZT2tFmvlT0Tyq2r2U0rmSjRuTTA0Yake
	 a/Sa9X2GoKlqY69KsB+yrSbvgdTiOah8llg+Wk/+yvtStUqVy6chj92Dx5oFYNrtcA1OU
	 CLUjrhKbUBIW+RH9r9oiZM91jqWc7n5rDIDPyPZjTPP0R/nOKxMz//oUPqxaprh59Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lpkpey8eGMGFtFDwCLOjWbk6mEd3pt82EUO+7GoRXks=;
	b=qOKuZBd6rW0csP4SPS1hxUwo62/eXhzcBRjq9p50dmhYnh3MHdjx/+jqPiV/l69t9GmW
	 CEQT/3/n8MjcF6q3TyxptqEYs6ClaPNpEEHMrmarhnquE6mh3veFc2A1ZNYCNNRPXwDnm
	 bYb0Yxtn3IgK0kUn5tjH9AbLDTGkxCuxznN6dsTqeVm076lQFgqD7aRTcgBdkcsH7fs3L
	 PlXctHBKEsBLFZatjpNRJRfspegI6O59rGQjxlpW0sCWsQedPWSE8Gv7B/F47t98ht0DS
	 Ts7OJ+4A1y8RSmzemx2ARN+kpd1Qjk46fdffD0v4cIxxN+EE2bHIsVD9XM2IJbanHrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9wsDXYu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43065606A31A;
	Fri, 11 Dec 2026 12:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a9wsDXYu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA7C51F00A04;
	Fri, 11 Dec 2026 12:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991318;
	bh=lpkpey8eGMGFtFDwCLOjWbk6mEd3pt82EUO+7GoRXks=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a9wsDXYux7pKDbcn0UzP2VxWM2P1M5KhEfrJlirYqbmeN4vHScjTRfN30V5k3rLiG
	 bx0fAR+rRd/OCXfFMya6MMs26wQ0rOjLB7Icuw7P3PJ+0c/J+T62fFQfNm8WhGr2Ia
	 LGwuaC4YUoZ7FtLvsGi8rjTEcWAs1nDDwsy82gLnwH9anuvAtvhCBBHDlOT1bW6SFR
	 VU1nT2sEgJwXRJvzDuIRqon39uocs33L8inun6Cb/dmYFkTQT20OnIUiLzcWPbbtHS
	 nTQcZRrlJ5rXOJhf953P9b9Af9PJafV1wiwI303j3AuTJFl+rPvRHOnH6agZ4JVkuy
	 4/nPXUclwklsA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	Shikha Singh <shikha.singh@st.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] nfc: st95hf: Acquire exchange_lock before populating complete_cb_arg
Date: Fri, 11 Dec 2026 12:13:27 +0000
Message-ID: <20261211121434.3632213-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211121434.3632213-1-lee@kernel.org>
References: <20261211121434.3632213-1-lee@kernel.org>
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

st95hf_in_send_cmd() stores skb_resp and callback state in
stcontext->complete_cb_arg before acquiring stcontext->exchange_lock.
If down_killable() fails, the error path frees skb_resp while leaving a
dangling pointer in complete_cb_arg (and clobbering any active
exchange), causing a use-after-free in st95hf_irq_thread_handler().

Acquire exchange_lock before writing complete_cb_arg, and clear
complete_cb_arg.skb_resp and complete_cb_arg.rats before releasing
exchange_lock if st95hf_spi_send() fails.

Fixes: cab47333f0f7 ("NFC: Add STMicroelectronics ST95HF driver")
Closes: https://sashiko.dev/#/bug/linux-cb8a1e9f-f98a-4b8d-a0c1-ae8ce2cb9f82
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nfc/st95hf/core.c | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/drivers/nfc/st95hf/core.c b/drivers/nfc/st95hf/core.c
index 95201fa876c9..ed9dfcc29dce 100644
--- a/drivers/nfc/st95hf/core.c
+++ b/drivers/nfc/st95hf/core.c
@@ -797,7 +797,10 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 	}
 
 	cb_arg = &stcontext->complete_cb_arg;
-	skb_resp = cb_arg->skb_resp;
+	/* Pairs with smp_store_release() in st95hf_in_send_cmd(). */
+	skb_resp = smp_load_acquire(&cb_arg->skb_resp);
+	if (!skb_resp)
+		return IRQ_NONE;
 
 	mutex_lock(&stcontext->rm_lock);
 	res_len = st95hf_spi_recv_response(&stcontext->spicontext,
@@ -848,6 +851,8 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 	/* call digital layer callback */
 	cb_arg->complete_cb(stcontext->ddev, cb_arg->cb_usrarg, skb_resp);
 
+	WRITE_ONCE(cb_arg->skb_resp, NULL);
+
 	/* up the semaphore before returning */
 	up(&stcontext->exchange_lock);
 	mutex_unlock(&stcontext->rm_lock);
@@ -861,6 +866,7 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 	skb_resp = ERR_PTR(result);
 	/* call of callback with error */
 	cb_arg->complete_cb(stcontext->ddev, cb_arg->cb_usrarg, skb_resp);
+	WRITE_ONCE(cb_arg->skb_resp, NULL);
 	/* up the semaphore before returning */
 	up(&stcontext->exchange_lock);
 	mutex_unlock(&stcontext->rm_lock);
@@ -948,7 +954,17 @@ static int st95hf_in_send_cmd(struct nfc_digital_dev *ddev,
 	skb->data[1] = SEND_RECEIVE_CMD;
 	skb->data[2] = len_data_to_tag;
 
-	stcontext->complete_cb_arg.skb_resp = skb_resp;
+	/*
+	 * down the semaphore to indicate to remove func that an
+	 * ISR is pending, note that it will not block here in any case.
+	 * If found blocked, it is a BUG!
+	 */
+	rc = down_killable(&stcontext->exchange_lock);
+	if (rc) {
+		WARN(1, "Semaphore is not found up in %s\n", __func__);
+		goto free_skb_resp;
+	}
+
 	stcontext->complete_cb_arg.cb_usrarg = arg;
 	stcontext->complete_cb_arg.complete_cb = cb;
 
@@ -956,16 +972,8 @@ static int st95hf_in_send_cmd(struct nfc_digital_dev *ddev,
 	    ddev->curr_protocol == NFC_PROTO_ISO14443)
 		stcontext->complete_cb_arg.rats = true;
 
-	/*
-	 * down the semaphore to indicate to remove func that an
-	 * ISR is pending, note that it will not block here in any case.
-	 * If found blocked, it is a BUG!
-	 */
-	rc = down_killable(&stcontext->exchange_lock);
-	if (rc) {
-		WARN(1, "Semaphore is not found up in st95hf_in_send_cmd\n");
-		goto free_skb_resp;
-	}
+	/* Pairs with smp_load_acquire() in st95hf_irq_thread_handler(). */
+	smp_store_release(&stcontext->complete_cb_arg.skb_resp, skb_resp);
 
 	rc = st95hf_spi_send(&stcontext->spicontext, skb->data,
 			     skb->len,
@@ -973,6 +981,8 @@ static int st95hf_in_send_cmd(struct nfc_digital_dev *ddev,
 	if (rc) {
 		dev_err(&stcontext->nfcdev->dev,
 			"Error %d trying to perform data_exchange", rc);
+		WRITE_ONCE(stcontext->complete_cb_arg.skb_resp, NULL);
+		stcontext->complete_cb_arg.rats = false;
 		/* up the semaphore since ISR will never come in this case */
 		up(&stcontext->exchange_lock);
 		goto free_skb_resp;
-- 
2.56.1.987.g2ec0ab4260-goog

