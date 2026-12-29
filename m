Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567981;
	b=DOMYvIvUIwe89fsCf33Mpl8T6JzWcPAtvFGnHoIMEgnwjY8hrrVSedNR3L/yDuaSXu8F
	 DiKUayE5U7IOuPVyw2AcbBiiJxm+672wPOzowiQzglQ+Z3IfFoxNuCfYxuw3IKSzP/iwQ
	 LG5diCK4UrENzAEALjbwOBUg1503woT4/w6rPDPy8FXf09fKq4ojs1nB7ZuL5LNUvZDFP
	 kOIxZiHSoGjyDJS7be85+UfIUw5l9sEpRxU1usqcPrkz6ISXhkJCY6a4jzEz9RkfHd4O3
	 315EopRzKpll69X6MEhxwfxSUDx7QCYnPdLAwjU2D5xkJcHSIoFHrwjxR8no9bpmciw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ddxbHG26tz0zUU9kH9tHfFQOpqUsvB9GePJbZSNh4I4=;
	b=1SQOl2BtTopnUICuky6ecxuytQFfl8YzHMkvzvKIkof3Ynaotj892zUrQmxgM6cD05A6
	 bmXvDR5XxbRWGzMchlow1XEdRiEWKhCyCuCEOYZ6ZLD6pqktrzlZ03pe1lpS2Q8Wy0XpH
	 OnohGxkn9cfKbF9XlSSWixNx4mXdVF2UvvGhfwGDPHJMqg/eF4tfWZrCY+Ygfqa0vNQgZ
	 a73Fb3NRgWSmtlA3L69K9cMoaDTK0vB/jHQetCUOCvUAPyA3f0Ccv95lYfbiFSdVPAF3q
	 Xxe8mhXmE3NsLIu7c90gBqsU1OaZikZ2ue4MMqF4qM9kHL3GGSev+F4oNZRUrTH3T/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S40+ISfc;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB63606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 18:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB63606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S40+ISfc
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-49d05d51553so45892425e9.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 10:13:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798567979; x=1799172779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ddxbHG26tz0zUU9kH9tHfFQOpqUsvB9GePJbZSNh4I4=;
        b=S40+ISfc+5ldjiUDercoCjffDs75V3IOVPeFl0eRdIT64FIokYecm4rHadJnrZRdOZ
         1EsTnVZRrbeaifF74qPQ03qJApGfz2f/ueGdz3+SPfcZDuY9F5rqfWrrLmngdsjMPBSW
         4kQ90Lr5Y7lqmri8eOAzcQoRJngKI5tT7M7dtIQ3IY6hnj1JN+17HdxqARyHd8sVbry/
         0nL0lBYDDZOjPEvRWmziNmxls5dfahawbOI19WP57Xy6/ybm1qGdeq/LBySkL77FMRoc
         5PizBtx82fOCQoTvyH4gtLHU96W+8U4TA+K/Za5wwL4BitNnbr93S0uO9lOn6MhxHx9f
         2TcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798567979; x=1799172779;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ddxbHG26tz0zUU9kH9tHfFQOpqUsvB9GePJbZSNh4I4=;
        b=jsoUeIg0WaUkj69EsJJ4A6c1ViRdTvCtxJ5eQKqkS15geZoHlCtcYFEvrnTzexG/7H
         y1d2/gLr6xjS22ooCY+JiF3imN5wCQ5aGhvFFkAPsCNZXaATwEDpIK2cIpf7gDL5yVN4
         bKs/1Z9ctrRLR/01WAwuchKkAZZ9fmjLpzJPjH+c2cUfoqIQm3L1LCQgE26gr9At3hL1
         rEGAuixJ7NHSDmtQNskB9L1WQLv/lwyxm6BZWNWfAmjMXZ8sP0gKxHmyKwZaJoYEnIlG
         tx0tz1CxZVPz3X8LeTrpyxMKvMeWy9szyu/3nFmtdXiLhKqhh9wXGsyJmF8a1qO4/Xaa
         zryQ==
X-Forwarded-Encrypted: i=1; AL+hErFDLtI6Kyhw2SRgVHEIWYWq/WlfAnVIErR97PIV8zte1SD1pisB8e8nZE8KPpbRQpBxMN3kn70=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJGaVD78QHwH/XreXpRNNL0Z2O4g1/A5nSqRf7qEPUkj7c7op9
	IIYhSi6rCJwvxH32ZlQtr51V0dvKWmI8GezAfAC7yZ93C6Hm+sJ8kljS
X-Gm-Gg: AZFdTZcsuewi29j7NsYELPl7hq7Mr74hTLjK+elLWa6Bs/NWL3s4s8T5nbWUR2EVDbh
	bnQXP9Z0+4FQqp77jmEfKLEcqamv+I2NzUpZlW7q8tPguaguVGGcN/1mEpEQC26lcZ5xMuyd/MB
	4OVXYKB6oNVIcO/uOf3ohfw++laOJU8PbvqMhixmE1YDW6HRrmqTa/XeDBySs85ifiXfzDwN97a
	Qno1AbP2lx6YZP7BIr3DOio+Ni4p/tCNZzdXPYIdE+QGcWOQKLd4tsvLrJ71n6Rn+KyAIDt5V7/
	lGilSa/uFlnlp2RYOQfc6cxqIBBOQn4ehbhEXNIJWTUBYPWt/sE+w2sRWcNidJnnNGIlTdIZP3A
	oh3/cYUsu5Dtr3dvI4ebX5tF/xPIVnd0oAGpLxvNxt48hsf6nTgJgywNiWpxeOxtpwU3yynONQS
	1b5gFuiJnYfxb5r7b6JH+truPRIxZ+Rz48soZExV4A9HFQM/aoBGHEa2Dt5vKVbG6a+Zxcm87jm
	mGRBjWzzXrni+q8nn4DVa47BhQvOWRvtmeL1YKHKLec85xl9+S5V4TRwiKSXK/POlirzVE8EcwX
	XAnreAead0+mEYZEwvtTuVe38C0mHe5OZOdf0OMD1NQuCdhTGEBLnvS2P6toFkobup9rLr19hh0
	F8H3Y4bEPH2j8JcYnu3I7m8eYXwq0d8TMJa6MPop+3kI21oxZMwb3XLVVbFPeSiMDbaOTucMn/g
	PH88vqgXe98ThQTvaMm0xa1yVeQBUQ/CvJoTzus+BlZdfClT+X3++5WTKjpGIur2WQIL4=
X-Received: by 2002:a05:600c:3150:b0:4bd:bc0a:46a7 with SMTP id 5b1f17b1804b1-4bdcf8cffebmr393336025e9.20.1798567978927;
        Tue, 29 Dec 2026 10:12:58 -0800 (PST)
Received: from localhost.localdomain (90-154-202-172.ip.btc-net.bg. [90.154.202.172])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb95c42e5sm589154045e9.10.2026.12.29.10.12.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:12:58 -0800 (PST)
From: Georgi Valkov <gvalkov@gmail.com>
To: briannorris@chromium.org
Cc: francesco@dolcini.it,
	jeff.chen_1@nxp.com,
	rosenp@gmail.com,
	miriam.rachel.korenblit@intel.com,
	skyexpoc@gmail.com,
	linux-wireless@vger.kernel.org,
	stable@vger.kernel.org,
	gvalkov@gmail.com
Subject: [PATCH] wifi: mwifiex: use a separate TID for group-addressed frames in AP mode
Date: Tue, 29 Dec 2026 20:11:14 +0200
Message-ID: <20261229181114.21383-1-gvalkov@gmail.com>
X-Mailer: git-send-email 2.56.1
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

In AP mode on the 88W8887, group-addressed frames go on air as QoS data
on TID 0, with sequence numbers taken from the TID 0 counter of one of the
associated stations.

An ESP32 station applies these frames to the reorder window of its own
TID 0 block ack agreement. When the borrowed sequence number is ahead of
that window, the window jumps forward and the station drops all unicast
frames as old until the AP's counter for it catches up. It stays
associated but is unreachable, in our tests for minutes at a time.

A capture shows the station's BlockAck window moving to end exactly at the
sequence number of a preceding broadcast frame. Sending broadcasts at a
high rate reproduces the problem within minutes.

For comparison, the same ESP32 stays connected to an mwlwifi AP (radio1,
88W8964) on the same router (WRT3200ACM). There mac80211 sends
group-addressed frames as non-QoS data with a separate sequence counter.

Send group-addressed frames with TID 3, which belongs to the same access
category as TID 0 (best effort), and do not set up TX block ack agreements
on TID 3. Unicast traffic with user priority 3 is no longer aggregated.

Tested on an 88W8887 (SDIO) with firmware 15.68.7.p189. A capture shows
broadcasts going out on TID 3 and the ESP32 station answering broadcast
ARP requests. In an overnight run with concurrent broadcast ARP requests,
24000 of 24001 pings to the station were answered.

A six minute broadcast flood was also captured. Of 9757 group-addressed
frames, all on TID 3, 4720 were numbered ahead of the station's TID 0
sequence. Its BlockAck window stayed in step and all 382 pings were
answered.

The host MLME path (uap_cmd.c) has not been tested.

The analysis and the patch were developed with the help of Claude, an AI
assistant. Reproduction and hardware testing were done by the author.

Cc: stable@vger.kernel.org
Signed-off-by: Georgi Valkov <gvalkov@gmail.com>
---
 drivers/net/wireless/marvell/mwifiex/main.h      |  2 ++
 drivers/net/wireless/marvell/mwifiex/uap_cmd.c   |  2 +-
 drivers/net/wireless/marvell/mwifiex/uap_event.c |  2 +-
 drivers/net/wireless/marvell/mwifiex/uap_txrx.c  | 14 +++++++++++++-
 4 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/main.h b/drivers/net/wireless/marvell/mwifiex/main.h
index 5dd01bacc7cb..856491e7dc6c 100644
--- a/drivers/net/wireless/marvell/mwifiex/main.h
+++ b/drivers/net/wireless/marvell/mwifiex/main.h
@@ -307,6 +307,8 @@ struct mwifiex_tid_tbl {
 #define WMM_HIGHEST_PRIORITY		7
 #define HIGH_PRIO_TID				7
 #define LOW_PRIO_TID				0
+/* TID for group-addressed frames in AP mode, never used for TX block ack */
+#define MWIFIEX_UAP_GROUP_TID			3
 #define NO_PKT_PRIO_TID				-1
 #define MWIFIEX_WMM_DRV_DELAY_MAX 510
 
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
index 1c0ceac6b27f..87cfa6e54897 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_cmd.c
@@ -910,7 +910,7 @@ static int mwifiex_cmd_uap_add_station(struct mwifiex_private *priv,
 	}
 
 	for (i = 0; i < MAX_NUM_TID; i++) {
-		if (sta_ptr->is_11n_enabled)
+		if (sta_ptr->is_11n_enabled && i != MWIFIEX_UAP_GROUP_TID)
 			sta_ptr->ampdu_sta[i] =
 				      priv->aggr_prio_tbl[i].ampdu_user;
 		else
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_event.c b/drivers/net/wireless/marvell/mwifiex/uap_event.c
index ba1bdbbff687..ee0e9231480c 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_event.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_event.c
@@ -170,7 +170,7 @@ int mwifiex_process_uap_event(struct mwifiex_private *priv)
 				       sinfo->assoc_req_ies_len, node);
 
 		for (i = 0; i < MAX_NUM_TID; i++) {
-			if (node->is_11n_enabled)
+			if (node->is_11n_enabled && i != MWIFIEX_UAP_GROUP_TID)
 				node->ampdu_sta[i] =
 					      priv->aggr_prio_tbl[i].ampdu_user;
 			else
diff --git a/drivers/net/wireless/marvell/mwifiex/uap_txrx.c b/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
index 318bd4ed8399..9c178cc6a5ca 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
@@ -479,8 +479,11 @@ void mwifiex_process_uap_txpd(struct mwifiex_private *priv,
 	int pad;
 	u16 pkt_type, pkt_offset;
 	int hroom = adapter->intf_hdr_len;
+	bool group;
 
 	pkt_type = mwifiex_is_skb_mgmt_frame(skb) ? PKT_TYPE_MGMT : 0;
+	group = pkt_type != PKT_TYPE_MGMT &&
+		is_multicast_ether_addr(((struct ethhdr *)skb->data)->h_dest);
 
 	pad = ((uintptr_t)skb->data - (sizeof(*txpd) + hroom)) &
 	       (MWIFIEX_DMA_ALIGN_SZ - 1);
@@ -493,7 +496,16 @@ void mwifiex_process_uap_txpd(struct mwifiex_private *priv,
 	txpd->bss_type = priv->bss_type;
 	txpd->tx_pkt_length = cpu_to_le16((u16)(skb->len - (sizeof(*txpd) +
 						pad)));
-	txpd->priority = (u8)skb->priority;
+	/*
+	 * The firmware sends group-addressed frames as QoS data, numbered from
+	 * the sequence counter of one of the stations. Some stations apply them
+	 * to the block ack window of the same TID and then drop unicast frames
+	 * as old. Use a TID that never has a block ack agreement.
+	 */
+	if (group)
+		txpd->priority = MWIFIEX_UAP_GROUP_TID;
+	else
+		txpd->priority = (u8)skb->priority;
 
 	txpd->pkt_delay_2ms = mwifiex_wmm_compute_drv_pkt_delay(priv, skb);
 
-- 
2.56.1

