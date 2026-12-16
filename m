Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457040;
	b=GpCa1JW/zoasE0arjIrYG7k54In0c90CAZPUmNXh0tqord/9iBIaubsdRX+mQm28nvS7
	 CHKzsJQt+dlTHsDqwPJoB07MWBFarLlsIbHqBawPARXkXrNzwEDnAd3oUGmwJoOjaxwsE
	 qSCV4S/StLbMCv6gmaXqJpzSdf9ex4/+9AvCOH4cZ7HQxBZfpH11vlQA4gnFkFnRuwwgy
	 nwUsP1u7I3pv2xqM5uOlQ4dx24XUQp0EX4qnVjQLFKZMxvKlIte18ef5ALf4ewxnbh7ny
	 APJ5oopqbTmSiH6Xs7ZUbUBgnoZj8ivvn57vhnrdtMixeKnzGSBDdsuwYVLnKaAQIOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457040;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J3sZoEMcqHrb4E/z3outpDVuNYla19PleAHJHbLDEXg=;
	b=sZV7tQ2ui3aezzye7L9nkThSUFVwYWoCPVB/NoBVCUIrWw2sRqDZZet93oOdKScEOyY6
	 XFKJpqHdih7OwyWVxLtYeqSrdMHhP38zmW1Y7b0QMdLBGZus7Yfjume5eHGlcTCZq+aQk
	 SbxnA/6T/MYEOTjX2fmr2We8vlIePZ/vvOaFPwizxj5Bf0OgV5+FaopCEcrsTwHYzwU+T
	 0TYCheBTLnhNLWLeDPepMLr/CfdVNta3N/RQeIi2ShbPg+DNnNKyYIAdMvm0Ihge4WVos
	 qsiAVvjmoYkPTtsPq7ThsDO7wrymkZRr9bODjgn5xd/9AkcHCIUSBcidBtY6jtd9cBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTQweLTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1B07606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YTQweLTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB40B1F01568;
	Wed, 16 Dec 2026 21:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797457039;
	bh=J3sZoEMcqHrb4E/z3outpDVuNYla19PleAHJHbLDEXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YTQweLTbeD0owXQcGyVXF2SRXvgjuDlSshC22Oi9ygzwL66UpOSWjzp9K29DSDbCI
	 cLJ7ieAmWUEfg6eHBbBfP+XJbN1VSmnyUGI3QZqgThOl1F2qpyRRN3UjQD3cM9aKe5
	 8jSKj296YftwoRAeLxoYR8h6/TZAuwkzYxRGHow7PXZBf9WL35rQaqzkkuYBmTVavf
	 WSEmiqr2/2h0u47MLjlOg8d35Eg4DyxLG7209liWCNsRWKjDWAVyFyH7BhfHPclHeJ
	 jFY0pLInSyteC9vovWOxqrpRM+B+xDh7Wvmw/4AvY/O90lsxCTInKkA42HwV+H4hgr
	 Z+mHhmrohf9Kw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baoquan He <bhe@redhat.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Vishal Moola (Oracle)" <vishal.moola@gmail.com>,
	Shivank Garg <shivankg@amd.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 3/4] mm/vmalloc.c: change purge_ndoes as local static variable
Date: Wed, 16 Dec 2026 16:37:14 -0500
Message-ID: <20261216213702.2036102-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216213702.2036102-1-sashal@kernel.org>
References: <2026121540-underage-pelican-9509@gregkh>
 <20261216213702.2036102-1-sashal@kernel.org>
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

From: Baoquan He <bhe@redhat.com>

[ Upstream commit f7f68274e476c49e29bfb81daf4ad717fe9880c6 ]

Patch series "mm/vmalloc.c: code cleanup and improvements", v2.

These changes were made from code inspection in mm/vmalloc.c.

This patch (of 5):

Static variable 'purge_ndoes' is defined in global scope, while it's only
used in function __purge_vmap_area_lazy().  It mainly serves to avoid
memory allocation repeatedly, especially when NR_CPUS is big.

While a local static variable can also satisfy the demand, and can improve
code readibility.  Hence move its definition into
__purge_vmap_area_lazy().

Link: https://lkml.kernel.org/r/20250418223653.243436-1-bhe@redhat.com
Link: https://lkml.kernel.org/r/20250418223653.243436-2-bhe@redhat.com
Signed-off-by: Baoquan He <bhe@redhat.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Reviewed-by: Vishal Moola (Oracle) <vishal.moola@gmail.com>
Reviewed-by: Shivank Garg <shivankg@amd.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: dbbff8e499fc ("mm/vmalloc: use dedicated unbound workqueues for vmap drain")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index ca701808ee254..95b52cea05b0c 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2185,7 +2185,6 @@ static DEFINE_MUTEX(vmap_purge_lock);
 
 /* for per-CPU blocks */
 static void purge_fragmented_blocks_allcpus(void);
-static cpumask_t purge_nodes;
 
 static void
 reclaim_list_global(struct list_head *head)
@@ -2326,6 +2325,7 @@ static bool __purge_vmap_area_lazy(unsigned long start, unsigned long end,
 {
 	unsigned long nr_purged_areas = 0;
 	unsigned int nr_purge_helpers;
+	static cpumask_t purge_nodes;
 	unsigned int nr_purge_nodes;
 	struct vmap_node *vn;
 	int i;
-- 
2.53.0

