Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653524;
	b=XzkaiajT+sLxydgnplaPpur7WwlOFCPvFNWXVzgn107P5PBTdXSt1cwFnnU5qIPkABt8
	 J4VG3VmYwk8rDDzhJsIvatcCJmKSHBJw9EoIA+jJE2argt5LjyOsioK7JLvxNcuIb/J3B
	 UdFLxLT+NWfeTCbFDbbfETUVr446LabZW+vDPEftgTMDC/1J5hG5ZWPncgL3nj53sii72
	 rhQRhGDncBrFt5fCj+dfwsp8x7Xjmj2qFMixGt+hoFVXBxiciN+gxTtcwglYeHEvO9CiT
	 7/ePZFPi5xiQAZwqk2vezriEuKDfkIzxmW5TILNkb4HvWqzcRRFY4dhNt9r8ldV7FHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653524;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=hHuL0KlxFSWzvrS/IKY7vb/ZxQ/H036LLUab9X8Oys4=;
	b=M8xVGKZXFq2awBFKBbAalpPxC7SQ2szrgMwhY9OgYYm++FWc1r1urOmz5Eh93qG8izgY
	 jtnJSF+DNIWdWL2PpUR37pz9C5StS+bPbqL9UEQQPXSLDw8+SAtj1IPulosppqXUXIHGr
	 sztn7ws+Zf5UL/8ZcNaI4syhY0ERVzKUguPrF77zjKq9mr1osa8kDickGtnEPNbiBYX8i
	 HcNzA0RmFJS86dG+L8X9+vxcShmN9G8o23tZjQufY2QfM3pnjFrttBn54e9AsWzWmUgKc
	 tql0xACC79STYwjHWw6WCxDWBohtGKlbKJdpBwtEGHCJHvbrt8y3sS8oU0FUciIpj0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LXUlTTU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A093C606A32D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 14:25:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LXUlTTU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18D11F00A07;
	Mon,  7 Dec 2026 14:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796653524;
	bh=hHuL0KlxFSWzvrS/IKY7vb/ZxQ/H036LLUab9X8Oys4=;
	h=Subject:To:Cc:From:Date;
	b=LXUlTTU/tYgbJz99CKeGNKBoI7G5/1Kbl5evFcNI5+YE+d8cvmAm74jfwpbnayYAf
	 n2yPHfI7lh4pL+BCBkZeNFfpw3Y+cQAAjeIgEuiJku7vHqLooSyyHJUYa5Udu4M9J7
	 Uefw/9RKudM+Gnewm+IZ9NIXjl5B3J4ntL2ylOqo=
Subject: FAILED: patch "[PATCH] hugetlbfs: fix unmapping folios from private VMAs" failed to apply to 6.1-stable tree
To: josef@toxicpanda.com,4ncienth@gmail.com,ackerleytng@google.com,agordeev@linux.ibm.com,airlied@redhat.com,akpm@linux-foundation.org,aneesh.kumar@kernel.org,apw@canonical.com,arnd@arndb.de,baolin.wang@linux.alibaba.com,borntraeger@linux.ibm.com,corbet@lwn.net,david@kernel.org,gor@linux.ibm.com,gourry@gourry.net,hca@linux.ibm.com,hughd@google.com,jgg@ziepe.ca,kraxel@redhat.com,leitao@debian.org,liam@infradead.org,linmiaohe@huawei.com,ljs@kernel.org,luojiajun3@huawei.com,mason@kernel.org,mgorman@suse.de,mhocko@suse.com,muchun.song@linux.dev,nao.horiguchi@gmail.com,npiggin@gmail.com,osalvador@kernel.org,osalvador@suse.de,peterx@redhat.com,peterz@infradead.org,rdunlap@infradead.org,riel@surriel.com,rppt@kernel.org,skhan@linuxfoundation.org,stable@vger.kernel.org,surenb@google.com,svens@linux.ibm.com,vbabka@kernel.org,vivek.kasireddy@intel.com,will@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 23:25:21 +0900
Message-ID: <2026120721-violate-lemon-41b4@gregkh>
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
git cherry-pick -x da48afefa78d358da74e7cef435e18c28451277a
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120721-violate-lemon-41b4@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From da48afefa78d358da74e7cef435e18c28451277a Mon Sep 17 00:00:00 2001
From: Josef Bacik <josef@toxicpanda.com>
Date: Mon, 16 Nov 2026 19:29:28 +0100
Subject: [PATCH] hugetlbfs: fix unmapping folios from private VMAs

hugetlb_unmap_file_folio() assumes vm_private_data points to a struct
hugetlb_vma_lock when hugetlb_vma_trylock_write() fails. Since hugetlb VMA
locking was extended to private VMAs, this can also happen when
vm_private_data contains a resv_map pointer; treating it as a
hugetlb_vma_lock corrupts memory and can cause crashes or hangs.

Only take the VMA lock when a shareable lock exists, as additional locking
is only needed for PMD table sharing. The fault mutex and i_mmap_rwsem
already provide the required protection for private VMAs.

Fix generated by an LLM and sent by Josef Bacik in private.

[david@kernel.org: simplify description and comment]
Link: https://patch.msgid.link/20261116-fixes_hugetlb-v2-7-4dd9e94ea9ac@kernel.org
Fixes: bf4916922c60 ("hugetlbfs: extend hugetlb_vma_lock to private VMAs")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Tested-by: Daehyeon Ko <4ncienth@gmail.com>
  Link: https://lore.kernel.org/20261116-fixes_hugetlb-v2-7-4dd9e94ea9ac@kernel.org
Acked-by: Muchun Song <muchun.song@linux.dev>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
  Link: https://lore.kernel.org/179490430300.482102.17633361840450824485.b4-reply@b4
Acked-by: Oscar Salvador (SUSE) <osalvador@kernel.org>
Cc: Oscar Salvador <osalvador@suse.de>
Cc: Naoya Horiguchi <nao.horiguchi@gmail.com>
Cc: Mel Gorman <mgorman@suse.de>
Cc: Andy Whitcroft <apw@canonical.com>
Cc: Miaohe Lin <linmiaohe@huawei.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Rik van Riel <riel@surriel.com>
Cc: Hugh Dickins <hughd@google.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Vivek Kasireddy <vivek.kasireddy@intel.com>
Cc: Dave Airlie <airlied@redhat.com>
Cc: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: Breno Leitao <leitao@debian.org>
Cc: Will Deacon <will@kernel.org>
Cc: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Christian Borntraeger <borntraeger@linux.ibm.com>
Cc: Sven Schnelle <svens@linux.ibm.com>
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Gerd Hoffmann <kraxel@redhat.com>
Cc: Chris Mason <mason@kernel.org>
Cc: luojiajun <luojiajun3@huawei.com>
Cc: Ackerley Tng <ackerleytng@google.com>
Cc: <stable@vger.kernel.org>

 fs/hugetlbfs/inode.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index d6ec140365e1..f83c85caf874 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -401,6 +401,16 @@ static void hugetlb_unmap_file_folio(struct hstate *h,
 		if (!hugetlb_vma_maps_pfn(vma, v_start, pfn))
 			continue;
 
+		/*
+		 * We only need additional VMA locking here for PMD table
+		 * sharing, which synchronizes on the shareable lock.
+		 */
+		if (!__vma_shareable_lock(vma)) {
+			unmap_hugepage_range(vma, v_start, v_end, NULL,
+					     ZAP_FLAG_DROP_MARKER);
+			continue;
+		}
+
 		if (!hugetlb_vma_trylock_write(vma)) {
 			vma_lock = vma->vm_private_data;
 			/*

