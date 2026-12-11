Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003079;
	b=D2uZcNhf/ZkIxOBRTuBcSdDeaFYYSZno6YRUir5DhbqVy7eiyjzRHPTwed4iLlSoJ9hc
	 CYYiD+llWmKVJuEsfcHL1XFs+dN0iqYdkqfkVLAiLqOcMmNRS2oKahAeFNU2n3oDrOBtR
	 ZnaPOiJ2HjUwJRMOgGe50eGh1gtXkWGDWQ33ig1vOSYTf3nyD/tOtAXgIiS3WdNLRcOPJ
	 oFQSrMC6tl8IYxXh/5wcQHp1EXMezxdAgCQl3sdow3oPupNgKzL0J8AIu8JjyYVlrXZr2
	 KXiTiuJjqoAlzIaSWk7EvFbJ/ONl1gH7lRwVpdfKoUKin41G/nxx1ZcRK7G4/bIOtxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003079;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	b=bYJEx/XSsq4DzHV/RrdF3LNWUGLucC8jCvymbd/QvEL4iIXto3aOnPqQg82AChQ/q3UE
	 8q7KhyaUy3HRuKD1yurNmeWYJYfZUYMxoM4EIEuv262p19miYQy4rdMzuIfaSoTS088hN
	 NQxNqu2Ne5WgBQ5cNSsF9deZ08V5sHx27xZl7nvhI/2qyLVlnTimC1mkYVJGGEfSDAnZa
	 pIPts7f2QeL+dFVzVhSmCb6hM9kxVVFNdvth26wS6GKsNec776YNuDq2+YWeOtH7IvQ7m
	 0R/NlNHufxfS/ZR6CezEGl8pjhmTGwhk6B7UIohj2fEB4Q6+fz4ynOcfD2alhpXO97g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpXYkwkG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 569B1606A68C;
	Fri, 11 Dec 2026 15:31:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YpXYkwkG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003079;
	b=RLwpNdnoi9TwXX0RhWwS6ah2DgK+a2K/8ODy/l+Ui+U+WgmDu9Z613TykfWcStJvPWn+
	 7rs5KdFBKtfoOKFj1xv4H827xrNTtnGaTM/Lnfeq1GbQ1/ZnlESqPgPtBQLQOSibcdSlw
	 kq1Xrg7bk2eLqSaqEixlwCWInWRunLPwEx/3zXQCdoc3zNaIf9YXbHDlInsy8jGTiamRc
	 EBHQcDl9zpYV4uOL9b7L6crkihK/pwbpO3MR+HD32QFSXe2/Ms0CwM3IWU7xuuj0TUhui
	 oVvr1UvIDnzthONN6av4zQT4tBL90rNidws2wueIHyfGdhf1G1uKJ4qAhT6OnL3zddQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003079;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	b=15MgzqNKkEL+ksjGW1F2UFBeNlv7cpfQxTpqS9qeTUV4eRQRJoDh081+rvlUk4uTlAgq
	 Vt6yIF0y87rtLaLGxs5p7rW1Qkx+rakHmlfVBtYj9Gx8mThthkrdhVpYIms+3cgxfHnwS
	 zCkOEKLyb8Gk2+GT8LTpy7y8IPAa+sAtPPPbh4XftQP1PXpv84Ekq6sKZUUstInxJ6mEn
	 wYXQit8Gi6fonlS8mW59MJHCi/ECHaO7oEoz4buhdidrTP9hq2/yKn/Lf5Hpj9Da9UXdJ
	 IYc10AyyY+wvBTNXkszDO+eK1BSDpR2KjjWr9EL84sIENXGy7yqFrpvaXTHGs9jBWRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD3BF1F01564;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003079;
	bh=wlD6cyEg3GvRJKqDxAU6LlQiWd00WDFvygOwhot46lI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=YpXYkwkGkBLJBrUDtOJ1qhBfwrQxptAx22W/cy6AWZM6toFwihvLO0ebSVbUq4wja
	 FMNX55j6UbzI35rqbnm1lY/lpBVOCr7KSUJvTRBUc/HDrO+ofPxT46OvWvppqd7Gbf
	 Qe3UGPjNsNiNGBpfaEQ2N+fhGBM98NAs5yFtisFAIYVsfgeWSux84kQZW8e0nnW0D6
	 57o8L1vEBhXqbOvWtQagdSG5hoCSWpgO0qJUBJ5PPe3Tdf3yBvOGPTJ9DwTXfd/hJm
	 Y/o1faFhkwCYDeAgpdoW2txWuR3MmEXWbuWJQf5FKeVvINB6aafXbg4EKVXLXQiSoM
	 rt/Q7DpjUQ4LQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF9B74D871;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:50 +0100
Subject: [PATCH v10 09/15] can: peak_usb: validate the data length of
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
Message-Id: <20261211-canfd_check_channel_idx-v10-9-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=2782;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=7pWEZFmSwi7VcRTuHHDxPTemKfeX1HHiPxayTkhUlXQ=;
 b=SRC+O9UfhueafHdTidnDlTfnW0FvS2kkNrowkJBlHa//xpbyqlSmDUa5BCb08TImAcuMV13Tk
 2wZgET4v/zGCSMPNgN0k9FZlDDp2VY6lVYRPSJQiuVKieWwDVBw8+hy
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


