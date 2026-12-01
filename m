Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092049;
	b=aFhYz/ddLlmJwM99hOZcUUkFssIX7dD49i4s6K8z0pHVkfF1KN/U6OdF5KTHLEdSkTgg
	 0dM5J3d3PfDu7bYYsfk7Jw+DImdKSOaBPmvwQqqkXFDIplOnDBZR3kvU0DG26uAq6JExS
	 OINVYLTGyQWB8WjFCLfIkPNxdKlV3N2s7Xvqv4UmNOViV6MifVYRFqvRzKaP/jnDh6M1Q
	 RkDkNH9jaR8fZ9nFhjjv/b+FfxCiBXPqsXw2RVJuCOFhmQHBl6YbeG/cZzFVIxMsLHQu6
	 ScErjCZ5VS8YOU+2FYfKFH/p++3Eogvh9JWFj3NnyjQu3lSE/9pVrSg9e0hXMzjJ9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
	b=ctUROVLcp6w0W4UV7bekkIuiD3bOkQjlEVDaLHMyN2tM/f5q//DnqtZCwvzcFYb8BIC0
	 t4UOjUZouG3eXbspT9G9vVE4k9YxSpdt9w25rIhD/9MJq3lprJAQtgKoXs83NSMp3HsgH
	 WRAYUDRZIQTDkfxbCqs3NE9KaTP0lBnQ8jTizn1p+wIBQyAuOBW/o1J6JJ73czSWcQZzP
	 rdBpLP98uoPQN0VvGmswEXmSh8rOF0l3DIjkBT+1r11ukMsMcfp+S55fn9lVkR20yzA0E
	 trvm8vIPKmdktYKmT2NMN5HFKmvwN1OUUFFZKqL608GwF7R24ywi0xKDYrzsRsawIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHHPgRKc;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCAA606A330
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:27:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCAA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OHHPgRKc
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-386b8f2f671so6653802eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092048; x=1796696848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
        b=OHHPgRKcB1Du/ZQfkxo6hmIqamNfg203/1u1Y3yDSw4MByN+ow7ooHlHgVCXCnR6kG
         BmaUeKnsGK6Qk4BZNqUp6j/oz6zTa7BNS+PLCzdqu6NwU/UtffgMYHnbIdCy019GuHP4
         1euXiicWwfXpU6D+un6JvkXfIxUNDHqiLxqybOG0GkqCM25P5eCGeUFWIdLOX0kMivme
         6W7UK8z7Tv9qTms5F5c6c8DVHJX4gp1wY7h+4drm8KNaQlZp5jyi3MGagUkX6c35/cXu
         aWS8avr4w1nAsZpJ6cmVLkUpy6AuB4KQNRZ//mzN110c0tKG6rpGUax7yLah96NBJoKe
         LA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092048; x=1796696848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cldd4LbhS5USLg506H7zUVM7TylJF+SnBU28MfymndM=;
        b=wxelt9mjU58BSJNqHhMNAJonnokE56om9v7s/6P3niGwpxDVoeyIecMUUi9YL8rnLr
         l1GHXyjVeA36IYowGq3OKFOEyw1UFXCd0Dx3AAuUPdACc9Amcmu8IcJx23nietoE+8cZ
         6Lj2BDHtWzedUqCaW36wIxlf5timefQWMZGpHCQPf1kF/ASZkxDxj3baiqM6j3VjsRgw
         vkfdhRsK3LdcIQN5uC77b/5DWwm2vobK5a46gVqJ9N4Nq4XpmUNl42vHuenZFxZdayls
         VUFA2laRrG2lQtbCvHFqGbyKqWEWRvhDrsmlukwjubmrz5xRzZLKrfpYMEIycxC8Ux0k
         HW2A==
X-Gm-Message-State: APuU4Z+orZm1jsPrpwV8zicGpNw/m9i+xjeteR+9O9c/2hWBj3FdmVer
	rfDVulyOyuMhlV7gBmDRk9VQwQSQaEmbtCcSTDRltmfYC3DytXLpbomrzsBszg==
X-Gm-Gg: AZFdTZfaCFR+8Dm4aFGV3wue1ERDAbW4/9mo/VRwW4YrPer/SWjdcND+M1t1j42cvL/
	CueEemhwTcBIQb74kQ8oWlOzhObf3MT5XXFRG+EQZvdIMNnMugIPMsLnNfzzGxT2NAPGQcjxZsJ
	E5XbAvr2Vks9vBdH199vGM1wswz8CwZOL0lgckx8k0lKUDyTzkLf1tYQPOgiuZltxQaQ4Bk7kfg
	Cf6ApNDblgZQg9cnKPKxTc2YkIby3dkIjb0vYqwt57VYL2MDcm2/mpMHTfjqklwAmDhR5kPmUBI
	k6e6GEX9h7nKgppuoeF2hCfri5RJJMPg7h9MCLb+/wePFgVRoO0s8ADKtoClR4ACSGAyCuJXjTc
	sY/yjLHajINlhq5MwWXUbsLXnEPTa6HvctuAMZtP0864eeYEqbKKy7slit2iwyEu59jahf3LQYh
	zL9/7d654heHzXIdK3nnfqcu9wDUzYoNS/C7HjvRVOLELEStFBaNw1JsRl8NUTJKGys+AqXuoDG
	BJVjbDNqe1/MkGXY+9tMKZyuxIhRPJK2HWfgDACCmqffXmAWSW2GXho99mnwU6HF1vx4IX+8UGl
	ccfgMorQ2ebMNFUDjkNgWPBU6u6VhqKMel7XfXp//a9QXa0=
X-Received: by 2002:a05:7301:10c4:b0:386:d310:4c1c with SMTP id 5a478bee46e88-386d3104c52mr23449686eec.21.1796092048091;
        Mon, 30 Nov 2026 18:27:28 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116475958eec.24.2026.11.30.18.27.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:27:27 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.6.y 1/2] wifi: ath11k: fix ack signal strength calculation
Date: Mon, 30 Nov 2026 18:27:20 -0800
Message-Id: <083ae2cbf5ba4cf6c3f2a03a2c84c2c5c87a470f.1795996800.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996800.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996800.git.henryzhang62@gmail.com>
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

From: Lingbo Kong <quic_lingbok@quicinc.com>

commit 94f228ac4f5b8c22f83865e51d3346c2d44d370d upstream.

Currently, the calculation of ack signal strength is incorrect.

This is because before calculating the ack signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm. If the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Besides, the value of ack_rssi passed by firmware to ath11k should be a
signed number, so change its type to s8.

After that, "iw wlan0 station dump" show the correct ack signal strength.

Such as:
root@CDCCSTEX0799733-LIN:~# iw wlp88s0 station dump
Station 00:03:7f:12:df:df (on wlp88s0)
        inactive time:  75 ms
        rx bytes:       11599
        rx packets:     99
        tx bytes:       9029
        tx packets:     81
        tx retries:     4
        tx failed:      0
        rx drop misc:   2
        signal:         -16 dBm
        signal avg:     -24 dBm
        tx bitrate:     1560.0 MBit/s VHT-MCS 9 80MHz VHT-NSS 4
        tx duration:    9230 us
        rx bitrate:     1560.0 MBit/s VHT-MCS 9 80MHz VHT-NSS 4
        rx duration:    7201 us
        last ack signal:-23 dBm
        avg ack signal: -22 dBm

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.30
Tested-on: QCN9074 hw1.0 PCI WLAN.HK.2.7.0.1-01744-QCAHKSWPL_SILICONZ-1

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240611022550.59078-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_tx.c  | 16 ++++++++++++----
 drivers/net/wireless/ath/ath11k/dp_tx.h  |  4 ++--
 drivers/net/wireless/ath/ath11k/hal_tx.h |  4 ++--
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.c b/drivers/net/wireless/ath/ath11k/dp_tx.c
index 22a0d5070..52f0c43ed 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.c
@@ -353,8 +353,12 @@ ath11k_dp_tx_htt_tx_complete_buf(struct ath11k_base *ab,
 	if (ts->acked) {
 		if (!(info->flags & IEEE80211_TX_CTL_NO_ACK)) {
 			info->flags |= IEEE80211_TX_STAT_ACK;
-			info->status.ack_signal = ATH11K_DEFAULT_NOISE_FLOOR +
-						  ts->ack_rssi;
+			info->status.ack_signal = ts->ack_rssi;
+
+			if (!test_bit(WMI_TLV_SERVICE_HW_DB2DBM_CONVERSION_SUPPORT,
+				      ab->wmi_ab.svc_map))
+				info->status.ack_signal += ATH11K_DEFAULT_NOISE_FLOOR;
+
 			info->status.flags |=
 				IEEE80211_TX_STATUS_ACK_SIGNAL_VALID;
 		} else {
@@ -584,8 +588,12 @@ static void ath11k_dp_tx_complete_msdu(struct ath11k *ar,
 	if (ts->status == HAL_WBM_TQM_REL_REASON_FRAME_ACKED &&
 	    !(info->flags & IEEE80211_TX_CTL_NO_ACK)) {
 		info->flags |= IEEE80211_TX_STAT_ACK;
-		info->status.ack_signal = ATH11K_DEFAULT_NOISE_FLOOR +
-					  ts->ack_rssi;
+		info->status.ack_signal = ts->ack_rssi;
+
+		if (!test_bit(WMI_TLV_SERVICE_HW_DB2DBM_CONVERSION_SUPPORT,
+			      ab->wmi_ab.svc_map))
+			info->status.ack_signal += ATH11K_DEFAULT_NOISE_FLOOR;
+
 		info->status.flags |= IEEE80211_TX_STATUS_ACK_SIGNAL_VALID;
 	}
 
diff --git a/drivers/net/wireless/ath/ath11k/dp_tx.h b/drivers/net/wireless/ath/ath11k/dp_tx.h
index 61be2265e..795fe3b8f 100644
--- a/drivers/net/wireless/ath/ath11k/dp_tx.h
+++ b/drivers/net/wireless/ath/ath11k/dp_tx.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause-Clear */
 /*
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
- * Copyright (c) 2021, 2023 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2021, 2023-2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
 #ifndef ATH11K_DP_TX_H
@@ -13,7 +13,7 @@
 struct ath11k_dp_htt_wbm_tx_status {
 	u32 msdu_id;
 	bool acked;
-	int ack_rssi;
+	s8 ack_rssi;
 	u16 peer_id;
 };
 
diff --git a/drivers/net/wireless/ath/ath11k/hal_tx.h b/drivers/net/wireless/ath/ath11k/hal_tx.h
index c5e88364a..46d17abd8 100644
--- a/drivers/net/wireless/ath/ath11k/hal_tx.h
+++ b/drivers/net/wireless/ath/ath11k/hal_tx.h
@@ -1,7 +1,7 @@
 /* SPDX-License-Identifier: BSD-3-Clause-Clear */
 /*
  * Copyright (c) 2018-2019 The Linux Foundation. All rights reserved.
- * Copyright (c) 2022 Qualcomm Innovation Center, Inc. All rights reserved.
+ * Copyright (c) 2022, 2024 Qualcomm Innovation Center, Inc. All rights reserved.
  */
 
 #ifndef ATH11K_HAL_TX_H
@@ -54,7 +54,7 @@ struct hal_tx_info {
 struct hal_tx_status {
 	enum hal_wbm_rel_src_module buf_rel_source;
 	enum hal_wbm_tqm_rel_reason status;
-	u8 ack_rssi;
+	s8 ack_rssi;
 	u32 flags; /* %HAL_TX_STATUS_FLAGS_ */
 	u32 ppdu_id;
 	u8 try_cnt;
-- 
2.34.1

