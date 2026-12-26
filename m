Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279063;
	b=vSLtutv8D2c6lnEqbbtXBKT6RGxzTUMvl4DqQsVvM6Z6rAcjnC7+2iegevPn+lCrC/y/
	 RpFpAM2ivNW0ySKiBywSwVQXjsHyYRfLOgysrPxM16Ixs6nK6wKxReolATi7uj9BBo8/z
	 tQvkHyaWVgzjZqJ83IBALveKq9rTqjxdBecZXIWmyuJ2ByUqosNZsffBk3Az6QUQjS3zL
	 TXANdhEy75fSeJDJjmxkVoRmwgqd4A3Js0pgo+n+zw74LXy41SapPPv0foH/W3XTEcq9/
	 GCbu3Gp92V3qQ/xpXHHkObZXAMy0gztmUA7dl+XV+KyKiWkuPSURVu3JSL8WHEUge3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
	b=LM3LRvYoPqu5tOkeGYoQXEGSQsozLaOCTmOFsPo5qg5w188LPwciDZC4CFvXd9sQxFdz
	 GKfiDFuKLqveWPcP//D81idHmQhO8RbLq/+iWijdUPu9IcnmlRucTSvsFWTTH9qemBizx
	 DmuKwnZ/L3QICHJBOzMTn2+0gDn5u3vC+WV12jfJFBiNmsfQ7pJFOzWPYqYb0SoXEK+FM
	 lZKtg43czTwP4X/ca74cthiroN+a5JfTDXaIbw0PL4fbaO8LbUFCf+nyyCn/mqxFo4bb0
	 l8RnB2WDP83t3oVZQsnHG4fhQUiav4Mh4eqey66BxK4PmmKsGNBitoHcCxNGwUgoyRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt+LSowj;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8375E606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 09:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8375E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mt+LSowj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so32722905e9.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798279062; x=1798883862; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
        b=mt+LSowj1NR5w30mJaj4nZ/YF+Vja5iFF2vwwZEfeSikmAvO4hC5R2QW/W2eH60xWU
         x0SmGUfcNzoGe2b895RlDhXbjSDmcGPp4Km+PxvUwwQ1jdtZX5hdWxusdfCtrQx1VCpe
         Ro6vobZoeRECxjdEXun4acd4FAq0hRlgMaCWvI6F+YGcuPp6LpfZYM9jqgXSKM1ZLYOu
         R54XQ4HkauVXdfxuP1mqiGuGi+MZHhueDFbynuldXYi79zv3NWwkm5hTCyUZabWVDCMt
         25IxhZQiE6SXJp/ivo34UqQQWG8OjcjVYDH8+RqHCmlr57WVwfKpXWDju/WBQ+HVzNw+
         oBaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798279062; x=1798883862;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=igO+PrikV5oP4M/UCOlJaJcrkJROonOr8i54v/F7/sQ=;
        b=eUljHAGwzuZJOhHuLkHRZO+RXfclZRTGdBwuW0ra0v6QcREAwZOzEsjLUKMGdlRdfM
         v+A3VDW70NxTEuHMX9c7J5IjaDaGyIP0DP1vmPgUnWFzTbdtXpKZMtLdnouUXl2GPo0D
         b4pmI9qMxTGIF3o3yD7J8ahHF8yqj5CSUckF+FhvsbGqdqMCp+35YjTe1RSJtGrL7zii
         lqykvR58dczod5IGnzl6b7doo7NYdY4fhV22N0PXLTAU84mjjkjtHzSghGqMoEK4DjxU
         24WSTfUX4vyQh28vAWFLjsocDWErFqq7vp9dcvxnmIzHUTVrU6g06UFMaH+LdrbdHCFH
         fN1g==
X-Forwarded-Encrypted: i=1; AL+hErG7CLWpxkwyTclfiTSd1uclwnzuY9UT7ZdKthYGEt3IwjEIX4bdS3m3TRuKXTlmR/B/91iZPLY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZoTMyFbXIi0RClKZt+AkaUA5SjNRzRDkjLyl4tjorUD7Jc/l8
	aTCsy8ZnpkIdkpDfgUwn/qTQNWJmlyoMsQu6VfIyb9TJ6ELnVRMa51+x
X-Gm-Gg: AZFdTZdYxcObLZc8/qaGfOqZy+RptZN28/KbtvVSELUjC7cbDlhddzpJ3p332oi0nmE
	ZbzJw0ho74EjWsfATPRXCcU1b3zUyTYl8603zcSrkIVEljyARJZfLrSCdwort0Fj/NKH5cMY43V
	xGB1v5Ma28qFcieKlniWe52mth2ToMrDeV4VuIxxgAAYdIWTCJeSYxgJQ0eW819r0TQl8S991dE
	0sW4HJVHSU4XQf3wsI2snjGPbT6DrKr+sF9FCx9bbD3NDCNh2YP4Zho/lbpOAJCsWBAwuhr0QMn
	PLkyo7VJ5Wo5Cfv5dysNtiNt5PGmTR459k2Ma+xTz6FPsQ00aw3rnVAnHoNjfNIYC3/LMLwyELN
	r+IYcTUm4hqSMzeBvX967kdX6MMgzE/AxGvLSjMwYTfXvD/eIIoHkW9o5gt++KHqDsht4wZ1fFl
	rKWfx6Hj2qfDtpncDTREpG72l4S5gNDRUnigBfNFr3O7R67BxP7k77rpjPjtt+pQ50hmepWxWPk
	RudQtXgyBiZFZMNOTm4PyNkxpfBt7DrzNik4w0uu7870ENDWUaA08wbNawDV4R9ipAnu0E/aBGG
	xG1gczjeeDyS1iRkd3iP308Zs5FRNAUP1AwMD0apY1Ql4WZrleKxzJ/Ra3ccdwZDI8zQgzb/bic
	YXLwYLZd89PRut5wPXDweYWkDNDQZq9tghJg=
X-Received: by 2002:a05:600c:6287:b0:4bd:9759:e14 with SMTP id 5b1f17b1804b1-4bdcf85c5cdmr228524225e9.4.1798279061574;
        Sat, 26 Dec 2026 01:57:41 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm156045905e9.0.2026.12.26.01.57.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:57:40 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] tracing: Fix inverted boot snapshot instance check
Date: Sat, 26 Dec 2026 09:57:37 +0000
Message-ID: <20261226095737.517185-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tr_needs_alloc_snapshot() has its strstr() check inverted: past the first
entry, listed instances get no boot snapshot and unlisted ones do.

Fixes: 9c1c251d670b ("tracing: Allow boot instances to have snapshot buffers")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 kernel/trace/trace_snapshot.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
index 1d1edebf6f3f..dcbf1d13fa97 100644
--- a/kernel/trace/trace_snapshot.c
+++ b/kernel/trace/trace_snapshot.c
@@ -1044,7 +1044,7 @@ __init static bool tr_needs_alloc_snapshot(const char *name)
 		return false;
 
 	sprintf(test, "\t%s\t", name);
-	ret = strstr(boot_snapshot_info, test) == NULL;
+	ret = strstr(boot_snapshot_info, test) != NULL;
 	kfree(test);
 	return ret;
 }
-- 
2.55.0

