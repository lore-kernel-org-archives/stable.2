Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835592;
	b=unHrQap4gb/JhRHl1uozWz1MEnvkZl+ZEE6Uh4eac9Fcd+gcjMlMaqwa0nEOXvv7p83C
	 +yj8ymhVHWvaHBG0bmyTm04y8U6/GfenR9YSnYGeE+IrTXoITVuXbZir7fB+AxTQbkUPg
	 +OF+tW47SAWg/yW958l8LmuiHp7kSxF0JT5mKQLu1KoWZvid++GJyxvLjxiyGX3c2t2fr
	 k1wuxLZldL9RzGR122MM87GxLMhinyLf0Mz5coNDFY6pqFKr+UzmIK3jaqPYTAXHmL8dB
	 OYN7w5AK38VOmkpkswMe1j+izm5hYNxTCO4b7wzLtAW7l6CZ3yAgNxXs/qeFbGwqmDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835592;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3/aO1rNO0xCLmTKyin5ns/xzzBxH9i4hRW75vEHQ6XM=;
	b=BDLfwQbw4YMkiV2otQSaekpVfULYkyCGnI31dAM1lfN2QN5hJMjNK7oS4Lc2LkA/1grz
	 M10Um/GROMSfUoYmG4ozBhUX94lTZYdANbrW+csGAHCIVzrIdcL27p0A6wMLli6MexWcW
	 m/wLJUxPJOitLE4kVPzizLG3ZPWKZ8xZJPlAUI1yBmPzJq5lZ+1v7uElk+iHA6LsPmZUf
	 k0TfxdrPlCUUht4wVNB8OL57pq+UPKSIvBsiL5aP8zIxt5xNSmn4I5u8aELmU1W3SnY7M
	 uMUKbjF27z7wYUDpDjYsHrQTlt9g8pAG02iUhvc1GUkSNFR1esE3rUkNizWNo0wNbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nA11CsY4;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10200606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10200606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nA11CsY4
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so22897645e9.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835590; x=1798440390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/aO1rNO0xCLmTKyin5ns/xzzBxH9i4hRW75vEHQ6XM=;
        b=nA11CsY4FebGvG+PE+tW/WwiasIscFUBue2iQJZmszmIr/g3OY9SWU5Zlm87Bz+Rv2
         lZJCcF3GHaeb8g77QfJt4xA9EzehpnXcZBmbO44vEE0gl8ztQXNBjD4wjils2Uzcf49b
         dXxilEFI/51fISyg6UPkT7k80MtSL9VKYobmsG7uSnTJNYgxdvX55wh4+uGwblG4cO4Z
         YTaYGqAM3dDiDIg7kdgNuBD8fAkjhsEoDJn54nbtDmacpcXrxmQKyG+piINUf87YDm5r
         CB0Ms/nNottWbhBhBUumVfzQo1rLmTbPo62WVLwiZd4WBlafEfQcmmmPQavBsl9ii2Ki
         6leQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835590; x=1798440390;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/aO1rNO0xCLmTKyin5ns/xzzBxH9i4hRW75vEHQ6XM=;
        b=i2J2s6tzi7IlG/TiHSrTViWjBxn/QDeR/FS+3XF42WUjPnRPCtRD90qzOApqENNq8z
         yGw1vrzeHVP/Xn6q0+2Hj3+XzPparVXAQd192EkYjIIw3E3dDeh2OCsiTwCWinB2u1GU
         5j2i4u0TM4t6F0cyz63V+hWV6V/zph6Em60BIoSeWHLX37BxvrJXeEpAlrOywglnPaSX
         QjnMRCxDKrG4lU6p65LfXFrDGKvWA6EiNovLZ7KwD1i31nOCLBwyWhQXBHMtsfwSBaIM
         z9y4QtgJNwTGwU7Uh6IVWKCdJon/l0zxdAeoIuODwvQ8agl9yUR4HYCG9JowHinr2VKG
         adDw==
X-Forwarded-Encrypted: i=1; AL+hErHG7tALD6otaAMPgIpo7QfqK66SMv6yH8bfmHcPQJ+7NT+buMjCMpm8+mURyBlfDImvMdKzigw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHr9G8R0i0rYvvbVniGtrS1hYZn31lI6HGGF/ThLM6jSPHvUPD7
	cxyDVkXSp6DneKG6oiEddexE5PnI7p5k8fCmhfWh5SKb113a9MVgbrKI
X-Gm-Gg: AZFdTZdzHA21GjqFYqyhQ6XB2GI+7pfilSQVhvRyw4rsDA7W78CTw8YdEthq4fcbHMV
	o8V2yf/m2EEVBXvgu3+NFTWzpeTSeT2QTT1oybnKdjXWvpgOzULJmBz++xVOYoKcTL+eShtRVzU
	PbtsEVWngHGSD9VboBR8kVFFGeZAFJj4pIB7m/y/9a/duuK/xeLPI63tOAqadOVd67O1bWJUF4a
	sqr9BJCRA9UJbgONKNBXAFYw2eTvCC0IiXxaS2Gn3gQ5oiUEOPjWFTBmSkFHEEXnXzIaotJURwu
	nyIiv6sCFrLwLLgrZVivTU9nqgwIi5SnAMUaVcGt3FGSFWNHbk+pviWiGN99gFMaj7A09hLpMV/
	dsg3/NyuOUq9vww25/cYi2zj6L+0EL8dzVu53PDorKigKF32X29rs1/ofna5ezdr/uSvsu4Fm6I
	uRFpabTl85w06F6S+BXkBQlghRjjzGRmHDp8w9WMD8QKxAHE9lwmRJD9fqHhVIpEOeTsjlFiiBr
	SK9OVqqmZSeybQi/dg8JkgUemphKLKhhh0qbByzXKBuZk0Y5mkXJaip0gbrEKM9nQgpywQjstD5
	kgj4pMFY2VW6lbVsN+lvJzyDBlmq7Kt2lIF72ue/Oat+Y8ScTcQ=
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr74363435e9.3.1797835590239;
        Sun, 20 Dec 2026 22:46:30 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm98050075e9.1.2026.12.20.22.46.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:46:29 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Jeremy Fareau <jeremy.fareau@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next v2] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 21 Dec 2026 08:46:18 +0200
Message-ID: <20261221064618.29704-1-jeremy.fareau@gmail.com>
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

In monitor mode, after an interface down/up cycle, the card does not
receive any control frame anymore: no RTS, no CTS and no ACK.

This happens because REG_RXFLTMAP1, the register that filters these
frames, is reset to the chip default when the chip is powered back on.
mac80211 does not call configure_filter() again, because from its point
of view nothing has changed.

Write REG_RXFLTMAP1 when monitor mode is enabled, to let all control
frames through, and set it back to the normal value when monitor mode
is disabled. Skip the write when the chip is powered off.

Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
cards receive control frames again.

Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in monitor mode")
Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore channel when leaving idle in monitor mode
Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
---
Hello,

Here is the second version of the patch, sorry for the delay between
both versions. Let me know if you have any question.

v2:
- Drop patch 1/2: the channel issue is fixed in rtw-next by commit
  a8429ce158ef ("wifi: rtw88: restore channel when leaving idle in
  monitor mode"). This patch depends on it.
- Write REG_RXFLTMAP1 from config() on IEEE80211_CONF_CHANGE_MONITOR,
  so the forced value only applies in monitor mode (Ping-Ke).
- Drop rxfltmap1_cur: bf.c changes hal.rxfltmap1, and a second cached
  copy would undo these changes at the next restart (Luka).
- Comment style fixed, commit message reworded.

Testing: RTL8814AU and RTL8812AU (USB), v7.0 with ed51a86b787f and
a8429ce158ef backported. After a down/up cycle, REG_RXFLTMAP1 stays at
0xffff and both cards receive control frames (none without this patch).
Monitor removed while a station stays associated: back to 0x0400.
Bench data and scripts:
https://github.com/jeremyfa55/rtw88-monitor-fixes/blob/main/bench-2026-12-20/RESULTS.md
Not tested: PCI, SDIO, lockdep, and beamforming (config_bfee is NULL
on 8814A and 8812A, so bf.c never runs on these chips).

Question: with two monitor interfaces, removing the one with the
control flag drops REG_RXFLTMAP1 to 0x0400 while the other monitor is
still up, because configure_filter() sees FIF_CONTROL go away. This
comes from ed51a86b787f. Should configure_filter() also follow the
"monitor mode means 0xffff" rule?

The diagnosis and the code were written with the help of an AI coding
assistant. The measurements were taken on real hardware.

v1: https://lore.kernel.org/linux-wireless/20261007091225.413-1-jeremy.fareau@gmail.com/

 drivers/net/wireless/realtek/rtw88/mac80211.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..814026bf9926 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -110,6 +110,19 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 		}
 	}
 
+	/*
+	 * power_on() resets REG_RXFLTMAP1, and mac80211 skips
+	 * configure_filter() when the filter flags are unchanged, so
+	 * follow the monitor state here.
+	 */
+	if (changed & IEEE80211_CONF_CHANGE_MONITOR &&
+	    test_bit(RTW_FLAG_POWERON, rtwdev->flags)) {
+		if (hw->conf.flags & IEEE80211_CONF_MONITOR)
+			rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
+		else
+			rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rxfltmap1);
+	}
+
 	if ((changed & IEEE80211_CONF_CHANGE_IDLE) &&
 	    (hw->conf.flags & IEEE80211_CONF_IDLE) &&
 	    !test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
-- 
2.56.1

