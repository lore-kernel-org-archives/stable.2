Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356751;
	b=Z09k3/8jZAyAac8MiSQ+/KCEbkC0FiEM1eE9UYBu5+3DyjCF1XjYY8UXxLbQuvBYFmsu
	 BkpHH8/GOQZDZgYlueJSNwu1cj9oRbAYedU0JdW1+F1qdfyqQc+wh0EgP0uAVgygXkDLG
	 eFcnWVUcUVH3DAyMW1gLIB/HQoHUiediPzxXQljLmD9z6LDy0749iWpLt/QSvPP08TJtr
	 PTGMFb9icorX73Tzk4R9QBzocVg2U6p5OGJa2xBSDo0vE7HybYJKdktzwGVGiUBn3FxoG
	 vtwMwhcB8GFaxP6vPm2f15vYil4iskmkoh8pzO4bJZDLqKwS9a5JZ8hsAL0vsitmqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356751;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Qcsf7zQSv2wOdSTgAd3sZWD9V0Vo62EsoTZaU5w24dw=;
	b=2qjGFUhr/qnzVCESUbAvT7bvEQK3BivAdkVpXpdchWahPa0klVdjYAT32HI7foGRg8+A
	 wTwugjV5gx3oahE45247+c6YZTnJe8p9cIfhkebhWYPQ5fFsRqGUGNQihtg48ZlSiBp0x
	 PTA1zmMs7NQIXEpwU5wg7pn6fL1pSlvp0X1oe/dyWL21YdLbNF1MXlojmg8fYu5h7+/Jo
	 KNP+fhxfNfRAIB9UkwHEmyIQxUd7VpUaUu4fPdwfAa/X77P29DBkg8NUohKON1sCOLNVy
	 0GHLMOALSu9XVg0kfGZjMXvYF22V7iRWQLEGH4HiIHuDH2Xvi5RNyo8VXHhRsKejjaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIGxcJPP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A153606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 03:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fIGxcJPP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A4181F000CE;
	Fri,  4 Dec 2026 03:59:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796356751;
	bh=Qcsf7zQSv2wOdSTgAd3sZWD9V0Vo62EsoTZaU5w24dw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fIGxcJPPfFYDIp9Lc+YcD9tv8f6FnvgAJp/d0ZxIlPU6nTwXir/QclMMdgjfhpNSl
	 XXFrJaQUGHa05g5gusgVUDsTBEZCSsBn6XA9dSj+YX2CFSxiMI9dx8ZZmkEFa/hC8X
	 FlRgaAtD6OXWBCdiQNOWSEc2njXvKeAk/8/DxqUQUVktkdYpOyoxwj/cfvIAwTx1hR
	 RIu/0hBhZN/ON/5nfQSELRz+W7jlNALJ2oGvfJiEygAHCRsWiyHnezKbLwp1Q8H9Si
	 BtuUIKcJJGJcp9ZBQEBrk35BJ7kv4ZDwWumN2rzqmSGbmQ1qhO0AeMD0mxL+KNlTTg
	 dVsqH8w5aQG6A==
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
Subject: [PATCH 6.6.y 2/2] mm/khugepaged: don't map folios that are not uptodate in MADV_COLLAPSE
Date: Thu,  3 Dec 2026 22:59:07 -0500
Message-ID: <20261204035900.2507447-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204035900.2507447-1-sashal@kernel.org>
References: <2026120201-basis-idiom-f1a8@gregkh>
 <20261204035900.2507447-1-sashal@kernel.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/khugepaged.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index a870ed3d6b98d..e2b7819ce36ed 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1518,6 +1518,12 @@ int collapse_pte_mapped_thp(struct mm_struct *mm, unsigned long addr,
 		goto drop_folio;
 	}
 
+	/* Leave any uninitialized folios to the page fault path. */
+	if (!folio_test_uptodate(folio)) {
+		result = SCAN_FAIL;
+		goto drop_folio;
+	}
+
 	result = find_pmd_or_thp_or_none(mm, haddr, &pmd);
 	switch (result) {
 	case SCAN_SUCCEED:
-- 
2.53.0

