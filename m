Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092087;
	b=1u2NhsKRuPsanFoK8xkNz4QQX2vts7Ra8LgupK1E/hhgVmB0JkyN4oYCB8mjR0xjBwS2
	 HVx4+1HD7fKT6JAE5wFF+2XyIlAK0pUNb/Tjr0yWKVJIj+8+saxHA03OvXGNSKkcuOXHv
	 DQhAMFFDIH/MC43fumiYY8kAVun0YEm7wpYD+e4oPQ6r60lkRoTp94Zp5TWuqkFDITOXj
	 4P50VoB+kQOwTmnvyFw3d2JLfXjH5j5L0FiCe48wPzGu6ZeIIRTnxSACOKCsfDo1CsRn4
	 q3+B0+TlJ9tUzYEsNXwRNWZ0wPsZ3LQ8s8An3lvkaA6ObGAShxtplKItCxv8Y763sEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092087;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=;
	b=o/7VO3Ce5CmyKNhvGQp8Nn0UXMFWRqZ9uL87vjZPTdgR96/LWx+zNB5xjx+pzua8qGy6
	 +G/UnOyqGnBS+0APxQ3wnGKML6/YjlGpiMB6mdtNuzGtLLA/UV6VrNoxCpMR9rsSlnh6j
	 9/Kn9YGLUPeVtn10c1+XCI8LgH+NM05jdlan0wy6xptLMQbMklnE4TdoRfKX/wngUARr0
	 9vOkY0+WKnvCUAvmsT4MbPMP6ENX4LowvgABylxPZlom2vMMZeaDvMaaTYfR8i3mVqDgn
	 A3TA4JbxkH0NxmT1+HDdc7bstmrVStXKOhsXrAHas/4GY/T2E421VpzcWt4Cr+Efx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtVjSSGD;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F7E4606A327
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 02:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F7E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jtVjSSGD
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-386c336eab8so8532659eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 18:28:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092086; x=1796696886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=;
        b=jtVjSSGDZYvB3ITKgr4GQck4jIFGZHgs6fEgTCJqZS2/cmXRw3Y9QkEIYvGQ4m6n/h
         MGjbcQpmoHP/lTAl8xP+c8IDSmNwricyWwT6iFosChS5GtGexEqmwz7c+20vuXTyuaQE
         UGu9zwwOsvQNjX/vqiaHl/UmZSKZPLbHrIAtWJh4VzcfT+gu2MNX6comW2YIWlPKRU6X
         oon7Jhw0lRYTWGvTLmSAgXzX76HaEefbcwXgRutR/571V0jlpNUkpMEu/peZFijlWdS2
         ekyvTLWlJnfOSNteZgiC1Ol1t8Q4w9sTAPI4MqXr2b1OQIwNTOUGa2whF8fIxzlIwg1g
         JFyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092086; x=1796696886;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oBRCiF9z/HUKajrFCoFQar/144QzD/URGpU0wM8mBUM=;
        b=bxbxz7NDO42mM7moEDHTC6ijT+EZqCQTewN+zwymK3BuJw43Js5ejtw6hhb9aPC059
         mEKJDHz0Crf5UXIXJGF1dkxJ1cO9A1mnW5ufBrbsd+FciJ9r4qf2SG69P8trdVfk9npc
         212iKurHB9sg/6rsmX00K9570oTqJ1LqCJA9549CzJ/RqVs8Yv8QiQyxG39fdLXO4k2K
         t8LJ0X0H1i+gV9J/HkHuQ30TJmgf8xNe3nJqd8g2xqKl+haqU7sGgXHfI+VPPVAQZTxk
         VE7T/Hr0gh0DZQ9ghdmTlM1YrEf79IEBNZKUq9iUHFdXlq+4sN8NMYjV4RYjLblP0GvH
         k6tw==
X-Gm-Message-State: APuU4Z/8TRiWAuVhngZVAUZzYISgACaK62v6KUhHQvJOE0U9hn+2z5ui
	hhVd9qWHcT3nuGBz24Y8DUJ4b7dI/aGG4XhMCLG4y028U8h9HlSSqXWCzZIIKw==
X-Gm-Gg: AZFdTZfk++W45MSsS7jpZC+z5PROJt5x+ipogn26hWPfRbDS2IQlqHPNUQZEoR5iXMv
	Ylkj1LQxvIl4NMaLVcw5vuvwwDTWiQo/P2a45gm74nnpS+P8/bJIbXj48OeKTAzZcNq5LZx2NVD
	ayZjwpgHcCX6apSOSgCONMRfK/pfOiDrPy0YYn+Ta5njbgF/mKrhaEfyNpMcsPEfjWxWJFY5ABq
	vCNZJY/JBI74WHp+AUOYnavCz3leSJeNy82JIGYmnWqvkZq4G1lX5Tgpox0bM7mQwil7MxS0Y4t
	+YRcvxVqPfsesVYNGfV65U0oCK4cTZAQaRqQrS8JH0yX4n/W7dYxxCxJ8DAD+Y+A/yytVWCd2p2
	iF2r3UaGXCdFQi2PcVAZ66AenOUSuiCErge8EU+DmxS9acvJqyWeE4tjqDKZII27ax4IUbv2d5D
	R8yDaHGP3wm9zYm+LkY6nMMZY/wJZvJcRxqNUIPQ2sTUgSaETpVN4JOCz99GvDT3Y80EYV+Fnfo
	PdefGf7LkjRD1cPcODsbLawI1R/0c3k/VfnOv2r85YjLAFH7mNsCOUQBOFYNoRY7nt4nOZvuZcC
	LrUOO9QLfVAz5l/GIAa2JiZSoauooSNv11/zfSzyG+c7OHs=
X-Received: by 2002:a05:7301:6782:b0:385:2ea8:aac7 with SMTP id 5a478bee46e88-3852ea8d7d4mr47972312eec.23.1796092086201;
        Mon, 30 Nov 2026 18:28:06 -0800 (PST)
Received: from henryzhang62-XPS-15-9500.. ([24.7.106.8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385d2b93dd9sm116478427eec.24.2026.11.30.18.28.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:28:05 -0800 (PST)
From: Henry Zhang <henryzhang62@gmail.com>
To: stable@vger.kernel.org
Cc: Lingbo Kong <quic_lingbok@quicinc.com>,
	greg@kroah.com,
	jjohnson@kernel.org,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	Henry Zhang <henryzhang62@gmail.com>
Subject: [PATCH 6.1.y 2/2] wifi: ath11k: modify the calculation of the average signal strength in station mode
Date: Mon, 30 Nov 2026 18:27:59 -0800
Message-Id: <fd768333e7baa5482f4bef84e7137eed5a8b2ed2.1795996801.git.henryzhang62@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1795996801.git.henryzhang62@gmail.com>
References: <2026112814-habitable-falsify-b2ab@gregkh> <cover.1795996801.git.henryzhang62@gmail.com>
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

commit aadeee47e9d7ae98f7116f63fa63fcceffffc65c upstream.

Currently, the calculation of the average signal strength in station mode
is incorrect.

This is because before calculating the average signal strength, ath11k need
to determine whether the hardware and firmware support db2dbm, if the
hardware and firmware support db2dbm, do not need to add noise floor,
otherwise, need to add noise floor.

Tested-on: WCN6855 hw2.0 PCI WLAN.HSP.1.1-03125-QCAHSPSWPL_V1_V2_SILICONZ_LITE-3.6510.23

Signed-off-by: Lingbo Kong <quic_lingbok@quicinc.com>
Acked-by: Jeff Johnson <quic_jjohnson@quicinc.com>
Signed-off-by: Kalle Valo <quic_kvalo@quicinc.com>
Link: https://patch.msgid.link/20240309121129.5379-1-quic_lingbok@quicinc.com
Signed-off-by: Henry Zhang <henryzhang62@gmail.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index b4b977d29..e626435cf 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -8201,8 +8201,11 @@ static void ath11k_mac_op_sta_statistics(struct ieee80211_hw *hw,
 		sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL);
 	}
 
-	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi) +
-		ATH11K_DEFAULT_NOISE_FLOOR;
+	sinfo->signal_avg = ewma_avg_rssi_read(&arsta->avg_rssi);
+
+	if (!db2dbm)
+		sinfo->signal_avg += ATH11K_DEFAULT_NOISE_FLOOR;
+
 	sinfo->filled |= BIT_ULL(NL80211_STA_INFO_SIGNAL_AVG);
 }
 
-- 
2.34.1

