Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316369;
	b=kAGF00mqHxdDwYN1S2Lrjw1SjSVfzfq/HiSGrQ6VPlcEFt5R6m3H6J9SLtAv7PLngKTo
	 U2F/HlI/9J3iUowC6HQMAFfkHqpQcvst8Rv3KpwBpXs1MBr5bOzPcpj58ba+2AhLbMpHR
	 rr5HsDRSI8/eyc/5AhdgcoP09ZSPvXtr7qMDK78je1ncyZvbcWE9lQkDauTGkZMMlE2xa
	 im1QwtQ04DiBdLL8tWEnaOvkO1nGdEfOZnFHLAXSfrtShEVM66+/DEw3tKq3kr8A7es8i
	 mWH22TxsAIG1MZaurkEAp43FGKYw/wqt4fMXBJQ6sJXQJLSe61EFXOrMpK5trPJ0dpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316369;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7Fj2hTCYt3PguVjH94mfVf4QcTVXBumvpT8EH+CZaHI=;
	b=f4hJRNXOXOldTqBIOUP3D4XY8e6seftZ3Jxc4qumePZHjYBt/lfAFfaa3+7RvUJRcnIP
	 rVZBjwzfvOQFLM85URU0jy59Pf7Ukt9H5wfshd4/R7xjPuHnHZ+f71YlVmIotp9dVywq2
	 R2qwChqvvec/A14wZnhBxE6/5KxDLkQkWNCYM6s0T9iaBGkkA8GZlMKVfqtKu2gk+KGUj
	 UXPsqro2xNKLf6Cp6cVRsmxlEG4+0slWe2extARoLwcJkIK+xompWXZAwHqbKEpivDRyN
	 pWhr9oGioE5cUnlRN1WUoGT5wXHmqAwOiI5LwuW9EEeTpcpJqvuru+Vpy6ciYfba7uw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I6Pco5DM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD98606A322;
	Tue, 15 Dec 2026 06:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I6Pco5DM
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 79A96205A77;
	Tue, 15 Dec 2026 07:32:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Fj2hTCYt3PguVjH94mfVf4QcTVXBumvpT8EH+CZaHI=;
	b=I6Pco5DMloaCyCky6R4m5O440WpM0FEoHQs8Z3mUQGeSsoCpHwGuwmQwCCR3EP3HBGCCz2
	VCnixJoKH+R04ryCU2z0qwsxYXKCCmCMw9J5XobCXaxbHL86XFQGkCE9daexAzsfr61MEl
	9yHw/oG0PTgAO/GqRxWWn3mx3uZAY5o98zZynNKH1m9uydktt0gPZL6O7+v6J3iT2BHX/f
	mFOkRVjNvA5bXTzoa49R74ssPRpH2JyX7ASI9CMGGG4nJvsjoaimkjuZhZvGJQ8FAMOUWe
	vUhoJM+IEIo4ULNHEGegfv2py+HAI+EFN2DtvmJp0JhvJR6WSCrYqibaKXSLgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316366;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7Fj2hTCYt3PguVjH94mfVf4QcTVXBumvpT8EH+CZaHI=;
	b=KFX3+RuO4ypTreLKtw3Li8Rj4xiBXiY/ibBpPzEsXXYfBZEkMe7GRtrs+Y/y54eRs/pSCA
	dw2qzfPize1Vo8uuFodDy7xzRFdtXRWpOnVteZ7iPSLAaozFDEy6vjFdpQA86V6/JkQciC
	wq1NBu9kRnFp95rhPsNk4hUkstkYerNwnfgNuUFZPioYzIl22ZmnBOZqx29Hh94Eieo/4Y
	dAESKhkOo15ACPuZIN9YuW31I2IQv1n4/GtqbYbBM1acKHU6T7KU+bvcoiY1StwGTIPNBU
	b/9GCu+7+TLXJWCirCmOD5HeN+Z3ej2cB3qv6/tsp6bvZYnnog5csfbUgqZCPg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316366; a=rsa-sha256;
	cv=none;
	b=dKkW4N5IClHVZr9fX9pRwQZxr56yC2PIJTmB3oBHC+3e6MbFeS4zm6dVlSJGaWz0yMPuc9
	ygTX5fsBoq5LDQXfn1DKyyzigCdrnwBXFOFhjynhqeVLc9BPRIwFVqDpDhL//Fhtezfuyc
	13zj4DhpNYy8bN7ahGsnb+PtjZugmCSYmCrvErRZ2OkmtwCtGowUTX2VZ5u5TWuVdj4JpC
	ElrDpXdFOyycm3LuL4rdAVuh5PNfLrW/xF86NfOL5+ah+FybilxKCCfSWqRyRwV9r3l3Za
	Pds7+huicqUap6LIMIf3LN1gkhOua0/Bl0Lj4B4ergTsdb7zCsQtxhXXZYPWHg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:34 +0100
Subject: [PATCH can-next v5 4/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-4-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2744; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=3xjOemM6gUWKxjZ+5qq3UBjDDSb0y7yfTXiH99561S4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM+qstNuU7bsw0X1NUV3Z2XovIz4+fqnVfSaQMv7H
 yNXXLXJ6ChlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBE5P4xMnQ2vtq5zfRwgP8y
 tz7fCaufC780XGc/ufBi4ZO++j/PO5IZGQ4mrln9+MGKKSbKgV+3OdkW9LPkhL1VtVJb1p7usTb
 2DBcA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

According to the respective CAN standards, the maximum DLC length for
CAN-CC and CAN-FD frames is 0xf. The later used can_frame_set_cc_len()
assumes that this limit has been verified.

Add a new function gs_usb_host_frame_header_valid() to validate the header
of the struct gs_host_frame of the received URB.

Drop CAN frames with DLC > 0xf, print an error message and re-submit the
URB.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 37 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 36 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 7a2aaf0d0662..d25b4d1990ca 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -267,7 +267,7 @@ struct canfd_quirk {
 #define GS_HOST_FRAME_ECHO_ID_RX 0xffffffff
 
 struct gs_host_frame {
-	struct_group(header,
+	struct_group_tagged(gs_host_frame_header, header,
 		u32 echo_id;
 		__le32 can_id;
 
@@ -637,6 +637,38 @@ gs_usb_get_minimum_rx_length(const struct gs_can *dev, const struct gs_host_fram
 	return minimum_length;
 }
 
+static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
+					   const struct gs_host_frame_header *header)
+{
+	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	bool valid = true;
+
+	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
+		return true;
+
+	/* check for RX'ed (non-echo) CAN frames */
+
+	if (header->can_dlc > CAN_MAX_RAW_DLC) {
+		/* check for max CAN-CC and CAN-FD DLC at the same time, they are both 0xf */
+		BUILD_BUG_ON(CAN_MAX_RAW_DLC != CANFD_MAX_DLC);
+
+		stats->rx_length_errors++;
+
+		if (net_ratelimit())
+			netdev_err(netdev,
+				   "out of range DLC (can_dlc=%u, max_can_dlc=%u)\n",
+				   header->can_dlc, CAN_MAX_RAW_DLC);
+
+		valid = false;
+	}
+
+	if (!valid)
+		stats->rx_errors++;
+
+	return valid;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -693,6 +725,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (!netif_running(netdev))
 		goto resubmit_urb;
 
+	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
+		goto resubmit_urb;
+
 	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
 	if (urb->actual_length < minimum_length) {
 		stats->rx_errors++;

-- 
2.53.0

