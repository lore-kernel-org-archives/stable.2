Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797296169;
	b=pxzCUdQAChcRVPYD5YPDPche5AHIfiWCoy5Wwk3uzglsvMgXpDUfff4SrUFoRg1oSgx4
	 M1jiQMENq3nb1NY9TGDwnNNvof76UNjR2YDAUIRVfDZzdlNyIxp4DdVoUUlCekyHEb5wC
	 hL/fXT7e1AhdCcpVDTrLs/vFnKA+7iyCUQyJuTHRsO7joU6tuDiRhTE3u3EiW5MtF3RAX
	 1W1pFs7VVEm86Kw9N5ObdyiJBwF2SdJMqajBpDBD1AaY1ZhOMKkulXhC4z9SCGnIh5qIX
	 xPAsOS+P+8aFwwWI9FXBusJwua53SHf1F6NVGrO4PXa495XWgKbPwzw0GntBdqgHLJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797296169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Developer-Key:X-Developer-Signature:X-Mailer:Message-ID:Subject:
	 From:To:Cc:Content-Type;
	bh=+vNdLGs+cSP1gcoALuZhpqC5rhErw0yxXeBz7mrmwec=;
	b=ihObbPsKSeJvO8QEP5NOerHDECc8/L3m7jQxmuQwjIkguGefj2oUnC97C2sxd4gsDCE+
	 EcCZwDm9t/yevqqdJJhbZaJduG+kEJFyTJ2EEHtOEwfDQcKvme9HSiHwISIJBoG6dVbVk
	 +u40jkEUUAnLdtLAx753pCa7o+fjgIYLHK+mVSBN7fZcxiPAvsan5K7Qe0xJByKUgV33s
	 vl4oz167614FD0HLVoyJEOCX90YIC2TMr8SVbZBVq2RU0xNN3Wxuca+WmWyfHI0krD57s
	 vLzmig7Mwcf/LrMVEs8hWgfFbrkEKI12CTRQh/E3AdVOb/9JssjIW6UjLyXIxlo+XvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQ9PFPdK;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B3B3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 00:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B3B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rdbabiera.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kQ9PFPdK
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so156833a91.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797296168; x=1797900968; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+vNdLGs+cSP1gcoALuZhpqC5rhErw0yxXeBz7mrmwec=;
        b=kQ9PFPdKLhLFvnGXfmuYWTkaNlWr5ssmPuVOTxOzUWbB38LtdtXZV23GO7ZJ2UKvh1
         19F3TCetMEvblsSldeJPXDOZ7j37dcPC7G8Q2s+ctk8+yYbhIMXsBveG359F0PydoA/2
         Iuv22xiFpPFgkS0HuGqOIo5U2lqsE2MoVuSDmmG9wagJfOSguYEwYtfcYJn7gwRbMybf
         7EUwrVBersYP6Y2uRk8RoKgnMbIHGjLWseBfcy0CF1sJZnsyW60AxQ0paJ/BIEkG7PhN
         MEdwzVH7b/cxIMrNV4WXsxNcM806hoJZlyjXQKSmZJGEp28QGkd66cRAZDvMSMT7y+C6
         wo4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296168; x=1797900968;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+vNdLGs+cSP1gcoALuZhpqC5rhErw0yxXeBz7mrmwec=;
        b=geocKe/AJdnZC1WOKKQb/LykNyenI8J+ZyQKqKG3z9Lo/tdBHEFaurhZvTWkP/8FPj
         MPR7ZgVUTk9WPaMnRCXojDHJOGFQmLyYDOkbNC1iks4qLaa3IySTCq5QMdTtNofzEv3M
         eg8tlzEFseZ+/y0G8bR2KBWJYV9n7x9jN9BEUNdqdnmmm0IJNntrB8jAN93AsRCeQaTi
         zPeXPMRvq5LVqoMXpfTLmcnjiNoXcsB9yjODE0KmZzcj3zmA4Yt3m/8gUVPgQwLKJYQ6
         DIe/xfbtAUkb1/kU2NrWZWSEFtsCzfMg/kPwr3jXwqRHQBgiFANRhqaycBO6R8rzyHLO
         TjeA==
X-Forwarded-Encrypted: i=1; AL+hErHryixr5cYJAarqxk2GV36oGqTLS/CyGHjbYhULnFrt7py75WBlY6g8Z6nc6jZD0FA2JffkNXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBuqHyCowuxTxse7ZbV8ESo+J6MJ30FiOvZBgcpNt3m/hIaBkn
	CvYNXv9DKsUA36s5k232RCYesY0AJu2sFhgknfII5pAO4JR2vZZwFnA78Nj698c30ypCufs8SJT
	9T6XV9aaQ109Krb75/A==
X-Received: from pjbbx9.prod.google.com ([2002:a17:90a:f489:b0:3b5:2f80:73c9])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:524f:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3b8e9ff54a0mr6592349a91.34.1797296167803;
 Mon, 14 Dec 2026 16:56:07 -0800 (PST)
Date: Tue, 15 Dec 2026 00:55:57 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=6627; i=rdbabiera@google.com;
 h=from:subject; bh=flB22Gg9oYsBGNm1SQB8SK9rGCCGmMgIRKRLf4PHsyo=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLIVJsi8sDj8IfheaVKY/exPqeYa24W8OCw3b99xtvRfz
 HehO2/ZOkpZGMS4GGTFFFm4Sy5Jnwrf68BhVbwAZg4rE8gQBi5OAZjIo3qGf/ZrlTV2pz45YZAr
 O2tJQeU+kzMF9/LiREXvd90peePwbAXD/wrFCevXqPzYlX0pgOnbupyutVE7Ej+tUWj0uiz6q+d 0FzcA
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215005556.1027675-2-rdbabiera@google.com>
Subject: [PATCH] usb: typec: tcpm: stop VDM state machine and skip CC updates
 on detach
From: RD Babiera <rdbabiera@google.com>
To: badhri@google.com, heikki.krogerus@linux.intel.com, 
	gregkh@linuxfoundation.org
Cc: kyletso@google.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When a Source initiates a Structured VDM in VDM_STATE_READY, it
transitions to VDM_STATE_SEND_MESSAGE and arms vdm_state_machine_timer.
Similarly, when a partner responds BUSY, tcpm_handle_vdm_request()
transitions to VDM_STATE_WAIT_RSP_BUSY and arms vdm_state_machine_timer.

If the port detaches before that timer expires, tcpm_reset_port() clears
port->attached, port->pd_capable, and port->vdm_sm_running, and
SRC_UNATTACHED / SNK_UNATTACHED subsequently restarts DRP toggling.
However, tcpm_reset_port() does not cancel vdm_state_machine_timer, does
not reset port->vdm_state or queued VDM fields, and leaves
port->pwr_role set to TYPEC_SOURCE.

When the stale timer later fires in TOGGLING, VDM_STATE_SEND_MESSAGE
transmits on the disconnected port without checking port->attached,
fails into VDM_STATE_ERR_SEND, and calls tcpm_ams_finish() (and
VDM_STATE_WAIT_RSP_BUSY calls tcpm_ams_finish() directly). Because
port->pwr_role is still TYPEC_SOURCE and port->pd_capable is false,
tcpm_ams_finish() calls tcpm_set_cc(port, tcpm_rp_cc(port)), overwriting
TCPC_ROLE_CTRL with static Rp and clearing DRP while TCPM remains in
TOGGLING. The port can no longer detect source-only USB-C chargers until
an Rd-presenting partner attaches or the system reboots.

Similarly, neither _tcpm_pd_hard_reset() nor HARD_RESET_START cancels
vdm_state_machine_timer or resets VDM state. An incoming Hard Reset
transitions port->state to HARD_RESET_START in event_work before
state_machine runs, so an already-queued vdm_state_machine work item can
still execute ahead of HARD_RESET_START on port->wq, or a pending VDM
timer can fire during Hard Reset recovery and clobber port->ams or CC
while PD communication is disabled.

Add tcpm_reset_vdm_state_machine() to cancel vdm_state_machine_timer and
clear VDM state in tcpm_reset_port(), _tcpm_pd_hard_reset(), and
HARD_RESET_START. Lift the tcpm_can_send_vdm(port->state) check alongside
port->attached to the top of vdm_run_state_machine() and after
tcpm_pd_transmit() reacquires port->lock (preserving VDM_STATE_DONE), and
skip source CC updates in tcpm_ams_finish() when port->attached is false.

Fixes: 0908c5aca31e ("usb: typec: tcpm: AMS and Collision Avoidance")
Fixes: f1fbd950b59b ("usb: typec: tcpm: Fix wrong handling for Not_Supported in VDM AMS")
Cc: stable@vger.kernel.org
Signed-off-by: RD Babiera <rdbabiera@google.com>
Reviewed-by: Badhri Jagan Sridharan <badhri@google.com>
---
 drivers/usb/typec/tcpm/tcpm.c | 59 +++++++++++++++++++++--------------
 1 file changed, 36 insertions(+), 23 deletions(-)

diff --git a/drivers/usb/typec/tcpm/tcpm.c b/drivers/usb/typec/tcpm/tcpm.c
index d839695f6f34..9bac681eb34a 100644
--- a/drivers/usb/typec/tcpm/tcpm.c
+++ b/drivers/usb/typec/tcpm/tcpm.c
@@ -1122,13 +1122,15 @@ static void tcpm_ams_finish(struct tcpm_port *port)
 {
 	tcpm_log(port, "AMS %s finished", tcpm_ams_str[port->ams]);
 
-	if (port->pd_capable && port->pwr_role == TYPEC_SOURCE) {
-		if (port->negotiated_rev >= PD_REV30)
-			tcpm_set_cc(port, SINK_TX_OK);
-		else
-			tcpm_set_cc(port, SINK_TX_NG);
-	} else if (port->pwr_role == TYPEC_SOURCE) {
-		tcpm_set_cc(port, tcpm_rp_cc(port));
+	if (port->attached && port->pwr_role == TYPEC_SOURCE) {
+		if (port->pd_capable) {
+			if (port->negotiated_rev >= PD_REV30)
+				tcpm_set_cc(port, SINK_TX_OK);
+			else
+				tcpm_set_cc(port, SINK_TX_NG);
+		} else {
+			tcpm_set_cc(port, tcpm_rp_cc(port));
+		}
 	}
 
 	port->in_ams = false;
@@ -1763,6 +1765,17 @@ static void mod_vdm_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
 	}
 }
 
+static void tcpm_reset_vdm_state_machine(struct tcpm_port *port)
+{
+	hrtimer_cancel(&port->vdm_state_machine_timer);
+	port->vdm_state = VDM_STATE_DONE;
+	port->vdm_retries = 0;
+	port->vdo_data[0] = 0;
+	port->vdo_count = 0;
+	port->vdo_retry = 0;
+	port->vdm_sm_running = false;
+}
+
 static void mod_enable_frs_delayed_work(struct tcpm_port *port, unsigned int delay_ms)
 {
 	if (delay_ms) {
@@ -2981,23 +2994,15 @@ static void vdm_run_state_machine(struct tcpm_port *port)
 	u32 vdo_hdr = port->vdo_data[0];
 	u32 response[8] = { };
 
+	/* Only run VDM state machine if attached and in a VDM-eligible state */
+	if (!port->attached || !tcpm_can_send_vdm(port->state)) {
+		if (port->vdm_state > VDM_STATE_DONE)
+			port->vdm_state = VDM_STATE_ERR_BUSY;
+		return;
+	}
+
 	switch (port->vdm_state) {
 	case VDM_STATE_READY:
-		/* Only transmit VDM if attached */
-		if (!port->attached) {
-			port->vdm_state = VDM_STATE_ERR_BUSY;
-			break;
-		}
-
-		/*
-		 * if there's traffic or we're not in PDO ready state don't send
-		 * a VDM.
-		 */
-		if (!tcpm_can_send_vdm(port->state)) {
-			port->vdm_sm_running = false;
-			break;
-		}
-
 		/* TODO: AMS operation for Unstructured VDM */
 		if (PD_VDO_SVDM(vdo_hdr) && PD_VDO_CMDT(vdo_hdr) == CMDT_INIT) {
 			switch (PD_VDO_CMD(vdo_hdr)) {
@@ -3137,6 +3142,12 @@ static void vdm_run_state_machine(struct tcpm_port *port)
 		for (i = 0; i < port->vdo_count; i++)
 			msg.payload[i] = cpu_to_le32(port->vdo_data[i]);
 		res = tcpm_pd_transmit(port, port->tx_sop_type, &msg);
+		if (!port->attached || !tcpm_can_send_vdm(port->state) ||
+		    port->vdm_state != VDM_STATE_SEND_MESSAGE) {
+			if (port->vdm_state == VDM_STATE_SEND_MESSAGE)
+				port->vdm_state = VDM_STATE_ERR_BUSY;
+			break;
+		}
 		if (res < 0) {
 			port->vdm_state = VDM_STATE_ERR_SEND;
 		} else {
@@ -5190,7 +5201,7 @@ static void tcpm_reset_port(struct tcpm_port *port)
 	tcpm_enable_auto_vbus_discharge(port, false);
 	port->in_ams = false;
 	port->ams = NONE_AMS;
-	port->vdm_sm_running = false;
+	tcpm_reset_vdm_state_machine(port);
 	tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
 	mod_vdm_discovery_cancel_delayed_work(port);
 	tcpm_unregister_altmodes(port);
@@ -6118,6 +6129,7 @@ static void run_state_machine(struct tcpm_port *port)
 			port->tcpc->enable_frs(port->tcpc, false);
 		port->hard_reset_count++;
 		port->tcpc->set_pd_rx(port->tcpc, false);
+		tcpm_reset_vdm_state_machine(port);
 		tcpm_unregister_altmodes(port);
 		port->nr_sink_caps = 0;
 		tcpm_update_vdm_discovery_state(port, VDM_DISCOVERY_UNKNOWN);
@@ -7115,6 +7127,7 @@ static void _tcpm_pd_hard_reset(struct tcpm_port *port)
 		break;
 	}
 
+	tcpm_reset_vdm_state_machine(port);
 	if (port->ams != NONE_AMS)
 		port->ams = NONE_AMS;
 	if (port->hard_reset_count < PD_N_HARD_RESET_COUNT)

base-commit: 6e5c10c060869eb99a041e35c669ad121e72ce54
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

