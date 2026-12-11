Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997013;
	b=4XEsuFubuH5NlhLeU6srkIKyj+FKrmdRYj8OWh5Z+nMz1oJjfKQMN0E/NVaStNVLxBLj
	 YmOn5DM8S/svMN7hPTTPGP7Mjj1t+GgEGSqKtNkUF77IYCCfU+gGHZcSUX7xAgQsLTNPW
	 YnkK3qLCj5ikbs5gQJN4Ik34+mtbd7wVSVoqw3GBk8mVflxDtasTp79gqxFbleVfaS9cQ
	 Nw8M9NA2+5Lz6/RWRCbW1GZ8CtvwFdfJ5F0VMIg77A/gCpCU6iF0oAcLsVU9OU5Dw94np
	 GJEvI8+iGPmT7eXZWh+n2433U4hCe+lkmahdhxY3GEld6RzAHxYYK+fAkMn/M0VCSgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997013;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oRbQ3Kx4g+QQ0pjnPZFpM+Jr7osBDd65v7ZMZ8OC5Sk=;
	b=0Ke0z634RUgy0XES0G6lZ7ppomQuadgTFVDD2ocFjws0By/kQjz8IJVDCdanSgqGtoX7
	 ObtMDeasALkwLtaRUIC837Vcu53nOLJAOlxAYcgC5wCO1swXa626frcJNS4+ueNP8y3m2
	 Cj73D6zz8BtrHguRwhW25s2X0zYvgKzj1oDIiTtfzNqBiyEj0EabQWDVXjtotPEFW3Oio
	 7schBjwtUGPZabl5eTJdGop9TZKYMYEsK3KhnjVTHyqE8HQcpzF0iheV/OoAKoCep/AeW
	 SZnrb1xAp6+112H5TnjxZEGawwRbLuKwLYLoiHE6n4Hqn5qXxVHBQyxaJy03WL6aBFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehpgRnO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C681A606A33A;
	Fri, 11 Dec 2026 13:50:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ehpgRnO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55E91F0092B;
	Fri, 11 Dec 2026 13:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997013;
	bh=oRbQ3Kx4g+QQ0pjnPZFpM+Jr7osBDd65v7ZMZ8OC5Sk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ehpgRnO8dMIIibmkh5gok7NF/NxBcfh5iHdwmFGjdShaI8dwzhJPjbuHd4kaszGWZ
	 xGtWVvReSb0Ayf7HgsaRzcLX9YTQvAufNnZckz3z4M4y1TMFUzN1PO6PCq8rNRtXhE
	 Kc1E88wtfkwMwV7ymU+rqegnlvgNMVRUcQpaKpBcdLniJ2RHg0vgGkc5qZLasUwprQ
	 84DydfK2Vn2rn8oqkOKCCYDOGwCZpub7epNu7P0JVClpB28vUl3UAm2xZCNHIO0zCZ
	 Ms/dhdnOlcPGjuiEcZeXSYKm5mlghL4elqHlEvsY7neX2FQL1+aYlIMpArb7n64qTh
	 KXwVyGw9Awm8w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Martin Elshuber <martin.elshuber@theobroma-systems.com>,
	Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>,
	Philipp Tomsich <philipp.tomsich@theobroma-systems.com>,
	Wolfgang Grandegger <wg@grandegger.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
Date: Fri, 11 Dec 2026 13:47:51 +0000
Message-ID: <20261211134857.3855305-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

ucan_rx_can_msg() only verifies that the received USB message covers
the header and CAN ID before inspecting error payload bytes in
ucan_handle_error_frame() or reading the DLC byte for RTR frames in
ucan_can_cc_dlc2len().  A short error or RTR frame can cause
out-of-bounds reads from the USB receive buffer and copy out-of-bounds
bytes into cf->data.

Check that error frames carry at least CAN_ERR_DLC payload bytes and
set cf->len to CAN_ERR_DLC for them, and check that RTR frames carry
the dlc byte before reading it.

Fixes: 9f2d3eae88d2 ("can: ucan: add driver for Theobroma Systems UCAN devices")
Closes: https://sashiko.dev/#/bug/linux-70d98dfa-6f2f-4ace-9d79-e06e3a14c8b1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/usb/ucan.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/ucan.c b/drivers/net/can/usb/ucan.c
index 744d5ee5ec40..2f07c2c38648 100644
--- a/drivers/net/can/usb/ucan.c
+++ b/drivers/net/can/usb/ucan.c
@@ -583,7 +583,16 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 	/* handle error frames */
 	canid = le32_to_cpu(m->msg.can_msg.id);
 	if (canid & CAN_ERR_FLAG) {
-		bool busstate_changed = ucan_handle_error_frame(up, m, canid);
+		bool busstate_changed;
+
+		if (len < UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id) +
+		    CAN_ERR_DLC) {
+			netdev_warn(up->netdev,
+				    "invalid error frame len: %d\n", len);
+			return;
+		}
+
+		busstate_changed = ucan_handle_error_frame(up, m, canid);
 
 		/* if berr-reporting is off only state changes get through */
 		if (!(up->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING) &&
@@ -604,6 +613,14 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 				    canid, canid_mask);
 
 		canid &= canid_mask;
+
+		if ((canid & CAN_RTR_FLAG) &&
+		    len < UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id) +
+		    sizeof(m->msg.can_msg.dlc)) {
+			netdev_warn(up->netdev,
+				    "invalid RTR frame len: %d\n", len);
+			return;
+		}
 	}
 
 	/* allocate skb */
@@ -615,7 +632,10 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 	cf->can_id = canid;
 
 	/* compute DLC taking RTR_FLAG into account */
-	cf->len = ucan_can_cc_dlc2len(&m->msg.can_msg, len);
+	if (cf->can_id & CAN_ERR_FLAG)
+		cf->len = CAN_ERR_DLC;
+	else
+		cf->len = ucan_can_cc_dlc2len(&m->msg.can_msg, len);
 
 	/* copy the payload of non RTR frames */
 	if (!(cf->can_id & CAN_RTR_FLAG) || (cf->can_id & CAN_ERR_FLAG))
-- 
2.56.1.987.g2ec0ab4260-goog

