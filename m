Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797299569;
	b=ImadR8fr/DURwjvL+i15y0xigcGhs2anIF91ZwRwXY8hFODK9TNaBSHOBt5WY6YIjhfh
	 Fkzh7gJBq/Nq96MPFNwQEHIgiskiQOSRA87amP83r0W+YZFP0XG+ALBH0ucU5tJVt8Om8
	 xsbmUC2TNz9PPhjLB3wu4jHUTuD29B6+RIkjtAxWS3VewffzsPBmk/Zqf7Rh5LYPEksY4
	 /XnDFNiJvIUW+DLDxs2JHr0FtXF6Uo9RphN9MOcz4/tQ3gxAvBMxLyODYcv8PGrWsuKw7
	 vG2fzNbQlNs1lhLfH42ann7tgw1gYa36R6BSGtVMkw0Vocf8MKVqEfRlrOQviVet5eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797299569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
	b=vQpqSl1B5xht/NWdv9YrD74L9x3MY22cnAqtJUuE7Msv8ScGbTL6bhf1q8xFFfUKvjl3
	 27uPOVUB5FmpvOmZ+p7gR7YjAGKHnElD9UdQEC1A8Hcndn6hwmpk5eaEwawS28di4fJMU
	 UGYEj/oKhAflKf7JdfhwONlZut80i6jR47LWySfv6pTZjRe3/RV2I2SF+SBRqZhpFKzbS
	 z9vquE/B4C2uVqIwuTyPXSBsBUYQi18PRnEc86PSauzB+uDGbcNumTf/5aNbBhaodd/MN
	 V3LCoPakoo2NHUyRtNR8KL2UH4X7piqpVOa5LEe52PWTPIE9uUzkXpsGaVQVtT8FYuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWnD4O99;
	arc=none smtp.remote-ip=74.125.82.71
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 627BE606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 627BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=CWnD4O99
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1383723dfddso350573c88.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:52:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797299567; x=1797904367; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
        b=CWnD4O99LkDy2weRMmZqi/GHiBTAdczG2s5Xiqtq/gV6yfk7zMdRhiwZ9P1M6DUqb1
         lwoQ3Nlri9uMi0Sw8dtiqHNj7CR7wxfUyjb1zszlbJBKB7k866O+HCBsDKWREjvf61KU
         p/n5NCssjcGWEB3L+kmHmeQvnAevKZ94KQLOhBSQLHYca7BPTjECp6sf/YmkNx4J5x/H
         2RgWkCv58NT1i5UK/hlae0bGdjZibUoMo3CHDym2DlLjZBKekVHJPyiN44uDfqHzCm6x
         86zefCm/qkc5PKpcIjaC0tOOMdGxU4+VYSNeq5vnCCbiMNeNdXh9hi3Qms4Y0JOoB8Lx
         yCmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797299567; x=1797904367;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M/6Wt407NtFoF3oFQrk4wTOQxHydOXwaQT8wFWiKXug=;
        b=k81DtnLmSx+uRnsp2Ahxto/gE0z/V5O5zUFJqtelC9zwY8Y92dgQf9DDVM34UAQ7ua
         KiPGLk7EBxGs/cC4NcfiniK4RGbwjjQTTOojVU17Y74vsgki1lWTzpkdqocoU4r4+Nz6
         eGmVrsu1MlJ8Y7RSngSJPrPgSUOWZ68CtDUScDB1jhEAYmqkGGnHNiO6Wp5mpcyTLFVX
         jr7PFTnVgTuo+nGFE9ZrH0H2JLDHZBsXX7IwwUTLbQQ6TBGDNJIELhsRAjwsUMboYUUu
         EMqLRBDJQr4YtWv+oTg4K5RWTE0z0RbLDpwZg8POMwcGFh3kX7wG2vkW9uJqWrc2uijg
         V07Q==
X-Forwarded-Encrypted: i=1; AL+hErHSfirS/E4jH4kbk4sIMz1l9YJ/Biu3Jljn/raD9E/k6N73NiIJUnsfFKerkaogzxoQbuaACbY=@vger.kernel.org
X-Gm-Message-State: APuU4Z81da6wcdQg6LBJbkRwTS4T8BFjw4hO8IqSpNkQI4BShldJbQVU
	LFMXsebXroybEym9BgohwFae6UfuXrvZqSJnBn3KlIlR3/7tPOi04wole4pUavZ+NfyOkEZ0p4e
	uiq0XGw==
X-Received: from dlbsn7.prod.google.com ([2002:a05:7022:b907:b0:1b5:2d3d:de79])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7023:e43:10b0:1b7:732f:f18
 with SMTP id a92af1059eb24-1b7732f117emr3611111c88.11.1797299567057; Mon, 14
 Dec 2026 17:52:47 -0800 (PST)
Date: Tue, 15 Dec 2026 01:52:44 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215015244.962018-1-weihsu@google.com>
Subject: [PATCH] mm/mglru: set PG_referenced when restoring refs in lru_gen_refault()
From: Wei-chung Hsu <weihsu@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: Yu Zhao <yuzhao@google.com>, Kairui Song <kasong@tencent.com>, 
	Barry Song <baohua@kernel.org>, David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
	Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Lorenzo Stoakes <ljs@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, 
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>, 
	Baoquan He <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	Kensuke Miyagi <kemiyagi@google.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, weihsu@google.com
Content-Type: text/plain; charset="UTF-8"

Commit 4d5d14a01e2c ("mm/mglru: rework workingset protection") defines
LRU_REFS_MASK as valid only when PG_referenced is set: folio_lru_refs()
returns 0 whenever PG_referenced is clear, and lru_gen_inc_refs() clears
LRU_REFS_MASK and sets PG_referenced (resetting refs to 1) whenever
folio_lru_refs() is 0.

However, the non-workingset branch of lru_gen_refault() restores
(refs - 1) into LRU_REFS_MASK without setting BIT(PG_referenced):

	set_mask_bits(&folio->flags.f, LRU_REFS_MASK,
		      (refs - 1UL) << LRU_REFS_PGOFF);

As a result, for any recently evicted non-workingset folio that refaults:

1. folio_lru_refs() reads 0 instead of the restored refs count.
2. The next folio_mark_accessed() (either from a subsequent read() or
   from folio_add_lru() on a page fault after commit 6cbdd9726fb5
   ("mm/mglru: use folio_mark_accessed to replace folio_set_active"))
   invokes lru_gen_inc_refs(), which sees folio_lru_refs() == 0 and
   wipes the restored LRU_REFS_MASK back to 0.
3. lru_gen_folio_seq() places refaulted non-workingset file folios into
   the oldest generation instead of the second oldest generation because
   PG_referenced is not set.

Set BIT(PG_referenced) alongside the restored LRU_REFS_MASK bits via
LRU_REFS_FLAGS so folio_lru_refs() returns the restored refs count and
subsequent accesses advance it properly.

Fixes: 4d5d14a01e2c ("mm/mglru: rework workingset protection")
Cc: stable@vger.kernel.org
Suggested-by: Kensuke Miyagi <kemiyagi@google.com>
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
Notes:
- Based on mm-hotfixes-unstable / v7.4-rc7 (also applies cleanly to
  linux-7.3.y and linux-6.18.y).
- Uses set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS, ...) rather than
  folio_set_lru_refs() so the fix backports cleanly to 6.18.y and 7.3.y
  stable trees, which predate folio_set_lru_refs().
- Kairui Song's MGLRU-FG series in mm-unstable replaces this block with
  folio_set_lru_refs() for the next cycle; this minimal fix is intended
  for v7.4 and stable kernels (6.18.y / 7.3.y).

 mm/workingset.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/workingset.c b/mm/workingset.c
index 1504f91..d07acac 100644
--- a/mm/workingset.c
+++ b/mm/workingset.c
@@ -329,7 +329,8 @@ static void lru_gen_refault(struct folio *folio, void *shadow)
 		folio_set_workingset(folio);
 		mod_lruvec_state(lruvec, WORKINGSET_RESTORE_BASE + type, delta);
 	} else
-		set_mask_bits(&folio->flags.f, LRU_REFS_MASK, (refs - 1UL) << LRU_REFS_PGOFF);
+		set_mask_bits(&folio->flags.f, LRU_REFS_FLAGS,
+			      BIT(PG_referenced) | ((refs - 1UL) << LRU_REFS_PGOFF));
 unlock:
 	rcu_read_unlock();
 }
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

