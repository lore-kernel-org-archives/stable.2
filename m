Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797682924;
	b=O0fkOP/mbRZRneWKwWYWJqFrcRYedQKUe4TRQZM0BphVwXTce8cIKxHo/EnfEa3YOtaI
	 Ytb0D30kw7AKOeaXBhURCZp9lED3Ll4r51Ly3PziBebhqdzGNmT/HBahW2ugwv6RTJ6+7
	 EuUyXQOQm7EydKSTcd5eAqJyAGxmiao2SsQgoiiHp1QXY/LMW0ZydmOsz/DNrfDiw/KA9
	 XsvOf5VKs1s9J9O3carcSpB1Y6Fd2mdMc5rdvgyTAnLQsX+m4rkBql1uqVouw+Gy++Nri
	 ZB9r7sbYv1e2BTP5Gy2xs5Ty+sa1h8stwd1ibTznRcRNt8j0Hn31djQOGDAidpLbZgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797682924;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
	b=r95KUMg6SUmmEWJ7k/awCsoAaKuJ+XP644+irGIjRLyVy4drSE+wzkUvkqWpDW7e3dYB
	 iYN/U6GHCtj059clWvWGqDberQ+dOZSzDYwrU8iynZxndqtgVqnqgP2g6QlB4DYw5OeMW
	 4YcCURsf8LfL/zf7RwFtm6YeAdkZOnrv9p0ozqd3t4RS5QTKaZYrylsuq7s3DtpwP8uOH
	 jpaDEcB2LWyAz5WJK0YunznZ9l2y3qTm9I/oIGCtqtF0D06YQ6tKcTA1B9DPQnKvQlH4Q
	 MTLT5s0Do9zYkD2yEcGBvFakF8tfWsNETvw8CPhBkz+7DWWs+4a/dIMXWs+YUgg3iiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/3Zn2yl";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC4D6606A336
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 12:22:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC4D6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/3Zn2yl
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so16391535e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:22:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797682922; x=1798287722; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
        b=Y/3Zn2ylGkrxLX9mXjsY8bH64kAlHIN5F/uytvThbuSvl2MzoTgSq8YWG8Sn9DjJEo
         SydmwQTlk6uNxyYRQ7y25uNK4J/2Guw07RfJo3mlNdKJ2JaV/hbqcwDcUUk+JwSleAKe
         zA4rA6RIL5NIRlJKeTU0tBaOqnekfIJErX3e5Mbn+jz8zqq8tXrbJfEhgiwSP5pV198o
         0otoGf7vqwilIiUGtoq9wv1O2IgoOBlwEKpd/ChuDeAwzTcAk1rVtVS9rmZAClPz/PTx
         01BOxo+ySjTl5Lo6rXWHvwfj97UDBoMDkgHTqQMM91o0it2/5lkRz86JZ0/BbsDsmXVQ
         u90A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797682922; x=1798287722;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3qlvwBI7p5L5PTbEL9HBnChmDDwu7BnTIuZAlm+vpM=;
        b=Ha4g2TJXrkyFFsq9w+uEV7vfdnbLeCtNmOlW9xpJNsfN4tBvWK03aBaBDnT50vQLT/
         iMB+sxGI3iHYGt/nWv0n+pjAcFSlcOSoX8CZAhVwl5VzK6JMJrury3d7QvWM5JkGUco3
         t+73qP+I23neQCuWevM9wHfYcbH3KNpZNuqg4X8E2c4G3pYRVBL85Pm8Irq0uRNJrtAg
         4rPxhi12xRhWL6rmEwFiBAZnlJqlhgr5m1bagRV7mN2IJVf2cqTB2WeM+AE6w4nWFwY6
         Ifhu5qWPAjUo7jTjrPNorqwsdmaDqPBDtmCETe89LPah4wB4HDvu2/frVD8SHJeTg6Dk
         kBtA==
X-Forwarded-Encrypted: i=1; AL+hErF/kx/DqcylstdZuz6UagpZlavF2Tn3Y3+I4a2xtte3n6HeBVByIVs8RTegdr/62rtjkDEhJVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZt++x85PkNzHHWaSjYD3nnA75SPNoh3Qwo8+2NXS/KYHd+Fvw
	L59QMJ2pzmxyk+KXsWYIeuLudtmgXZsGArtlO74XrYfgGXz/AiG+KLM=
X-Gm-Gg: AZFdTZfot3I4Di7+NV3zRRcUp3+tl0PMWryKCx56mI24RMz0iPj6vC5Zv1+efgr4HQG
	VEe2D1jjUK+70DPQEX6YpbzZU28GLTxos8lGQXAYcVcxxGffxrpWWEq1+yqyjnvInOtr/j9HQmH
	b3txy7wCJDisE8cJVtagEeOT2xUeFdmpij4wFiOrV2WrkxqePq6W4ka4gCE0pMBK4hpXHcFlzEZ
	f+LyA5L9J1kUx7OIHeTkUp3xfPVcgis6PNx9Th4Noq0BQqtLDb2fSUbWbj5vT4x13Y4Xd259mhY
	W29HS+vDjFU2AaA+VBoe3ELqgy7Fl0LcezFKahFGx7+6T6Ir2KyzK79GYOAalQUedaI3yC4HdRW
	F95iLtnCIVIrIPNfoOHYFeUFeyn10brtYslMtFgFgym9032Oi8PY9+qYB+KgkGI6ycBGJC+GEJM
	3UNOByYRr75irc0HswO2TgI60jTiA4cDzV+Y+Jej1PokMS7Ex5cG+tMK2K/KdpTTrBqGhfrJxNf
	YC3kZ71nR+lGEhcldKvRcI5sFb/ppFqNOOOAZQsFzUwm+v+awIVjD71Z/KtOKBpFHnMaS60TZ3C
	kbqn6mAmocs7miO5Mi5RK8c8n59tZab008CnCUFjV1+woEX2NfskKORJjHDVypTRjTCMWOi4YL3
	0qe8wgHIZwYetCem55ULoNSJ3oq35yDboLrXsbalxyH271T0pE0gh1DKOcqjdlPdrlQuhik/IAE
	TBb/F8d99Yd5A=
X-Received: by 2002:a05:600c:3b0e:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bdb2890ba5mr22111785e9.10.1797682922116;
        Sat, 19 Dec 2026 04:22:02 -0800 (PST)
Received: from nn ([2001:1ab8:1003:0:5454:f357:ba89:4e22])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm12213235e9.3.2026.12.19.04.22.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 04:22:01 -0800 (PST)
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
Subject: [PATCH ath-next 6/7] wifi: ath9k: batch the read-modify-writes of a channel change
Date: Sat, 19 Dec 2026 14:21:44 +0200
Message-ID: <20261219122145.2089392-7-nerijus.bendziunas@gmail.com>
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

ar5008_hw_set_delta_slope() and ath9k_hw_start_nfcal() each issue a run
of read-modify-writes on every channel change, and on the USB devices
each REG_RMW is a separate WMI command.

Wrap both runs in the RMW buffer so each goes out as one command. PCI
does not install the buffer callbacks and is unchanged.

Signed-off-by: Nerijus Bendžiūnas <nerijus.bendziunas@gmail.com>
---
 drivers/net/wireless/ath/ath9k/ar5008_phy.c | 2 ++
 drivers/net/wireless/ath/ath9k/calib.c      | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/drivers/net/wireless/ath/ath9k/ar5008_phy.c b/drivers/net/wireless/ath/ath9k/ar5008_phy.c
index 7a45f5f62826..af05dcf95a61 100644
--- a/drivers/net/wireless/ath/ath9k/ar5008_phy.c
+++ b/drivers/net/wireless/ath/ath9k/ar5008_phy.c
@@ -868,6 +868,7 @@ static void ar5008_hw_set_delta_slope(struct ath_hw *ah,
 	ath9k_hw_get_delta_slope_vals(ah, coef_scaled, &ds_coef_man,
 				      &ds_coef_exp);
 
+	ENABLE_REG_RMW_BUFFER(ah);
 	REG_RMW_FIELD(ah, AR_PHY_TIMING3,
 		      AR_PHY_TIMING3_DSC_MAN, ds_coef_man);
 	REG_RMW_FIELD(ah, AR_PHY_TIMING3,
@@ -882,6 +883,7 @@ static void ar5008_hw_set_delta_slope(struct ath_hw *ah,
 		      AR_PHY_HALFGI_DSC_MAN, ds_coef_man);
 	REG_RMW_FIELD(ah, AR_PHY_HALFGI,
 		      AR_PHY_HALFGI_DSC_EXP, ds_coef_exp);
+	REG_RMW_BUFFER_FLUSH(ah);
 }
 
 static bool ar5008_hw_rfbus_req(struct ath_hw *ah)
diff --git a/drivers/net/wireless/ath/ath9k/calib.c b/drivers/net/wireless/ath/ath9k/calib.c
index b4ab85bd7895..73c63ab32d53 100644
--- a/drivers/net/wireless/ath/ath9k/calib.c
+++ b/drivers/net/wireless/ath/ath9k/calib.c
@@ -224,6 +224,7 @@ void ath9k_hw_start_nfcal(struct ath_hw *ah, bool update)
 	if (ah->caldata)
 		set_bit(NFCAL_PENDING, &ah->caldata->cal_flags);
 
+	ENABLE_REG_RMW_BUFFER(ah);
 	REG_SET_BIT(ah, AR_PHY_AGC_CONTROL(ah),
 		    AR_PHY_AGC_CONTROL_ENABLE_NF);
 
@@ -235,6 +236,7 @@ void ath9k_hw_start_nfcal(struct ath_hw *ah, bool update)
 		    AR_PHY_AGC_CONTROL_NO_UPDATE_NF);
 
 	REG_SET_BIT(ah, AR_PHY_AGC_CONTROL(ah), AR_PHY_AGC_CONTROL_NF);
+	REG_RMW_BUFFER_FLUSH(ah);
 }
 
 int ath9k_hw_loadnf(struct ath_hw *ah, struct ath9k_channel *chan)
-- 
2.56.1

