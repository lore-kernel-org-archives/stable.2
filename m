Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649687;
	b=WTkITU+kw1XHGNC/t3Os3Buh97YryVDM/mV6oKjNXenozFqIbZiJFAXy/TWuVd1wQMsF
	 71O5Nd7Z1eHJjnGLCtd5oRiJvvUeBEp0YaV9JOI/7Xm/ANbr9Oqv2a2RWNHQy05xt14jH
	 +QQcZ3WRX2faOVzQB7Wq1AJkV6ZqMBprUSGTi+HEesXDR/9Howl0uvFzwe41rjM+g8TRX
	 RY7KHcmT2gJiHefj7vyx573glFQs/+pjV/zjMn5GEqlfaqwCWH4qCZrzNUpcbakV4cWN1
	 gCo/z/XTlgf0KMpeGzUClBsF4xk7pianRgXuPBuOX5UAK/wVs47zVFAphI0SEKZ9wvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649687;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4H2PGMi2mxHN149Y4q8w4lC4x/chZ0ZZeRaALSjiXP0=;
	b=CKrQxqfYWZwCdvGq6McWLwZzE4Cf9VZ3+0wjTFmxoI5zI1eYobRVDrnNEFNLBEtLdwWB
	 y4nGq+FiC770NXRqrTFe8yfv0C9BH412Zhz+qblVECfRB2XgRdPt/KJ6U8HTkZ+nDWuDO
	 b6mRpo4DvHRX9tpnlfwueCLgXsD5m0TvtFq65/NIBsB9FXVBi5L8/kKhUWzehuBayGhRK
	 TZuU30Cik3vqC0hnETMfxxCR9UBRSMMSZAeVLEP7azsk7IQK7yM4aC1Q7zB7PqfLaC1dP
	 /MDgTTGCJ/OBXreb5+FuL/EVcpmBYJqrIvX+9OYmtW1sozJ8DtR5gTikPsE9WWyN0pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KlZ4nDZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FE2606A682
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:21:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KlZ4nDZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2DD1F00936;
	Mon,  7 Dec 2026 13:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649687;
	bh=4H2PGMi2mxHN149Y4q8w4lC4x/chZ0ZZeRaALSjiXP0=;
	h=Subject:To:Cc:From:Date;
	b=KlZ4nDZtKHw04UeVkbIJgfWIBvNfYjodr4GGITqtIO6CbydgeFo0HauyrcNIh492C
	 de8HKpAisvFO19Zxsj2zpXM3xzUXL5gYvnLMcxOc2OxQget+39n0dn6UfabnrZChUA
	 /0xyibHmx8uQxuprWF9/xbusz27iTx1+iW04kvs4=
Subject: FAILED: patch "[PATCH] mm: vmscan: allow writeout of swapcache folios without anon" failed to apply to 6.18-stable tree
To: nphamcs@gmail.com,akpm@linux-foundation.org,axelrasmussen@google.com,baohua@kernel.org,baolin.wang@linux.alibaba.com,baoquan.he@linux.dev,brauner@kernel.org,chrisl@kernel.org,david@kernel.org,hannes@cmpxchg.org,kasong@tencent.com,ljs@kernel.org,mhocko@kernel.org,qi.zheng@linux.dev,ryncsn@gmail.com,sashiko-bot@kernel.org,shakeel.butt@linux.dev,shikemeng@huaweicloud.com,stable@vger.kernel.org,weixugc@google.com,willy@infradead.org,youngjun.park@lge.com,yuanchu@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:21:24 +0900
Message-ID: <2026120724-zips-flakily-7425@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 4436e171b0a46e06c16b8eb7dcc9e7ff5436dcee
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120724-zips-flakily-7425@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 4436e171b0a46e06c16b8eb7dcc9e7ff5436dcee Mon Sep 17 00:00:00 2001
From: Nhat Pham <nphamcs@gmail.com>
Date: Tue, 10 Nov 2026 07:14:05 -0800
Subject: [PATCH] mm: vmscan: allow writeout of swapcache folios without anon
 mappings

Patch series "mm: fix swapcache writeout and cluster table races", v2.

Reviews of vswap and v1 of this series found bugs in existing swap code.
Allow swapcache writeout without anon mappings, publish cluster tables
with the allocator locks held, and leave tableless clusters to the
allocator.


This patch (of 3):

Unfaulted zswap readahead folios can be dirty and in swapcache without
an anonymous mapping. pageout() rejects them before swap_writeout(),
so reclaim cannot write them out while their swap entries remain
referenced.

Allow swapcache folios through the filesystem folio check. They already
have swap entries and can use the existing swap writeout path. Anonymous
folios outside swapcache have no mapping and already return PAGE_KEEP.

Link: https://lore.kernel.org/20261110151407.789960-1-nphamcs@gmail.com
Link: https://patch.msgid.link/20261110151407.789960-2-nphamcs@gmail.com
Fixes: 84798514db50 ("mm: Remove swap_writepage() and shmem_writepage()")
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-181078@kernel.org/
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <ryncsn@gmail.com>
Cc: <stable@vger.kernel.org>

 mm/vmscan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 6a1af9b92349..877664642fa6 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -714,7 +714,8 @@ static pageout_t pageout(struct swap_io_ctx *ctx, struct address_space *mapping,
 	 */
 	if (folio_ref_count(folio) != 1 + folio_nr_pages(folio) || !mapping)
 		return PAGE_KEEP;
-	if (!shmem_mapping(mapping) && !folio_test_anon(folio))
+	/* Anonymous folios outside swapcache returned PAGE_KEEP above. */
+	if (!shmem_mapping(mapping) && !folio_test_swapcache(folio))
 		return PAGE_ACTIVATE;
 	if (!folio_clear_dirty_for_io(folio))
 		return PAGE_CLEAN;

