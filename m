Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347906;
	b=Mr2bCk0ZosIbb70478YIT8FiV8yuTaOGlZRfMZ0lGWWdcPUZPmuQBbLco5OliiCg3jck
	 XyHjVF1G2jpmu3y4tuaIkrzW+BKvW/+QVDMuLwTqZIJfKf6xhQBw4VOeOi8xgSp2U6Mit
	 /e+Mav/wqZtoA7aLuTf2g7msnf/+1Xy1NsJCKbM/+j54F2UT685/uUkTriejGKDP8Aet9
	 cqSjvlr35AyA7PB2AE6+F8lrQl0tm8mEPTyvAJnt2S4rKp3K+NuImU/avgaOt1sGdLs2g
	 lNtu71GwP5B+p7gYf8q7AV+D5F4sBLyDLRMHkWfN7n4BtxwddVxlPVPI0qDMNUk5Hjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347906;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	b=hVaKYu2fhTQ6cUYibXlL8QRi5oW4FmzOCSyC0zzg+f20n0XXk5Dh0vZjbwfvzrc7fMgw
	 BsUZRLzb/Hj4QVtmIJSZm4czagRjiPYUk9zC9tXM2NpiY/CqFRw9gtiKmBeY37gXmHSYh
	 hJWdnhsLyg3/H4bSGEm4q4K37YhMtumVzGx14M87nVSDeLaQK9TmJWjUkOymu9kZgzoi4
	 CpAlGxM+jOYze2kmCStYTcg7EugTYEUrIj1I62qwjH39cShRBiRm4zEhtxU96NTKqxVw7
	 ghfYr2G8kA8G8kGdTkKR9dPWbjArrHKJZywZhhryNI3qSpPUYZMmAuEb+RehzWFaR8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mlQf/+UW";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA786606A337;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mlQf/+UW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347906;
	b=iEGu/YYIXTcIQveQXfr534zOciafmB88Gze7TAeyrsXvBFSrpBBRex9k+gBEKWp0+nm0
	 3msxUnG1ct4QATR6vINTjl0nuJfx4kb936JGgT2TOL1wVcaW7Sn23zoj1A4pbzgYYTsRz
	 SSDQfWDEREIU2sZ0PPeRZ04y5CTHlCrVePuqa7xP/4muJYL8bpglDTV7gWu73mh2OfwTU
	 EAEpXuVGH8tmOuLd9crwfAPmVI83THrobW8gJjrao8YLtYwLBgVmXOD37TursatlAx7lA
	 DhjUpKtTwacrFgZO6br0yamFw8TJYRetvJAVbnBChByWLkmlZcfWAW3xdxihUQAtn6Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347906;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	b=bjoxyL4aHXeiCqz1AL7ZjdyD/LWkeJCEi+AEtFWUaHsWYeJy9a+HF7pNzpjgvC353RV5
	 astFSy65WWSbj3RpyhQKsGh+oegrhc5tNcMsq7w592joHX7PE89jN1TcdVyq9XUvdIyvO
	 zrMt9AWiGbHXMmObQiY39DwBV/zorhD+XAGjMnM+1sZcyq9xxBDBhHrwTseXBBMLN/eFm
	 VJk0fZrl5eQdLMGxnVzh6RA4b2WMZn+knfwHsTVPimgtOVDM+6gbY/5smFOCjTqB8CvjM
	 KtuZD5Q5gqJJvKcJ5PqREnxemCpA4WxJDThGMKwCmff77+Jb3kYC7Qv+zwSSstWUF2g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 702611F0156D;
	Tue, 15 Dec 2026 15:18:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347906;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mlQf/+UWWKpN47Lbmcjkk3CxzgD/3NfOcMWTqVgiyBYzkkFCuUhrQ5gjeygClkKGt
	 31jiEGUXsyJut/Um0sMbj7OAeOaAe8P4IPdpgElQMPbamTTTitU0SB/QCcrOHewps/
	 4kCMnihzRvoH4PR9Tu4vONNwZABYQRS3bik7sZCLw5ELS8eQQoSjXtkjhp2FOX15ib
	 mMn2n4eMti4kFHugctds/9KluNmLFldFR36isalM0jHzD9RIrYoZ0OoVKMgAtuu8CS
	 4rLQHfsyFWwrKTVT90EDq9edm7ndSebBOryv0ekGjUMqcvFjtgzuhkalxrwrAJaOs+
	 Wocm/hNOXT1GQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F068F54218;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:10 +0100
Subject: [PATCH v11 09/15] can: peak_usb: validate the data length of
 PCAN-USB Pro CAN records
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
Message-Id: <20261215-canfd_check_channel_idx-v11-9-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=2782;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=7pWEZFmSwi7VcRTuHHDxPTemKfeX1HHiPxayTkhUlXQ=;
 b=NxsbfIJuvYZ92PvCrz+7rB8fe72p0OCf51qIccV0uoum2hcK7B6GoCiWtl6qc2gZwTC1UPJbd
 22CWAKlmWq2BXRACoicMGTFID4QYHKMGLFfLAbU5If3wxOfNf2xIR2n
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

The PCAN-USB Pro decoder takes the data length of a received CAN frame
from the 4-bit DLC field of the record, i.e. 0 to 15, and copies that
many bytes from the record into can_frame->data. This length is checked
neither against CAN_MAX_DLEN nor against the size of the record, which
depends on its type: RXMSG8, RXMSG4 and RXMSG0/RXRTR records carry 8, 4
and 0 data bytes. pcan_usb_pro_decode_buf() only checks that the record
fits in the URB, according to its type.

A faulty or malicious device can therefore make the driver:
- copy bytes located beyond the record into the frame, i.e. stale bytes
  of the RX buffer or, when the record ends the 1024-byte buffer, bytes
  beyond it, and deliver them to the CAN sockets;
- write up to 7 bytes past can_frame->data[] with a DLC of 9 to 15;
- deliver an RTR frame whose len is greater than CAN_MAX_DLEN.

Convert the DLC with can_cc_dlc2len() and reject a data frame whose
length exceeds the number of data bytes of its record type, as the
other malformed records are.

Found by Sashiko AI review.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index a06d4b2aaa96..11b80eaf7f63 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -534,6 +534,7 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 				      struct pcan_usb_pro_rxmsg *rx)
 {
 	const unsigned int ctrl_idx = (rx->len >> 4) & 0x0f;
+	const u8 len = can_cc_dlc2len(rx->len & 0x0f);
 	struct peak_usb_device *dev;
 	struct net_device *netdev;
 	struct can_frame *can_frame;
@@ -543,6 +544,12 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
 		return -EINVAL;
 
+	/* the number of data bytes depends on the record type */
+	if (!(rx->flags & PCAN_USBPRO_RTR) &&
+	    len > pcan_usb_pro_sizeof_rec[rx->data_type] -
+		  offsetof(struct pcan_usb_pro_rxmsg, data))
+		return -EINVAL;
+
 	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
 
 	/* reject records for a channel that is not (or no longer) set up */
@@ -562,7 +569,7 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 		return -ENOMEM;
 
 	can_frame->can_id = le32_to_cpu(rx->id);
-	can_frame->len = rx->len & 0x0f;
+	can_frame->len = len;
 
 	if (rx->flags & PCAN_USBPRO_EXT)
 		can_frame->can_id |= CAN_EFF_FLAG;

-- 
2.53.0


