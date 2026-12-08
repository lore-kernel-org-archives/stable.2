Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751323;
	b=G+0V/mI4f5QNT30tCo5Ag5HbPd6h6y8xZOpjBfp76G/831tvCnLeUvQQfG1l+EeOJlCy
	 ALA5gLnHEyjMFmPICrEcwG0ltwqlnXSTicl90NftXwRYTV4EEldCEsaVSyrNthT30/KBi
	 QRFix9gyDZZAHX+SGZKPTbBpDotaO5yBzvmO5N0POCQknUEnxDYjZUW7OcPnq3iidaysZ
	 VQxzOmli7JsTu/2t0sP7oor9x+Mg1ey/LLcRcTFj/dub47QAwkyRaeuw9zERMjagbkdfI
	 vZas7zJPGLo0NSEaOO51Cxfz858ePNG1isDZacO5HFYggYA1V1xPG5zxUAX8MpWvAow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751323;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0GR72gjCnlrRoVaSsmlR+AOXFXJMckKDjH1S50ZAWnc=;
	b=T6jzimG/WzQwPMZBL9+jlMCxyNnAXJmk5aGCbt8XlOKNjCIBiB93vQxrS6HeAtZqAxnX
	 cM4Cd9OpKPbgs670UoJ/0ivRXaDtrUFLmHxWVDnms59ylUkadEKZkq5thBd9UE0IP+rSj
	 hS7HlGRWSkKeGdG+RMGrT1A/Ure9Mm3Jl28p8AhEJFGHufBSfksLHjTnQnROosSpqyABD
	 jGUeWPcrNyHb/fCIs1z8pnR5i3I0AKxu03Kq9H4XV/TpB5pnlvW0qPaB2Br4aPj9UzPHL
	 CgZWOXWBxpDxVORul34eX4zleZhKdAbP6/OUAuOsUEwxU+tMn9VwVn6lR0mypZAxDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg9Tcs9l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B94C1606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tg9Tcs9l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AA1C1F0092B;
	Tue,  8 Dec 2026 17:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751323;
	bh=0GR72gjCnlrRoVaSsmlR+AOXFXJMckKDjH1S50ZAWnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tg9Tcs9lSb+EcADzUnB8vJjAc014zNBY0X6OKu2zphlwgY4O83Gyw+tNdeurpjIFK
	 okCtofm+MG/eJC2sSmuGrslrXUT/EVIId2GWTgwNDlIZfDL8bykzBZZF5yYnBXtgzM
	 TWtbVNEpOBelSOZDeUvFp+s95f018YWSL/4pyPVgcEjyAsHyAkZ2o1YgK8Qeb1Z7yF
	 az0v+H9fums5ccWCKMxxKfaDwQnxFCy1cHlVWO+eav4UfpxncDBBzJvkigYCznZiFR
	 5J2GZCF0ipaGL1M4FoFmOKTfYb53sLwYe+CNhzjZuy8HCKCCL/GBZ6MQcZ5O46UEPC
	 SErM+vTrMbwFA==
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
Subject: [PATCH 6.18.y] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Tue,  8 Dec 2026 12:35:20 -0500
Message-ID: <20261208173513.3226406-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120705-five-scapegoat-f9cc@gregkh>
References: <2026120705-five-scapegoat-f9cc@gregkh>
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
index 34b815901b205..8accc54de33b8 100644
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

