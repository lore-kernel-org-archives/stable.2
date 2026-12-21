Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835538;
	b=UWEz923Ozx7v61KA8buZSQiubVtYyH7Pa28QVmQgZiY5OjIU9ncAPO4L4FxbRP/7B8oC
	 ls+tCaRuKv2Sg6TAWi56OT2Q+s8ErJzgEtdWixyY+2YeaK/lYzuFo011cd/WS8yrw4IP1
	 n2WP/9b0dfy4yOoNNd8bivSKNysouYI1lMm5X36SfonSi+OU9qrbeSnBHqI9VooCE++Ps
	 ZJd0ikzSR+Oe6+/7SazkCyNjhi6fEXsLesJsE9/puOlz7m1JdhpqvZO3M7bfZ6wa3rDkZ
	 dHBUF9TPmIeMFi8f40VrFj2K8B9NTFgVJWZfqzNDVyDrjIZfTmycSEzPDZtnn9VRh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=3/aO1rNO0xCLmTKyin5ns/xzzBxH9i4hRW75vEHQ6XM=;
	b=gzWaITy9EeuSVjbKZoXGfnvfwPgy1oKJXHdovVEpDjzSKThwoenO3o6OH8Xdyzn3c6MC
	 bAjJ2Af05cF0XoCTG3WTcPNXDD9iEdAExa5X108jAuo6GRCzdrY5MQlKgxplCJ3WLCid2
	 pgbnjMcgfzbm+2Py24ciR8XwINyxoYXA90GdeI5w9lKXvnE/24g97+VyE6XNMMqvmnbni
	 oHVTID+ofj/Cut77YxfZb+jeJNXoyT9kmSGxf0Ded37LlQNcC2o9TG2eYGH3ix1CFVBYX
	 JCXj6nYzbCMHTHA7TWyh3UlJ30IJKv7dda26UkPSItMH/0w0Ztkq3Pc9+jpCveod4iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDh+DGKi;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B840606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:45:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B840606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hDh+DGKi
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so33632725e9.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:45:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797835536; x=1798440336; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3/aO1rNO0xCLmTKyin5ns/xzzBxH9i4hRW75vEHQ6XM=;
        b=hDh+DGKicWRQdfWCJDSfL+FzEVpsbHK5ogeZzXkX0w7EsQtnvGFXO5Ci7ya2xdHkSI
         tKoFtWMbtPDOzaFZS6lQPh97KJstR005PWLatsdOcLwgPvLp7rz+GC4f4eSJRdsc5YR2
         kj/jy6H7ZWH/gdvRFu8jqZCip81J4zYdTNdTUctbL0ywi9r+OKtx663WXiwu6f3aTolK
         6QZO2VTRIKhiq+lVBLKg6l55wf7LhkAppTdlASsdArbeuuzQrgEnNYPtHMcljkI3zAkT
         TNc9rnyrN5rm6wfqQW5X8Y6CQryZrOAb5hd19R9j0b1GiD0MgGA2KjWq9c+IzPEUzXz8
         8Zlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835536; x=1798440336;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3/aO1rNO0xCLmTKyin5ns/xzzBxH9i4hRW75vEHQ6XM=;
        b=avPrft4izfVEVMJJzSwDc6ZK7JuGWT/8hv8xXW8o3oSi3AVbxZHh8TMI/Ghs1dlPHE
         Kz0Y7oi/FJfJm/iTHL747XVlRd5T3z9StjcGCoLUjZGmpIJG+4kfDq0FuRaLCzsixLXq
         LKw4Fiv8a3T92TnFigi8CJnGhtmtUKJ5HHO/DxIjNPOImxRHOHIm7lmYbEvWtTfNHOyh
         NuYTcIJXA7WRy3Srev/sIUlK0dr935egr6poitm7/Ka3vjIEJu+KZ56gHovkiH99+TDc
         0OeX0nAOiIrsZi3SC1gTxt3dT0LB5sD6uHE7101h6rQDIydCuSCiaK3ZYRruM3PlwwZH
         0H9w==
X-Gm-Message-State: AB4q+uEjA7hrmAYzN0eLRX4GkoVcjCROJUKMaPhwaObAdFkaRmqoLA4k
	HP0rQrhYbUtrJTgmKikRTr5m+bl2Au10tFenBecjgwT53o/sgZWSZPAZ
X-Gm-Gg: AZFdTZfcv8qOazPF8yEV9sorP/XfEJISqhi07BMLcoyzj06SUxAUIlu39o42JdvjMCU
	1sh4uKhwczGwn8f99aDygW0nlggEiRoP+s+SroPdnG2+GgypuRTRy03rPTs6k+ZvJ6mYL3qDoOQ
	o7HPZIMxfYvSh2AX0AVmff5XQGKxHpvmqEqSb7tDGF+/7QlWyIp7+8rl8FbpyIy9sT1VjUewyLj
	71vtMga7IRJ+ACTWreo9Oq6Tlg/JEXp0/Vwk8C5LA2/c9c9/9Ywit502egySTLWiqGYE4+shDIj
	5Pof/W7uNI0mGPGJQqzUuH7aeFxshgOXq25VATLHe/nB1jXDCWoYMwITe2qpNrQbxN4k1wyRqWn
	ppiUS2qKrbVBJnvxKPNw4KfXTAcd+9zau4pbwFWDcyPHtGObNRlwPh09fG7RSza9DBjFvhPn+gk
	MPJ60rCAg7fGT+yvlG2W86JWYz8L6LIk6tYjeCOmIFekSA1gbLRGrGSioLRHDtMZUky+58NV8/Z
	z92G7nIAdp7JhmlyPIEfCpG+anEGWBLYX5o4IDB+f0bGsacHQtuF25cWm/1nseNfpYdv+R5pAmT
	UFRnddTtFCUKuBofwwtegSUgWP09Zsf9c0aSwHYjIg2TJCLv9rE=
X-Received: by 2002:a05:600c:601:b0:4bd:b775:74f7 with SMTP id 5b1f17b1804b1-4bdb77577a4mr53138225e9.5.1797835536296;
        Sun, 20 Dec 2026 22:45:36 -0800 (PST)
Received: from Omama.local ([87.70.5.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm225331995e9.2.2026.12.20.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:35 -0800 (PST)
From: Jeremy Fareau <jeremy.fareau@gmail.com>
To: jeremy.fareau@gmail.com
Cc: stable@vger.kernel.org
Subject: [PATCH rtw-next v2] wifi: rtw88: restore the control frame filter after restart in monitor mode
Date: Mon, 21 Dec 2026 08:45:23 +0200
Message-ID: <20261221064523.29243-1-jeremy.fareau@gmail.com>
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

