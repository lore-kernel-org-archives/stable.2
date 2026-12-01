Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130319;
	b=z5K2LT/k3qOvKLJh/7VSXAeZGddOoJnaZaDM4eCFCuh2CggmOt4fL2j+mh4KgrZP6tRB
	 CxMpLW1Dfj5H+HlDYhkwK2wdi/QRJH3xfWdgtKDrVNgV3uGfO1gmP3ohE40KrlHzD0Z3G
	 ShjVluB03zK5l+UAGpsIu6VJsGoqFK4BwCTAols6mUAQ4iL4WhVwnTrgFStoFaolUufIB
	 ogFbeVacmwSJoN3Weq63N159esmSRTXUBhU3hTF7gCCecsxClwC9uqIk+wRqvkS2E0Iq5
	 19VL5FvaR6WQ7XZqhgX+jDwiPTOHHDputCRs6tKqZLm25+6tVZe9vf7JbXFKEqG+gww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130319;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ZZeCMuudKWnLnASrYYz6i2fGBkaOT5Hj7vwXsFyYv0=;
	b=VNvWX9zVH9I/Cq+2COZLQs4tR6X+Gy7gBbjw3C0zx4NEbG98PtupPs3sFJ8mqX6S3BY7
	 cduiM0saNBrA0J78Wyk/IHAx0DhNQzAZ3uJfnjzpYWjkqgw3dY4okTCulW+inwJXJaqKF
	 nkLyitbHo85eUBXtx2Xv0DSb9nWWmhAJOv6b41p5v3xG7qNEcJZuHgocOEHx5k9DQ8CIG
	 yxz2Eo/KxRSpUs+SYbsuZJk85ReuyUboEWM+X/HiYFSguHA8BVpPMgH1mGMxiAtIkkeB8
	 OclV0bndMZMvRqBZzVUJrwaFJ4pAIzNpj/KMoFM4Piwe6AOGRQ/hKp6hN1ohwBp9bXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IRcCrnvP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44805606A31A;
	Tue,  1 Dec 2026 13:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44805606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IRcCrnvP
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 679FC202860;
	Tue, 01 Dec 2026 14:05:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130313;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZZeCMuudKWnLnASrYYz6i2fGBkaOT5Hj7vwXsFyYv0=;
	b=IRcCrnvPJTEbAlsVs/fjTYJxtDIyblUfpmjxUinLBwQ33skSz9a5ROW1qcHkXQdFxAOxpI
	OMpFHbWUVy97ht4x6rOSaKetsSJ+H9OAWIeR5L9peiLDvsnpxy3FtshMhyAIxKNNH2yO2K
	vh3ccDcap89OCXzqIYfheHlK0FcNm/YTXHhXa+bIXXBdHCOu4kSNyZS369TskhCLdmSGUv
	goaLeYjVB7puhCya8qLU30MCZVB+x6K6eSGH7EmvNKSdlg+s1GobdloP477f85XtNIULej
	+TdmfprrAyHoa5DBwpjw50B8MtmiMtA/HCohR8I2T97sTPxCTPpeHA104UACmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130313;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0ZZeCMuudKWnLnASrYYz6i2fGBkaOT5Hj7vwXsFyYv0=;
	b=dLIWMfjEFdNXMkDomIcRWir78DLMZLl1fh/KQUVCilB/HfsEFlFWENbHkK6MnYluSSGZfV
	xqRQwAe60iNmSknAaaB675mWsb5g9WxVWGXe7NozZJY4my7jFpgr8LDWUPiNDk5bKet8mc
	YPNpieaTt2v09AAUj3UBgeEtgXIfvci3AL7Zk2rhJiUOSijc/xJ2/46276HZ7WhR3AlhLy
	jWm6qo5SKNCeD5vdAzWsemAmhbNbXIBIaE3HEYN4oZdgOvZwM36/K+O1R7ZIC5G7y2BmUM
	6JDatvksk/sla3kH9BvvyZOucZuZtgb7beeCtNUdi/dY4ffOjXHyb5wyYXm6Gg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130313; a=rsa-sha256;
	cv=none;
	b=TjnyGCuUnIxs1ZLn0u5VepxEXwFUWv4WO7l9MB8oorcmuiyBuIxmnNuSzSsbn3vCS0ggYo
	1XQD94em4aUEDXjeMPrmM9HCAK7L6djZtYXaOlzRj3blseoQLouU6FUfPx/ykwECc4KSd6
	cl/DN+YFIShn8O/PrG0N23V7SdoaETq3HGOQzMy8o7ap4gR/euiOa01EQU5XGMuYSlfUgy
	0RFUUYRoDj2ere5zejQW26MWPP2ya1t8uoRQV3R5SkE8V1QDFc6Io8pV80bCSyQJl4MrJL
	USQbdibBqu1WmqlIOt385Vb4aQqpc4EYfpbT9JwwyXUPOIrXPeyoH8sWW5XS2g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 3/9] can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
Date: Tue,  1 Dec 2026 14:02:57 +0100
Message-ID: <20261201130450.2195418-4-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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

If the allocation of an SKB fails in gs_usb_receive_bulk_callback(), the
function neither updates the statistics nor checks whether an overflow flag
is set in the host frame.

Instead of directly resubmitting the URB, first update the dropped RX
statistics then check if an overflow flag is set.

Closes: https://sashiko.dev/#/bug/linux-7b3fe6a0-4628-4d0e-aec0-69f4bf8ad5d4
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Fixes: 26949ac935e3 ("can: gs_usb: add CAN-FD support")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-3-f28c5cf468da@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index e2e425e5512b..9dceafb92352 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -674,8 +674,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {
 			skb = alloc_canfd_skb(netdev, &cfd);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cfd->can_id = le32_to_cpu(hf->can_id);
 			cfd->len = data_length;
@@ -691,8 +694,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 				gs_update_state(dev, hf, data_length);
 
 			skb = alloc_can_skb(netdev, &cf);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cf->can_id = le32_to_cpu(hf->can_id);
 			can_frame_set_cc_len(cf, hf->can_dlc, dev->can.ctrlmode);
@@ -729,6 +735,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		netif_wake_queue(netdev);
 	}
 
+check_overflow:
 	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
 		stats->rx_over_errors++;
 		stats->rx_errors++;
-- 
2.53.0

