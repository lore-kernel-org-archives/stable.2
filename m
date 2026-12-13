Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182628;
	b=r0AtpNf5FckA55OPms1oNtaASzUVdpwV7MsEWIdvtTX/zfxBUUVboLUFbEQMLQic9Xr1
	 /Gi8Gaec8CRI6jqAzNk2niTYtnHTOyO2x1TpSIfmR6ZhgT90dZzt2lejsMYfYQNhPiQsO
	 KxGLIO9eYF4TqWlq+dhSPj3UTFejvsvRJdeE1LoSD/qR3wtFPgj2rhKPeMsLqaQFoTE7i
	 pqoIH/Mzu9Z87AXM2yNQZNP8R61e7emsish3tlRvdxgFTa81HBTUrUXLCxzlT3DalHlAl
	 SlB5AikD9f0fN7t24XytvbaaW240uRZ1n+kzWhnvWAbmQFzhThqFPK7XuOVZ8BOHcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182628;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=b/eoLJvQ44HbmRMy05MoSkzWA4Dr58ekS56wTM1Tr+8=;
	b=td/w3kRHluYSzmfwP6YkPROAXBWzqiNrJWZjxBrZ63mbvhDjWbpNID9Tb8taZ9OvMYPq
	 8OD4c+j1vmKsX3I4QQjRJcR5nrakpY/YJq1SNSCsu/gNEVc+YOYOuEsMs6nSknYGf1BOK
	 a2pbEGKznba3qx2IfFcr5lSYpnGIywaY9Ya9NOzYIxKKdPdOlfrPjVFlzklENbbXNGeR/
	 pAEJtqnJh4J6BsgTQwjudjJK08ELwRavFgyBRXH8tXBUg+joKb2CSvNLL6Vo6eYXz/M2j
	 k32ubTei5RI8yPqtYzr0IZe10WTqadwJ7/5rOsF6flBQl8cm0mgXTVp/DD4HZ3PN5Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lnp+yt5B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD51606A32F;
	Sun, 13 Dec 2026 17:23:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lnp+yt5B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0181F00936;
	Sun, 13 Dec 2026 17:23:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182628;
	bh=b/eoLJvQ44HbmRMy05MoSkzWA4Dr58ekS56wTM1Tr+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lnp+yt5B8e8hZPnEl/q4YyxNkaYQHu2STsfhynz+8dZYmpphprGklyI9BMxnJJr1L
	 7+X4HzuGLOXBRg9ziczE5cTp+4vIUxbupwXxhPO8nK/KFKqV7BevaTxK7IDzhx7he6
	 CKPFpw2GqxVjMp6JumlRTRYuQ/ynVWFOc+5BYwasGDKJzh0TUB1gjJMUteWxGLZ4K/
	 02VxhThtr/06It2hT4e2TpA2h+hpTsqLqFbvQ4Voqm0zcZq5bmLge9tq8jt8PJVJfc
	 eSnBv3ql2bufyUF9BBT22cEjC7ZD0vOT1CrGEo4zzaASsVqkDPm7QHgyP5bqxuGlVq
	 vxfKymvQKv8Ug==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Martin Elshuber <martin.elshuber@theobroma-systems.com>,
	Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>,
	Wolfgang Grandegger <wg@grandegger.com>,
	Philipp Tomsich <philipp.tomsich@theobroma-systems.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 08/10] can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
Date: Sun, 13 Dec 2026 17:21:25 +0000
Message-ID: <20261213172231.3533738-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213172231.3533738-1-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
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

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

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

