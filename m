Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355663;
	b=v+Ce7wRBFaNFUvyOEu1KSJ3Id0oiUVboD7VCfrOftIqJBbITdw5cZf+95X6wBLSht7rH
	 4kCGzoZVYEtrOLywR/uIj0bCVn6Igfqggt6LYuVf/3JSvjZwY5aC7oG2fu/V4FhsESzzA
	 dRjdK1pjhR7kwbw+B+syT640kBLIusFQfW/wfj2kxNlr9Jo8r55lj0lE9ehtjblDb7coj
	 rlEhr2X1IxeQUUD5HxFrkoctpsxFgtz62g43FxDLHJ5N/TjMagTSNgM8Hjmfb+TLqDFBZ
	 gXUSrzUt4XigzKuK3FedC8lf1Vh5hl/VaUNj4QCGnCi4dGjXrH9iHYGXBthc6ZCRXXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355663;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MwclgE/KCr+fOiQXlaiCLjOSL+6N6XdFYrOIW+L5qAw=;
	b=LuaIEbgJtGf+oRsKCoS/cu3y/UxH8L4wV05rAjzhCsCgf5BadjRhSrcu75urFaT5Jofs
	 SGHWEHywYPtLK80ShCW5hrcP3r06TCztdYRfoIb+9Us4diE8ohbPToawwsSVPsS97JJix
	 vHyw6L1Tzsoztk9Wd1GrHGXGo09tRGwWmCEoD/4rUtOf9vetYbYZTRx9tZJLiA0p302rJ
	 0BVt08LZOD0rwCLeH7tfdXxp8r/5h4DYKpYMW0nLKSb8obpYhPeyMzW18WxzbGaxjE0cb
	 KqfwP5N4AyC/r6wY7Bom4DQyHPhmKhzVsZEz7rkJMAEKIiTj750cTGt3jND5Obx+aEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0m17BX4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12222606A33D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:27:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0m17BX4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 347F91F0156E;
	Tue, 15 Dec 2026 17:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355662;
	bh=MwclgE/KCr+fOiQXlaiCLjOSL+6N6XdFYrOIW+L5qAw=;
	h=Subject:To:Cc:From:Date;
	b=0m17BX4nXW31OGRTnGy2Na/TsbhgmGQcbQKkuAC7j7jtq5j+yyrkQtjhEgcYJ1mwq
	 yh00nz514f1iq6Pv+BRwJc2wkDqmJXjF6PBFRmauQWdHbskQqFSnX6rHYD/mnnTMu7
	 j4ehRKAh/GmuWH8B367tAhXUiaa9kO0hSI4P/JpM=
Subject: FAILED: patch "[PATCH] mm/hmm: account for subpage offsets in device-private PMDs" failed to apply to 6.18-stable tree
To: jm5905938@gmail.com,airlied@gmail.com,akpm@linux-foundation.org,apopple@nvidia.com,balbirs@nvidia.com,christian.koenig@amd.com,francois.dugast@intel.com,jgg@ziepe.ca,leon@kernel.org,ljs@kernel.org,matthew.brost@intel.com,mpenttil@redhat.com,patchwork@emeril.freedesktop.org,sj@kernel.org,stable@vger.kernel.org,thomas.hellstrom@linux.intel.com,vbabka@kernel.org,ziy@nvidia.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:20:58 +0100
Message-ID: <2026121558-crushable-barricade-eb91@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 66553146ef02aecf683bdca922a92e5471f8ffdd
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121558-crushable-barricade-eb91@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 66553146ef02aecf683bdca922a92e5471f8ffdd Mon Sep 17 00:00:00 2001
From: Aveline Noir <jm5905938@gmail.com>
Date: Sat, 31 Oct 2026 15:07:58 +1100
Subject: [PATCH] mm/hmm: account for subpage offsets in device-private PMDs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When a query starts inside a device-private PMD owned by
range->dev_private_owner, hmm_vma_handle_absent_pmd() still fills the PFN
array from the folio's first page.  The returned PFNs therefore refer to
earlier pages rather than the requested subrange.

Nouveau's GPU fault path can query one page of a device-private PMD at a
time.  Xe's SVM fault, prefetch and userptr mapping paths can also query
subranges of their own device-private PMDs.  An unprivileged process with
access to the GPU render node can reach these paths on hardware supporting
device-private THP migration.  Xe can read the wrong application data or
silently overwrite earlier pages of the same process's device-private
folio.

Nouveau aligns a one-page GPU fault to the PMD head by subtracting the
fault offset from the returned page.  The faulty HMM PFN already refers to
the head, so this subtraction can select a page before the folio.  If the
preceding page belongs to another allocation, GPU access can expose or
overwrite unrelated userspace data; an invalid page can also fault the
kernel during its address conversion.  This worst case follows from the
source, but has not been demonstrated on a real GPU.

Add the query's PMD-relative page offset to the initial PFN, as the
present PMD path already does.

The device-private PMD migration machinery first shipped in 6.19.
Backport this fix to the maintained 7.3.y stable series; the HMM path
exists in 6.18.y but cannot be reached through an in-tree PMD-producing
device-private migration path there.

Link: https://patch.msgid.link/179342234355.4.16705453209886955762@gmail.com
Fixes: 10b9feee2d0d ("mm/hmm: populate PFNs from PMD swap entry")
Signed-off-by: Aveline Noir <jm5905938@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Andrew Morton <akpm@linux-foundation.org>
  Link: https://lore.kernel.org/20261121160037.1a479f3c8b4e860bc23c106d@linux-foundation.org
Reviewed-by: Mika Penttilä <mpenttil@redhat.com>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Francois Dugast <francois.dugast@intel.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Patchwork <patchwork@emeril.freedesktop.org>
Cc: SJ Park <sj@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: David Airlie <airlied@gmail.com>
Cc: Alistair Popple <apopple@nvidia.com>
Cc: Christian König <christian.koenig@amd.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Zi Yan <ziy@nvidia.com>
Cc: <stable@vger.kernel.org>

 mm/hmm.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/hmm.c b/mm/hmm.c
index 9871d3c3cd07..2b307992f86c 100644
--- a/mm/hmm.c
+++ b/mm/hmm.c
@@ -355,7 +355,8 @@ static int hmm_vma_handle_absent_pmd(struct mm_walk *walk, unsigned long start,
 	    range->dev_private_owner) {
 		unsigned long cpu_flags = HMM_PFN_VALID |
 			hmm_pfn_flags_order(PMD_SHIFT - PAGE_SHIFT);
-		unsigned long pfn = softleaf_to_pfn(entry);
+		unsigned long pfn = softleaf_to_pfn(entry) +
+			((start & ~PMD_MASK) >> PAGE_SHIFT);
 		unsigned long i;
 
 		if (softleaf_is_device_private_write(entry))

