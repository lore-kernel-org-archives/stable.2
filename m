Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751434;
	b=PfIqms6M0v/8LJueYizpAVC9oLfqdcEppxleWRS1eyV3/dIxzP75l+eTSZv/eVf9oOLv
	 nrm3WOwvR9o5/DcKgMafbDJEG03uZakzguN5gMr1frS431LaNPNnuSQNsG9dhnSwcRWHo
	 KRBnU3+bhKYUfON3yCqC0djhUDzKkuEpLawhOUbFfLURCFfoHi5u0DHsRywprxlmf6WxQ
	 ufnRXy/5fHGjbukJPGxV7jdqOOw6XKokCPGiSTr/e9Fojp2/im1Rdii8j3AwXLx2iTiKh
	 NOqZdnVcc8ANOesg6cj4toPU4PN9ziTMEq4PYYBSjnavvP2kcf6q87X+Vrn8bLdwCXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Z2Ar3YO60IkdKCI+J7sAyUm0kbXTGjIhga1/v3BkD70=;
	b=FTNBYHapY1nBJllg5lx/hcQYtZtsNF2ZvFu2yLBL8oymfIbou4gsrw5zfnNm1tbqx/G7
	 Aykys33qexe3Lb+hAgxmgUWQ0rdOkyy1A7YqsUiOvd/a3cQrw2cdTQFmpOpXgELgU5As+
	 19QHXs/i5WSTGabf3iCRq6VD1Wu2gOkOz2k53TnhqVE6Xba62X4VZGXG46wXlneA3zg5U
	 bfnT5Gjb6Eru7Txd9vqy8xUauWl2I3zo6jDhlvsS7OSNAby/4hSEsmuq7xVCfx3V6Vsgp
	 SpvZS9LwCrtOHtNNZYF1XpywVvmGcykGoEg5PTjJh+1ksSgfKA5wXR1I8mNZNqnIRTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQmvOKX6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82134606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FQmvOKX6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BBD871F0092B;
	Tue,  8 Dec 2026 17:37:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751434;
	bh=Z2Ar3YO60IkdKCI+J7sAyUm0kbXTGjIhga1/v3BkD70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FQmvOKX6u/CYm3mdSJurVRLyF6zJOEhvs4v5jJfFvfLVsBLo00x19wCatL2igJRl+
	 Jz7Gnl8WFQdLpg3uIpIngNSTIxjp+fSF5KcJkNqwh7zdBw9rV2kSA0veWVynAvB1LD
	 LfKRVkD4oNqrIXZbL8BcaY7OsKvQN1yW7VIaD/ELofGsBHbKM0OH5RuyAjE9TJ+cSg
	 P2za4kFr0YxEVgD/xYE6cQ2TgMdAvxgD2l5JFqs+uA8H8+yEaLoipEqaV2/1bmuWPE
	 D97/nPZ6r8PSiUeep/VHI4bRvepAMPlFN1aEBSY9y+JHVY246dngQo4sU4FLcKv73V
	 XBXR88YCUNreA==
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
Subject: [PATCH 6.12.y] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Tue,  8 Dec 2026 12:37:11 -0500
Message-ID: <20261208173702.3230337-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120706-hatchery-ruined-3b07@gregkh>
References: <2026120706-hatchery-ruined-3b07@gregkh>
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
index 169eed162a7fb..7312786da701f 100644
--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -288,7 +288,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);
-- 
2.53.0

