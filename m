Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751573;
	b=y9EJwt+A3vE3JHQdbiVMOEF7dmFaFuMK13/9g64fCVRkOPIVuHDuTj5sMDsWWeFTptTa
	 eu6TLJTE1rg4Lp7D7y+DgkBk8GgNQnpyjr7w4ZxZsSp69P1nSgB/AGnNmbkapgTPysQmj
	 bJi2rVT6drNR1KYQ036C2fZJ73Qqejy8UBnnNn7jRaLhzVtQoBh+l4eDK7/70V03swaRY
	 9gjymqFw9wHNQMGwHmJHjzMQRXuZt97Oo5CMMUL8zOSn3+d8GfukrSoSOLIVvSTHOP7iO
	 Lb3DwsdxZazgjDLX3d7QV0pf1wx9crZ11tuPjxQWZqBV+/gdiCRZcLYLzwehA46xeTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751573;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VnTZ+jiDwCMzGqjA4rpxAWrTgjw+8KvEk8ZNEQi0vGo=;
	b=U2QPdg6cbMv/tphGfbALfeF/BBwxUJzmMiVzkR4s4eIFmstE4JKpEtLff3utHE/BEVDL
	 8PesLMpHIILkAJbDHLn1luBDHB+2aVDdFSblwY9KSC76xHi6Mna3CIsYm23glSk0XQMYS
	 QUV5KnwjJPDKKb4EelwGd2IGaXgXbunEQo+CHzRvJFqzqeoa4am4himyhOmytzfQeXKJa
	 US1KIMvefh/sZVtDdobs8H/bx6x5FUiQNk9qHVqUjVikOHz0SElgVWXGQbc6BZIPFqENi
	 awl7ukVlV8Nkldb1yOv4dJruZ1knGFfFayivMPvAnjK5Y6Pzm2ZOqBJXxxi/QKCmGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrdqNOFZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E6BB606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HrdqNOFZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 06A761F0092B;
	Tue,  8 Dec 2026 17:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751573;
	bh=VnTZ+jiDwCMzGqjA4rpxAWrTgjw+8KvEk8ZNEQi0vGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HrdqNOFZpQgv8wwq42gkIPHhotLdbbVGKCnNZhufcN8akq4o+tk94YqRK4yafC6AZ
	 aHybMeqTh/WO85DbM9M5I4jq98uly+YUB/P4f8HKOM+CaJs7SvpaB2imFyqGAe5yJP
	 ImsWia+WxuH+T0ZABkoZiRYFV/6Cmm6E75EZ8fNrnag40cXQrc/QeV0UBlYbsEvjxy
	 Zj+8hkh81wxzFIjUTlYaStE0suT5B8NCfN93fEIVnU0wPcXOlxK56jaeR23iVnASqC
	 vgB52p9PJsQaevewEiywoUFaefJ7pYUTAgvBBXRIkQoXtI9e1XKOGGX6vqhFAob5FU
	 orJmA/zaGsJ1w==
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
Subject: [PATCH 6.6.y] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Tue,  8 Dec 2026 12:39:30 -0500
Message-ID: <20261208173922.3233719-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120707-felt-tip-climate-77c7@gregkh>
References: <2026120707-felt-tip-climate-77c7@gregkh>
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
index 1052b0f2d4cf8..f86549caa2295 100644
--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -300,7 +300,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);
-- 
2.53.0

