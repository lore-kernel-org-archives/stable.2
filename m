Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682920;
	b=w3PA78RZfHNMao9snrLu071f7KPJwuqCoowndm6C4eEKjwCkO5jnMtee3h8LgE1fSUNP
	 Zc6UxPOzt1QMD3wAu/S8u7SlxCdE5cTWP10Uzt0NoVToh+6yzwC6x55R8+QZ77gUeUH/K
	 OlBIJZ9wst3BDqlvGml+WMafJLUaHw2aiY1LdpkIfh9rtNgdWkarN5cfzpkUXAPmBtoIo
	 mjLh6BLv+9lVUcEd0bc8+cwZyAm6VxTx0wuJwZlHi14ZPTvLZIDfg7oIDz7WeP9kT49ea
	 MUzkRMzY8tgkXIol2SJhOqsrmFGOTJCgQddUFYxNeyMXuxUAlo5rhdPI9K50EhztAQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682920;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
	b=PZtDNPLD+kaL+xE106cLvV6a3O3V7VyPEN8d0qniU5DLHP723LHkju/XJKVtmiRqO92r
	 22FKepsqjF5ZaR7MSQHfOmx+VcEyVFrv0J2wS5K3FXbP7hYjDccpRBqbgW8m7KP0Eygdb
	 18PZu23y7Ea8XSSjAySgmny8e+63unO3/auNh+FJ6FZhBHtZ+batFHj3lU47Y16HHHkga
	 VRDSkA+xF+HUIUi0xfaQcI7LDQ1pHYCgXFDuzlCT56PUjntS6B7XuUJuZ0QnpLXRBQ/uO
	 8+eiqlJfhN0uWdxhOaHeWg0PtzKLZGQ1CwZoKgGMuiqqE11BayjyFAbHqo5gARQ3QyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfc1jaPQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB1F606A68C
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:21:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB1F606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mfc1jaPQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd81927addso22428755e9.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682918; x=1798287718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
        b=Mfc1jaPQJBFRf8M6Jq+xS+lcatZc2wMNRUzrhxEigwi6fHd0g0HqP2/Tb46MrBCz+r
         scnHQe5J8O5b8KCBjnGcqGc1oU4fxzwJh71MZ7F3SqspSRttL7qsgiWmgI8isPalrihQ
         7al/iybqHy7V1G139ia2EAVGWXQcImOR5i+Xh69duloFk+6PE2SRV5AcVIrjZ1lgHXVc
         VOj9SjuY4vgk3cQrABB0b7aSE8s104ox2w3hYp9qE77tdS0OMWVd3l4SZorr5pFNsNOL
         tz3BH/kiadwoFaqYh9tqlfqxdVKF2WRkN/X4c1YFNxgxUmYvG0VKylEJQZXygc7ZPAUa
         oXrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682918; x=1798287718;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1S9tVk6KMc51fnVEYudJRDmmEhIWODUbx50JToXbhw=;
        b=xgPbEyEdKUVqmMumcJ4md6Z83miabXwstmdSmAxTV0R9ErCmcns6loY87tIg40iPkl
         gKnVbJ1dsTL2OwSMBONKFAESWI8Pia946GThXwBQRSljnRMnqDYagSoekEAWkwDuEtST
         DP+U2MeUfsHDQ47Mfy3GbFGbFsGgmDsPm4LtwkH0H1ryh9gWyKY5SrUNNS2kkFE5HhUz
         ZqlSVF8u5IVqOqjrLuFF2U05CiUhtV+BE5sH9qUfRJ1JX3GYqTS1Jj6uCtgMqWBI+J01
         ZZDRlrxUoHYiRPq5x2fG1st+ti2Dc2pyS9oPlugIINuHYPFM0GP6Tn/Ox9wKSohT6fo6
         1MQg==
X-Forwarded-Encrypted: i=1; AL+hErGd/9WVx64BXTLRq+d4+SrQQhar9qJnxh5Fz/Mg2awOu8mbKj1zWiDLo/H3AaTyxz7IzOJaaRg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFG6+Unysr0ko2GMaUSphYGlv8c8yRgCY8kwURIZ+rYt7rQqnf6
	eG33QF8kIxnyUUBLco9d69KWeiOpmNbpOQkxhlAdMlI2Kf/6xtRGyZU=
X-Gm-Gg: AZFdTZfwtyajeID4joceODfqnIbMpKjqwUIAteRlZ7XXmTK6f8cT+XxNJD6I2geHZyh
	7AOFJUkO92bMZ4X0UKJXgSx6Hdwlsw48egJfV5J02yDq4r1wMSWd2J78FLz/88pLPjHwLwo60uY
	VZKz31MIZjPcCq2DKEiM2vux9ORmJN6hMiAisys+IP7KpdCpZa3i84jRSIyLW+nhReBno0L8gVS
	h/b6IwAoNl/Ra+WoM0UGsRTSorWv0ouiU3X37Fo4TU+9r4AiMdZkxXCZBecBQh3piplW6+a3PM2
	zigivJEMMmLBEekYZzTMuTNooiTnyjlFt8oQB4kCZk203Z0xOTkAmTJHUniUPpWx37Bo7LZRZNm
	8JS7YadlIOh+T6MtycauTr+v4FBfu6ZL1Bm8NnmkoJN3dNtc52gFgNUNXN0NFFqvr+2lYN8FQyz
	ai6QQSJQFF/rRvRbS7VDapu1x4KaFO/KB3nPeIABv65dGN/iCqgnK54cUiJRy/VJTuAluhWfHFr
	6TLkORy+18MKfUFXQhHOrYzmfi76oq95TTeG6x70c1kxltoNp4Jz8imHokrCmlVnjtgmO2mUmg5
	i02epI1DmnMFsW8c52FBSCIYc5ky74RvNeAcKgBA0i4ipein4PgG3NoBmlXtZIBn/dc4skUh0L4
	4A7gJzfI5IyPs+Lj1+8AnMoCPSL8pOJVA4J1tx0VXw1urago8KknsxfoGfGn3jypAog==
X-Received: by 2002:a05:600c:c173:b0:4bd:c5d:7dc1 with SMTP id 5b1f17b1804b1-4bdb2556c0fmr24051565e9.14.1797682918060;
        Sat, 19 Dec 2026 04:21:58 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:57 -0800 (PST)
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
Subject: [PATCH ath-next 3/7] wifi: ath9k_htc: count length-discarded frames in the RX stats
Date: Sat, 19 Dec 2026 14:21:41 +0200
Message-ID: <20261219122145.2089392-4-nerijus.bendziunas@gmail.com>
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

ath9k_rx_prepare() drops short and malformed frames with a log message
only. The recv debugfs file prints rx_len_err, but nothing increments
it on ath9k_htc.

Count the three length drops there.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/htc.h          | 2 ++
 drivers/net/wireless/ath/ath9k/htc_drv_txrx.c | 3 +++
 2 files changed, 5 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/htc.h b/drivers/net/wireless/ath/ath9k/htc.h
index 6fc681ae3edb..1b8d7c3853f8 100644
--- a/drivers/net/wireless/ath/ath9k/htc.h
+++ b/drivers/net/wireless/ath/ath9k/htc.h
@@ -325,6 +325,7 @@ static inline struct ath9k_htc_tx_ctl *HTC_SKB_CB(struct sk_buff *skb)
 #ifdef CONFIG_ATH9K_HTC_DEBUGFS
 #define __STAT_SAFE(hif_dev, expr)	do { ((hif_dev)->htc_handle->drv_priv ? (expr) : 0); } while (0)
 #define CAB_STAT_INC(priv)		do { ((priv)->debug.tx_stats.cab_queued++); } while (0)
+#define RX_LEN_ERR_INC(priv)		((priv)->debug.rx_stats.rx_len_err++)
 #define TX_QSTAT_INC(priv, q)		do { ((priv)->debug.tx_stats.queue_stats[q]++); } while (0)
 
 #define TX_STAT_INC(hif_dev, c) \
@@ -380,6 +381,7 @@ void ath9k_htc_get_et_stats(struct ieee80211_hw *hw,
 #define RX_STAT_ADD(hif_dev, c, a)	do { } while (0)
 
 #define CAB_STAT_INC(priv)
+#define RX_LEN_ERR_INC(priv)
 #define TX_QSTAT_INC(priv, c)
 
 static inline void ath9k_htc_err_stat_rx(struct ath9k_htc_priv *priv,
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
index f22a6c1bc417..64875a7567f1 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_txrx.c
@@ -1012,6 +1012,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 	if (skb->len < HTC_RX_FRAME_HEADER_SIZE) {
 		ath_err(common, "Corrupted RX frame, dropping (len: %d)\n",
 			skb->len);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
@@ -1023,6 +1024,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 		ath_err(common,
 			"Corrupted RX data len, dropping (dlen: %d, skblen: %d)\n",
 			rs_datalen, skb->len);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
@@ -1035,6 +1037,7 @@ static bool ath9k_rx_prepare(struct ath9k_htc_priv *priv,
 		ath_dbg(common, ANY,
 			"Short RX data len, dropping (dlen: %d)\n",
 			rs_datalen);
+		RX_LEN_ERR_INC(priv);
 		goto rx_next;
 	}
 
-- 
2.56.1

