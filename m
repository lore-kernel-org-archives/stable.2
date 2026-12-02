Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253006;
	b=uTyKw2j0EYk5t7UllvLuEs/qHDvb6wH5AeqZWihTnzUwy7GJE1ZM8oIJ3ecIbbhKZiiY
	 /GLPu9f+1MXNWiAfAX0gDK8qDiGbCXA0omW63HGMuIbPhWAu1cnmodCMky3Odzqh1cS+M
	 Ai0ATg8aXzLGBza9qrFsboveZVLkWFy5mGas+kSYyuBUt8MvnPDFFYkMjN+rOBMNE9HTF
	 5CSRJB2o0PefuFQ805+Da5cKNFXixYFRMvuPZMUGlkKbDLNv2Z5uCSs1p8gLeesNaPmlX
	 PI076wK9IPCG61yk+o+YYCpZc/CfAHgH+VZirGE59eN7+Ee+jRyJaw+CqTotjNSwQJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253006;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=anPMkGEEo+xo7x/54dt6lBRIzeU0g5apfbzxHJdE194=;
	b=T3DXXvvtO9KNRM27e8D+YrW8Iraf1wby8V0/aZJHOiVpXNLpU23sNyO34J0W6xwifcgu
	 sBzkGbT0JB8P0eXEgyfdbvx9g4/8fQkbtMfA8GsWQNUosFipymSvxzDsjOk5K0YgcIRb1
	 qQSS6l5wy8GI/IU/tqVT8C1g/wbjsYQ9M7Wnvw/mo/OTXjN4357Pfz1ncAi/4PUKupi6w
	 7aKRMtb3yi77ryu5awXT6x5+5sKTQLONOYiRTLvHjCRhFwLsbpBdaVJ7cFxJc5wUY7TuJ
	 Yc8wd2wqS8DFfLVmcshW9D7LuD+1Ks0S9JQcVbFI5pvaDOCnLuAPDAJNw/AyG+Kr8IA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="KuX0jb/8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072DD606A32D;
	Wed,  2 Dec 2026 23:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072DD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KuX0jb/8
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 20A08205BCA;
	Thu, 03 Dec 2026 00:10:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253000;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=anPMkGEEo+xo7x/54dt6lBRIzeU0g5apfbzxHJdE194=;
	b=KuX0jb/80t7BLkLPhXHhiMBWdpvyNtTqctRTewgirKQ0SywvW3EpNm61iLKX7hEG6B2vZq
	yocCy+XWTiybXY67oO85MLpwEBnJXwF/KuYfk0YLgfBdpXXJ7CxOWsAbz4kHfA+Wl4OUN6
	ARB3ZB7469weMLtw7mxqkd6jJLQ9BaXoJ7JhGf48OzEwcSVGqhfibJMaYuINs9UCkrz+AF
	B86Z6UHXsn1KjkKmw27nxC2+Utx8c4cHWGFLbR0rcpO+TaftwCyZQIs3uVYC+zuA2ioU7X
	AegOrmvnpeksl7iNXU0yguBmB4iJ+9iG+y5oeU9ddelpE350ht5iOpnSPXAKiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253000;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=anPMkGEEo+xo7x/54dt6lBRIzeU0g5apfbzxHJdE194=;
	b=d64dXX+r+yIk02AY4x1lyi2847nk1d/RqAQGW2ULqzGs4Lz/VUxGlITP7YESacESK4cycV
	VTi0EaOnkG11eyfEiYdYB6dhZx7n0ayZVLDjybTtDuPxR/BJNRA65cVCKIho9WSQ3VpzHn
	nSAb1No9cP9O82yFxuEvgKOYgnjlqzMEj9eD105UQJ2wR0pr8dLoAdQZe79t2MUcyOyCSa
	heNTZsH6npovUCjfQuR7r9WrAEzTDlWuS1H3FbZDof6ka1bZEn9jtWyxGvsCfRYIkpbL3n
	w0pkmqxUjZaivQFZNfF+E6kRoLHXgLSXb+695AZb6ZyR8EmDcoq6ITPIzo7ulg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796253000; a=rsa-sha256;
	cv=none;
	b=XmTovOe/PpMlyFieWG5RRJGlhn3mN68IHNgiVihZUGOE0piiZHPiGmoGcwSHW5GowiyQqf
	7NV6THpW71JKxyErMM+OEZO/91cndjP6eAkzNCAruaS1GFUljUjd/EMwkeJ1aRDrg5zeNk
	n1mvtjrSUmsNitAeunKLEErj8RvYx0uqCFzaxPKPTI0vCMMG27cEqrHxwXF1HV+o3EhQft
	9vmO8ZGjRaUZ+cplsQfbeEYLJsCmY250WLsg5DE835/o2iX/PhNtcZo5j9cp/GefJkbeli
	y7b5UHQFpijojFZaw7f1Qrnk+cK+QUmXeX81B2/xYq1fbHUqaUGjI2UzqR0h2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 14/23] can: peak_usb: fix RX cursor desync for self-received RTR frames with SRR
Date: Thu,  3 Dec 2026 00:04:39 +0100
Message-ID: <20261202230853.2665144-15-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202230853.2665144-1-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

pcan_usb_encode_msg() appends a one-byte "writer id" whenever
PCAN_USB_TX_SRR is set in can_id_flags, for both RTR and non-RTR
frames: the data block and the SRR writer id byte are two independent,
unconditional steps.

pcan_usb_decode_data() only consumed that extra byte in the non-RTR
branch, inside the same conditional block that reads the CAN data
payload. A self-received RTR frame with the SRR bit set (e.g. a
loopback echo with CAN_CTRLMODE_LOOPBACK) therefore left the RX cursor
one byte short, causing the private id byte to be misparsed as the
next record's status/len byte and the rest of the URB to be misparsed
or rejected.

Move the private id byte skip out of the RTR/non-RTR branch so it is
applied whenever SRR is set, matching the encoder's layout.

Since a frame can now be dropped when this byte is missing, update
rx_bytes together with rx_packets, once the frame has been fully
decoded.

Fixes: 3a7939495ce8 ("can: peak_usb: PCAN-USB: add support of loopback and one-shot mode")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-5-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 76cf042a9f11..90f69afcba97 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -655,6 +655,7 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 	struct sk_buff *skb;
 	struct can_frame *cf;
 	struct skb_shared_hwtstamps *hwts;
+	u8 rx_bytes = 0;
 	u32 can_id_flags;
 
 	skb = alloc_can_skb(mc->netdev, &cf);
@@ -696,18 +697,21 @@ static int pcan_usb_decode_data(struct pcan_usb_msg_context *mc, u8 status_len)
 
 		memcpy(cf->data, mc->ptr, cf->len);
 		mc->ptr += rec_len;
-
-		/* Ignore next byte (client private id) if SRR bit is set */
-		if (can_id_flags & PCAN_USB_TX_SRR) {
-			if ((mc->ptr + 1) > mc->end)
-				goto decode_failed;
-			mc->ptr++;
-		}
-
-		/* update statistics */
-		mc->netdev->stats.rx_bytes += cf->len;
+		rx_bytes = cf->len;
 	}
+
+	/* Ignore next byte (client private id) if SRR bit is set.
+	 * Note: this test must be done even when the frame is an RTR frame.
+	 */
+	if (can_id_flags & PCAN_USB_TX_SRR) {
+		if ((mc->ptr + 1) > mc->end)
+			goto decode_failed;
+		mc->ptr++;
+	}
+
+	/* update statistics */
 	mc->netdev->stats.rx_packets++;
+	mc->netdev->stats.rx_bytes += rx_bytes;
 
 	/* convert timestamp into kernel time */
 	hwts = skb_hwtstamps(skb);
-- 
2.53.0

