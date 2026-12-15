Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355987;
	b=1UJ8/HsIBcuBMrFn2y60Rv95veXpfrqstFviVsu1sC4xVWXKGQOl9tx57zvk++VqK+Jh
	 GtIb1pn1Fb4+QpShmhotz+sqFVDtYp/00E+KSqH/JolwMr2vCC8VROJmfF50ydP039cgI
	 MbDYGrTspQnVCbYghvCiBjkW+DkTyKVyuy9bl4DD492/VPieMu5qhf4HHDem9mJcMAaAh
	 98xR5kdEFPT6nOZwTJWxogZdpH+PQFzEOvg9o1AkHIeqog+/yRZsJIVWW0Mb8c41QQ7P6
	 JUfqayY7CDSNhcYKgp8w6Eyu0C8mXJYiB6OEeJtcW9H8etZvyxamDuZE8UDTKQ5e8fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V/7NgnsOqCS/TPFHt0H3qOw95EgrOe0WbzBcb/psa5A=;
	b=jQpb0BC7YpH4IIZqu9a8mvgR85E+12R3gFY5jAqnGGRZ8g64X4PPQB8ygrd7KaXuNdD2
	 zWIQtvcDjawOlmf+LOQJGfisUrkotgIjxNV2EU3HyUotIP2IUVq4e4QaFuk0NLBxq94dY
	 itxiLAv09j/R98TqbXzSG8CwKlDm9h20Pivv2/EXjPC3DKsM6/XxpgX1H2sjnN9SSh1fu
	 S8HfkDy9UjBfsr2a1IIBkspxRID2sO0hJHYCCDXekdXlws+H0qt51xv5ElQ1ksiVsAIWZ
	 42Bzq1M9HLU01Sv1lu6LKmH5PysycuN9alJpwYf9nZpv2TnAgr3U8qJhbe/1pj71y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/JyVcyz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B95606A329
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/JyVcyz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAD4C1F01565;
	Tue, 15 Dec 2026 17:33:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355986;
	bh=V/7NgnsOqCS/TPFHt0H3qOw95EgrOe0WbzBcb/psa5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i/JyVcyzR8am5yiSmkFXY3aT6l5ijf/0F6jBuktqPfHHW3PdPy1ulLIW8gbPmFJdk
	 QtXgS+phLgY8r+iUBu0/4Nonx5VNzGW9xN5Dtn0+8821FoQA1tfU8Yf8HvNa+QygOm
	 hdPBW+Z88FmDHG5M9leQuoK0xIlIYKYqlx1tLlx9JujinmtWBUnZf0M01YbzYZio9u
	 VW1M0s8xNth9ZRUzrVUjJkUlUBHQarTbKWetMYgZUPP02ftyek8WqVIkJu2hG+0/XO
	 rTqQT9nVbub/Heic6p0Asq14Hd8SU1n1iG4WIMvQVFoR0E5UX+KlIQ3GspCbySR0ad
	 TEXcm2yZOCRFQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oleksandr Natalenko <oleksandr@natalenko.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Rafael Aquini <aquini@redhat.com>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/swapfile: really fix integer overflow in swap_show() and swapon()
Date: Tue, 15 Dec 2026 12:33:04 -0500
Message-ID: <20261215173231.1055054-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121519-threaten-hazy-14b0@gregkh>
References: <2026121519-threaten-hazy-14b0@gregkh>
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

From: Oleksandr Natalenko <oleksandr@natalenko.name>

[ Upstream commit 190936e7a5da594ffcc3bee75eabb586a3866443 ]

One of the enterprise customers uses 6 TiB of swap, and the values
reported in /proc/swaps as well as in dmesg are still not correct.

Cast si->pages to long explicitly so that the bitshift in K() doesn't
truncate the value to 32 bits.

Also do the same in swapon() for the same reason.

Link: https://patch.msgid.link/20261118112610.122799-1-oleksandr@natalenko.name
Fixes: 642929a2ded0 ("mm/swapfile: fix an integer overflow in swap_show()")
Signed-off-by: Oleksandr Natalenko <oleksandr@natalenko.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Youngjun Park <youngjun.park@lge.com>
Cc: Rafael Aquini <aquini@redhat.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

[ sashal: Adapted K() calls to direct shifts by casting page counts to unsigned long before shifting. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/swapfile.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 48ec57f66fda1..c2cbc6167436d 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2654,8 +2654,8 @@ static int swap_show(struct seq_file *swap, void *v)
 		return 0;
 	}
 
-	bytes = si->pages << (PAGE_SHIFT - 10);
-	inuse = READ_ONCE(si->inuse_pages) << (PAGE_SHIFT - 10);
+	bytes = (unsigned long)si->pages << (PAGE_SHIFT - 10);
+	inuse = (unsigned long)READ_ONCE(si->inuse_pages) << (PAGE_SHIFT - 10);
 
 	file = si->swap_file;
 	len = seq_file_path(swap, file, " \t\n\\");
@@ -3215,8 +3215,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		  (swap_flags & SWAP_FLAG_PRIO_MASK) >> SWAP_FLAG_PRIO_SHIFT;
 	enable_swap_info(p, prio, swap_map, cluster_info, frontswap_map);
 
-	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s%s\n",
-		p->pages<<(PAGE_SHIFT-10), name->name, p->prio,
+	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s%s\n",
+		(unsigned long)p->pages << (PAGE_SHIFT - 10), name->name, p->prio,
 		nr_extents, (unsigned long long)span<<(PAGE_SHIFT-10),
 		(p->flags & SWP_SOLIDSTATE) ? "SS" : "",
 		(p->flags & SWP_DISCARDABLE) ? "D" : "",
-- 
2.53.0

