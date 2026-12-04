Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.121
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368720;
	b=Mcc84PZpgZnWLaRLCGIrAUifU6HQ+wq2JPi7Uy5E717//USHOVTtrR+DILoyn2azIlpb
	 5zkzjIYq4SG7b0q1exAHw2d2584yyGe7sKYlFcN6EwhDf/yzHkZtNu3u7kbjQH9Yx2Zg7
	 fEdq5y4hi3m1TotcKYe/TcbnFSfZkg2lRiTtCIN5Oh0NJnEhCIv1ph/EtyQu3GPyFxt+z
	 rO1yCODrITOml+Zo6LJNrNvwkV8Yp/0RmMf5XvSBO/FeIerCaWAPU9oZu+3fJ3sXvpGUX
	 IZ5/wU5Z9OHcv6fID6na5r2RspZMz+fCrBmniY+IcG8dpuU8EcCBxcjN/HTRCiZX6Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368720;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WHoY7mhENB5TthDD/i8TsjOG7iZdHdnNakhOQ8R+rKg=;
	b=eReDlJlLOc5FtPnHRCFqYffsfAPNgZ+vgrKrATaG/PA+sRs2I6BGooRsbidrNXzaHIxO
	 sR4inaEgImcTc4vvRwSXSjwvLEwzV3//rwHZuZTGWvYg+KCeNqUIvhl3YDzJubHBOQ76E
	 KCUx6/+KmA8QgUajIkZzxj4w7ZVzShcLgPhzmjrjzGw0VeZ43qgR9WXCSowTAHGLj39c0
	 /qbhdoVINLpWqD6y/rbymvRYGZ39O2othf7XK4lTu8G0vPKJ42ImnjRBzF+9J3FHDW0nj
	 0ZFmevp7gyj7j/PrvU76881HPny5dxbZTFg0hSSdkelIqr41RRoPnOtgJP5k+To1Tig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QxhZbLwQ;
	arc=none smtp.remote-ip=91.218.175.121
Received: from mta0.migadu.com (out-121.mta0.migadu.com [91.218.175.121])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7E6606A685
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 07:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE7E6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QxhZbLwQ
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3vE8okHXtDDLrODZghVOFzgtOkz2MIHu7YJzJQ8vUz8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796368717; v=1; x=1796973517;
 b=QxhZbLwQ/5J2I3MBnQH937AwgSmjYbpG2gQaC3CefdaqiIaS5eyJhjz5WfxvGY5yxr0f5W/B
 cs18zC6dN4DTodEvJR/PmC1L5mHER6gB95hgffBsk4Tky59kD/CxVJ5A/Ut9vbJvfSUrkrLEOvs
 ZsNvtBuQXs143u3EPqkEQblQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d6bb96cb85d08a3a;
	Fri, 04 Dec 2026 07:18:37 +0000
X-Mizu-Trace-ID: d6bb96cb85d08a3a
X-Migadu-Flow: FLOW_OUT
From: "Hui Zhu" <hui.zhu@linux.dev>
To: Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Muchun Song <muchun.song@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Down <chris@chrisdown.name>,
	zhangjiao2@cmss.chinamobile.com,
	Alireza Asgari <alireza@asgari.net>,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Cc: Hui Zhu <zhuhui@kylinos.cn>,
	stable@vger.kernel.org,
	Song Hu <husong@kylinos.cn>
Subject: [PATCH v2 2/2] mm: memcg: fix memory.high throttle lost to u64 overflow
Date: Fri,  4 Dec 2026 15:18:20 +0800
Message-ID: <32198723709067dfefc0d7048e03586a25714453.1796367145.git.zhuhui@kylinos.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796367145.git.zhuhui@kylinos.cn>
References: <cover.1796367145.git.zhuhui@kylinos.cn>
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

From: Hui Zhu <zhuhui@kylinos.cn>

calculate_high_delay() squares max_overage and scales it by HZ in u64.
max_overage is the ratio ((usage - high) << 20) / high, and memory.high has
no lower bound, so the product wraps once a cgroup is about 130x over its
limit (at HZ=1000). The wrapped value is arbitrary and can be exactly zero:
with memory.high set to one page and usage at 2049 pages, max_overage is
2^31, the product wraps to zero and the penalty comes out 0 jiffies instead
of the 2 seconds the formula calls for. The caller then takes its
"penalty_jiffies <= HZ / 100" exit, skipping both the throttle and the
reclaim retry loop.

Use check_mul_overflow() for the two multiplications and return
MEMCG_MAX_HIGH_DELAY_JIFFIES when either of them wraps. An overflow means
the exact product is at least 2^64, so the delay is past its cap even when
nr_pages is a single page, and the caller clamps to the same value anyway.

Song Hu reported this and proposed check_mul_overflow(). Zhang Jiao posted
an earlier fix using an overage cap; per Johannes Weiner's review this
version uses check_mul_overflow() instead.

Fixes: 0e4b01df8659 ("mm, memcg: throttle allocators when failing reclaim over memory.high")
Link: https://lore.kernel.org/all/20260818012115.65838-1-husong@kylinos.cn/
Link: https://lore.kernel.org/all/20261029073857.974-1-zhangjiao2@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Co-developed-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Song Hu <husong@kylinos.cn>
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
---
 mm/memcontrol.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 2625107a1096..85b6654e254f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2589,7 +2589,11 @@ static u64 calculate_high_delay(unsigned int nr_pages,
 	 * its crazy behaviour, so we exponentially increase the delay based on
 	 * overage amount.
 	 */
-	penalty_jiffies = max_overage * max_overage * HZ;
+	/* An overflow puts the delay far past the cap the caller applies. */
+	if (check_mul_overflow(max_overage, max_overage, &penalty_jiffies) ||
+	    check_mul_overflow(penalty_jiffies, (u64)HZ, &penalty_jiffies))
+		return MEMCG_MAX_HIGH_DELAY_JIFFIES;
+
 	penalty_jiffies >>= MEMCG_DELAY_PRECISION_SHIFT;
 	penalty_jiffies >>= MEMCG_DELAY_SCALING_SHIFT;
 
-- 
2.53.0

