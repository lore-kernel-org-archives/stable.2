Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798221223;
	b=2F2Si4V60xGAW6NJTUmwHvMy0Vrw53Y6t52n998ePJwKblShf9RTgEgDICXt26JtlOyF
	 NBW+ktSSkgFJkeXaVLsQ+syWAife4trQlPxnouwPSq9UCBY6RKpDqIUfRoIPjXxfd1Rk7
	 opuYc92+ia6n9TM2kHDUZMAhlbFa3BlLclXvG1dsY4upHeuOOPL/s6hmkthCsu76oT4iM
	 0Ey6jhlGColu51NqS3MIuuQPFiT8EgPYWBtzubCYQJ79xwg8hIQWgUboOgU9FUgfxhewC
	 8b7TOTzEB6gEcJRfhim2IpOpevd9i14/j1icRIO/vvzSUIb57cQvEzeJAjmCB2HpryQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+yeWqmh6t10waNFN11EKxgsn248oNR7761RCGQtw+AI=;
	b=NNSX1oPcBqFo1cVniSS7oU8i1yqtu8pZ5ofcU+lFVi4Fds7vPm/pRNQxGrmLvg4Tysn8
	 U3rNmN+odPNgw/y3Mpo/QRRA+jYkzDUEH6Rsl7lip3Z0B+7SHFRaSkETC1SX0R7kFUV9z
	 YFyDhI17SFCxo4v7HcnY1tutG8QRU/iKXMwyFucRKxltFXnT/m7koIgaQLovmw5X6Pg+6
	 +MJ7wggftEYEB6hzI5w8bdmEmWrridxb8vKewRFNaTog9YBDwAYYAB19s5VDoUnslkEQo
	 A2A2FiKzAHVaJg4o32t0Tg+NufyWJ7FNjhCKk8An+9Kjw5fh7p60bJlULPTQZhJeE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPp3s0QY;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D395C606A322
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D395C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DPp3s0QY
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-93a40a9a01aso501283785a.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221222; x=1798826022; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+yeWqmh6t10waNFN11EKxgsn248oNR7761RCGQtw+AI=;
        b=DPp3s0QYvD1geNxUkCj/mi85qCtgTmUDmYbVmLSEN5ivE98D05K0DEMLM1Valw8EGY
         wwGjadTsvIXx/Xejr04BPZ/KU/x+9iBkPoDQ67FNCPc1m9QcJ1j66E/pSjDMi/qxDDyR
         Dj6OfK1uf+2zSsU7mMogO7kLfGOK9ZhZRbQl4EVSiXOPs6BRUpySnbMT9e20tkBlXfjv
         UDri6+q1c2W1zgU/BkkMAGSy9E8lyVpLZcBKcHaL39ElsChQZHXkSjjPnFJr9Hpwc+YD
         FRfOjdIMf6UeueEib4ezjRODqL4afcEByN+sVQpBN6q5aFmVZWD+/WmJKF/O0nX0P8K/
         l90w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221222; x=1798826022;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+yeWqmh6t10waNFN11EKxgsn248oNR7761RCGQtw+AI=;
        b=ZVVhYV87T37D5T/gPzthHGqXfHmE61tsftj1rVfj6l8Z9GLkRClFQcGDwRkEflwEhH
         5NL+FTZBea64Kq5MGLmJXPSWZx9sYPOSN914zD19mwsFESKjv+SE/hcEsJ6w2CCe3N3R
         DoQb/8v8L2tX62gvcgbbCvdbXufPJP2Z0sd87JUzx2LO3FCImcRCay/CtMy0q0nwGX2d
         ssT8uksa65Zi8GmNY43ARapJM5JNwk955xpPDlHSyP8Vt5FbV0Pbhs29gt+r12JrNGYD
         yHUJseoTF1kTFda8IWPkipEbJJRXSizb1LMgsyYkrS8pqSqAdZfEGOTk2WKi+6SFzcWi
         KfQg==
X-Forwarded-Encrypted: i=1; AL+hErH0DXzGsM2S9e/5h69jywxS8uqWRtxYf+OnieUWSkl9cszwO+4pIq0ObrCCRI+csz7VXcmXzuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMNKmDiFJiGKm6w0MzfUzocFH5UIxgbFx74l566i0R23WkAVTp
	9fkkmmvheVCMTA2V95Qaq0fzpV/yCQRJIdEe0QDhHgKhe2E8qGhfDBGyOMit7w==
X-Gm-Gg: AZFdTZeDFtcF7IdjQs2fbvl7fTQ/9muqXHSlfscygtyzzRpPD5vzvox0t8QWNDmwkB1
	aED300xPTWjMyIYTBD+CtUdTyFTLLlHrgAvR4gTZSXqwKN+yt2omypLcghhD6+TqUD6IoobsSL6
	cn8X1292EScSrPQ4xy76EpI9YW+0VeUGVh41lKT4SuALTtaP7zFF/8vGqJ9cy12pito+UC2yD6r
	s4WFuCPc6kpElk97bEgkoxuuj9hP6RHEFlgJgjmUSYKajKu5cRBjLfTn6cXkEDVYC2fDGK9TMAl
	Ru5d0ljXFZLDOgEX2Gmz17UI2fzRtXpFo/84AkOiplJ0gZhGiM9vpAdvd3G98mPnkLmWc6Z5YvT
	z0dzLp1LsF/XFAwecx2zIPFBcUNQKII8AwBxnAPpsZvRWa0JLPdlEVD8sPPj/PwDj+SYaPxmGKm
	vAx3pLrGSowe8Cttv3bMNQU8am2/5yQQASMNoZf14lq+LikkFKEoqvo+2GmZXbYcbv96uWnjNDG
	znzP2wxolpvMAini1TvbkqYFmRm5CVP7IQOxxW18RB09TPZ5dQnrOq8hTzEYbkVkBJv79mii03z
	eaa1bgLG8/AO+dMNjZhKhqiCJzaVWCFKIc3jR0RKtQa8Nn+fdbyRFdmWTgov9TwmFa+gO3oyCqy
	lO/CSRtYG/SR/v/Bxnwaw4YbGT7PbTIBTGNOOfVH1fkbEVMrIqzlHTSjRnUw2NzI/MNvOdYgi7T
	VEv52do0XVr9YAXPrf08/+sZby
X-Received: by 2002:a05:6214:e8b:b0:926:4a0a:95fc with SMTP id 6a1803df08f44-9264a0a996emr201390196d6.19.1798221221795;
        Fri, 25 Dec 2026 09:53:41 -0800 (PST)
Received: from localhost.localdomain ([172.58.126.79])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249eee1920sm104564436d6.1.2026.12.25.09.53.40
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 09:53:41 -0800 (PST)
From: Dongwon Shin <dongwon.shin@gmail.com>
X-Google-Original-From: Dongwon Shin <Dongwon.Shin@gmail.com>
To: Ping-Ke Shih <pkshih@realtek.com>
Cc: linux-wireless@vger.kernel.org,
	Dongwon Shin <Dongwon.Shin@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH rtw-next 3/3] wifi: rtlwifi: rtl8192ee: do not leave the last received frame in the ring
Date: Fri, 25 Dec 2026 12:53:33 -0500
Message-ID: <20261225175333.40665-4-Dongwon.Shin@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
References: <20261225175333.40665-1-Dongwon.Shin@gmail.com>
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

rtl92ee_rx_desc_buff_remained_cnt() returns the number of received frames
that wait in the RX ring. It uses calc_fifo_space(), which returns the
number of free slots of a ring and therefore one less. So the newest frame
stays in the ring until another one arrives.

With little traffic this delays every frame. On an RTL8192ER access point
the driver index in register 0x3b4 was never level with the device index
in 77000 samples, and frames waited for up to 43 ms.

Use the difference of the two indexes, as the driver did before the commit
below. The newest frame is now read right after the device has moved its
index, so this depends on the previous two patches, which make sure that
the descriptor is complete by then.

The problem was found and the patch was written with an AI assistant
(Claude Opus 5.6).

Fixes: 6d4beca37752 ("rtlwifi: rtl8192ee: Fix problems with calculating free space in FIFO")
Cc: stable@vger.kernel.org
Signed-off-by: Dongwon Shin <Dongwon.Shin@gmail.com>
---
 drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
index 8b92c8284..47d9ba49f 100644
--- a/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
+++ b/drivers/net/wireless/realtek/rtlwifi/rtl8192ee/trx.c
@@ -474,8 +474,9 @@ u16 rtl92ee_rx_desc_buff_remained_cnt(struct ieee80211_hw *hw, u8 queue_index)
 	if (!start_rx)
 		return 0;
 
-	remind_cnt = calc_fifo_space(read_point, write_point,
-				     RTL_PCI_MAX_RX_COUNT);
+	/* Number of received frames, not of free slots */
+	remind_cnt = (read_point + RTL_PCI_MAX_RX_COUNT - write_point) %
+		     RTL_PCI_MAX_RX_COUNT;
 
 	if (remind_cnt == 0)
 		return 0;
-- 
2.53.0

