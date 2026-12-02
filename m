Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796229310;
	b=n/a9OOjMcWx5puVrRtKKfxBe8dYxIFhwWepScflVOGU2Cm2tXYdv4+Kha3uzWHhfYHg7
	 L/mYa28LZtB8DoTFSUqmR4xbijtQ5MiGP3Esb4j/bx2Mg3VqPb87meyRT9tuRRDxrpmId
	 FyKt8x6oB7AivsYdh7ZvifgmHmpevV05OL3Vpa2XvnF70RNsoqBhswoKwJ99oY9Irx70d
	 8NFrX5xZdajx04nJ3ZnhdlEqj7e6o8hxBTQ+b/Ly40V0XO1/ID6AGTuRqYI2KuI7luY3b
	 otQq29hmTSK/oofmK6jr9B0oAFu1A4LrJ9VN+R2S3eTsCJlzY+fnp/6l8U0XAc4eB+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229310;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/t+eK8cV1840wNejaX6He1bf8JNLnX9hYBd3VDWJ6NA=;
	b=jl4grt76caAp26jgYOeaL0qWvblEJJC8Bs8TSYhuBcNFPTG4IkLnc7hU4BnGtF/ieEGa
	 Mr/p87Ei1w54cTlWtABtFS7bvih+hh5vco/5Pv/NVBHFOeEfywHfIft1FtMD3f24Gfyzi
	 BrUl7FK2OxBiUoEM8rwAY8MRBrQts9HvfZtyrKr6Amp9qYCQRlNivCciytLwoi6tTtbyy
	 ti6ChCpN0o3yFYQls4U2WXDUsLQJHPiTPtN7PBYlDts7+pRjChy65nKvtZWmSTwa8N4rZ
	 gX+IatVmdNN41WG0jysu17bT/D5F43JgD02iFQJmmeLW5Qo1kpZd5zpT6MwcrnOQlLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ZggVeUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF46F606A32F
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ZggVeUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1275F1F00925;
	Wed,  2 Dec 2026 16:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796229310;
	bh=/t+eK8cV1840wNejaX6He1bf8JNLnX9hYBd3VDWJ6NA=;
	h=Subject:To:Cc:From:Date;
	b=1ZggVeUChvMC5LDdKxHUS2yBLRL7Xh4wSZGhY8+dtHGay/AQ+nZZ5BiBjQiFlWYvw
	 5KDkHHX2dvXKX/v9tlCLGwwO/VccjNZvcuZ6fITH9uQsRpP5izv8BXytAsBT3w+qRm
	 jqAedNOle3+jysq51LITej3cBNMUE/QGmCrnek+I=
Subject: FAILED: patch "[PATCH] mm/migrate: move NR_FILE_THPS on cross-node migration" failed to apply to 6.1-stable tree
To: chenridong@xiaomi.com,akpm@linux-foundation.org,apopple@nvidia.com,byungchul@sk.com,david@kernel.org,gourry@gourry.net,joshua.hahnjy@gmail.com,matthew.brost@intel.com,shivankg@amd.com,stable@vger.kernel.org,willy@infradead.org,ying.huang@linux.alibaba.com,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 17:10:40 +0100
Message-ID: <2026120240-antibody-librarian-f579@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x a2108a958143de74b4e5ddca12b01f05ecd030f9
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120240-antibody-librarian-f579@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a2108a958143de74b4e5ddca12b01f05ecd030f9 Mon Sep 17 00:00:00 2001
From: Ridong Chen <chenridong@xiaomi.com>
Date: Sun, 25 Oct 2026 19:02:09 +0800
Subject: [PATCH] mm/migrate: move NR_FILE_THPS on cross-node migration

When a page cache folio is migrated to another node,
__folio_migrate_mapping() moves the per-node and per-memcg counters
that are keyed off the folio's node: NR_FILE_PAGES, NR_SHMEM,
NR_SHMEM_THPS, NR_SWAPCACHE and NR_FILE_DIRTY.  NR_FILE_THPS is not
moved, although __filemap_add_folio() charges it to the source node and
filemap_unaccount_folio() takes it off whatever node the folio lives on
when it is removed.

Commit 0b52c420350e ("mm: fix shmem THP counters on migration") added
the NR_SHMEM_THPS case but not its file-backed counterpart.  Now that
ext4, xfs, btrfs and erofs can all have PMD-sized page cache folios,
migrating them via NUMA balancing, mbind(), migratepages, demotion or
memory offlining leaks FileHugePages on the source node and underflows
it on the destination, in both /sys/devices/system/node/nodeN/meminfo
and memory.numa_stat.  The global value is unaffected, which is why this
went unnoticed.

Reproducer, on a 2-node QEMU guest with THP set to "always":

  1. read a 256M ext4 file through a MADV_HUGEPAGE mapping while bound
     to node 0, so its page cache is 128 PMD-sized folios on node 0;
  2. move the mapping to node 1 with mbind(MPOL_MF_MOVE);
  3. unmap the file and drop its page cache.

nr_file_hugepages in /sys/devices/system/node/nodeN/vmstat after each
step (in units of PMD-sized folios):

                    without this patch     with this patch
                     node0     node1       node0     node1
  1. cached           128         0         128         0
  2. migrated         128         0           0       128
  3. dropped          128         0 (*)       0         0

  (*) the counter has underflowed to -128; negative values read as 0.

Without the patch the 128 folios stay accounted to node 0 forever, and
every further round adds another 128.  The same happens to the per-memcg
per-node counter: after step 3, memory.stat of the cgroup shows
"file_thp 0", while memory.numa_stat still shows
"file_thp N0=268435456 N1=0".  With the patch both are 0.

Move NR_FILE_THPS together with NR_FILE_PAGES, using the same condition
filemap_unaccount_folio() uses to take it off, so that THPs in the swap
cache are left alone.

Link: https://lore.kernel.org/20261025110209.4105994-1-ridong.chen@linux.dev
Fixes: d68eccad3706 ("mm/filemap: Allow large folios to be added to the page cache")
Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: Byungchul Park <byungchul@sk.com>
Cc: Gregory Price <gourry@gourry.net>
Cc: Ying Huang <ying.huang@linux.alibaba.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: "Garg, Shivank" <shivankg@amd.com>
Cc: <stable@vger.kernel.org>

diff --git a/mm/migrate.c b/mm/migrate.c
index 875079464930..f7dfe4765618 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -700,6 +700,10 @@ static int __folio_migrate_mapping(struct address_space *mapping,
 				mod_lruvec_state(old_lruvec, NR_SHMEM_THPS, -nr);
 				mod_lruvec_state(new_lruvec, NR_SHMEM_THPS, nr);
 			}
+		} else if (!folio_test_swapbacked(folio) &&
+			   folio_test_pmd_mappable(folio)) {
+			mod_lruvec_state(old_lruvec, NR_FILE_THPS, -nr);
+			mod_lruvec_state(new_lruvec, NR_FILE_THPS, nr);
 		}
 #ifdef CONFIG_SWAP
 		if (folio_test_swapcache(folio)) {

