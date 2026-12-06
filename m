Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543975;
	b=PQj50w0ptoYNN/hWDPF+2LZIhCSUYdNZHd7ZcYVgMIYOArmdDnyXVBygPL7Pmmj9ubbi
	 dQFT1MMU0MNrSyO7364at0KVxo4oQ5MypuBFoFHfn7KlttS1X/zma7UEH2sto+JwXK2dr
	 LILd92YMZahXaT21lJURzLCizQr1rSywYrXPS7c5gBfhov58p8ozBF0z2ea4EOeAWlaJd
	 u+tSbnvpe9XUhVPVDJyHpxz2XC4WpmbyJaJCbFeXkhb9MXMa751zHbLpYsQ1JLGBpQPDL
	 ZQoGs7I1fyW5F4J2rs2akcTE4mQk/pc8IbjNkg3qy8YUK/tqbtUDHrmU+im2sZMJs1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543975;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=btNA1hGOYuXuQaZJs9/XoVCZStfrS42Hr6UH5JJxqBw=;
	b=gV5vEBdt5+NX+NYYqC7LoMYnP9Uh1QT8D4DuvDtC7uKB+yB4vi+6Ri4eg0HKkEyjRy2n
	 TCcvy8ewI08hynuIX9bLaazkRSflgFOmo1r5mdvQ5TFOuYL2wwHWffnufvh3R/C7SfLQm
	 G3wSky3mH3iKKbAunEuQoNmGcAIK0Fhiqd4NKHZT3yz3NSN+yjMlzkjgbEklnVQd2QrVY
	 Q+u2Hfo+AUFzXJdalrci21GLKsH+ZahI2QE/EanO7XRDmz+/ctlbFFOCLqsCmMw+Z4gQU
	 p2j+lzpYIOr+rsxK7BWooldiqmuZhDsn0tvjYQUTnjLFhtTKLj2Poy83vTtLR4FSabw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=RHQroA2u;
	arc=none smtp.remote-ip=203.205.221.239
Received: from out203-205-221-239.mail.qq.com (out203-205-221-239.mail.qq.com [203.205.221.239])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AEB606A31F;
	Sun,  6 Dec 2026 07:59:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95AEB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=RHQroA2u
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796543963;
	bh=btNA1hGOYuXuQaZJs9/XoVCZStfrS42Hr6UH5JJxqBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RHQroA2ukKsFCbLcwbjI2jhW+IfRMxlK0mTnSJknvfTXXF8FpZZd5u5wPhc62nx/S
	 ypqaS2gTNiH1GEkiRFGuJfcq5atizp8kIQfLqvf4WC4eTlbIaeX43sSeLChhrnXgpc
	 AaPcZ/6id29S5B5mF8bx7O8h1AbJ3XnRPYlOrZoA=
Received: from localhost.localdomain ([240e:3bb:3030:71a1:74f5:677:abaa:2669])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id ED53B261; Sun, 06 Dec 2026 15:59:21 +0800
X-QQ-mid: xmsmtpt1796543961tk8a78iyr
Message-ID: <tencent_BDDBCB1F0C771468401DD3734A9CEB695B08@qq.com>
X-QQ-XMAILINFO: OV65e10zTgieeenkkkmekpG5k2yXVAIA8XtAzdSkffsBjqpaAkEmqG4cp7d6OC
	 nICnMBJGmhx5vfQzonmtk9CYyAOg6L9J+E9owIcrXvbsX5eUCqo20rL4ItBvCwKL7S9OwbHlBD9G
	 lSoFXdh/9ksiV3XKSmhh4MY9HHvfkpWPEPQILGOnn8BNkRNzPeiU5n+7nekfXLJFMg27F3lXvRIT
	 RF8Tw2VEQLpdiJemlbm1dO+yGiy9Z/4+07R0ce3SFZEYCt+4OpREmat1YYAshSB6W4aMx3tIT9T8
	 vmPUEtUl8nL5A3UAqckf26ENFRFh4uuGj/rdV6/3EIUXEedcO6e0TOm91D4967TI7NpgtDpJMcoQ
	 v7wsbjPWtUU6irqPbx0iZk25LrgUFYTuCACd7qgXOGFXYES78neJnKhMQ1tAJB+xLtCawyI+PbOW
	 yw+d/Jzypza2CjcmP17G9QNO/p9zud+Z2Da/IU9m3acPSV3ViQ/m3+J+9e1p+Ngf4qdjUR0Y1Eix
	 N2S9YfZRp3bfVZFp/q7FNFieFLgdEzHEEyNzGIrQmgCzgPQP8tOx9riYmTEqTO4dZdGWRoBL7BkE
	 FqQTHbyfxkFgU+uJN4v/CtJScPqpJCZOWEuHaQokQ0qO/DUXWuvXrC27fiLbJ9lFheIfOsuC+3xq
	 vEj4mU2jTvFKHE28GFrjiiZ9EMsaRjVZnG3P2cOnHi7CzsnKSSu+uVzi9jInYFuEgUpLU2xn3pdP
	 TAVozMAVoQ1Im2i1NQy0Lp66QR/FHIQ829K5O3O63VCa3zva0eFzF/IuRFnAI1heHf33rIacDe++
	 JSnc7t7qxBBE6VRty+3sLwdT9ZjzidevQ4S6DdJq1W7pH7unPBRZYfoV7TO3hfxGu1NWdnbUrxFH
	 MgBK+X/WyPTfGtVij1pUxa3qV45nWHZJc3jCkfH1DSkgf57/3ux0N7WgbW4Alg+oQdEPR+KpCijQ
	 edipgorKvYPTkJQOOjhmtkrWKxRzDQkjVaSXIa/E1ONoU4ebZKMjdT5ild0Uv1YoVUdfUR+8rytr
	 ELlraVcoFpFU9GRrr3LjDb1OJPu7nV6iENXWA+Pw==
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
From: memoriaru@foxmail.com
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v5 1/2] usb: typec: tcpm: make responder Soft Reset channel-aware
Date: Sun,  6 Dec 2026 15:59:21 +0800
X-OQ-MSGID: <1764988801.1.tcpm-v5@foxmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <1764988800.0.cover.tcpm-v5@foxmail.com>
References: <tencent_443620EAE95525A375BB2D8A653406630A07@qq.com> <awBIRnc9lBkdVhEK@black.igk.intel.com> <1764988800.0.cover.tcpm-v5@foxmail.com>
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

From: Zhang Hewei <memoriaru@foxmail.com>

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

