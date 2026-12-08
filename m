Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748168;
	b=DIEP6yiIRdPyxmLXajPxMjfeFDW0HNfuds6yj+lv9W1dMKI0IDCXJBdtA6iEQ0Pff4BO
	 OqvVhfPfTvV9lXkoj68YKbqtDF37KeedYmfDay52xTKNkdptKsl+N6GxveT++/7fhXYpO
	 9s+K2nLXzMlhmVL0oFagQ3BSBEYuI+EksBzPxCoPcyTDE2dya1XbkCYgsizF0/+6fqMLA
	 5l+KyX7n3XcOQskdKC9aaC9Zlg7OJQ3F/fs6nbLtazXM5/tglFTBNR/bHT35xR2UM1x09
	 KslqoW4+8ul54WHrfBNFkNlsg2hf7KwBhwEqHBY+lPA2XZRzMaxlyfMuB1k7GUvSuQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748168;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qw40XCKJNiarMMkb/Ini2Er0ryLCLSVDdf/57X9r9ec=;
	b=hhTgvxf+nkjAH888UACi8MqobMnLJa8tKiwGIN+jUQ0P6CCNfLA1IQhvnCkKO3FuUH68
	 3x3+W98TovBnOrSvvUdx+XCRlrdrUdpo1rfvHVUegtoqxXKevftcHLZzwcu6m9s4JRucU
	 2u0Zpv9sx0ecQui7kJP0DlvF+rY8+HANRgg7YoIyoGwFH+hWOzf/1JQzl21Q03oBuok7J
	 xKrPNCF8NI6pNip7LzH22bZzGANNbuYa0Cv8RCaxQEJ4Kid06E/XXTs7+qChEKEairBxx
	 makc+oYbeb0qngkpoHRIiAtdW5cnu92mfOKUvA+jPl7GiqU5cnUEic/koxN6kaFOWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfjNhAMh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2F3606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:42:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CfjNhAMh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 08ABE1F0092B;
	Tue,  8 Dec 2026 16:42:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748167;
	bh=qw40XCKJNiarMMkb/Ini2Er0ryLCLSVDdf/57X9r9ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CfjNhAMh2WypTv1ufMfXgwE6kBi6n2UwtjBGQDkOQRfXazRNq766rFKVh2V2WsMuC
	 M+cZI80V9lotSq6X+b/DbRB5I8hv5qWeqSWS3r/PImn6gxel5fLjb0GiWlV1TwWLbi
	 b94pybYvvQYQRSTwSTjX1VXZaBH5Lo2viXksw3pX3WTArqAheTGWsEOEWmNz5lfVPS
	 4kwlb9RjqFz427hO9iWI6TMNxh1FPcTTePpdgd2/UrFHdyBsCv262uwvR3Ez8Z/GAQ
	 kTC2z8A1cYvxyOHjB2DEMSBDRCmWdZ2CWQQV/IfmkbyVR9mqk8Te7f4HYLC5/JxJM4
	 mWzrNA/f8jDNQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daniel Wade <danjwade95@gmail.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Tue,  8 Dec 2026 11:42:45 -0500
Message-ID: <20261208164228.2902670-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120736-untagged-applause-3129@gregkh>
References: <2026120736-untagged-applause-3129@gregkh>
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

From: Daniel Wade <danjwade95@gmail.com>

[ Upstream commit e81dfb6df941a84ec004b1eff0a5492ca919d537 ]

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
[ sashal: Adjusted wp_page_copy() context for page-based mk_pte() and the pte_uffd_wp() and pte_mkuffd_wp() helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 87436da4a9f35..d6246e5d4d51b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3427,8 +3427,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = mk_pte(&new_folio->page, vma->vm_page_prot);
 		entry = pte_sw_mkyoung(entry);
 		if (unlikely(unshare)) {
+			entry = pte_mkdirty(entry);
 			if (pte_soft_dirty(vmf->orig_pte))
 				entry = pte_mksoft_dirty(entry);
+			else
+				entry = pte_clear_soft_dirty(entry);
 			if (pte_uffd_wp(vmf->orig_pte))
 				entry = pte_mkuffd_wp(entry);
 		} else {
-- 
2.53.0

