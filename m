Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073893;
	b=sfltOnO5gQWK/WUVY80pzsgD3bqYB4i7M0HZEGpChJRFqOEQPHUjyUD6ed4W7bxONVrR
	 vi3CUZcQbkGpmJbg17VP1+txh1PYfvpfL6x9x4Lf339MvNIuDFb8flMNrMjAF6NVaq0eB
	 lsknib+IDFSwg9iKYWnkXNs50wn67uMZIGp8e42EbeTs/Wp0iDOgA3B4Tj8ow+xBGdz1c
	 fq989DZOlH6ia8HxHGjys+sIJny0yT+DfDhMPKHiHqYL+AEy6lAULrlbWrhr/nkezd4Du
	 ifQKg29BJY7jJ8lQuIwmVBvlPa5P0sAmgOxAfKHxoMUGleF+8iFmhqBOl92ZYkMGObw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
	b=bDW5DD+p1TCuPXGRTu5YKBXOTsb0DXYNoeAglQk0Zjje4t9wqw9b6hkkltWjHkq0xUGu
	 2MszoxFT/OEmsg0eBXn4rlGJl6MqGtRHyz5OYvvnDFCCPVit/H3x1egmau4LHaMF9fi5I
	 7P8LPYcWhX7p87NWevqz9zjpA/HsT9OyXbvpzi3Hzdv/DjNOsfK9R90EVjZUwlVaE8rNX
	 1xXn8RGxY1eZpuq2WoZ0Bh2QIdwBf3MFyxlCzozCRN9eMQeXvyVHPf0ZzWxx917Eaix1E
	 3x6Zkv4sMWnCMto10RLRpIsIUrBVk0F3QqKhAUMzrqOdp+66RJ77qKucig3CVgOiECg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSLsxOeT;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C521606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 21:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C521606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZSLsxOeT
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15dd124bbe7so18408568c88.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 13:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796073893; x=1796678693; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
        b=ZSLsxOeTW7pua5iM8j8HI4DnAJ0IlcmYNhKtbelPizbxyVcle/edbzZe3hh/E7nlSY
         XqCuSe5ZEOUKwAE+wRAcWNkS1/scm+S5O/ZjJcilWFfG9q8FEJ+UpOQ60Chh+8gETnCQ
         5O5TmoEzCzyTAecBfv5AyVsaCqd3nCt9LLbV8Hl2WRcuA9q7+BaRonNXv5i1hxBQevGI
         +fPx/DVOVhkiJjjvLxNqIANZB1sa4G5OBq7dIZfr5UQISogOfx+CZSTVzM+7MYfG22W3
         ji0w5Ylm/vqu1mlD+WzNvpkR7NLy3PX/zfrcYCwg4NdvVkKZ7pGnY1Iy56rOP4EGvrMb
         adCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796073893; x=1796678693;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dpWvjpsTgiiDBHCniPsnwJWvnAw0y6b3YixCQH3a0zs=;
        b=etnLcTCdDCuIPxt0kf67zWld00Fyi17bZwiLxxjt2JrvnJ4YMPZipEzX9KlHV6ih2s
         icgpV65NytwODeXrP9n4tFSj3AIOwDFeN7GyKO/DJgVC5uu6syvKuLQmI3/S6QyFbuAr
         0D4xCiABaH+wEJvVN3avU0Do1NqvIDNlN1CiLjWFqD7jswDhXDs4MbQJ2IouGpfXnHwr
         jtaOf5jFYSNlzVG5gvLKFozxB2cV/KZXzDO6EPBuB+R+n+l6/0SK9lOxN4OyYvtUvVH3
         /TRuN4Mnnw0J4n0dX9ARttqo/Q5sLbAodL9NRCTC2TkrCdFZf2u//AMMnhvkfZeLitVk
         qE4g==
X-Forwarded-Encrypted: i=1; AL+hErHVoBG7rQIOvnEyhFn11XZ3xaGOLZdtYyHjDI4yv90jFPzBv7wio8Ah0SEAecOyrNoZB0t8OnU=@vger.kernel.org
X-Gm-Message-State: APuU4Z84fTL+ynBx21QHrOEVGu+73OaIpDJLwAPdxALzDc/2wGX/F8xs
	qiAO5miDFSynDzjHoTvJiOow7IEcXe1xIUfDBbqPc+KiGI94+SMl8Gge
X-Gm-Gg: AZFdTZevedkY8xQpndhczf1afHsP9oluchZ9UfmyESApzXIPkyntvKXDV9pSCIOvRiP
	cv22AmyCDavgz2xlg29kbMyP1jGw+aYtiGMaI3SXroLRQYlYU3pi8/3cl9L17/UfyIwt4yU1hCX
	FFeASLPkD5SZqwteLxo8dxH9ThoMPjLrmaqCn5jNIDgQctaljz6NyM3znrgGqSBPXEM+/g/v3sN
	BfLjNXuQmgsT0ZCf1yvnXJDFcV6Y9S4suaW3RueZuAsu4rNcFFNoO+yvFENl7JXsDpCCtMSs0G1
	EaV9RDUvOzwPgM9I3ehWFzhzIOH9PmSMcJeEamKHxvaBaf9sJRG0aT0p1dSwrmkjQ9jzePr7c6B
	rgyA0o2gj0guSrL04cmQZWwvLr42hElZwAF4rytPGeqwGjshUHKV/kubZ9+2PtKuqwwKX58O55v
	WpdbS8O6zVESe0OOpxzz9GpAhLbJHsGu/CNc4yZRjsngoeov78cXLWWHMURg/NUV7VUyK7BYTwe
	SjiekAEOnU52uBSP/DqMQIKFlja3ozvrlh2pmmjuPCUCTFfS5LCtwvYp3goCbWo1/nVtiIAJK9D
	8775UZ+gHt8eA1dn5HYDE3XZA/GIk39qsV/Bmv4nO4kLUdR9
X-Received: by 2002:a05:701a:8148:20b0:196:e2d0:129 with SMTP id a92af1059eb24-1b55682362fmr32781940c88.2.1796073892575;
        Mon, 30 Nov 2026 13:24:52 -0800 (PST)
Received: from Mac.lan ([2409:40d2:2011:872e:149d:8a23:4a2a:c3f])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm98505452c88.5.2026.11.30.13.24.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 13:24:52 -0800 (PST)
From: Tanuj Sharma <ertanuj96@gmail.com>
To: arend.vanspriel@broadcom.com
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH] wifi: brcmfmac: clamp SSID_len to IEEE80211_MAX_SSID_LEN in BSS comparison
Date: Tue,  1 Dec 2026 02:54:46 +0530
Message-ID: <20261130212446.85622-1-ertanuj96@gmail.com>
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

In brcmf_compare_update_same_bss(), the firmware-provided SSID_len
field (u8, range 0-255) is used as the length argument to memcmp on
the 32-byte SSID buffer without validation. When SSID_len exceeds
IEEE80211_MAX_SSID_LEN (32), memcmp reads up to 223 bytes past the
SSID buffer from both the incoming BSS info and the cached BSS entry.

Add a check rejecting BSS entries where either SSID_len exceeds
IEEE80211_MAX_SSID_LEN.

Fixes: 89286dc94520 ("brcmfmac: Update connect setup/handling routines for multiple bss.")
Cc: stable@vger.kernel.org
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
---
 drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
index 7573171..fd09c27 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c
@@ -3619,6 +3619,10 @@ brcmf_compare_update_same_bss(struct brcmf_cfg80211_info *cfg,
 	ch_bss_info_le.chspec = le16_to_cpu(bss_info_le->chanspec);
 	cfg->d11inf.decchspec(&ch_bss_info_le);
 
+	if (bss_info_le->SSID_len > IEEE80211_MAX_SSID_LEN ||
+	    bss->SSID_len > IEEE80211_MAX_SSID_LEN)
+		return false;
+
 	if (!memcmp(&bss_info_le->BSSID, &bss->BSSID, ETH_ALEN) &&
 		ch_bss.band == ch_bss_info_le.band &&
 		bss_info_le->SSID_len == bss->SSID_len &&
-- 
2.43.0

