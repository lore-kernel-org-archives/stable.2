Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357314;
	b=nD03H4T+CbVe/9ZQ1MuqpbQMeZoNtmASVyRCMhL5yVjN1SXvSf0IZpZG1aCnGlmjPkSB
	 9EZWgdDv/OnR8mZdNJw+SjarJVBKdkTslGRRJwJudARKphidzqYZu9E2Gc9Bttv8MsvzH
	 wM7afetasIKTx41Q/3ksrOGheich5O+fdcbzrDqMNnL4raxLLDCQZs8UnRHtl0LIOYTd3
	 7jCxDJnPFDy7cBuThSQw7WZvJ1ANaHvuI/UG6edPcILkZEy5JhrzqSozQB4fjQD02zhtL
	 4MF47mzGxSfu0z5kSqpxZVOWH81pa8RIUjD9DF9VijlDR+f3zU4LLwMo7hpY9WOoI3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/3ovLqZedFoVsfz5qrsbRq8P8XpFSwrKCjmd5wcXzrk=;
	b=xCl8avkQ9P0hjpihVGNL1CN90bZcrLGkoAu6V/u1y4sZ7fS6QLlLRhwbOxbNDeoTXPfh
	 m7U4kd1Gv4jjJhdwdrMmAajGOoqLyPEKUdvps6Grly6Zwc/hBaazSFtLMirPlszNHvxei
	 Du5Hodry0RDTlJS0MzawoXjaVHoClFVEomDzxGnU//b0qNDoei63NcFNLnT1SoI0Ndn6W
	 440zEJivPm88kEihVH+OY5TKQLHWcsx0GsuD+h/evvtGrv92+N+D15O13bWLMg7aU6G5o
	 Na1RSIuLJ6UTklShnmjVfgsgzsWB4TWVGvauszntghcwhzlPWsy0SwYnsjhV4ebCr+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqTu+sDB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C63D7606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 04:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqTu+sDB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C62DA1F000CE;
	Fri,  4 Dec 2026 04:08:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796357314;
	bh=/3ovLqZedFoVsfz5qrsbRq8P8XpFSwrKCjmd5wcXzrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dqTu+sDBEfdlJkgmkcRMaVcLJYfTrQPIfnUmcjSKBUHyX5V94QHntcf9t6Tokx74u
	 yYuQcMYcBQq9xDQQEuoQhnQ2kUFJLu8ixQBd8aabDEGfHZkGCWGo60yDx8YIsFjYsG
	 1qLWV5RBPbWBveaAbQE+Ogj1wtpcgdMTnQhBdwfdn5NOWVDPX8uUuKPspj5W53xYDh
	 5+R03gGWyHdwXkl7UaXyHcD36H2LBIzMYpH3lBVV9l5+sya4aOrE20D5/f6sidEE0u
	 LfBpbKyuuYHuWuqrjxS1QlAx9EIcJQhdlDIDlwIQnJy4IcZIXLbYf9LV98ixidoptZ
	 9xEIkX5Ck2g1g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: "David Hildenbrand (Arm)" <david@kernel.org>,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Zach O'Keefe <zokeefe@google.com>,
	SJ Park <sj@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Lance Yang <lance.yang@linux.dev>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Pedro Falcato <pfalcato@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
Date: Thu,  3 Dec 2026 23:08:31 -0500
Message-ID: <20261204040813.2545019-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120243-sedate-penny-9d9e@gregkh>
References: <2026120243-sedate-penny-9d9e@gregkh>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit 043a2260b96ffc13121a1dd65282e67eb2e1d8a8 ]

madvise(MADV_COLLAPSE) can map PMD-sized pagecache folios that are not
uptodate. For example, shmem fallocate() can put such folios into the
page cache.

collapse_file() already refuses to proceed with folios that are not
uptodate. Let's just do the same in try_collapse_pte_mapped_thp() and skip
such folios, leaving handling to the page faults.

Note that collapse_file() effectively clears shmem folios through
shmem_get_folio(); let's keep this fix simple and simply let the page
fault path deal with that.

Fixes: 34488399fa08 ("mm/madvise: add file and shmem support to MADV_COLLAPSE")
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: Hugh Dickins <hughd@google.com>
Acked-by: Zi Yan <ziy@nvidia.com>
Reviewed-by: Zach O'Keefe <zokeefe@google.com>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Link: https://patch.msgid.link/20261105-set_huge_pmd_uptodate-v1-1-a78d8a1b7117@kernel.org
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: added the PageUptodate(hpage) check to the older page-based collapse_pte_mapped_thp(), jumping to drop_hpage, instead of folio_test_uptodate(folio) and drop_folio. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/khugepaged.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 81a5665377ced..69421c9d72d26 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1507,6 +1507,12 @@ int collapse_pte_mapped_thp(struct mm_struct *mm, unsigned long addr,
 		goto drop_hpage;
 	}
 
+	/* Leave any uninitialized folios to the page fault path. */
+	if (!PageUptodate(hpage)) {
+		result = SCAN_FAIL;
+		goto drop_hpage;
+	}
+
 	switch (result) {
 	case SCAN_SUCCEED:
 		break;
-- 
2.53.0

