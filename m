Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435537;
	b=m+fLbELQAzJ2vbChw34dc3s6BYSWteDEjuioOQ03WizxDT6lrbNHBh7p8a/jdXXN3Bf6
	 ZRC1ioRbS6FipGpGyrwrCgvHq8iG4e1mv4frfWj0sXu5UESHOaSwOl2KyjFMO0+KVzrT8
	 Gopj6DQHjMTIupKZUyXq5v6373rtzcAEBFvSS9VLwNUJ8mZn+uU2BvZ2IhTl2x0xNp8yl
	 PFb59vIA/BLvr+G5Lai4qYyFW6bX/pjpr78oH1rcZXaNrkpyp0O6W5UIv7HMlaIGIGuBd
	 LqxOs6QWKJxswHdwSMjVLNfOKse6spLloF2xg0QzC9cS5FailXymurJID3qXeqlANjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435537;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cQQHDTyjI1+tuZ1Zkh24of9S4RGCycYOBqU3gCXz+KE=;
	b=4Eq5mhEAySzVPVPUFf45ehn385uW4gqUerldx3XLVg6Jbyhe+ruJlxtC1q2SLgPRSwWw
	 3oBi9O6E6EJ0Qy2vA8VL9CLTuzKguxcsz9hCTS8GZjMA4k/6BLz6MftjCiacnyREYaS38
	 7lkV6Mx6TnSGj/9yL9U9yHgHnMzbasCEB98xm2i5+ixgfvp/9Pmtvz7GS/toQSrZ5VaMd
	 y6hGJIgRtPlQigxIhSJZnHixGKipqtno9WWHNEaco7APHtAG2QoM4oUbm3BN/LJBkJcbG
	 5Wmuoj5zcZqhbVlRQJwxe5LymqD1Uj4UiiUDSJwjKOB6dNJNWfx2bGUTwd73gKHT1EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b="Ok4Y3uz/";
	arc=none smtp.remote-ip=203.205.221.221
Received: from out203-205-221-221.mail.qq.com (out203-205-221-221.mail.qq.com [203.205.221.221])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DB33606A329;
	Wed, 16 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DB33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=Ok4Y3uz/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797435533;
	bh=cQQHDTyjI1+tuZ1Zkh24of9S4RGCycYOBqU3gCXz+KE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ok4Y3uz/lOEK663Ger9coKPTl/mzp7voDx0uaAPAw2gO+QajLlU9cz+Fis+qAFGqT
	 IYD8VYwzev20MijWiENCZvdN3tR1xGrt99W4MQbL5N38u86G2clpEx0zE7KNRzTzAn
	 M8FEXd7fsIlt7DmXiKKaw46w9NIyOv96vUedzbi4=
Received: from localhost.localdomain ([240e:3bb:3015:5831:14db:2b02:6751:383d])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 9B2A20EE; Wed, 16 Dec 2026 23:38:50 +0800
X-QQ-mid: xmsmtpt1797435530tfdyxxuxj
Message-ID: <tencent_55C4749592F8FACB56C472190302C51C5006@qq.com>
X-QQ-XMAILINFO: M4BaUEbNGxdpliVgdk0UAdQPx6F8UqG4liGfkE9S5OQlGseVaU8JtoRWafmJJ8
	 QZuvppk5zDSRDJdLwQH3zlC9AA2qAsBuW3h8PRJyodN9Lj+8EXVkNZqpV3+jTVbiTShisKZP1Ho3
	 B4DUDJ7Oy/vbLUnwxMNDvBuuCrQkAhWC0rk7a1usbsdgU5JnI5w0mygxA9EEOnNv4db+TQWe48Lt
	 6mk/6TkBx9tQABa0IrnjzJ7LZSuMuIZu4hz5U1VYnp0NiwbyLFBNG4zqpbGXbfQFk1HFo2kYv0Be
	 +nR7Pxn0dbWnCYHxYeob3u1mtIT5iMOOBoXVzSKgmrCCVLELM258vXhqYzt9/uax5/LP1+lPQc1z
	 LvBdCVnvrAzmBKmTnRv760jQGdtNu/GnvDZ1ELziOWLx7o7WsxsWJeTfXBd9skfFsrY02iDurx2N
	 AWOle+1DW6yWzdX81ZDAKEY+L/Oc0nN/YXpFypEYD/owXY8OZW4WgsCFGTCoIQ26r6yYBoeIJ/1K
	 9uCWLCs7UR4gxfmkKVVJNhIiUclXjhFIMp8wExAVzyw9YpBMF+OZMSEfiUUlD2Y84e9qUYgMiDFI
	 u1fkhoonSz2NDffvqx9+05c8aK5Za0x/Za6aD2UVNZV+A6oj4G0sBPYe2MuSZmhKtfeQSxoK+vX/
	 Zxq2s8+3LI4UaR0jL7hYTaeseScld9m+hKVH2fZ+N1WZ1FyBh0YzqL+Nsi0q0MRKvq82qNE+Yolp
	 nAJFOps7WxElW85CY2cDJCmwQiKMNaTM2vhvdBCDCS4sx0rjOHslOWmcIvVWyBomwMP4re0xJzzc
	 N3oVPQ9rCE+KsBD3ht7q3bSir6Lj0Wec0uvghLccG3tLh+wOhGIAfVa5uS/k4Z/SQ1bxQU/3Iq7T
	 Yyu8ISvcP2zExxBKMOtuycSWyWRVDYdxe3z8P7dZwXMMT8K+TrJyO6Ri9n3OwUpYfBDmMrsaY1m7
	 5hb4QPhGLM0NQF51o3PiakWsbP5aSxWnbRxGkkRGYJ+6VpmXeVUqXCcD1CETGu25ZuegsBrTM752
	 O6PwhhqUP05/xrUvtJ8QmL4DsmbMPWlcqpAIgFMgbCFABnYWl44unl0PDlUY4TF/GNBPXJ6bJbO2
	 fswKgmxnUyvttgDzgsyIaY21FKNF+4jeYDmXYp
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Zhang Hewei <memoriaru@foxmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [RESEND PATCH usb v5 1/2] usb: typec: tcpm: make responder Soft Reset channel-aware
Date: Wed, 16 Dec 2026 23:38:48 +0800
X-OQ-MSGID: <20261216153849.45009-1-memoriaru@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
References: <tencent_DB8BADA6E57E06450A05209CE92D25EE7507@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit

The PD spec (6.3.13) targets a Soft Reset at a specific entity
depending on the SOP* packet type: it resets the MessageID counters of
that entity only and must be answered on the same channel.

The responder side does not honor this. tcpm_pd_handle_msg() has no
SOP* type parameter, so the SOFT_RESET state cannot tell which channel
the reset arrived on: it always resets the SOP counters
(message_id/rx_msgid), always sends PD_CTRL_ACCEPT on TCPC_TX_SOP, and
always tears down the explicit contract with the port partner.

For a Soft Reset received on SOP' this means the ACCEPT goes to the
port partner instead of the cable plug, the prime counters stay stale
so the cable's next message with MessageID 0 gets dropped as a
duplicate, and the SOP power contract is torn down even though the
reset did not target it.

Track the receive channel in struct tcpm_port before entering
SOFT_RESET (mirroring the existing tx_sop_type field), and handle the
two channels separately in run_state_machine(), mirroring
SOFT_RESET_SEND:

- SOP': reset message_id_prime/rx_msgid_prime, answer with
  PD_CTRL_ACCEPT on SOP', and return to the ready state without
  touching the power contract.
- SOP: keep the current behavior.

Fixes: 6bd181ba60e1 ("usb: typec: tcpm: add control message support to sop'")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Hewei <memoriaru@foxmail.com>
---
Changes from v4:
- new patch; v4 exempted SOP' Soft Reset from the duplicate check but
  left the SOFT_RESET state handling SOP-only, so a cable-initiated
  reset was accepted on the wrong channel with stale counters.
- Resent Dec 16: the first submission (Dec 6) was broken in transit by
  my mail provider (duplicated mails, Message-IDs rewritten); no
  content change.

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index bf7fd63..4c161f0 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -682,6 +682,12 @@ struct tcpm_port {
 	 * the tx_sop_type is set accordingly.
 	 */
 	enum tcpm_transmit_type tx_sop_type;
+	/*
+	 * rx_sop_type records which SOP* channel a received Soft Reset is
+	 * targeted at, so the responder can mirror the per-channel
+	 * handling of SOFT_RESET_SEND.
+	 */
+	enum tcpm_transmit_type rx_sop_type;
 	/*
 	 * Prior to discovering the port partner's Specification Revision, the
 	 * Vconn source and cable plug will use the lower of their two revisions.
@@ -3996,6 +4002,7 @@ static void tcpm_pd_ctrl_request(struct tcpm_port *port,
 		break;
 	case PD_CTRL_SOFT_RESET:
 		port->ams = SOFT_RESET_AMS;
+		port->rx_sop_type = rx_sop_type;
 		tcpm_set_state(port, SOFT_RESET, 0);
 		break;
 	case PD_CTRL_DR_SWAP:
@@ -6197,6 +6204,21 @@ static void run_state_machine(struct tcpm_port *port)
 
 	/* Soft_Reset states */
 	case SOFT_RESET:
+		if (port->rx_sop_type == TCPC_TX_SOP_PRIME) {
+			/*
+			 * PD 6.3.13: a Soft Reset on SOP' targets the cable
+			 * plug only. Reset the plug's MessageID counters and
+			 * answer on SOP'; the power contract with the port
+			 * partner is unaffected.
+			 */
+			port->message_id_prime = 0;
+			port->rx_msgid_prime = -1;
+			tcpm_pd_send_control(port, PD_CTRL_ACCEPT,
+					     TCPC_TX_SOP_PRIME);
+			tcpm_ams_finish(port);
+			tcpm_set_state(port, ready_state(port), 0);
+			break;
+		}
 		port->message_id = 0;
 		port->rx_msgid = -1;
 		/* remove existing capabilities */
-- 
2.39.5 (Apple Git-154)

