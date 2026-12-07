Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649593;
	b=ZQoV5Pl8rXjVvlH1irWCdz+zqmkkVOC4l9I2NYpbNGLrh4HUDXJOlxpTNudDvC4Ltc0X
	 GmziZDiBAvwuonBh1hB/7e1/NcbNDVE5bNv9pMlCqZlmRF5A8bFxZm3lEe8uxzuLEgMOj
	 PcC7b5vvJsN4OWWHQF+VcS5nokMURvLMMJUDx/fMpXjkrWG/eebx1ZsUI5LezOD0pdlEL
	 Zbesk3gX2Z4YaFlHdejVUZ+IWlmzss3Iyqd22c9mWgwucnqqvYcFBpig5HjgDS+i0r/pf
	 XObD0dH17XPOK8TeM/qmzUh8uxFP9sh5NG9Twe4WZnRoq7yaLwy4v8NiNLkPSDvNHeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649593;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vr5lWhH5N78l+unN9GC7W5ctavhJHzCvvaCNi7puACU=;
	b=EA3xyh/bSdoXVUe3BmuGTGLRrQj4mwpFLIYTmiM1LYPxm3eRPTiM7y+a1QMwjXm3MmPM
	 y9xvps7DFjkmn1SQ2j9mboMTrM1wWr9nLXCR+FlxZUD4XrZ69i8tpYPlN/l64nBepsOxv
	 XnoddiDJj7ZQIWNS8SDNPyshLIlVc0jZgmAaeg5+u8C6l/t3V9C17GLNYIbopcfbuuIfq
	 njdD7qxrRKDicljXAOUwGdgNZnmYIaOuFyzGMEmGBSV+0mpd7NCo58RviTQJ+IlAKQ5Ze
	 ZTgp67eOrf8mceGXNkDTnStMsnd4de1jgRjD9rh6iawVqVLxhjGcxVAmjG/U+3glHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KmQMNAXu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16664606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KmQMNAXu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 071281F0093B;
	Mon,  7 Dec 2026 13:19:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649592;
	bh=vr5lWhH5N78l+unN9GC7W5ctavhJHzCvvaCNi7puACU=;
	h=Subject:To:Cc:From:Date;
	b=KmQMNAXuqpssQrW04fTAV2w2IXErI8/Bm7IQ2AXM0OFzyrhU3xkCfx9m8jDYGh5fE
	 mZSveaAWMz0QuIVdQljvoe6p1GUb7R9/6iT5dD5bQf6Ohlx3jY4u/xDYIT+Fw85nZU
	 YuiOrWg6kVi/fE41FcCLIF9LY33fsNMfoeDxguac=
Subject: FAILED: patch "[PATCH] mm/memory: mark unshare copies dirty to fix MADV_FREE data" failed to apply to 6.1-stable tree
To: danjwade95@gmail.com,david@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:19:38 +0900
Message-ID: <2026120738-ignore-defiant-1f5a@gregkh>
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
git cherry-pick -x e81dfb6df941a84ec004b1eff0a5492ca919d537
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120738-ignore-defiant-1f5a@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

