Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649590;
	b=QTNyRjZgDzfWu5KiH5zD6zlKvwZbIR541zGqLOPvzMFCoN2za8Ad2ptI7EyZkA6jfeli
	 i6Y0ZRaswvdh0jozZswyaKFo/99mU75DVefmlwbXtDFT+IG3FGhlBGbR1Mk0771sZUwKa
	 F7D51M+xOoG9PIi4R2159P2e82jOjgn7dq6af5TB9gZmzJ2hXUdnj8hBpvSLfTqTmBm5W
	 DQxNdU3CTaVmDcebYxJfXsONjKFIXgTeb6lQHID0N0xvxkM4441ZCFvwqq/eLcbFPGOVn
	 W9/o5Uh3Ixi9KNW9LB/9tWfaTmVNzR9ZVStnv5x0DumqNjou0n7/L+zG9WreYWVKZJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649590;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AKPkxgxIlA2Llaa3g2QJ1ZZyOcprOEIZArFHdgP6+oY=;
	b=j+nuoY2KGgk0Gsyg5XlWcOOxcOTfhtBjSFc5o0d2nhqQgFHfFms2fztexexmEJorSyZv
	 K0g25xwok9cbCUMMH8OrvHEuWZ+eI7hjqkzr9b/YDXkGV69DjyZE0Tilyz2m/QrDqHPrp
	 dyZRfLF0U2CODaK++PM/sapxewLPVZoAzdGID6rOoqgGxQrJedMaMR7dASDqBuRQ8MvdV
	 R7wgL/8lWtfYXCAK0I9+/TBcpJuiVUr1FhXm9HkVN6PSXc1lV4J51s94BaekvKNPyGOhL
	 HkjgIJkFU9B7sNsOToUXHJWSPNlUhxjnJB9xcvsRuNcZ48Hxzh2qssAuozmpzaiEOiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OvCeJKNO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610EA606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OvCeJKNO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB3F1F00936;
	Mon,  7 Dec 2026 13:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649590;
	bh=AKPkxgxIlA2Llaa3g2QJ1ZZyOcprOEIZArFHdgP6+oY=;
	h=Subject:To:Cc:From:Date;
	b=OvCeJKNOmHdfE9/L0CY8Tg46a2qoCKhBxyWygZj3irsEmnbfFEgyHGN+WCgPgOmTv
	 k2eLozyS0MJOAVWyZCUjZs913LKuwga4drLh+dIiUQ4ORYUlyP0OOl7T9HZh65mWT9
	 VI2g3dB1UOhguWlv5nUmlorqy2nalK0KLbPr7chI=
Subject: FAILED: patch "[PATCH] mm/memory: mark unshare copies dirty to fix MADV_FREE data" failed to apply to 6.6-stable tree
To: danjwade95@gmail.com,david@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:19:37 +0900
Message-ID: <2026120737-exonerate-floral-3aae@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x e81dfb6df941a84ec004b1eff0a5492ca919d537
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120737-exonerate-floral-3aae@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e81dfb6df941a84ec004b1eff0a5492ca919d537 Mon Sep 17 00:00:00 2001
From: Daniel Wade <danjwade95@gmail.com>
Date: Tue, 17 Nov 2026 20:36:22 +1030
Subject: [PATCH] mm/memory: mark unshare copies dirty to fix MADV_FREE data
 loss

wp_page_copy() only calls pte_mkdirty() for write faults, so the copy it
makes for FAULT_FLAG_UNSHARE comes out clean. Nothing marks the folio
dirty either and there is no swap entry.

Unshare faults come from R/O GUP pins, like process_vm_readv() on a page
shared with a child. If the process forks after the pin is gone,
MADV_FREE in one of them marks the folio lazyfree and reclaim frees it.
The other process then reads zeroes.

Mark the copy's PTE dirty. pte_mkdirty() also sets soft-dirty on x86, so
take soft-dirty from the old PTE in both directions.

Side effect: smaps and numa_maps count an unshare copy as Private_Dirty
or Shared_Dirty rather than _Clean.

Fixes: c89357e27f20 ("mm: support GUP-triggered unsharing of anonymous pages")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261117100622.807-1-danjwade95@gmail.com
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

diff --git a/mm/memory.c b/mm/memory.c
index cd954afb146f..aa6e59323197 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4149,8 +4149,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = folio_mk_pte(new_folio, vma->vm_page_prot);
 		entry = pte_sw_mkyoung(entry);
 		if (unlikely(unshare)) {
+			entry = pte_mkdirty(entry);
 			if (pte_soft_dirty(vmf->orig_pte))
 				entry = pte_mksoft_dirty(entry);
+			else
+				entry = pte_clear_soft_dirty(entry);
 			if (pte_uffd(vmf->orig_pte)) {
 				entry = pte_mkuffd(entry);
 				if (userfaultfd_rwp(vma))

