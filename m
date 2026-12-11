Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991326;
	b=SVOYo0rvcYtsEYL2NBgkrixmiPtAWAc8EcXkMCXpAVsDadFv5RXaaGt1fKo0ndD+MCJS
	 lI66CFtl3ceMAuBKbGR5MmA15uKfOCpT3g1yHh53x1oGHHy5eY2Yi9JUzV/yEVzY65LtJ
	 inzLe3DC0VkZ0ESQoui7LJixe10QMoJGor/SmW7HNVpYgNP3zMVctMSk4nbsRHcd7Ojv8
	 9LDygjvuZg//COuO3n94VdmWuAdLvK/z2Bm85RcjMO4qPX8YXVNRsQpZCQjt2f+USSj7K
	 queXUPlDyxDzB/QHJ73Y7FzK+MScxUePWTUD0gtODeZQstDRuRCe9HCuT2sKEDev+Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6Q1DAHU7fwVHnsTJmEDHIb/AJpJ1Xrs9dPh5Vq0CXZo=;
	b=IB2cHd0aK1x3qkV9jTedYOCzj5kWOGV6WB7WvvO8HzUKd/ByWhSicowiGKtvbRudPLbs
	 VxatYMMDAEWf10RzCsG5oV8xyG06eN5FIh5rMpQ/Q0ngWLWdCB8UpMMMWiQ5T+xH08GTD
	 i+5ZHLmUY/W9eJzfUZgl0ciMtrc7e9wCrb9+n6AfWgxrVAmXfEsMq3wACrmIGu6KF1CuU
	 NbmyAWYTtFfh/tpc0xFN+NtTFPRK9qSLKkLkBJXzr07OuJAlv2oGvhDXCDcqMBjovIKLh
	 K9jaRXz36mRkQ604IVkvZwkfq4hM+bA1bj9B2IxJQVAd9rIwD7FsOKtC3lKMJtIuZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRM+bjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E36E606A327;
	Fri, 11 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRM+bjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7FDD1F00A11;
	Fri, 11 Dec 2026 12:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991325;
	bh=6Q1DAHU7fwVHnsTJmEDHIb/AJpJ1Xrs9dPh5Vq0CXZo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ExRM+bjIg8OvM3wY/yS+h8qDB0AhYO/uRRS5H/zYWB6nXiI7RllzDGWgZTLnqZjks
	 H+BPYUIctAOeCD+P8y3m8beA612x0EWgAxiFkFVviUASoPdiPa5389C6i+wabWRtWj
	 zuB8DSWny53zSkR15pc36F2tG/1rGrSokstoOYBcVlwAtR6QF4nABSM6IWF2OZ5PiK
	 QRNW7mHNPXEKYQSMm8TrfkJh3l4QvLOazzEt9c/3lJmwpHpFxBL6TVZtt4HTL8JrZa
	 OlbPsviFGdnBIZdxayHAICTk4YFIxLMu9iD0OMsFoHNrIiyDmyfqLRw/WWMyRlqFzP
	 By+e0smOZSquw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	David Heidelberg <david@ixit.cz>,
	Shikha Singh <shikha.singh@st.com>,
	Samuel Ortiz <sameo@linux.intel.com>,
	oe-linux-nfc@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 05/10] nfc: st95hf: Validate response lengths before accessing payload
Date: Fri, 11 Dec 2026 12:13:28 +0000
Message-ID: <20261211121434.3632213-6-lee@kernel.org>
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

st95hf_irq_thread_handler(), st95hf_error_handling(), and
st95hf_response_handler() assume received SPI responses are long enough
to contain WTX, CRC, ATS, and trailing framing bytes.  Short responses
such as a 2-byte error reply or truncated tag frame can cause
out-of-bounds reads, negative indexing into skb_resp->data, and
unsigned underflow in skb_trim().

Validate the response length before indexing into the payload or
trimming trailing bytes, while preserving 2-byte ST95HF error responses
such as ST95HF_TIMEOUT_ERROR.

Fixes: cab47333f0f7 ("NFC: Add STMicroelectronics ST95HF driver")
Closes: https://sashiko.dev/#/bug/linux-dc5823ce-ced2-468b-a4ac-589581c3ba99
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/nfc/st95hf/core.c | 72 +++++++++++++++++++++++++--------------
 1 file changed, 46 insertions(+), 26 deletions(-)

diff --git a/drivers/nfc/st95hf/core.c b/drivers/nfc/st95hf/core.c
index ed9dfcc29dce..c70d929db0bb 100644
--- a/drivers/nfc/st95hf/core.c
+++ b/drivers/nfc/st95hf/core.c
@@ -667,6 +667,8 @@ static int st95hf_error_handling(struct st95hf_context *stcontext,
 	switch (stcontext->current_rf_tech) {
 	case NFC_DIGITAL_RF_TECH_106A:
 		if (stcontext->sendrcv_trflag == TRFLAG_NFCA_STD_FRAME_CRC) {
+			if (res_len < 5)
+				return -EIO;
 			error_byte = skb_resp->data[res_len - 3];
 			if (error_byte & ST95HF_NFCA_CRC_ERR_MASK) {
 				/* CRC error occurred */
@@ -678,6 +680,8 @@ static int st95hf_error_handling(struct st95hf_context *stcontext,
 		break;
 	case NFC_DIGITAL_RF_TECH_106B:
 	case NFC_DIGITAL_RF_TECH_ISO15693:
+		if (res_len < 3)
+			return -EIO;
 		error_byte = skb_resp->data[res_len - 1];
 		if (error_byte & ST95HF_NFCB_CRC_ERR_MASK) {
 			/* CRC error occurred */
@@ -712,41 +716,57 @@ static int st95hf_response_handler(struct st95hf_context *stcontext,
 
 	skb_len = skb_resp->len;
 
-	/* check if it is case of RATS request reply & FWI is present */
-	if (nfcddev->curr_protocol == NFC_PROTO_ISO14443 && cb_arg->rats &&
-	    (skb_resp->data[1] & RATS_TB1_PRESENT_MASK)) {
-		if (skb_resp->data[1] & RATS_TA1_PRESENT_MASK)
-			stcontext->fwi =
-				(skb_resp->data[3] & TB1_FWI_MASK) >> 4;
-		else
-			stcontext->fwi =
-				(skb_resp->data[2] & TB1_FWI_MASK) >> 4;
-
-		val_mm = cmd_array[CMD_ISO14443A_PROTOCOL_SELECT].cmd_params[3];
-
-		result = iso14443_config_fdt(stcontext, val_mm);
-		if (result) {
-			dev_err(dev, "error in config_fdt to handle fwi of ATS, error=%d\n",
-				result);
-			return result;
-		}
-	}
-	cb_arg->rats = false;
-
 	/* Remove CRC bytes only if received frames data has an eod (CRC) */
 	switch (stcontext->current_rf_tech) {
 	case NFC_DIGITAL_RF_TECH_106A:
-		if (stcontext->sendrcv_trflag == TRFLAG_NFCA_STD_FRAME_CRC)
+		if (stcontext->sendrcv_trflag == TRFLAG_NFCA_STD_FRAME_CRC) {
+			if (skb_len < 5)
+				return -EIO;
 			skb_trim(skb_resp, (skb_len - 5));
-		else
+		} else {
+			if (skb_len < 3)
+				return -EIO;
 			skb_trim(skb_resp, (skb_len - 3));
+		}
 		break;
 	case NFC_DIGITAL_RF_TECH_106B:
 	case NFC_DIGITAL_RF_TECH_ISO15693:
+		if (skb_len < 3)
+			return -EIO;
 		skb_trim(skb_resp, (skb_len - 3));
 		break;
 	}
 
+	skb_len = skb_resp->len;
+
+	/* check if it is case of RATS request reply & FWI is present */
+	if (nfcddev->curr_protocol == NFC_PROTO_ISO14443 && cb_arg->rats) {
+		if (skb_len >= 2 && (skb_resp->data[1] & RATS_TB1_PRESENT_MASK)) {
+			if (skb_resp->data[1] & RATS_TA1_PRESENT_MASK) {
+				if (skb_len < 4)
+					return -EIO;
+				stcontext->fwi =
+					(skb_resp->data[3] & TB1_FWI_MASK) >> 4;
+			} else {
+				if (skb_len < 3)
+					return -EIO;
+				stcontext->fwi =
+					(skb_resp->data[2] & TB1_FWI_MASK) >> 4;
+			}
+
+			val_mm = cmd_array[CMD_ISO14443A_PROTOCOL_SELECT].cmd_params[3];
+
+			result = iso14443_config_fdt(stcontext, val_mm);
+			if (result) {
+				dev_err(dev, "error in config_fdt to handle fwi of ATS, error=%d\n",
+					result);
+				cb_arg->rats = false;
+				return result;
+			}
+		}
+	}
+	cb_arg->rats = false;
+
 	return result;
 }
 
@@ -806,9 +826,9 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 	res_len = st95hf_spi_recv_response(&stcontext->spicontext,
 					   skb_resp->data,
 					   skb_tailroom(skb_resp));
-	if (res_len < 0) {
+	if (res_len < 2) {
 		dev_err(spidevice, "TISR spi response err = 0x%x\n", res_len);
-		result = res_len;
+		result = res_len < 0 ? res_len : -EIO;
 		goto end;
 	}
 
@@ -818,7 +838,7 @@ static irqreturn_t st95hf_irq_thread_handler(int irq, void  *st95hfcontext)
 		goto end;
 	}
 
-	if (skb_resp->data[2] == WTX_REQ_FROM_TAG) {
+	if (res_len >= 4 && skb_resp->data[2] == WTX_REQ_FROM_TAG) {
 		/* Request for new FWT from tag */
 		result = st95hf_handle_wtx(stcontext, true, skb_resp->data[3]);
 		if (result)
-- 
2.56.1.987.g2ec0ab4260-goog

