Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410113;
	b=ZxM/UW6YZ7uKEyEToEuJF7unXXYAgbuX79jrlCQDeMLUYF7oLplFWgTQCPUXEOZdxV9W
	 xOMq+7d7zoUsvgFcQHukcnVwCFNLeUvmsK4ZiJLJBCZu7A4wD5I6ORgQetUresVOgAjwX
	 xap9ruLZcHqVR+23dd/3P829L+iiGF0ARxFka9o85unazmvZF6HH6slzBgZIyjXqOJ+Rv
	 pGxA7MqE6J3/EM54whEEFVItnTLR9btfGrKtha/xX+DVKe/wCnyFZ3dUcY8z7ieEAa6UB
	 MPlBUAnSVbUHqSIWvUEXyStM2GI6+NJGPvt2CU8hgMSCf+LdJWwfdA/WKSs8xfB4dog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410113;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=0VTHkl7FNE7cnGPfjqed5251JP+4nadPNNUrvYKemJc=;
	b=PtvOeR5FuhXf8D+fR5wb6bpfsVTfFNVFyiq/5o/GZyNYz7jAVRyO2sWJJ3qmbGJ4bTwV
	 oe+me/rpE+w8SUth4hvOOtIRhRAx4CAeNiFqVGvjAk90c5+3gTkqeZEfi/Cv8rJQ97caI
	 cFECUWsuk0I5iRh6SKQyyA1GafQKV/7VK0a9b9EK8VkkkNoRIaJ/7QBJQakuS8H7SOb6i
	 dkh0XUQtAZpg0zwUgFyKr2VXBnVAMwgJAo/2XTMRTy5LCCiuzVf6FT5ebFBHvM8TSAgKt
	 T1NwQP5lBKvAj0EZejqSY/rLiSCv4twLH7wfLeoK0aL60m/Zgs0VDfPkyuvZiyrdAeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="jedH/8RG";
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89D9F606A327
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:35:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89D9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jedH/8RG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=0V
	THkl7FNE7cnGPfjqed5251JP+4nadPNNUrvYKemJc=; b=jedH/8RG3JComagM2Q
	x0E4OFT8CoseZ3Yb5q1YPgOrOUFh+UhTyf67aHifakuDnKpp1igt03Z+wXW+Zh/l
	y+S+UATfr83ERaLahcKYV7L/0HnOUMjEvGShY+482VSZnUYjLCMiQoJw8w2wZrTB
	+mh3wh9uQkre/++PaKAkJZfF0=
Received: from hpc (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgDHt58dTSJr2TKrMA--.37056S3;
	Wed, 16 Dec 2026 16:34:38 +0800 (CST)
From: john <love_goo@163.com>
To: mawupeng1@huawei.com,
	sunnanyong@huawei.com,
	wangkefeng.wang@huawei.com
Cc: Longlong Xia <xialonglong@kylinos.cn>,
	Muchun Song <muchun.song@linux.dev>,
	David Hildenbrand <david@kernel.org>,
	Jinjiang Tu <tujinjiang@huawei.com>,
	Oscar Salvador <osalvador@suse.de>,
	stable@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH] mm/hugetlb: keep max_huge_pages when dissolving surplus folios
Date: Wed, 16 Dec 2026 16:34:26 +0800
Message-ID: <20261216083436.3532978-2-love_goo@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216083436.3532978-1-love_goo@163.com>
References: <20261216083436.3532978-1-love_goo@163.com>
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
X-CM-TRANSID:PygvCgDHt58dTSJr2TKrMA--.37056S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZrWDZF4rZFyDCry8Zw4fXwb_yoW5Gw45pF
	y3G3Zxu3yjqrykCF18Jryqk3W5Gw4UW3y0yryxGw4fXrnIyr9rKFy3Xr1rXa4vvrZ7JrWx
	WrZFqFWqqF1Yq3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnZ23UUUUU=
X-CM-SenderInfo: 5oryvsxjrrqiywtou0bp/xtbC7AC+9msiTSDuAgAA3s

From: Longlong Xia <xialonglong@kylinos.cn>

mainline inclusion
from mainline-v7.3-rc2
commit 267bede12d3b108ca29997ce280e927a570ec97f
category: bugfix
bugzilla: https://atomgit.com/src-openeuler/kernel/issues/TBD

Reference: https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/?id=267bede12d3b108ca29997ce280e927a570ec97f

--------------------------------

dissolve_free_hugetlb_folio() can remove a free folio as surplus when its
node has surplus pages.  In that case remove_hugetlb_folio() decrements
both nr_huge_pages and surplus_huge_pages, leaving the persistent pool
size unchanged.

Updating max_huge_pages as if a persistent folio had been removed can
therefore corrupt the persistent pool target and underflow it when
max_huge_pages is zero.  Keep max_huge_pages unchanged for surplus folios,
including the vmemmap restoration rollback path.

Link: https://lore.kernel.org/20260814083027.1419487-1-xialonglong2025@163.com
Fixes: cb402bbdabca ("mm/hugetlb: fix surplus pages in dissolve_free_huge_page()")
Assisted-by: Codex:gpt-5.6-sol
Signed-off-by: Longlong Xia <xialonglong@kylinos.cn>
Reviewed-by: Muchun Song <muchun.song@linux.dev>
Cc: David Hildenbrand <david@kernel.org>
Cc: Jinjiang Tu <tujinjiang@huawei.com>
Cc: Longlong Xia <xialonglong@kylinos.cn>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: <stable@vger.kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>

Conflicts:
	mm/hugetlb.c
[ OLK-6.6 still has dissolve_free_huge_page(struct page *page)
  instead of mainline dissolve_free_hugetlb_folio(struct folio *folio);
  the same adjust_surplus guards are applied to the 6.6 function. ]
Signed-off-by: Wupeng Ma <mawupeng1@huawei.com>
---
 mm/hugetlb.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/mm/hugetlb.c b/mm/hugetlb.c
index 16e828e1c792..5e98980d7fb9 100644
--- a/mm/hugetlb.c
+++ b/mm/hugetlb.c
@@ -2448,7 +2448,8 @@ int dissolve_free_huge_page(struct page *page)
 		if (h->surplus_huge_pages_node[folio_nid(folio)])
 			adjust_surplus = true;
 		remove_hugetlb_folio(h, folio, adjust_surplus);
-		h->max_huge_pages--;
+		if (!adjust_surplus)
+			h->max_huge_pages--;
 		spin_unlock_irq(&hugetlb_lock);
 
 		/*
@@ -2468,7 +2469,8 @@ int dissolve_free_huge_page(struct page *page)
 			if (rc) {
 				spin_lock_irq(&hugetlb_lock);
 				add_hugetlb_folio(h, folio, adjust_surplus);
-				h->max_huge_pages++;
+				if (!adjust_surplus)
+					h->max_huge_pages++;
 				goto out;
 			}
 		} else
-- 
2.53.0

