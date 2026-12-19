Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682921;
	b=Xt54H8Ri5ldPkyQj9I5kAl+VqHrTLQfw5kK09cYdZqcwNC242TJFmodWJN367tEyThpj
	 OWDG0IiLi1qVbsk7QwUr2aBz3Bm9JlCZK9ZbYKLhwTZ0YYpJbvlwx4ZCEEYjz4fcZ1M4V
	 m7wbmijOs8PkuhnTru0kF1IpcqXiPOfPmUSzFZ+6+3hZVyu471dFFmYHAOW/j4n7tQDi1
	 b+CuPAYmH8EpcFGoZFxcDcV2Xh8HqvwQ8/30UXA8Z1PT9ypbeF4wZrsdggTbfvxNjkOor
	 x1NcHrKXLlSwrV81VYIPBP8Jecz+sm2JZwXpkwMFX4cQIxP081jcDLhFB6DbInuxBNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682921;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
	b=4tpoJt5FvpeZoejJhb3oOsVIGIGABB7szaenSy+eAZ+AR+LaHYRnKFYEDC2On/bnwWFH
	 vBXcDgbp7ligauHqxM2bWdTTDQVujo6vnPjVkHmUmHs3KMPITa8o+9ycqwLIeXoCOsSle
	 33W4ILn3dUnrcqtUx2D48lGEJKENpIj6Utj30YsQDn0I+Ede+/pDBBKddzZrtzMuUIe+b
	 86epQvcN7d7cSbTQGsMZ2speGpUyozSFhEPHNHL1a7Sv7oWJ1RP8ufalAsEcFj9hfI46O
	 jJJMYymWrQ11oqEVIYknICcU5wRx6abOI8UkG0VhSMYyuak92yn7EEULCUleSnTOoDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjIiPwvU;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D8C606A685
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D8C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KjIiPwvU
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd84544573so21198145e9.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682919; x=1798287719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
        b=KjIiPwvUgqdU2YhtXpl06uRwhAK6LGNoaxUCGQVVNs1943yuZg6odXaXty2H2y+ssG
         cWN8KxqDFLYbthKgaf4yJUrB8mkztxfUOU7E3uUXe15HnKzRmuNpCenhYvLkOT4iTeVP
         wK/RF+4BOds1ynKkpra8a0yO3AE85ZWat8gKMHVlMZ4arHoLmtvGFsoJpdS0bUA27KKZ
         zP+x4W8QmaVC/pcpV9nGcYBJdYa8f1PXglKdbEo4pSO0gLvzepuGiH1oop3SsuX2mkFv
         rcInW2FocjhKH9yQI/xiQg2sboOQHzM0NjP7uaWbrSojG+ZVTL/NIiHtyBw1kXdQmEj5
         TYSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682919; x=1798287719;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nUAm/Kx7qWU6NWRVBr/rD1Gi872HcBQ3+J6Ed3jyj3s=;
        b=nbvDPYFN4JTjoHHkcwsGt9WxUUyjZvJP3M6M1KLflXriI48HYn+pQaVcEGyxqOqT1e
         TWd2SHzm7WF1AvRXf6+y3fTuT1QaN2J/xFXX4ny+YjT5I4K137025Eg3Q+aC4mitMPXJ
         F6r/ydX4mDAA8h64YX8zIBjFNM0CeF5vtAMc+9av0XDMUzrBBfO1gM2PrK8TeHrc4bpC
         AEMGujQZJJDbbb+FfcrD2VDOGrbQLIFEME17XxmhP1Vwk2lPgHstYG7Ky6U+OKDTMiNj
         I7C6W5gUa230YSrKNI2tFKicc4yqlk9H16uQBmjGgF+ZOhsOTvY10bzI3L5OHPGBQAdF
         O5tg==
X-Forwarded-Encrypted: i=1; AL+hErFaInM40hg6fZNkZ9pPWQk9VOwa1FEK4ZSk/MGauzEErFxCImn7I80E1plTxZ111bW74JiHwz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCTkaXtFiBjDyP0GdMsCHmLqkp4+EZ1fQntTXSZ9GoPYBuSkKk
	ryuySQrl1qJUEWjOgq/bR/82gtdPAXTY/CECCoSxg40TUBzoXO8q62c=
X-Gm-Gg: AZFdTZc2DeC05ySIJgGMtUZ3jidb0HlMRtYuBXcO8gXj3jUMD6D9+9vTfl2mEuck5ce
	5/nOCrQ2WFxtfBqkR7MwrFxY/YEe/if+D+oNsJOJt7Kz0ZYnb2Mko3uPxURAqD0pHMqd5hlMDwp
	mDTCHfeUf2acJs/O1LYUVcpxqgvzAugTu9RYKL580bnkEX0+6NdvQawNQn66OYqj0zOsIzsVIBA
	6LA+IT6wRRwruyZOHlokKebxw3lQ0Iui9ogvQag3UNB4s3SrY2jjJBbwQw4bvc7PqPnRYQbilvy
	rnqfpFD0oB8PVO65gNsLYPMruclYDOml46OZVSvoMNY8btSkT7+hNpn/4qqCXMHYHO/1lKJokpW
	OGS7a/MYJrK2w74OFCPoTL1Dobcl2oiXnK0yE4PDTE4htf8Za/KHymsjzrleXAKzZItOHj7uxu5
	9OQWdxSDsPHrzhFqxPmt8Tko91IDCyGC5hzNT62q90LRd6jIvVIC1crLyhnH2JYcar548PQbHnR
	DynDkVNdrO9DPy3+I1B9rqdZZ+JJUqO6aCSeeuXy/mXLzMrFjU2JScQURGrFIOTZ20XhZRwSM1s
	K1pOv1SKoBV0rc5gXal7Uhx0sPdKI9pA8kb0qwNcReBsSgo/Y4gN9hXp7Bk57cRe4isrDNv7sOa
	YPOhCqLYqPmn7maORFcyPXEVqdw+acUo93FDU0trXp5EUv1llLWl3TRVzwM3NfKrydA==
X-Received: by 2002:a05:600c:3e8c:b0:4bd:87f3:b2c0 with SMTP id 5b1f17b1804b1-4bdb24eda83mr24313515e9.2.1797682919252;
        Sat, 19 Dec 2026 04:21:59 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:21:58 -0800 (PST)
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
Subject: [PATCH ath-next 4/7] wifi: ath9k: name the register multi-read limit
Date: Sat, 19 Dec 2026 14:21:42 +0200
Message-ID: <20261219122145.2089392-5-nerijus.bendziunas@gmail.com>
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

ath9k_multi_regread() converts the addresses and the results through
fixed 8-entry arrays and does not check the count it is given.

Define ATH9K_MULTI_READ_MAX, size the arrays with it and use it in
ath9k_hw_usb_gen_fill_eeprom(). A larger count warns once and fails
the read instead of writing past the arrays.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/eeprom.c       | 6 +++---
 drivers/net/wireless/ath/ath9k/htc_drv_init.c | 7 +++++--
 drivers/net/wireless/ath/ath9k/hw.h           | 2 ++
 3 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireless/ath/ath9k/eeprom.c b/drivers/net/wireless/ath/ath9k/eeprom.c
index 6bf86d017c13..35c34605a5e8 100644
--- a/drivers/net/wireless/ath/ath9k/eeprom.c
+++ b/drivers/net/wireless/ath/ath9k/eeprom.c
@@ -80,14 +80,14 @@ bool ath9k_hw_usb_gen_fill_eeprom(struct ath_hw *ah, u16 *eep_data,
 				  int eep_start_loc, int size)
 {
 	int i = 0, j, addr;
-	u32 addrdata[8];
-	u32 data[8];
+	u32 addrdata[ATH9K_MULTI_READ_MAX];
+	u32 data[ATH9K_MULTI_READ_MAX];
 
 	for (addr = 0; addr < size; addr++) {
 		addrdata[i] = AR5416_EEPROM_OFFSET +
 			((addr + eep_start_loc) << AR5416_EEPROM_S);
 		i++;
-		if (i == 8) {
+		if (i == ATH9K_MULTI_READ_MAX) {
 			if (REG_READ_MULTI(ah, addrdata, data, i))
 				return false;
 
diff --git a/drivers/net/wireless/ath/ath9k/htc_drv_init.c b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
index 500cdc91ad0e..71458fb56380 100644
--- a/drivers/net/wireless/ath/ath9k/htc_drv_init.c
+++ b/drivers/net/wireless/ath/ath9k/htc_drv_init.c
@@ -258,10 +258,13 @@ static int ath9k_multi_regread(void *hw_priv, u32 *addr,
 	struct ath_hw *ah = hw_priv;
 	struct ath_common *common = ath9k_hw_common(ah);
 	struct ath9k_htc_priv *priv = common->priv;
-	__be32 tmpaddr[8];
-	__be32 tmpval[8];
+	__be32 tmpaddr[ATH9K_MULTI_READ_MAX];
+	__be32 tmpval[ATH9K_MULTI_READ_MAX];
 	int i, ret;
 
+	if (WARN_ON_ONCE(count > ATH9K_MULTI_READ_MAX))
+		return -EINVAL;
+
 	for (i = 0; i < count; i++) {
 		tmpaddr[i] = cpu_to_be32(addr[i]);
 	}
diff --git a/drivers/net/wireless/ath/ath9k/hw.h b/drivers/net/wireless/ath/ath9k/hw.h
index 983146208f26..e70e66407fc4 100644
--- a/drivers/net/wireless/ath/ath9k/hw.h
+++ b/drivers/net/wireless/ath/ath9k/hw.h
@@ -83,6 +83,8 @@
 #define REG_READ(_ah, _reg) \
 	(_ah)->reg_ops.read((_ah), (_reg))
 
+#define ATH9K_MULTI_READ_MAX	8
+
 #define REG_READ_MULTI(_ah, _addr, _val, _cnt)		\
 	(_ah)->reg_ops.multi_read((_ah), (_addr), (_val), (_cnt))
 
-- 
2.56.1

