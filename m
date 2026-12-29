Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798512275;
	b=ouiFLpOAeOGKDXMDqrmTCy4COWnjv+deJ1C+7U+xqC/YX1YyUZpZq3Km+7ZzixFmtkPD
	 rPzQBcnFhZU+5GHv3HI/f8QBABos+S+OkwAN4JHjF/l1yctLlE6UU6aVZMCPkt1qZeOmb
	 TQ+/NAR9M7R0GOAQ5mkpy31oR4klXxencLrQiCvuxESEumeYDa8imfW8rPXYpuM6H3kYz
	 5YSxlcHXCYcgT0aqrqdVXTonnu+Yv0qS40H8IQZ+DyrM0VaJ3Pzh8496Gokz9NK3We9Ha
	 76giIiF0VA+fzBlTp8pmkp61j4n0R6/nr+khm8FLqGAS7+jIzyDfuSmbydlSdevHqyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798512275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
	b=H0tlEfguj+A4m5gWj9L/T2CxWtJxG4izFu9v+/i0ZPsSAN5qdA06alZMa5ZgKc7/iehm
	 audECywAltKseyv6nRVbcB+FNCEag06MevXajQT5G5EMt8cwvQSD9bWnwU/KzcIAvwZWo
	 wLKqpC4ZS00DfbQv4FDf1qny1w5Eg5+UXG50zCq7VyiPhxbRwNiQCVb2ELgg5TYEbsx2E
	 cjf76v8L5OQYSdfjTmhlU9B3u9VyKhujMfnG813WUzr0QHRDh40qljlDwhinfm9A8djdi
	 Sde1BY7R1iCAQBsA2a4zFD4CU7bwRJTiEHUemtY+0sM6oF4ai1J+SUb+7gH2T9PjJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgRIi6Rj;
	arc=none smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3877606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:44:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3877606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jgRIi6Rj
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-9851592ada1so1081668241.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798512274; x=1799117074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
        b=jgRIi6RjJk9Q8hWyc0+akyHtg+Oa5gzNh3s30MA9+hvpxl+SjBvJLBzCWn33XHfeyd
         1E0emdFAcQTDTO4TqjkxDVQI+1AhPoF4Cu2QHl8vpSet92dmJMV+go7aeGbT46f7zS8j
         U+fmXRld1MUJN6lnQaFO+wOWyrgE9g1kwLdfNNBFIjwdL45eauwHF7DI9bBQ3IUeJEOk
         Ua8xtiMuReFla0uO82fdnwkroSAUUwZDiqhYiyRC+YMsXL6JvLSl46+V2uh7bMRE6P69
         hOtHDuOkOrVGOOqPnIUV9OBo3Si/YOfJLNKDAtRX80+oNSPcmma1k9rl97wmViiAq1zB
         O4iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798512274; x=1799117074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4S43SXFRPe0BAK7+pHMLuCVMcGoDb8gt43u9EP2U4rQ=;
        b=BA7Ym0gNaZeir2jVyvFpBEzFNOJXmuXmGBhYO8jYVuqMgEMu5CAeNIorTDMcm2kXM4
         Ac6IrPbNj+EiLx2opBSmwofak3zIIaKoO3Gbwy/c+vDHlXPtqPvBGpBnX4jT+VtxE9LC
         uWwSYnbGU2VqQa4vKB0azkCyol4XYxsWz62xbgavKhAlMOMZt+J3gG3XS/NtTMFI8xLa
         voi+oDEQVKLmtsLxwJ+IMBrVwZ926qVj6rj9sgb/fM/bkmvrY6j9KnR9B2jxipXOsNvM
         D+lyhVNB+Zbluu2o5LVBZ+SvR+SlFUWSW5DenPWE9uP5mIAM5zdt20VwuwLBLLwIauRP
         OzDw==
X-Gm-Message-State: AB4q+uECFByE0yc4gbw9fbvjh+PmFNR3L95OVLaNIne0TcI6nvETISp8
	5Hypg+ognQelb2OErANiY2QTV5ZYR+udf64t/BkjVnbP6AGM5qN5IXMbQnqA1fJll3E=
X-Gm-Gg: AZFdTZfUVKv0zX4P6LK59umJ7K4ih44+Np6PeZNOCnUZG7XrWkCarqdyb0yAKg8iqwC
	4I9njKLpOYL0pVJXUDPwLwGtgBeqXPQC7OHjrIWtUnIeqHGQzflvDDMfVDQGwNlAteeEE8pK72x
	BHEsr0SzzM8QOacHScgmMHhnmm3I9pAzSVrrnpJnOBFDHlpBuDa4XjnWYS5FrcbwFHb7gXWwZxD
	7bjR7HQeabh/9HuL1MGRYPXj8EH5C3gS7T4X22lKSMG19ZNQbenheFy1tVuaZk88w6T5BFr3ocd
	f/VAfktC+3P6sdpO8DuopvXVj1pixb4G09LAGWU9bSgXioCsCbjr4oARj4LfERWoh9NVvFvGiph
	5PARa2nOWMZsTdxK53krOv23+/Ad35JRYJ6MZdje9RvYhADP/dl8MM1L28b2CA9QV/Qi8tu9Moc
	Xe+DT0htVQkcMqMwE1+zKcft968UmmdkkvmYznaTt9SExMDGAWmvWHBso2StgZaelfzwVR7nEpm
	66VG4c10HL19ngIX4g2OYMEnVABW9xzDncWeqNk/Jk+/5Yjx10JDE0HtKotwUpjI+/bi6M5NHzJ
	9FZeKymbEvruNaG42YCV4J0vvbmOuYTEVyR8KQhvOIBkhakaSgwVYIqXjKSXnkxt7Wrb5X6vn+c
	LFNB673kk
X-Received: by 2002:a05:6102:5088:b0:7db:1890:ba6b with SMTP id ada2fe7eead31-7ddbffe5467mr5400158137.13.1798512273733;
        Mon, 28 Dec 2026 18:44:33 -0800 (PST)
Received: from localhost.localdomain ([188.241.177.232])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a3b0b43c8bsm3647486241.1.2026.12.28.18.44.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:44:33 -0800 (PST)
From: Augusto Cesar Perin <augustocesarperin@gmail.com>
To: stable@vger.kernel.org
Cc: sashal@kernel.org,
	gregkh@linuxfoundation.org,
	johannes@sipsolutions.net,
	linux-wireless@vger.kernel.org,
	regressions@lists.linux.dev,
	walt@mckelvie.org,
	Augusto Cesar Perin <augustocesarperin@gmail.com>
Subject: [PATCH 6.6.y] Revert "wifi: mac80211: chan: chandef is non-NULL for reserved"
Date: Mon, 28 Dec 2026 23:44:24 -0300
Message-ID: <20261229024424.981-1-augustocesarperin@gmail.com>
X-Mailer: git-send-email 2.48.1.windows.1
In-Reply-To: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
References: <b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com>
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

This reverts commit 32d0b58079eda1019c0c6d012d8a13f74852b532.

The reverted commit relies on commit 0a44dfc07074 ("wifi: mac80211:
simplify non-chanctx drivers"), which removed the last caller passing
NULL. That one isn't in 6.6.y, where ieee80211_chsw_switch_hwconf()
still passes NULL and has been failing with -EINVAL since 6.6.97.

Drivers without channel context support (most of them in 6.6, e.g. rtw88
and mt7915) now warn and disconnect when the AP moves to another channel.

The reverted commit was only picked as a dependency of commit
d87c3ca0f8f1 ("wifi: mac80211: finish link init before RCU publish"),
which doesn't need it.

Newer trees have the missing commit and 6.1.y never got the reverted
one, so only 6.6.y is affected.

Tested on 6.6.166 with hostap's hwsim tests. 9 of the 11 ap_csa_* tests
fail without this revert and all of them pass with it.

Fixes: 32d0b58079ed ("wifi: mac80211: chan: chandef is non-NULL for reserved")
Reported-by: Walter McKelvie <walt@mckelvie.org>
Closes: https://lore.kernel.org/stable/b9a73b8f-d8bb-4967-a2ed-b81f41c68f18@app.fastmail.com/
Suggested-by: Walter McKelvie <walt@mckelvie.org>
Signed-off-by: Augusto Cesar Perin <augustocesarperin@gmail.com>
---
 net/mac80211/chan.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/mac80211/chan.c b/net/mac80211/chan.c
index 29a6ad65c9a8..9ae0ca1a528a 100644
--- a/net/mac80211/chan.c
+++ b/net/mac80211/chan.c
@@ -89,11 +89,11 @@ ieee80211_chanctx_reserved_chandef(struct ieee80211_local *local,
 
 	lockdep_assert_held(&local->chanctx_mtx);
 
-	if (WARN_ON(!compat))
-		return NULL;
-
 	list_for_each_entry(link, &ctx->reserved_links,
 			    reserved_chanctx_list) {
+		if (!compat)
+			compat = &link->reserved_chandef;
+
 		compat = cfg80211_chandef_compatible(&link->reserved_chandef,
 						     compat);
 		if (!compat)
-- 
2.98.0

