Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747289;
	b=Ht7C9y0LSdrjIt+rQwETyfC57nU6AIuAKqJcTGxy0e70i/W35pz1BkLuPkH+VZPv3YO0
	 6TyMQxWVpJQcjbUQHzLrzQG8ImfMVhBvygOcdMklxQaEwL2PUSoaCF8rSQrk7tpQuCcg8
	 sNt8g97iuUTB5xz2dGqie5qLlva+i8XDvLset5fZVESA9WdrDG9NLDJPUocO8d8Craaos
	 X68AQYwAcDutSqtRXDP1o1eicYTKwG50jaEPlY6fKFMYsd7CF5xOtEToq2sS5gtdTCCT6
	 F7t7b6VT1DV84905ZD8QvmWgqz9AUNsqBrXrDwtp+V2S/oJUf8XBZqWtnr0ABRkr16Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747289;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t423SacAkRQ+af+Qo2Pz4RTXFYFwywRIxxaw3yMZdik=;
	b=vxn4QbZdVQZlCnXHSacfvApMUu4piz4pukMHo1XF7H2ADTZwDiJhdqT4iJ48DhWuZU++
	 bLBzgR8/5yYH6mp/d7vqTaDqP4RV/G2h4JCtSBc/C1125kBvabxN9siJmZUDKZfkZCCFO
	 NAJMCu3s0LU67aLaUkA0jx43nQu4ECZto4r8cHbIQS5eYpAB/qX/unti/FbGnEiT0THy/
	 Q5YS9yuUixDAoEpJkEeVNeGnQTTKnjw6fbepcou037voWrDZm2WDz7QqJeCTOcNE1cdoF
	 Y1HeX6N6dbNO51VnynG2HMwXsTCG8OJSbfg9yoYsoj6yxRHN5FSASm7gTrE9HSJmuvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYmbeIJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD85606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PYmbeIJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF04F1F0092B;
	Tue,  8 Dec 2026 16:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747289;
	bh=t423SacAkRQ+af+Qo2Pz4RTXFYFwywRIxxaw3yMZdik=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PYmbeIJAhzde2o35DMNAIAHsJdFj+tQ8ueClEjEeZLuLPfOERVcBdA1hhavzeGwYF
	 TfX87hDwzbyXLQgiU8Q3dnacrUP2tNJspDt0i6pFUIspvg/A2Wmd/AZ6Mt9SvGViZ6
	 nR9tUghCmx+QlkmgoxmsGWSbBv4AKd15iqs5eSo7uejulwa/Bb+7d76+L8y4+2eQlX
	 5FJWMi7m6fM5FZXAegeZpyGoEGY1wOKr6f+P4ApgDNimsVzYXM08m6NJfg4xhmhfbS
	 hP6kcQFHu3QgxMnuSTJXgsHHuKkMSG2In0jiF8IFKaJm0DMDbQh5tDORYHA5fw/EX1
	 413FkXySreUhA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] memcg: flush nr_charged_bytes when the obj stock trylock fails
Date: Tue,  8 Dec 2026 11:28:06 -0500
Message-ID: <20261208162749.2848307-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120747-issuing-theme-d08d@gregkh>
References: <2026120747-issuing-theme-d08d@gregkh>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 391f7207cb876b1f68368f2f7aed5abfb242a5ea ]

When interrupt code, such as an RCU callback in softirq, runs on top of a
task that holds the obj stock lock, its trylock fails and the bytes go to
objcg->nr_charged_bytes.  Nothing empties that counter while every CPU
using the objcg keeps it in its stock, so it can grow without limit.

Users see memory.current and the "kernel" field of memory.stat keep
growing while the cgroup's real usage does not.  With memory.high or
memory.max set, the cgroup is reclaimed, throttled or even OOM-killed for
memory it does not use.  The counter is 32-bit, so after 4 GiB it wraps,
and those 4 GiB stay charged to the cgroup and its ancestors until reboot,
even after the cgroup is removed.

Fix it by uncharging the whole pages in nr_charged_bytes whenever the
trylock fails.

Link: https://patch.msgid.link/20261112013220.4064478-1-shakeel.butt@linux.dev
Fixes: 200577f69f29 ("memcg: objcg stock trylock without irq disabling")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: <stable@vger.kernel.org>

 mm/memcontrol.c |    2 ++
 1 file changed, 2 insertions(+)

[ sashal: Moved the two added lines from the NULL-stock branch in __refill_obj_stock() to the trylock failure branch in refill_obj_stock(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memcontrol.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index bb267287b460e..dace8ae92f8f1 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3069,6 +3069,8 @@ static void refill_obj_stock(struct obj_cgroup *objcg, unsigned int nr_bytes,
 	if (!local_trylock(&obj_stock.lock)) {
 		if (pgdat)
 			mod_objcg_mlstate(objcg, pgdat, idx, nr_acct);
+		nr_bytes += atomic_read(&objcg->nr_charged_bytes)
+			? atomic_xchg(&objcg->nr_charged_bytes, 0) : 0;
 		nr_pages = nr_bytes >> PAGE_SHIFT;
 		nr_bytes = nr_bytes & (PAGE_SIZE - 1);
 		atomic_add(nr_bytes, &objcg->nr_charged_bytes);
-- 
2.53.0

