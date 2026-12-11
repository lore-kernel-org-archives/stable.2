Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007138;
	b=AYFNxy8X86kva9NMUNG9VXKhIxGZ7yXuWnyT6VQHPfS6z350ZWgWHJo3src3sgjnpV9/
	 YWp/JiBMa0Og/YDDksDXWKqqlcXHtyEPGH7purbUCtL0CQHMJMmeXyOQxPwEqci5UKZA3
	 j9ei11Eq0Fj1wkI7hMiiwHBVIyQW2nXPQOCObvIuH4i/z2tmY4vckDP1hhU1UfSlqpk6S
	 qq90QcFTMjDiYN4uND2imagkSNTNz+wXE7L1nrXDGMmnDMTu/+0z8vG+HXa9S4OE4GKx7
	 /o0XG0tjMg9wAYXBJj8eeRvSNWCuQ3hTwi3ItOYK9XCvh8ymVRgKOeHvUjymrWn9ymg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007138;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
	b=XphO63qvA6r+OV8DOHdsDknSsDCTn2O0/EA4GB5bUHRPQLdAWFr0Higjxnzbr2M694RB
	 4J7RzMfQ7rV6GaAcyi7L2kXwQcHN6ex1vMGXbLP+LWKUtNcDQXB7HQKwtsrP/qq/sGiRS
	 oUiXMrr8/pp69N9btidaUzT/rYSXsLG5ahJtOAB2j8P+x8YEn8OjlNGw1XlnSiEhZZ2Dx
	 P8/oXsGvRyDfp4MMnOj5H6N1vWX5T4guTv17kBNT3vhzKOtj/F3aeEFRZw++C18j0gKuL
	 6fA9qCTJWQOqHFSNa4fbxr+dtfMb8uCplgFTWoFThu4E3YzlQJrVv1rmgLMs2X9ksIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WoAi+evE;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096E3606A334
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:38:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 096E3606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=WoAi+evE
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55d3563e50eso15114781cf.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:38:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007137; x=1797611937; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=WoAi+evEKrmoLZlxannfMZy1qty7S6d7esaP3K6rAe1OUw/9rwZNKc/KH3f9lrUBjK
         9gFyTdPkgqpYaIw8kJXsKjj5MRm8zkWjDGFhCLi0BL8080fpNrSm2qwCj++ChOAT2e+4
         XHkeSejPKJ1h/V5CWc8qxrQpr/8bYxFgkL8uxa8ndUon01NcA5klxrl65KQrq8W+94p2
         2J/xBSaCocTtCB4NNsyNu/pZUiwYwx+2We64Yi/ZqagmEWlRsuYlurayALbBfzD0mFn0
         F/xWlm+33yxrZ6VJ+MkmuYXtQit0zTNlvOYnRYXYSlrOyTZaoptJGcPGsFQZfcz9qCQQ
         iu8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007137; x=1797611937;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4UrVTGaoZmjBd+GPxCSZo1lCzOos90dqYteIX3y59eQ=;
        b=eJP2bUy3pS5OcosspQQi7t3wcUBpVdhy/NFCc+fBXT8CEOw1l9EmqWTTqLr0nazW9/
         bGrIwLcBwkBKmDpa7j9kXAFuaPLW5gfBlhZGQ1gZOrjCEopsYRkphuAHZAXLHiXv/slp
         T7FxwQk43iJ1XjW9m4jERCHjGspto0/6Usi/9Eb6hVK+JHqQXGFQeHnAGOjY9ZzgDJL7
         +pGH8XYWqHDgBALp0HdQryS5xCFkovDQERuEeB3dDFQ6ofUmsTSu/jBZXHh3UXTVKkPw
         HplPxtjojv9oeNCMvNCwrJ6Y1BOfiTExUECiBm6LD5aneYx10YDaB4oLMdDc0/go3Tr+
         b2lg==
X-Forwarded-Encrypted: i=1; AL+hErEaW9Tm1ltx9d+MkChbUWW34WKHefybyNx/ixWm4H2KqIbP2veM4xMzUH+iiwWd2SgwpJv793U=@vger.kernel.org
X-Gm-Message-State: APuU4Z/A1HD9D1KzIPWmBCJ+7DklZbxPgQXURGnV3kc57Y1hNdelZ3Ng
	H9fA5kpymlKk0XErDKNwwAHhiQeFeyiDX3o/HReAv9H26w9JxcT4o0UC+BRSlAjaW5c=
X-Gm-Gg: AZFdTZdR/4pfPdx5tYFUehIU0YZuNr/bMcbEHwjm7ZoEWTQhGHhtgnSwUO8f+TXyZkF
	g4mGvbWwJyn3YjXuH9aFpLYd1iSdGHrn6LaRGZlJamXta8WHFxBYHHXX/bcbQ8n5FVsbTKLJnbv
	TP7B1vdTgcUVxYL7oYwzFaxF8iny8FiRy+PHwD70ji/5LM9O1pB0rZySb22p5kN9MZ2pCHA3G4L
	NmEMpHJLYwR4MohYBfDANDIv64k5e3lmnDcbaAwbFQHYhkQgeLLrXS8ccblqip09E1HOpXxY78R
	uNti7cZVsGc7vX0bt9al65auJVZtigwWpy7xUUYIatJIlzz9D+qLmgI1JsqEuw4+hELclb2Ev/M
	4RBcUar4VuAtVJ0A/f0A2f8cqa3kufgTGnzM067bVKwvm2gWylcULNuc7kwNZMhEaTYdeBCXBo/
	Y/HbHDjPaiWTwGRgugTMbflbK7MBy4I4+2vFxMdGA/x36o8BP6D1YkN1hoqDgytAFPvoU7cA5P3
	AybCUuLvwG3h10NLITcVev/IjrcF7Bxfmj8h4KDlggZXyFr/TPcqi6fBP2vW6Kw9TSF0QUw7Y3z
	5gn8hPEMzZRL1Uz0XFxEJqWFmWCc2Zd/o73/PRe7qUkq/JGKhoQr4fBei3Euy5xgOQ7HeUXftm4
	tP0FpvDs=
X-Received: by 2002:a05:622a:a882:b0:536:e29:e774 with SMTP id d75a77b69052e-55e99175967mr55150951cf.77.1797007137075;
        Fri, 11 Dec 2026 08:38:57 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:56 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:37 -0500
Subject: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
In-Reply-To: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
To: David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Zi Yan <ziy@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1305;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=mcNydDhZuY+bCw+R8gNBTWWl1rIbv10mit8NuoWPwoQ=;
 b=bheZuX/Dje4IsMPOeDplgmKHdQZfQb0hxqp4Ts0Rhd5L5zEBGzu8Wx4aqR4Jswv6VdheVq7Tc
 u/r5ZuS4XIFBo5xF41o0seFuimZqOOGLh04cY5jVyZu+Dl949rcv9fh
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
padding beyond the requested size. On a 64-bit kernel, a compat call
with a 1056-bit zero mask ending at a guard page returns EFAULT because
it reads four bytes past the mask.

Validate only the significant bits in the last word. Keep the backwards
walk word-aligned so it also checks unsupported bits on small-node-limit
configurations.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/mempolicy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/mempolicy.c b/mm/mempolicy.c
index 03974f08d3ae..3e751ebe1337 100644
--- a/mm/mempolicy.c
+++ b/mm/mempolicy.c
@@ -1697,7 +1697,7 @@ static int get_nodes(nodemask_t *nodes, const unsigned long __user *nmask,
 	 * starting at the end.
 	 */
 	while (maxnode > MAX_NUMNODES) {
-		unsigned long bits = min_t(unsigned long, maxnode, BITS_PER_LONG);
+		unsigned long bits = (maxnode - 1) % BITS_PER_LONG + 1;
 		unsigned long t;
 
 		if (get_bitmap(&t, &nmask[(maxnode - 1) / BITS_PER_LONG], bits))

-- 
2.56.1

