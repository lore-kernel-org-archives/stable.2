Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040984;
	b=w9uwAMvNU+RR5Vpik80N2eISFT7oIDjjn2B44p/5PkrVKULybqzEcOHCI+6YTAou/0Xq
	 D6/QNkdi+3GevQ3yzaLHWWqU4O1S6yUlCUtY5t2nedryiz1xXEpytR6UKL5uCsnLxVoVh
	 iLaFSWAqElsbh+fYGMCUNjGPKGKn+wKqWiNh2mIA/euUBGSnyNvV9P0I3xaWSE/O3pGlL
	 Z3mdVrN80EjN5Kpk66kFHu7F2aObAMYi5VOVRPvu89ldfHoktmlaitgsPfY+987HfctX2
	 mfcRlfyDHr9CTK+f7lzGhA78k27CSBgijbUO7K1kzxt75M+akhUiTZHfN9rgS/jkB2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FzgmLTIDCdQgR5qNtgslCf7prHtVTfi+PO51hiX84Ag=;
	b=bLVjBepFE1AkOZMber6EsDphr121BcM1Jn57oW30LnJApXpG6t6LW96Zp3+1t07Csxur
	 yjXrsQSuwR72LWxQgTfL6Ox8vHHZzyy2tnoODXZ+WsTYMuB78jzszlEFPxSr65n+dxxag
	 rO+H9iAweI2G40WOMDL9PJJ5xokwzjbPROXuXAH3IdG44l+3ckZ02iY6aMpe9Yh4LEB8L
	 asyAj9Fo+oqM4We+0W9F1SuEkzGSxTjjA/tOEpdXTOXpfLWW3GF40XGekm54DF2KGcVgx
	 hx92vAIZQKBIVGMSk3V7U6/3O45wcnZ1bw3B4BWII3CwIdvystHAWyvWtSxicIlhwuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iOTrRRXx;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B36606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:16:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B36606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iOTrRRXx
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so132291805e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 04:16:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040983; x=1796645783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FzgmLTIDCdQgR5qNtgslCf7prHtVTfi+PO51hiX84Ag=;
        b=iOTrRRXxtdHRIVE8F3AXwEuTQxeFLNjI0CwzTN+Ri7j7Y1XxQ47y8yM+0D006iV1Bh
         kYXdUwaPbIuFkuO+cQ8hZdix1b8iHmgu03WGt8DO9FKURKhuKnYbLCNzjtv61qpbGEf9
         5aTI32rBj8ZHmlIzsFYKiWdWZi1TcqBRfvjHHUSb13ZeuOgJ0G47M9sff9MQnWIaVIsx
         5v8QWGfaZmSYBVtSLGKcJb3PYuGDvl4Dayqtf51v5D8E9ydFxbzy8O7ICFb7weU77Gza
         YvPpPx/4lqeLijt6s0GImig97e3tuLX+FgtSslZO+9SfJf5H2RdLUHc+KPS0x3KN9O0r
         OilQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040983; x=1796645783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FzgmLTIDCdQgR5qNtgslCf7prHtVTfi+PO51hiX84Ag=;
        b=OX3DIFHA92wMpv/dlXRDGvvRbqgnALX9LvnOxuKTqByxuLsRYRZqI23/0YU90LzS8i
         Az6Q0Zew8EmQP/WMtLFnTlhP8mxPYb29E9AUn/KYdWOqj7odHhSRnyvUvEP2NGlJOglP
         krZhG2pDtCt10xpxcR4wXhFsq65YhM6d+yxOqH48gx+407NTB22wGIVBeLdVimg8Ps1N
         4ohePB67spr7VjGoqpnVt+Nhc/lrJoyo8rsjagj4AUJ80WUUQNC9dJm1mfGttQdkOwEu
         YOD+o78h6rvTJKHLYXVFzIQXhjWM8hvTf7d3BAVpvzc65JWlZQZ6UeWlUhNi6qMO1eVA
         xB5g==
X-Forwarded-Encrypted: i=1; AL+hErEsZK4UHCCNzU8JrKfXKwXTw4dJkvJMDxmEut9UhuFY80CbBZKDTMMNAztdET5d1OwpIrNaGKg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/IhGfEKdKK35pOqo4LgqR28jz95lF/iFnrpRZksoJZBSQ1GhTD
	K/nf3Z5rmXYPFmLTdlez+tMD5HGQuEFJ8ntHM2QA/jOqDDsEgTwBjmof
X-Gm-Gg: AZFdTZe3xTy7lEUl9sMat+tHNLZwV9E/TJ1VdX/3FpO4FTq8qXbIqvNspcnv6CrpF2E
	7Oz5oZGeAizrNiYX4Xtyq3Ltca0VJRhJOLoKsbMs323BAlZelsLS+21ud1WuC59W2EHEJfHzmo/
	LU0HClpCLNaJW86i2cuUpZk1fFkPuzVDDUopIcPDv+PYL6CpNz8v+Dju/gHTfysPlobikWlQTZx
	UwSOpk+f6O9G2HyIKa9k+kBmt3ILYk6V23uEbrcvyNQVLC1YHN+juBBNF+9xRJZNO9tglfh+Jpj
	hbFjs3Xw/8PvLhGiPXC7nArpuc9YB6NXAnCXquNTR3t/DhhJUs2gLQHclaIrvX1pGZDGtDg3vWO
	jHkDOQAw/sdrnz0EkcnuSSDNteUe6EHufbC4v/7yjZ2WciAQ9lP0LkZSEyjZ6b5UsUiZZLVAqMz
	RJV1NMblEVmYA7U9dIZ7D2bbiEr7mHY+7cgQA4jgPRBgnnu1U7ltsYbZYWCfeGDPvFL5Ft+Ysa3
	ojhqN0E49Cj5bmZmlkghLf5wrqI5jgst8yY1sJTWCekbp1U5Aa338afQojaphqlmjq7MFicMIL+
	anohfq+BDORhl8MukqVZPNbITKvv39t2f5YW1EyMMdroFm/f3ugn+rWFucyKU7e4z9SN5MKraU4
	Xu7OZaEP7gseAZvn1eG2cHchPH0mA++AV7Iull8boH8sOlat+tRShTOf3EWHjeIFZgshKJjoWGV
	gLrxpoO+S2a0YzUzDnUNg7dEVxwr7iK+kV2cAY6ZgOd1z2a0QPwYm4
X-Received: by 2002:a05:600c:c086:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bbab2c6d69mr216317565e9.8.1796040982693;
        Mon, 30 Nov 2026 04:16:22 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1080-8fd8-c252-0ba8.ipv6.o2.cz. [2a00:1028:8388:a84e:1080:8fd8:c252:ba8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm493588985e9.7.2026.11.30.04.16.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 04:16:22 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath6kl: set the permanent MAC address of the wiphy
Date: Mon, 30 Nov 2026 13:16:20 +0100
Message-ID: <20261130121620.27137-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ath6kl never sets wiphy->perm_addr. /sys/class/ieee80211/phyN/macaddress
then reads 00:00:00:00:00:00, while the netdev has the address the
firmware reported. User space that takes interface addresses from the
phy gets the zero address. OpenWrt does this for its access points,
and ath6kl cannot change the address of its netdev afterwards.

Copy the address from the ready event into wiphy->perm_addr before the
wiphy is registered. ath6kl_init_hw_start() waits for that event, so
the address is known by then.

Fixes: bdcd81707973 ("Add ath6kl cleaned up driver")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
On a Xiaomi AIoT AC2350 (AR6006 hw1.1 on USB, with the pending AR6006
series), /sys/class/ieee80211/phyN/macaddress read 00:00:00:00:00:00
before this patch and the address of the netdev after it.

 drivers/net/wireless/ath/ath6kl/cfg80211.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index c91560d55..6dea62238 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -3999,6 +3999,8 @@ int ath6kl_cfg80211_init(struct ath6kl *ar)
 		NL80211_PROBE_RESP_OFFLOAD_SUPPORT_WPS2 |
 		NL80211_PROBE_RESP_OFFLOAD_SUPPORT_P2P;
 
+	memcpy(wiphy->perm_addr, ar->mac_addr, ETH_ALEN);
+
 	ret = wiphy_register(wiphy);
 	if (ret < 0) {
 		ath6kl_err("couldn't register wiphy device\n");
-- 
2.54.0 (Apple Git-157)

