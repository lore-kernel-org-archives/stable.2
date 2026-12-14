Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272020;
	b=NarsiYoMjS8xpKCSoAtSRvpl7yM231U4wx8/Y/SZjiTWj0zoBRaQLvD6P2lMQvaT+yRi
	 9if94msx6w3SrmIG2cy+fzmy7nEfCqgmFKHjMyJcIM2XBecgLyO2ADUOHoPLtgWvoStqh
	 1ZRBqKPiJOrZSZsNDOYKUDdHoHWD3wAhbkYWtHHIJxgK65XNLKLjnAn0HylVQMv4aAKFE
	 gaTE5kutMjiR2wFtGt2jhfgcAB0lTsN0E4AVCWyddPJe/ns79KktWm/0nZ2LXPGwFP2NE
	 YeN2Q1Lsnz0ARSCbGRsqgm1M9udIbnKDe8irNI6Tqm1lAvG9bfxIl95zMZjW9txL9Tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272020;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
	b=3f/4tMIcdKNwiG1c/x9WThqSlA2WUN+CwVE22YKkM7QLRssjDJssZitHv0DPwVXlV5ku
	 XXfMKKTBJa/LeRCKj5Vecvjz2KduAlaWI6SGN68n7Q9X9ysGHAlMnXNclbsr13t0X6qFt
	 zH3i3rWNtRPa3kIPaYz/xe8VWQPK5wlO51/hNvWnIcz/96/O+JL/HRYkxPEBuGQpxhTIC
	 AWcbjbtx1EMIY+NjFqW9Jh4yTWYCpNvJCkLoxyoexHlgO/ieBkfyjgheN9MaenSqi7Hlh
	 P1Quycwi03rdIcpzICfDSY/ivtd4w55bJHIEU+1RgxcIknlb/u1Sd2V2XkvecaW0zFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIa9NhfT;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246A3606A332
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246A3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iIa9NhfT
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-33c35f5ca6cso5977227eec.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272019; x=1797876819; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
        b=iIa9NhfTSPp1OAPtVni1BorbEjGe1u9YI7fFPhO6z/M0XsOerIPyEGE1ptadC3FIeE
         lxQGP9Uv2MU7+bZSFaQcIXDnMTtZa2mgqNhKQGVHaAXFB2MTiQEpZ4s8grhXq7dQfiJG
         Ind6X/76SADj72b8kCdB2K/90JfA1dSaSJ0Nuv+a6b8q1FnzJJFHEN2JefSzeVkmKXVE
         wzPiFv3KoLFPswa0i70GX6LwYAkanBSnWDjjyVLpARDObDOMRCQvmK+LPkncCTgxS7BQ
         g2MezBSL+YgZPkZpZEum80wL4zneRzYKm6QxYRI2lNf8JZpd0wGmlaN6XI5on7l/zabk
         AL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272019; x=1797876819;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=acboAWaaP737+7EqfNqCSepMoeGOT2C5IbFghKdDvwY=;
        b=W4tQm5hPDPQzrqB+2kiFcbJfRrDjDsdVlw3FcyIBGYMRXbGX/5T6GtS2MY+FtCLm5o
         SvHTViqUpwvavk/5MAiRk6TkdA3g9iJZNvOiWxNm2bLQZ2xOEUXa/fKjeA2HYpIv7ug1
         JH2WzUYEleszP1f2+113HCMiiKw65XL07za7j6UGVjvujvOpgEYp2YhOJ1rEY6R3i5w1
         gVpCcq0jg7GjsRj0siVMsWpI5BjYD3iMJq8CqG2qroVDGT46UUchwjQi5oH4k30h11zI
         bBlAD0BUlhnmKH6jet4ZmdwJ9YlK+BXqndYw0s6fDec2W+iH2cYJroHTgLlIG+5isVX6
         exSg==
X-Forwarded-Encrypted: i=1; AL+hErEUD7wdsOLdF1DWZ5J9vSxkZsjWetLBsPF12gC/Trzvtrv8f5d9w/xlLkNZj6LGqPkhvVivrxQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7EsmeuiyZiwlTwTcDjFFK7CVWTe+++zT9Gx/QnxyQkqKjzGjj
	/RIX1xv3KOFlmrFobkuVvMDYgGeA/lkq0mqqx+kJflYSYtQx3Jqb0CO8S37CTdQkb4ROt3eOufz
	e+qMqcTLmgg==
X-Received: from dyaz16-n1.prod.google.com ([2002:a05:693c:6390:10b0:384:71f1:1227])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ec09:b0:386:b950:6ed
 with SMTP id 5a478bee46e88-389f6479526mr10271522eec.38.1797272018832; Mon, 14
 Dec 2026 10:13:38 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:36 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181336.532457-1-irogers@google.com>
Subject: [PATCH wireless] wifi: mac80211: Don't enqueue skb on stack queue
 before checking sdata
From: Ian Rogers <irogers@google.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In ieee80211_encrypt_tx_skb(), `skb` is linked onto the local stack
queue `tx.skbs` via __skb_queue_tail(&tx.skbs, skb) before checking
`if (WARN_ON(!sdata)) return -EINVAL;`. If that error path is taken,
`skb->next` and `skb->prev` are left pointing to the dead stack object
`&tx.skbs` (and `info->control.hw_key` has already been cleared).

Resolve and validate `sdata` before initializing `tx`, clearing
`info->control.hw_key`, and enqueuing `skb` on `tx.skbs`.

Fixes: ad3d4d3d897f ("wifi: mac80211: Fix a kernel panic in ieee80211_encrypt_tx_skb()")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by GCC 15.2 (-Wdangling-pointer=2) on an x86_64 allyesconfig
build; Gemini helped audit the warning and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit test
calling ieee80211_encrypt_tx_skb() with skb->dev=NULL, vif=NULL, and
hw_key!=NULL: before the patch, it returned -EINVAL with skb->next and
skb->prev pointing to the dead stack queue (object_is_on_stack() ==
true) and hw_key cleared to NULL; after the patch, skb->next/prev remain
NULL and hw_key is preserved.

 net/mac80211/tx.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 77d03251f613..c04c9f1860c2 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -5592,13 +5592,6 @@ int ieee80211_encrypt_tx_skb(struct sk_buff *skb)
 	if (!info->control.hw_key)
 		return 0;
 
-	memset(&tx, 0, sizeof(tx));
-	tx.key = container_of(info->control.hw_key, struct ieee80211_key, conf);
-	/* NULL it out now so we do full SW crypto */
-	info->control.hw_key = NULL;
-	__skb_queue_head_init(&tx.skbs);
-	__skb_queue_tail(&tx.skbs, skb);
-
 	if (skb->dev)
 		sdata = IEEE80211_DEV_TO_SUB_IF(skb->dev);
 	else if (info->control.vif)
@@ -5607,6 +5600,13 @@ int ieee80211_encrypt_tx_skb(struct sk_buff *skb)
 	if (WARN_ON(!sdata))
 		return -EINVAL;
 
+	memset(&tx, 0, sizeof(tx));
+	tx.key = container_of(info->control.hw_key, struct ieee80211_key, conf);
+	/* NULL it out now so we do full SW crypto */
+	info->control.hw_key = NULL;
+	__skb_queue_head_init(&tx.skbs);
+	__skb_queue_tail(&tx.skbs, skb);
+
 	tx.sdata = sdata;
 	tx.local = sdata->local;
 	res = ieee80211_tx_h_encrypt(&tx);
-- 
2.56.1.987.g2ec0ab4260-goog

