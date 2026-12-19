Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682922;
	b=2GqyKywV1uPw28/5gIX+285+m+BbwhhMqL6MNM3+E2BO4VLhtD0eEUqjXzQXE+uQAqgi
	 ehacW7Yg8uTiYxEFOyhGHvzVLwlZUH202mCqe0zGLqv6D2CR6V7JAWgoZep3CBnk7e8sa
	 8iA3u9DLNFj0joEo0WfTgVQJXMD1jj7WnQf651Nw2XYQDwP523zDS9fRGx+4Kqbd4bz26
	 MIVIMsQI1AgzZi8VdQYdcY7a4S6U+/bdSQFtSn4TNj0VaVIdxcbTXlOr+0j6mA25mpgPN
	 Y8pZmNuqG3U6bCUGBoIULnuZKG8i0kNXhc4uNiwZg/vR+B5G/Nl7S/uMUCVW0xUEbXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
	b=u2ZzmtLZ8TIE51tG/AGiJvKaU9WtlVLsOsSg1ahlf3mxx6/74IN/vRvkckywMGt5Vpd8
	 t4AAA9G6DAB90vWR6WNI1ew85RsQqWrl7c3bLPLQSA9UcCNJyHwTyOEo2dnpxyHX3ccL3
	 a5XeMQvXiI6mZAcz90M+MFLpAfbNj2bhnLgo5WI9MB4xmC1KMEmb3mQiflLFmTaba8LAb
	 BMEsSw5MQleqNDE0vB8UDvPqqaJa2ldDhsDMP8Hw9BuGaXjI5PpccazBKEniW3H4dlw80
	 dhr8izWR7IhEepJPc9BqkeThV5uxSWLGlZyAC0vzfagjM7uwgQ/j5L7ry23l4QuMOWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9jkToGa;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E214A606A6B3
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:22:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E214A606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D9jkToGa
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso25622885e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:22:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682920; x=1798287720; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
        b=D9jkToGaxaUPOP2MKWEDEKi2yuMeVeSwvSK4RyNMaW5kKsU+pfZ1oNlflrkq6aGnc5
         jh7PDbQzcqmrBg+zYpQ92NmUICkZnBRvWO3fEz998UYY68o7PINJ1Fs3W7LAe+lU/kvI
         J+gxxSR7WF/5mMIkFX4BfJ8AKuCCx93IXQ3WpQHF2psKDucoQ78m/sJ8UvxsGmGLinfw
         uDx7ePx/+JCfGcwQFd8dseWino8DxYAPrG6nxJgoSW/xjjkIy4HRIJorFuT7nco+tYI5
         eis3q+7vQGTLwQOJdyn+kaIT3mTlED3MNqgTSXXVFmF/W2dUvHt9mT5wwsvm2om9LDSX
         aNSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682920; x=1798287720;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qaIJMIWlhaxlJSORWwSPPoJfDsaMbdC3mQJeB8R/ucQ=;
        b=L+nGl1XXu4XxZIVtYM/tNhTGJNm7aNHM2FBt4yGhKcuPc/73AmqmKcCTSaAAKWeJhG
         R3ejbezOSaPaOcC8k5HA9kFZl7yIwybe9qgFQoTmpsQXwlm9Q6pzsjutyCjEbrredYuG
         1obnvVOpgWiagmko5ykII39bz5ta2JTzpDccYP7oxiSTpUhXKzDcGSc/J5Tc2fz0ktEZ
         KUEDAwGYh9MkEvkBpggwufhRLpjongXALQe1vw/Pb6wyxfc5UQhrdh/JwrCv5tQ6Q4nF
         sZHdD9ZWnr9Y/jery23cITONPUvBcT34P3PjBwaomowxnOS0jS4xT8C3PJnN19hJSAyB
         HyUA==
X-Forwarded-Encrypted: i=1; AL+hErG0cCqeDZew/ZYIR5f2Rc7L/Gbt1yTn5scgwCn0NyD9HeSao/Gz/ioyhpoRA99eAL7lSyorSuc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXbKXdhb1elzihr8hvFu6/18kGZtj5FW/FQLE9MaKHvhMCJyKR
	dWmwiadr5Racd04xGzcD8Ct6ns03mDK8NVOLDwjAXBu86a2AZ4DEL8g=
X-Gm-Gg: AZFdTZc6JJJiTOCtvFiDnqrj4HlxyxjQBDDWrPkum8zfCcU6bAq9KLvhwySjI1r4ysb
	hpw/IFNWTTWboW9SvYqZ8ykfM6WqmwuxR2slhawSTIxWmUIGejWAcP2kPCeMIQX/lulRunE9UJr
	U1XoaBNgRuYeAvvRoqYTfUnELasbQ3g76r2qN4hATLmKql/oCfax3pPcxsa8eGEFWmYVW5Y06fq
	ff3ayk94NvR2Lco9gEwwcAmdHo8zglAya6LR8RhoNQlWtpaVD2OPVnpCH1nswKaz+obUUwWJH3t
	ApTY5JW6HY2gqtTu8r2G0UpAdIQRYJlz7+3YFPnNHcGaVkdIN4iyA9FZ8JE+dlLw/KOvXGU6xvE
	pC3i2DbOWctDingRBMUeJVyft/1Q05vuLfuVS4IAw2YKSaWKV+i2m+i+Won2bbzXY2dsG9yBC88
	OBgfqwGwiTfxXGD6cxEjXHYsSH31/ZJXn+SJ5bWY1P6wFjEaYcC9G7G3iHJ+dWCopmjjkpVioJu
	HZNaslL85+H6haxN37WcYw1c59gAdMlk4777xEimuRIpnfw02rYGasO2Zt0CboSpiY1Dn9WH/Bm
	Espvoti9CRVfjCdTuvPUKsTg7cM5kmWFTUG7NBfU/UKQgoIYrHRCWFzXTtxvScEEorwWymiBBQP
	oeQUFxsTAw9MkocSlM2LUswdF9OKuYHp3CvYsf5xFWPCXV8O35AklrFrcNVGzRfhT6w==
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id 5b1f17b1804b1-4bdb24eef57mr20011595e9.4.1797682920317;
        Sat, 19 Dec 2026 04:22:00 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:59 -0800 (PST)
Sender: N B <gen.benner@gmail.com>
From: =?UTF-8?q?Nerijus=20Bend=C5=BEi=C5=ABnas?= <nerijus.bendziunas@gmail.com>
To: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
Cc: linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	"John W . Linville" <linville@tuxdriver.com>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Oleksij Rempel <linux@rempel-privat.de>,
	Kalle Valo <kvalo@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Miko=C5=82aj=20Pisula?= <mikolaj@pisu.la>,
	stable@vger.kernel.org
Subject: [PATCH ath-next 5/7] wifi: ath9k: check all tx queues with two multi-reads
Date: Sat, 19 Dec 2026 14:21:43 +0200
Message-ID: <20261219122145.2089392-6-nerijus.bendziunas@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
References: <20261219122145.2089392-1-nerijus.bendziunas@gmail.com>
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

ath9k_hw_channel_change() asks ath9k_hw_numtxpending() about each of
the 10 queues, up to 20 register reads, and on the USB devices each
read is a WMI round trip.

Read the 10 queue status registers and AR_Q_TXE with two
REG_READ_MULTI() calls instead. A failed read counts as pending, so the
caller falls back to a full reset. The debug message no longer names
the queue. On PCI the multi-read is a loop of single reads.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/hw.c | 38 +++++++++++++++++++++++------
 1 file changed, 31 insertions(+), 7 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/hw.c b/drivers/net/wireless/ath/ath9k/hw.c
index 4519f7246332..4dd042b45e7b 100644
--- a/drivers/net/wireless/ath/ath9k/hw.c
+++ b/drivers/net/wireless/ath/ath9k/hw.c
@@ -1540,6 +1540,34 @@ static bool ath9k_hw_chip_reset(struct ath_hw *ah,
 	return true;
 }
 
+static bool ath9k_hw_any_txpending(struct ath_hw *ah)
+{
+	u32 addr[AR_NUM_QCU + 1];
+	u32 val[AR_NUM_QCU + 1];
+	u32 q, txe, done = 0;
+
+	for (q = 0; q < AR_NUM_QCU; q++)
+		addr[q] = AR_QSTS(q);
+	addr[AR_NUM_QCU] = AR_Q_TXE;
+
+	while (done < ARRAY_SIZE(addr)) {
+		u32 count = min_t(u32, ARRAY_SIZE(addr) - done,
+				  ATH9K_MULTI_READ_MAX);
+
+		if (REG_READ_MULTI(ah, addr + done, val + done, count))
+			return true;
+		done += count;
+	}
+
+	txe = val[AR_NUM_QCU];
+	for (q = 0; q < AR_NUM_QCU; q++) {
+		if ((val[q] & AR_Q_STS_PEND_FR_CNT) || (txe & BIT(q)))
+			return true;
+	}
+
+	return false;
+}
+
 static bool ath9k_hw_channel_change(struct ath_hw *ah,
 				    struct ath9k_channel *chan)
 {
@@ -1547,7 +1575,6 @@ static bool ath9k_hw_channel_change(struct ath_hw *ah,
 	struct ath9k_hw_capabilities *pCap = &ah->caps;
 	bool band_switch = false, mode_diff = false;
 	u8 ini_reloaded = 0;
-	u32 qnum;
 	int r;
 
 	if (pCap->hw_caps & ATH9K_HW_CAP_FCC_BAND_SWITCH) {
@@ -1556,12 +1583,9 @@ static bool ath9k_hw_channel_change(struct ath_hw *ah,
 		mode_diff = !!(flags_diff & ~CHANNEL_HT);
 	}
 
-	for (qnum = 0; qnum < AR_NUM_QCU; qnum++) {
-		if (ath9k_hw_numtxpending(ah, qnum)) {
-			ath_dbg(common, QUEUE,
-				"Transmit frames pending on queue %d\n", qnum);
-			return false;
-		}
+	if (ath9k_hw_any_txpending(ah)) {
+		ath_dbg(common, QUEUE, "Transmit frames pending\n");
+		return false;
 	}
 
 	if (!ath9k_hw_rfbus_req(ah)) {
-- 
2.56.1

