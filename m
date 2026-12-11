Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796953733;
	b=E08rQpG91EP9/ZKLXTpSm0m22gxdicTDgrQbOV0Shno31ip0V/jkguJzFvCadJwcT5gf
	 T/d5tU/8wy6VffTtHHznZZnw9JWHThDMdfiTJvSz5Iqve1ejkUDY4EiAJf9B049uBE/xH
	 diYrjXK5YxdRa1VvIrORki9jGsSm2xM88F7YUkQ9mt009V21DLD89Mg5tjX0oFe3Tc2k7
	 BTqZAnW+Kg+tnuPLENwWMg2Xz+dG2oXtNxQE6GgQLeTe+CbZiHWT7bQwK0vIVn3YPG8+A
	 cAb5JpKEc1Q7JzT15LOd9Bu/9tbG72hesOHNnl1+P0Q4LZkbefMNnZyLT+FZbXMs2tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796953733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P1YBFHx59LxXaJdWsd0LkqKvqKifH2VVIdQpzXQUGa4=;
	b=QB+103d138fl0l/L5+u+Kool1R2Nx5NsNxM09aH83yNJte5nhtwmzAbtNxe0L0wJFpNM
	 9EtsvFS3YIXK2p8qi9jXNVX55+d4BvKGl/zyrQuYmSVMn2TPfbtfnT3l60fAkWHCvnITO
	 OSbCD9l7GVI5Edyy1pg8NdFvv6jx/1nUAex7bpUSlKVbtKHHXPhirOahgnBtq2XnBiB7/
	 ryMZkgGjwcVlgyEF9bWP2sDez/zSoekkK2GYMKaGIB6ic53+016vdaWTVjYiuVOw7Ekby
	 CgWRZlVZyqRGpjjubgEJ/Vyw99JC3B00kdRto/kdgaumRhm1gf27tB0vpOtfp8gTkhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DY5lWy2e;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC52606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 01:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FC52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DY5lWy2e
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so179263eec.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 17:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796953732; x=1797558532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=P1YBFHx59LxXaJdWsd0LkqKvqKifH2VVIdQpzXQUGa4=;
        b=DY5lWy2eYmc/esYg9XdUcEHqpvJ605RQdAS/c7ax2Yx/gtblnGwWOre7y1UbDQud3q
         4V0pxiI/97QDQlbI57GRKnv3Lda8RqmtpZhr0/HmPIiLpigFXnawca7c3CEUumGCOfK6
         Vaw2mwIQDGi6uZuLeA6n+v6LdVZ6xlGBPSYDIVmGjyUi1mq1s244SqXafNTFHoU/aCr1
         fVXmc9Y2wM7M5PntKiTvhkiuLAAL8P7RioJtQOcRCTUAOlUyE4VhWutJUffjF+K6glFe
         HEn699Gh+uuEWUi0b48jwQ35/LlkJ3A42GJSmwi58TtaXsZD9r28Smn6DAr7iNlPxCMu
         NUTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796953732; x=1797558532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=P1YBFHx59LxXaJdWsd0LkqKvqKifH2VVIdQpzXQUGa4=;
        b=Qi6qVYmPJhfxysAiJ03EvgXjr5dTur9zGmYgbNyPf42gj64Lm+Dw6vn9dASMWhNv0+
         mLApOiCoazcjO43cCzU4knYzRl4h2HmPfaRwZ6mVW1EqFDzWkPMr6yNcADEIEsfZ7jsM
         pLkAvDboYp1UAgt7Jy99GBgN25oYIXgF2hJmWimj/LOiCw2pzv2XRjgN3XmPIwS0sia3
         zvQ2BlIuBOwTHmHe/WZGwa5TL0JEzLM0Lkle427dbJJRySWMv7kePDTaWqBtCuI2uj41
         FiFkckvH3Nsk6/Q/l8f+m+OU6HMZMgdLRHiDzTwScU9tsvT0jHnucoCpfDq/h9opHutZ
         glQg==
X-Forwarded-Encrypted: i=1; AL+hErHRs7bHGThnirwHM3uz0D1qvYKLaau40rMqcx0UD9uq2NdOrv/bZ2RBiIpBfacUMLztxTSOUYE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlIqfojX945MTxVbyO54Wn9jfUBI0uT7GC7PgOcfiy7mp7a2dz
	Nu/+A7D3RFpaArgx6FaRlMwY1Wj5mwd4RoRoV+tQGyI9HuS2yi2udGme
X-Gm-Gg: AZFdTZd6/AyJN29qaEIs6cGgksK8Lk8vM/Cfhwy/G7jZ9bi3JKOF96k76jD/4fzrsRK
	/VKQbcrTY2j8n0rYxS7FjBKV+NmYJCqj72b9/VTnjau2WQKftseCxHuGJn4UAGUyaJz0y2FvzOh
	Y1fJJaKFrT6w/MwCYt1FRY7snJwns5J6XSH2arbS8nsCTHWzYcjsiUDMkjsAMLt6HR7ZdkGSMf8
	4VveU0EH6GbS7ir9ltJXuI307Yzd3va1WhOPuyd1sHgYtkt1B++2dBgYnWVRgjnValiu5zFXIgO
	5eUitvhrPWgTilvBVYrFyM72W8onUYZ1VYUDyrI9LEtUu8UHZbbMJZ31zpX6uIPqb0n6J4+OZPw
	3xLUBr4mZ1EHtEczBW3psh8FttPT9+Feu3QcKFwtP9wOz7kNhCe4aT15jfU6bXDej1ZH/1atw58
	BiEXPDrDAvr+9q4604Fgc8GBsEv/pW1kPnxcyaQrvXms3fOQZGDG3UxBr+QriObq/0E5QYCCtRR
	hI09vl+bX0rB6xAvFh+DYOYUnjsHdJ51Qakt0+cxHOo5bWZZS4dYVG8wmKaD+VvKA+KGPhdmPPd
	iqnJYWyr97NTtgelAn6YkLu8ZE84iNUE4rTd
X-Received: by 2002:a05:693c:63d6:b0:386:ab85:a011 with SMTP id 5a478bee46e88-389e7b09327mr100277eec.27.1796953731975;
        Thu, 10 Dec 2026 17:48:51 -0800 (PST)
Received: from yyh-VMware20-1.lan ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e77bd117sm463190eec.26.2026.12.10.17.48.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:48:51 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH wireless] wifi: mac80211: validate retry limits before driver callbacks
Date: Thu, 10 Dec 2026 17:48:47 -0800
Message-ID: <20261211014847.2956428-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ieee80211_set_wiphy_params() invokes drv_set_frag_threshold(),
drv_set_coverage_class(), and drv_set_rts_threshold() before validating
wiphy->retry_short and wiphy->retry_long against IEEE80211_MAX_TX_RETRY.
A single SET_WIPHY request carrying both an RTS threshold and an
out-of-range retry limit can therefore reprogram driver and firmware
state and then return -EINVAL, causing cfg80211 to roll back its cached
thresholds while the driver retains the new value.

Validate retry_short and retry_long up front before invoking any driver
callbacks.

Fixes: 8bc83c24638b ("mac80211: support VHT rates in TX info")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
 net/mac80211/cfg.c | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 9608c07bc..493628632 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -3959,6 +3959,13 @@ static int ieee80211_set_wiphy_params(struct wiphy *wiphy, int radio_idx,
 	struct ieee80211_local *local = wiphy_priv(wiphy);
 	int err;
 
+	if ((changed & WIPHY_PARAM_RETRY_SHORT) &&
+	    wiphy->retry_short > IEEE80211_MAX_TX_RETRY)
+		return -EINVAL;
+	if ((changed & WIPHY_PARAM_RETRY_LONG) &&
+	    wiphy->retry_long > IEEE80211_MAX_TX_RETRY)
+		return -EINVAL;
+
 	if (changed & WIPHY_PARAM_FRAG_THRESHOLD) {
 		ieee80211_check_fast_xmit_all(local);
 
@@ -3999,16 +4006,10 @@ static int ieee80211_set_wiphy_params(struct wiphy *wiphy, int radio_idx,
 			return err;
 	}
 
-	if (changed & WIPHY_PARAM_RETRY_SHORT) {
-		if (wiphy->retry_short > IEEE80211_MAX_TX_RETRY)
-			return -EINVAL;
+	if (changed & WIPHY_PARAM_RETRY_SHORT)
 		local->hw.conf.short_frame_max_tx_count = wiphy->retry_short;
-	}
-	if (changed & WIPHY_PARAM_RETRY_LONG) {
-		if (wiphy->retry_long > IEEE80211_MAX_TX_RETRY)
-			return -EINVAL;
+	if (changed & WIPHY_PARAM_RETRY_LONG)
 		local->hw.conf.long_frame_max_tx_count = wiphy->retry_long;
-	}
 	if (changed &
 	    (WIPHY_PARAM_RETRY_SHORT | WIPHY_PARAM_RETRY_LONG))
 		ieee80211_hw_config(local, radio_idx,
-- 
2.43.0

