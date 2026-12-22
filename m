Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797923503;
	b=hBQFocALFDST8Ekpb2SZFfFlQPRJjgSP44Sg97wZzug2JKErf8P+CnGZaVvfTksanAYa
	 7YEG17qDWaKwTJdvTQyEFSHQGXksE7giWfhOyucXTvy86RCS+/7xgFS9TnJU8Oh2T5/JA
	 kgBGMloWOMQiDDQBgGS6Y/JXnA4iJYK57lFOGSgRzPEUKg29VTTHUqUHaENvmXioXG8nd
	 /wJeA54SGsYxm200/f6bCPS2+v5UbXLCv/uOIH9inRz7kn9i4Yz1uJmynfpwO7c97Zm+m
	 BGDc7rCc+H2A4Xb0VrzKz+6csJCXUdYrgbVd5JvqqYMqy7bTiFGIdI341979/m30e7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797923503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=duD9wC8FkcEWA7dV/jKPD9tyR9pzW3ARfDAlJJhSfnA=;
	b=IGJuNLAMt6HsZrntcF8R748PNZ5SXdPCy/2CRip6tfqpTSexbo29Fbfv0WlneuSahxaf
	 sWJCljNKEDHmMcw2P/eeytltpPgfaYDIrpJxWZ8SCh6eEubNuavmlnXVVNmxBM0VXBSNl
	 OPaMZAV7I6dkcNXZ56QwwPi1y7Qq1VzN6G+WjqVSuxRRf/ti52UF0wJKHlp11uPbeMbvt
	 vDPCPKsYF15rpRmt0bDjfWHqGkyrJ0NJwvRQ1tbhGyzmVCu0mdT3rlqwK5n6DAU4s/oV/
	 kzh8bz9BKR3x8ZEZ1R+j0nEzfmz3gfIG3sbbblgcxtI9SXR8Kb5HLZhT/ErR0HjD4bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgucXFWs;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5161F606A338
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5161F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QgucXFWs
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso470892f8f.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797923501; x=1798528301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=duD9wC8FkcEWA7dV/jKPD9tyR9pzW3ARfDAlJJhSfnA=;
        b=QgucXFWsRNofL2ZdmrfcC3/o/AIGEgpN5Krj+rcGAaFa4efMHhYWxllB0Kaqtdz318
         kYIsOCpL4b6M3sv+WBi0cwHYCXw3NwzCMGjk1Jtfr/DAS4opmWVrpIxkkGVIooBImLR4
         Wmpq+kO8Q8m2rHE3FneCmwzbMlUJEbHM1+oDk1Zew2/hl8EkjhIgR4TkLnxGADD37QZX
         5p7gi9/3cAX8VEBAg5XM0y7PhJWxdur6QtR5zBtaHF6eMc8ORAnAo1Ojq7NP3G4aBQeN
         DZFGqtFTfI1L7pRz1gvs6o1FeDFxTUg25+lOHkDtCQUBrKZHK2tVNnA1nO5XwxjxTAMY
         k4zQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797923501; x=1798528301;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=duD9wC8FkcEWA7dV/jKPD9tyR9pzW3ARfDAlJJhSfnA=;
        b=BJKZNJXwK/LpxX8DqI0XzGmYfZ3e+0s25guPRy8Apt7oqdFIsCBO/aqveeGoe0UNxG
         frslyL7lv9PVCrgfD//gsxfAbQM1loGutWlXp1m/5mXse8J9qOT2L25t2HCWONxXjkGH
         nEZUfZonsiJWC6MaoH/a37sELDpS/AiN9IksfTv4/UaTlQ/5G2IEGbNbZvLrZhrbJA0R
         Ox1GLc/BH0iv7werMokWmFkQXlex0yP4u/h9qrYu9yDUOdZ4A9PJgcofaXCaE16ptEEr
         LVpOuOqOXCHOidUTBdsjKrHUoTbEPLRQf2VmtzlVPIw4LFWwHotes1RcanDDnspaCrtg
         GSDA==
X-Forwarded-Encrypted: i=1; AL+hErESxRI2Qt/Pp/IlAQ0eXJwaYTi+G3ciRSyzr7q5bYb3+kQVr9Fl3M2L+lEBpghF6E8k8t9ziEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQlH89+CbbHUO3XeZVtTlpqZHMam/kLVzbByI+Wr5BTNpg83Rq
	wpYBoBWTLpNeDUu5tNYcPXMXXJ5e1/5V/GMitInNkhJnvkRAOEubrh5b
X-Gm-Gg: AZFdTZfN5Ltdo5eA8oRSkHjEVMVDP6KNhSyfINRQDc1iloCxSeWaVNQplq7j3+ML2PH
	IHpcQLpG3lSgc6eCVaJjaISn9LEEASRNxtlFUcF8Rk6uD83sWGpMw2vbckdRAkaEugBFscdNXSR
	vFLeLB2KYWOSMrR/poL4XPTTA/V6ulQleOQ6w7Ccm2LlrT7egjTTrgYi7iNOwi/gpwCfDNSbhkc
	Vlo0/O5hdnmkmurcvxDQKUH5dhF0sJgatDmUtvNv2vP2fwEMfFZqO4NN7QvxBeXvDuk/Qf97Xqz
	Wq0gPpGDtYiztDTvzqy2Y5cFGD8TpGTKH8oqsXJfC9Jvm6IdcboTu8QI8dvEu7hzkaMquVpqHEw
	Vr0LGki6gEyPL7P24YpFPJjknHk4DJQwsZZpscnvIrU80DUUMdQI83lz9JZfFYUTmfReJb2Daps
	JBNWKu1t9xAo+CkvRUa/HzB/CiRqNXqHViCgryH3zCpjI1I09hrIRBwwM4cF+vYrw5uqqK9VvA6
	A9X+Tx8LCXEisRKYDS5kaEaBclnO3f00NwVCmdU729Y3RNeOhTPD4q+a7nEJ5WYoG6vEV3gYZSP
	8GY3kjDYyIr8SE72ya1yWkbstGNxbMu0mcoBju9xR6PPDLSTWC7e
X-Received: by 2002:a05:600c:c494:b0:4bd:9136:4190 with SMTP id 5b1f17b1804b1-4bdcf8ab589mr17281395e9.11.1797923501444;
        Mon, 21 Dec 2026 23:11:41 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm203220455e9.0.2026.12.21.23.11.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:11:40 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Bitterblue Smith <rtl8821cerfe2@gmail.com>,
	Luka Gejak <luka.gejak@linux.dev>,
	Jeremy Fareau <jeremy.fareau@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next v3] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Tue, 22 Dec 2026 09:11:28 +0200
Message-ID: <20261222071128.40670-1-jeremy.fareau@gmail.com>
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

Remember in configure_filter() whether control frames were requested.
Write REG_RXFLTMAP1 when monitor mode is enabled and control frames
were requested, to let all control frames through, and set it back to
the normal value otherwise. Skip the write when the chip is powered off.

Tested on an RTL8814AU and an RTL8812AU: after a down/up cycle, both
cards receive control frames again.

Fixes: ed51a86b787f ("wifi: rtw88: Enable receiving control frames in monitor mode")
Cc: stable@vger.kernel.org # 7.3.x: a8429ce158ef: wifi: rtw88: restore channel when leaving idle in monitor mode
Signed-off-by: Jeremy Fareau <jeremy.fareau@gmail.com>
---
Hello,

Thank you for your feedback, here is v3 of the patch, updated
according to your comments.

v3:
- Write 0xffff only when the monitor asked for control frames: a monitor
  created without the "control" flag no longer receives them (Luka).
- Remember FIF_CONTROL in a driver flag, RTW_FLAG_FIF_CONTROL, set in
  configure_filter() and checked in config() together with
  IEEE80211_CONF_MONITOR (Ping-Ke).
- With two monitors, removing the one with the control flag now goes
  back to the normal filter, which answers my question on v2.
- Still no second copy of REG_RXFLTMAP1: bf.c remains its only writer.
- Rebased onto rtw-next (f5a117028015).

v2:
- Drop the channel patch (fixed by a8429ce158ef), write the register
  from config() on IEEE80211_CONF_CHANGE_MONITOR, drop rxfltmap1_cur.

Testing (v3): RTL8814AU and RTL8812AU (USB), v7.0 with ed51a86b787f and
a8429ce158ef backported. Monitor with "control otherbss": after a
down/up cycle REG_RXFLTMAP1 stays at 0xffff and both cards receive
control frames. Monitor with "otherbss" only: 0x0400, no control
frames. Two monitors, the one with "control" removed: 0x0400. Station
associated, monitor added then removed: 0x0400 -> 0xffff -> 0x0400.
82 checks passed, details:
https://github.com/jeremyfa55/rtw88-monitor-fixes/blob/main/bench-2026-12-20/RESULTS.md
Not tested: PCI, SDIO, lockdep, and beamforming (config_bfee is NULL
on 8814A and 8812A, so bf.c never runs on these chips).

The diagnosis and the code were written with the help of an AI coding
assistant. The measurements were taken on real hardware.

v2: https://lore.kernel.org/linux-wireless/20261221064618.29704-1-jeremy.fareau@gmail.com/
v1: https://lore.kernel.org/linux-wireless/20261007091225.413-1-jeremy.fareau@gmail.com/

 drivers/net/wireless/realtek/rtw88/mac80211.c | 19 +++++++++++++++++++
 drivers/net/wireless/realtek/rtw88/main.h     |  1 +
 2 files changed, 20 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/mac80211.c b/drivers/net/wireless/realtek/rtw88/mac80211.c
index 0349fc5bc5cd..4f80557865fa 100644
--- a/drivers/net/wireless/realtek/rtw88/mac80211.c
+++ b/drivers/net/wireless/realtek/rtw88/mac80211.c
@@ -110,6 +110,19 @@ static int rtw_ops_config(struct ieee80211_hw *hw, int radio_idx, u32 changed)
 		}
 	}
 
+	/* power_on() resets REG_RXFLTMAP1, and mac80211 skips
+	 * configure_filter() when the filter flags are unchanged, so
+	 * restore the control frame filter here.
+	 */
+	if (changed & IEEE80211_CONF_CHANGE_MONITOR &&
+	    test_bit(RTW_FLAG_POWERON, rtwdev->flags)) {
+		if (hw->conf.flags & IEEE80211_CONF_MONITOR &&
+		    test_bit(RTW_FLAG_FIF_CONTROL, rtwdev->flags))
+			rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
+		else
+			rtw_write16(rtwdev, REG_RXFLTMAP1, rtwdev->hal.rxfltmap1);
+	}
+
 	if ((changed & IEEE80211_CONF_CHANGE_IDLE) &&
 	    (hw->conf.flags & IEEE80211_CONF_IDLE) &&
 	    !test_bit(RTW_FLAG_SCANNING, rtwdev->flags))
@@ -310,6 +323,12 @@ static void rtw_ops_configure_filter(struct ieee80211_hw *hw,
 
 	rtw_leave_lps_deep(rtwdev);
 
+	/* rtw_ops_config() needs it to tell whether control frames are
+	 * wanted, after the chip has been powered on again
+	 */
+	assign_bit(RTW_FLAG_FIF_CONTROL, rtwdev->flags,
+		   *new_flags & FIF_CONTROL);
+
 	if (changed_flags & FIF_CONTROL) {
 		if (*new_flags & FIF_CONTROL)
 			rtw_write16(rtwdev, REG_RXFLTMAP1, 0xffff);
diff --git a/drivers/net/wireless/realtek/rtw88/main.h b/drivers/net/wireless/realtek/rtw88/main.h
index f10733ddfd76..7d6a03c67493 100644
--- a/drivers/net/wireless/realtek/rtw88/main.h
+++ b/drivers/net/wireless/realtek/rtw88/main.h
@@ -379,6 +379,7 @@ enum rtw_flags {
 	RTW_FLAG_RESTART_TRIGGERING,
 	RTW_FLAG_FORCE_LOWEST_RATE,
 	RTW_FLAG_SWITCHING_USB_MODE,
+	RTW_FLAG_FIF_CONTROL,
 
 	NUM_OF_RTW_FLAGS,
 };
-- 
2.56.1

