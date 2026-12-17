Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516356;
	b=AzJVVse1OIiFGHn99VomQjyZoj98k0SjZQvMcj/kVmqEVQ54g+HQArE1xEtmcT5mdqxy
	 mPTo6UAg7LTXAkM2midSERoj23Z+m+dZZEAWuIxruOR3aAIIO0exgE4MpimGv81M4opQi
	 zxFtdgnJK3Vtzuwj+APSRO4Co50yNWjo6hBYtiwn7aNq4sPIgW1Qpr6LMk24QDeRPYgUS
	 d6IQGamwc3CYUJNbzT8LJl5WwyqL/zxtpoh52u7DPMisQ2BXbs/jURAnLYJU9aw2ZH7s1
	 2J3EBmVD6RlW9qUyVEMg7WEMzd8n/mzVMQTQReoWeXYFsbu+HTzxrVLSWKUjCpowwGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wJfhkjn+kD8DTspA8DnO3momkl9ayj/PVq7r4Zs6imc=;
	b=YP7IpC3T//vtBQ/X0Lx5blr4o/dUA8QU4PdRcCwFSu42c03dAftrIJlJ0EbwyjO/LdDZ
	 clp94Lnp5Jlw+LNLh3V3G47ClobcCY2diXT7P0oaDN2OfV8c1dgAUUqkLPbX8Pj9vB5Ul
	 NKHy/DhvDTEKQcW4iAxpb5r1YHhwQiYFnBqdhUV9ZcJ6I8V+t9oi/MOxZNVdrm2LMfThg
	 jkXLQv/MTa5jxqu8gN+QGYfhB0JS3Wl9EP1eWdvNHvU6nwrcf81FJeawkOToRNPqEUej3
	 lMQDDJIN7zYqgvr+hVWK2YbI/l/8TjnoEgmIZCsSGc5qxUNS1e1Q3o+l/SdxqktziYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+8ZDY3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99D47606A31D;
	Thu, 17 Dec 2026 14:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+8ZDY3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5A401F00936;
	Thu, 17 Dec 2026 14:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516356;
	bh=wJfhkjn+kD8DTspA8DnO3momkl9ayj/PVq7r4Zs6imc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G+8ZDY3aFPKqcfGOgs370213W+YDaRm9W+ikAkipJNBCRSvkMPTc4PBOU2CKwig9e
	 AHBK7PK1cC/Em+6pkXRYF4akbJRTG1R+UbpwWVJc+k3y1OEN8Ir329gyI9Yo0u49Bj
	 XSz8+mzP8bQDGvuBulwGayh9W07zn6TNl5LTXyqfvFwJ5n4Ao4UpumDMtBJqVd2aR3
	 dy1/9AkHjjORvVQgd1MEmfMmURbSjXQB6hul843zP1KYyAWRLIcrYu6r2t+EgSuMOs
	 ei8yaQDBN4mSElv31gGj6FG3ANoBD/WKbnS8p10HODSzi0GxXhgqRxXbV6FWR75Mtc
	 A5xqStkTh/udg==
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
Subject: [PATCH v3 08/10] can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
Date: Thu, 17 Dec 2026 14:03:32 +0000
Message-ID: <20261217140440.2825660-9-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217140440.2825660-1-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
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

ucan_rx_can_msg() only verifies that the incoming message covers the
header and CAN ID, leaving payload bytes unchecked.  For error frames
with CAN_ERR_CRTL or CAN_ERR_PROT set, ucan_handle_error_frame() reads
data[1] and data[2] without checking the payload length.  Similarly,
when CAN_RTR_FLAG is set (with or without CAN_ERR_FLAG),
ucan_can_cc_dlc2len() reads msg->dlc without verifying that a DLC byte
is present, and when both CAN_ERR_FLAG and CAN_RTR_FLAG are set the
subsequent memcpy() can read past the end of the USB message.

Pass payload_len into ucan_handle_error_frame() to guard the data[1]
and data[2] reads while preserving canid-only state transitions (such
as CAN_ERR_BUSOFF) on shorter error frames.  For error frames, set
cf->len to CAN_ERR_DLC and copy only min_t(u16, payload_len,
CAN_ERR_DLC) bytes into the zero-initialised cf->data (bypassing
ucan_can_cc_dlc2len()).  For non-error RTR frames, drop messages too
short to carry a DLC byte with a ratelimited warning.

Fixes: 9f2d3eae88d2 ("can: ucan: add driver for Theobroma Systems UCAN devices")
Closes: https://sashiko.dev/#/bug/linux-70d98dfa-6f2f-4ace-9d79-e06e3a14c8b1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Replace non-existent netdev_warn_ratelimited() with
   if (net_ratelimit()) netdev_warn()
 - Rebase onto latest linux-next

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/ucan.c | 38 +++++++++++++++++++++++++++-----------
 1 file changed, 27 insertions(+), 11 deletions(-)

diff --git a/drivers/net/can/usb/ucan.c b/drivers/net/can/usb/ucan.c
index 744d5ee5ec40..780469746267 100644
--- a/drivers/net/can/usb/ucan.c
+++ b/drivers/net/can/usb/ucan.c
@@ -483,7 +483,7 @@ static void ucan_parse_device_info(struct ucan_priv *up,
  */
 static bool ucan_handle_error_frame(struct ucan_priv *up,
 				    struct ucan_message_in *m,
-				    canid_t canid)
+				    canid_t canid, u16 payload_len)
 {
 	enum can_state new_state = up->can.state;
 	struct net_device_stats *net_stats = &up->netdev->stats;
@@ -502,7 +502,7 @@ static bool ucan_handle_error_frame(struct ucan_priv *up,
 		new_state = CAN_STATE_BUS_OFF;
 
 	/* controller problems, details in data[1] */
-	if (canid & CAN_ERR_CRTL) {
+	if ((canid & CAN_ERR_CRTL) && payload_len > 1) {
 		u8 d1 = m->msg.can_msg.data[1];
 
 		if (d1 & CAN_ERR_CRTL_RX_OVERFLOW)
@@ -520,7 +520,7 @@ static bool ucan_handle_error_frame(struct ucan_priv *up,
 	}
 
 	/* protocol error, details in data[2] */
-	if (canid & CAN_ERR_PROT) {
+	if ((canid & CAN_ERR_PROT) && payload_len > 2) {
 		u8 d2 = m->msg.can_msg.data[2];
 
 		if (d2 & CAN_ERR_PROT_TX)
@@ -570,8 +570,8 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 	struct can_frame *cf;
 	struct sk_buff *skb;
 	struct net_device_stats *stats = &up->netdev->stats;
+	u16 payload_len;
 
-	/* get the contents of the length field */
 	len = le16_to_cpu(m->len);
 
 	/* check sanity */
@@ -580,10 +580,13 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 		return;
 	}
 
+	payload_len = len - (UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id));
+
 	/* handle error frames */
 	canid = le32_to_cpu(m->msg.can_msg.id);
 	if (canid & CAN_ERR_FLAG) {
-		bool busstate_changed = ucan_handle_error_frame(up, m, canid);
+		bool busstate_changed = ucan_handle_error_frame(up, m, canid,
+								payload_len);
 
 		/* if berr-reporting is off only state changes get through */
 		if (!(up->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING) &&
@@ -604,6 +607,15 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 				    canid, canid_mask);
 
 		canid &= canid_mask;
+
+		if ((canid & CAN_RTR_FLAG) &&
+		    payload_len < sizeof(m->msg.can_msg.dlc)) {
+			if (net_ratelimit())
+				netdev_warn(up->netdev,
+					    "invalid RTR frame len: %d\n",
+					    len);
+			return;
+		}
 	}
 
 	/* allocate skb */
@@ -614,12 +626,16 @@ static void ucan_rx_can_msg(struct ucan_priv *up, struct ucan_message_in *m)
 	/* fill the can frame */
 	cf->can_id = canid;
 
-	/* compute DLC taking RTR_FLAG into account */
-	cf->len = ucan_can_cc_dlc2len(&m->msg.can_msg, len);
-
-	/* copy the payload of non RTR frames */
-	if (!(cf->can_id & CAN_RTR_FLAG) || (cf->can_id & CAN_ERR_FLAG))
-		memcpy(cf->data, m->msg.can_msg.data, cf->len);
+	/* compute DLC taking RTR_FLAG and ERR_FLAG into account */
+	if (cf->can_id & CAN_ERR_FLAG) {
+		cf->len = CAN_ERR_DLC;
+		memcpy(cf->data, m->msg.can_msg.data,
+		       min_t(u16, payload_len, CAN_ERR_DLC));
+	} else {
+		cf->len = ucan_can_cc_dlc2len(&m->msg.can_msg, len);
+		if (!(cf->can_id & CAN_RTR_FLAG))
+			memcpy(cf->data, m->msg.can_msg.data, cf->len);
+	}
 
 	/* don't count error frames as real packets */
 	if (!(cf->can_id & CAN_ERR_FLAG)) {
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

