Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751189;
	b=YKCB758EDArZ6Mf2D8YQsxaDPm0GMhUVHOxzZ9vkByVY3eqiY8yyfzDPi7TKfo4JoO9f
	 Fvy7DKE3SnvafDwSEArBTpvWQVY5EW6G03KF5ejQisnEeGXKYgAMVvbLRQUWtkBpAJoGF
	 tgoAvgGcKkm4Qtg+QD3toikp4gquhZIkCbXnwhzI1HwqTUe0E6bQoiGus2gPnWxWHKPul
	 C0IZk6kAO1vkPLglC8iyxZ5JN3/vtzYM72JKnXcDLBtOnivImy2BbBruTYgguiIs1Qtlp
	 VyHaOm6b+ro8qGjSKolvclghhCZmd8zh+nn//bUNbcmI+bSAfOZ61GaWa9RKb8nCQyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=7B1v3gYGGIpMG37UDIqnTMR+968KI4DhcW63JU3/vgE=;
	b=Vc2S3G5y6DQUyHC1HDiCfv00o9ra+dHyBJoVxNd/tqADIblt67ENnzd1Ftx6Z+IjdFSL
	 sm7yES0tlXyeSU6oQ0Y16HiHUx2YtkQR7j06sneOuDoVf4PCuyRvRDV6z2Qi6GWdCcaNh
	 gsoeQ+wqggXPxZTCMgujhVJ5S5uTMeZ09g3WxOuWqhxfjObL/egWnRJQOO+LnthOFr+b+
	 euCNlaiU9R3uEfpvd6qdgAhJDZqxEeof0tAbMWsGRVzT4ThdSgUfquzcF0L+QrGJiTO1X
	 1aW1nw/uCelOjN5rphDXqEBp9/SgcK+EBMjL2P+dSJPT8dRIv3A1MTgR73U7Fq0XJWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG7jRPwf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FBCD606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:33:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG7jRPwf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DB211F00A04;
	Tue,  8 Dec 2026 17:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751188;
	bh=7B1v3gYGGIpMG37UDIqnTMR+968KI4DhcW63JU3/vgE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HG7jRPwfvx35QIUbMrRGMnrZL4Di4RElEr63iqSpKDLH7xep6vRsxXQL+GOXeF3KG
	 CJIs9dfZDjhuj3VclwFaxV4x3jzbW9/72EztKOPaY700BIwnw1GCMlcAYCw5IZwDor
	 bEHj67cNP2EsrIGe3ua/VxD4sPqf8xWwQY2n0HWEnKBPDxoSyzVlXzxbNI7GWon+Ek
	 bjtUBonQiDmIZ96fM3ZD4nQ92GTxlVw67vtLrn7KTR/Uw1n2q1lgvVa1Z4YAdqQM45
	 SbBJTi8HccAh8ojKHEU+4XeN4KLtSu6uarlGYaRwCmX3bs5prsazoy+p7FfhfS17Cy
	 g9leUj/UrPcXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Tue,  8 Dec 2026 12:33:06 -0500
Message-ID: <20261208173259.3207358-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120705-icky-dotted-7cb5@gregkh>
References: <2026120705-icky-dotted-7cb5@gregkh>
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

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit fe7e4ee305cf62f86e2545b7f657949399af8aeb ]

phys_mem_access_prot() stores "pfn << PAGE_SHIFT" in a phys_addr_t.  The
shift is evaluated as unsigned long, so on a 32-bit kernel with
CONFIG_PHYS_ADDR_T_64BIT an address above 4 GiB is truncated before
uncached_access() compares it with __pa(high_memory).

mmap_mem_prepare() already shifts in phys_addr_t, so the mapping is
accepted and then left cacheable.  PFN_PHYS() casts before the shift.

On a MIPS32 XPA Malta guest, mmap of /dev/mem at 0xf00000000 without
O_DSYNC used the boot CCA.  The same mapping with O_DSYNC was uncached.
With PFN_PHYS() both are uncached.

Link: https://patch.msgid.link/20261113193812.1239880-1-ivanrwcm25@gmail.com
Fixes: 7e6735c3578e ("/dev/mem: use phys_addr_t for physical addresses")
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org>

 mm/char-mem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/char/mem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/mem.c b/drivers/char/mem.c
index 5b93c92c2cf19..760d5eeb8b9e8 100644
--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -270,7 +270,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);
-- 
2.53.0

