Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.209
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796543994;
	b=3+KjZ6SBE9d0K/wmRSlvPVnn/kURTpgyY0tub6/7Srma1DAmqsAZIY/mO/G57pp2Mn6w
	 5Arc7VND6A02DEe3RBqjyJJEMkRZesktLy3oWyaJ/2h9vjOwlc9QSsdZmhSCeTvOHjXfA
	 w0+eGS8FTIHRI295z6UbyRecpLyyLWCs95I2fgGaVGUyaQlCr7IcdKrnOGlqmd2xPbUGT
	 Bbc8UoEElMmLhM3uZWxp7QlKqlSMqgyV+ayDDpS9k6iqReMWZYZlPGR7mlfzOGiQjafO2
	 09VHQ1qpc3He/wecdGg77EpXbHOglPy954c/PFaSwZRxADDVn983miY14Cj2hjCHrjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796543994;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=btNA1hGOYuXuQaZJs9/XoVCZStfrS42Hr6UH5JJxqBw=;
	b=fd+LzzlxZaFIXM9qhggs2yUlFogJ2QFb2/M7z2iQDsB13v/PF586IVlMRtWn95ZW3lFm
	 92CgHPQVccXicLyMNZTbV/JBdA+ChLh8s8w+TCoCj7y/rahi9I9TnbAnNJqtBEfYZo/WP
	 sZeRKX4jxEwc8rEO2zo2tzVGzc2g7+4G+BfAi5NhrMwFssYyrRTWSWRAO8LYspZPrLrlc
	 5un0pr5jrz5hLur7D3fFT9HS/l2kJZyA66XW/TowJAMmWK9ORpJvRsJWzxNm8npZ4RDa3
	 8uxhAh1d87xvv602n8aeBVkvT0Ig6x/E9T8iG4BjBaL/7A2tUepeQHuXPl+uCczkkVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VZLURBKw;
	arc=none smtp.remote-ip=203.205.221.209
Received: from out203-205-221-209.mail.qq.com (out203-205-221-209.mail.qq.com [203.205.221.209])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7B1606A31F;
	Sun,  6 Dec 2026 07:59:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=VZLURBKw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1796543984;
	bh=btNA1hGOYuXuQaZJs9/XoVCZStfrS42Hr6UH5JJxqBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VZLURBKwolsVJ/F92A4hb+jfqidgu1GmzxvH5JAmIjpATQ52YAaTrclJKHsD+eMCw
	 qyzqeisQ9eCxLL51AzRihYgabvsgOwnjE501lTWuIay71tmHoZ4cik6yuTLR6Vz4g+
	 /e5LaqlxEEztYNctTsy+VWg3AilrSZBVorLmZrOU=
Received: from localhost.localdomain ([240e:3bb:3030:71a1:74f5:677:abaa:2669])
	by newxmesmtplogicsvrszc50-0.qq.com (NewEsmtp) with SMTP
	id EEA16688; Sun, 06 Dec 2026 15:59:42 +0800
X-QQ-mid: xmsmtpt1796543982tmwzgw57g
Message-ID: <tencent_F02B853290E4B48612FCBAD796ECB20BC306@qq.com>
X-QQ-XMAILINFO: Mh8zSn5h7V45YugSEsKv8rhfVpaeUdDEZm+sQMLj41aQSdYnc/lER/bEEybW3C
	 U3unDrBX4hP59pZh5YqLnDkyNQcSVyGskyZMLq+yVE8Jmu8f0mvTKklc8/K/eNDMQVmALHVp2pOl
	 Boam0jOSV5qlJj7wDbTEWVW+JXeUWxPNtHRYCb+itbMi/G79FpLnCL/MoFh5LvJ3zW0uXwixcqSU
	 X5PB3AIL0lw6UE354IHllaeiwqmOrXH2h6RXGVX+hno1MBKohCtho1pbFkPD4Y9wbUsgqgCcASBh
	 Ge2vRNAn/GdpBKQTKYr80lfEjFtMHThsM1gEZ/NXdI9esfhVrj189gAO+t+0G9Up21GTfNKEAoGU
	 oNEYW1T3/fbUeCxVmqZ8ul49SWtdEWVVTDs9PXsnNqTIWRE2hQJ6gsqLDYzcUtsf8tbgXDgP4iQj
	 K8lgNhW1jnqE9uQKemgXWHi7TF28PS8gRNtG0Wt9coO5V0MVp1ISAMU2SX+Bk6UW0wCi4PWo3YEv
	 c6TzodiDcqLA9ODNj1NsXF4/2J3pS5mUMev5Th+6zbryhCwFvm/uN0Kev3gu4dSnUue2wduMwLbO
	 3sBhyPShqccBRnUw4i18XqTuxw/YHtplo7ThSlDjx6n5zszg4maIwGjBMiXAzjt7//AbIxPbD40o
	 9EkuACMzFPaIiiH+AnugcCvHB1NZFvyuYgb6ja68Qh4EdlhDJjatFI7e8CBL2c2lEmfFsLkfMVPh
	 L6dH58740HSdUXacT9JemkdqG2eYmKQymLLImK5an5bjriHBO0xmldSk/FO8PcTybST5rfUOpr6I
	 KG9ejYAZoLemqLflC+dGHuzj3tf36nzirRKU4Tg/DjqjOqwG9s0PLzR/5fGND90oseFGZmF5t6LD
	 RBWFtGjQholH4lehu3rwk3Tyj79KFo8PaPoTxW0Y20ShzYhlHUuVy/+rVYghs8yFjoXJitP6sgS/
	 tv8JRvq8pRvtMkeUGTpD3GEXp6sP5N1C7tOHuTWCNoVps4PpGZsAQW6CZkGjiqidjTH26QGO+rYl
	 o71jEDqf+zUOd5yjUZbO7EQarzUroOyXhPbazXbJsHkXZOuPT9Y3MBcj9T0uctDMt0SWBrjXHtht
	 SsCWd3UaCeVJ8omex+d0UCtmphHA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
From: memoriaru@foxmail.com
To: heikki.krogerus@linux.intel.com
Cc: linux-usb@vger.kernel.org,
	badhri@google.com,
	gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Subject: [PATCH usb v5 1/2] usb: typec: tcpm: make responder Soft Reset channel-aware
Date: Sun,  6 Dec 2026 15:59:41 +0800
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

