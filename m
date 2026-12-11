Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007140;
	b=u1wqXTYv79KU3AfbEb3KeiHqhw3OCBkVPy+UNgYWVFmwbC1ahwBAhAjiMlToAfsbkxUy
	 Rvhzou0H1C2PN/B5FrQJEdiM9J9wsb8ck28dzsbzLmpTPLoqqrBJtYNM2ngQ1GsG0/FIY
	 CdEglge2W3dcb+6HK+fJ6iGTt62c6OydB4sMlJJGeWOWg4O9Ft9AcA4ifGOYsozHqPJDr
	 PCCbsYqq0flyBrLFURV1zXhyw3VCtzMXCgh9aoJ150YTJ1koNkfC3EHGvP830u899a8Yw
	 wCzYgj/1bvglNHHnor8xKXPQWHsVFiAdcLBVWiJKNwo/ybBf1NArsRM6nLUJCLI7Z4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
	b=B11ep05N5E78yJuIHuuKGaXAtt6A6zMwr4XQbk+1XanpVsk/o9eHgBUeaQ+R0RaIF9UX
	 NT36K4E5GOooysDjv8JpnlTS3EOUssRzE8j+6DN1pBBhlaN+Uq4UoSBtGCj9JqIPuYda7
	 GLCs2iMutLml7j0auaCmZuv5pSrdcFFoJdQTRIE6lCf46YokxG3WR6pp++lQbmGZsHnCD
	 OONSCxglTFtatgYWjAGIadohxBctnZtcqQ/H11gxXCWVSsPNNBR6nAIPWK3ZkMqf1ETcQ
	 NXku2WCnfH4BpNf8Q6gjBgMm1mMsz90pKZ19Hd2DNdTtaYnruzfLPTj7/Hp/Qy89euQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fklBNtHK;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0836606A685
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 16:38:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0836606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=fklBNtHK
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55d2b4a99d4so9189871cf.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 08:38:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797007139; x=1797611939; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=fklBNtHKe6XLIrwccXkG2yqXA0hTHWSSrGBvzFg1SOx6+59gttTLFEP4OCzmbK8/ms
         ljU43LlRiFV46VB8qywhqRyf039wiSM46pHqloT9MtiSIHbm3zivw6Qv9fuLZSO06UC5
         QR3XH6VACGF+BUKO2EnQQiw3LUS04/egw2fttXKaC5VW1tx8aZQ0CvGtMdzcXFeGA/sC
         lG4xbtRYl84frxRNYCwHAcRgV8K4kxAPytv7/SIcijuy7FGq6LUx++MF3y/P1hS/Zscl
         gaYVrat73vO/J5qiot5FUVCP4gA1O9RYG7/IqaYn76SnMPWNkMkzKiQiBf85F/mojNYL
         I9vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797007139; x=1797611939;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=21+7cKFlK9zAEGeNpRHyej0HygN+y7IO059OfAedNos=;
        b=FdCrkKlmdL0XHCaUXKwDmtG/XXNP7eQJ+bYLRA4zhuk/YEHN4Bzow4KOn1aWiZWCMn
         SswXWb2yHJQ6md5vqEE3fjnuC5yg/6iIfAwJPD+eyoOyoSYvZSSje2uGD2AWmhv1r7Jo
         cdWcZ3ySGn8AvQfXM3834G0laePn93PbPHQ32dbHxlApiJ5LpXLYXye+7Km4AjXweB8X
         FPKm2XVd98w1u7jUPia/E04xC+olwYn4TiUHx6azCQPWC3hiYVVQvXSmLXDxX5nb96cK
         QyoNVwfy0t0L5+5z6s7Y18rLbAaIhgGYa1DhhAWx+YIXUbvDLG4Dxpr9XBzvJDqVHIDq
         v+bg==
X-Forwarded-Encrypted: i=1; AL+hErFtcB6ULLo96JljwFFNa29NJdH9kzfKHgW3UhPqHKR+4FvYLDzGQL0BGskrBn1aeyxahI4HEgo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6VydvR/XRYCIr8+bHeTug1jb8s/Gxy17ICqFJrGPl7mARvnzA
	bpQPNXi2XNxU4yETy6XT8BkAemd2JP06NQ8JZDDnnZ3zJMQk3/eeBC05w04kSZ1YA1s=
X-Gm-Gg: AZFdTZdF8yAJ2FAKMrmfT07T0Ncf6pmtY6bHkYuRiZIDGpTC7n7sq/lynRTCIEGng5l
	zICvnszM9VdrKqUZ1otrdCq6O133mGIL9j/MntEk7DEdEFYfq5ozjBd+MpDQ7b2KpwavaPjgtDY
	NJYNtHsgdNYZhtKkSo/l1COvwYWFNxLCR75g5yNStsvHSaUBAgEE22fW27WiMTN13iHBcA9/L95
	ta8J7q1pdnZEQs9WIDA7kWED0zKIpXW0mC+vdGD5hPLtjmco1T6A1VJrrikURKeFRHjwtK0BtDC
	8fPnwQ0CYII0m8VpuJNRI9chs1U8Zu1YW7LqJif1uG62ys37G2akM8QMiDYCyUqtONv3IcS7GuG
	6OoeVhOWPDezrX9uUmC66v4P+WmrO10kAhsbgh09IVvD+qM0JyZiztlYvnKrLog2IAmI+H8sop0
	SsDTx9vTllThHueedP9CXn1Q1jVhbMSRGJ0cB3pq08zEYek2fuR+casmWu7dwknFmXvoBU7FuJN
	USEuybBujnle/8KPzGbqtSq6zFFPVAAKN3Byk5Au5xmvppziOjfXhjVMsi4w8TBR4kL8pVwl2Ts
	4ro+zgvMxO/DjJW+jQUY3sEBmpQqER/6NuvwTlN3yfcXzP7zbVGv/YSd5ASpLhZs8XpppCpzs0Z
	eZvEqC9w=
X-Received: by 2002:a05:622a:1a85:b0:534:d386:fa67 with SMTP id d75a77b69052e-55e991b9dd2mr54338301cf.40.1797007138818;
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
Received: from [192.168.50.180] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3f1819dsm25179756d6.42.2026.12.11.08.38.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:38:58 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Fri, 11 Dec 2026 11:38:39 -0500
Subject: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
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
Message-Id: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797007135; l=1501;
 i=gourry@gourry.net; s=20261120; h=from:subject:message-id;
 bh=eubpGiRdeJYIF2DPcyDXGGsPxl9Tf7f/5GXMw1DpwHg=;
 b=TVZXXe3JnqGp+7mR0jtKYQdItYvShZVEvuJ/teXvFhaVt//YyG1t7pl3EoXHTODzQ7CWPVweF
 USMxoM8pp96CjNQXByljr3iAMOFoMQn36ysb1Vgyql8kxXcBjCSDa9P
X-Developer-Key: i=gourry@gourry.net; a=ed25519;
 pk=BZWDlx4htkR5KcvGjGtSDfx1tM0E5dlyBR43FEhjWVc=

If tier creation fails during memory hot-add and that node is offlined,
a tier created for another node of the same memory type includes the
failed node in its sysfs nodelist. It remains registered after its last
online node is offlined.

This requires a new tier and an allocation or registration failure.

Set the memory-type node bit only after tier creation succeeds, under
memory_tier_lock and before publishing pgdat->memtier, so failure leaves
no stale membership.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 mm/memory-tiers.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
index 8eda313cf619..72a2e6841ff1 100644
--- a/mm/memory-tiers.c
+++ b/mm/memory-tiers.c
@@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
 	__init_node_memory_type(node, memtype);
 
 	memtype = node_memory_types[node].memtype;
-	node_set(node, memtype->nodes);
 	memtier = find_create_memory_tier(memtype);
-	if (!IS_ERR(memtier))
-		rcu_assign_pointer(pgdat->memtier, memtier);
+	if (IS_ERR(memtier))
+		return memtier;
+
+	node_set(node, memtype->nodes);
+	rcu_assign_pointer(pgdat->memtier, memtier);
 	return memtier;
 }
 

-- 
2.56.1

