Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751689;
	b=WEfNg6LDBKby3DP0xwO+cb1NC/jte6PjCGlImXXzHTqHynObFMl08BeEiWXNc+jLU/af
	 3w2PhvO3htYqnRZ4o994+aalVoTP8TAWFVrY4HLb0Uds0J03N08KEBjVqgLeZE7hceek9
	 1MrtczLfrXtqgcWAFZ1C9yLv70BUY8GQsytsL523jtRGOI3G85PXLaN1gE6foPZkrFZno
	 uhDD1GXPlkLwshn8DP7ZYnFeH9Zw7RJJ4tHz5s9MjP2QHlR3tR5R2cUMm6+qx651/ENDI
	 Id3jrXlAYf5EiCn4UAjeV3cRlsUzk7W1wy5+guIaWCQHxKp+K+9NfLn4g6vL3a8jgOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gxLIk0QXxydw5q5PCiFVDFCD6wxguqvPK9PAZMxz/Ec=;
	b=Bd8fdMNRV0MAeU/7RCvt5gQSYlq04FwHVv5fSkIPmMtMpmItk/CZ2o4rskjqfpn1zeKB
	 /B4bIwW3Wwclly0esrShW7Rlgn0Iul1LYXxNiuL/e3VmnuxJygcMi5AQWRdBNr1lz8qAO
	 dM5yjyD8p/rcflY0CIY+CAG2thMbFj92K/laU/x6ROfHkA6N4I/um8DerGb5Kc7bKtsWD
	 Cl2rfajmZhhb7gEjJR9nDT0qXnp7+U0rYZbAwB5weXXCg+c5unSA/yfKzPrtYLSaMZ1km
	 uvRjoGwnZx00Aq/JyJ4eISoCyBHfvhp1TUZN2XRCgBplxb07k3vfl2j7nkknWENzHgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOpNX+CQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46FF3606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 17:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOpNX+CQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F29E1F0092B;
	Tue,  8 Dec 2026 17:41:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796751688;
	bh=gxLIk0QXxydw5q5PCiFVDFCD6wxguqvPK9PAZMxz/Ec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TOpNX+CQx56kmMRirbzPG9i7kS8evJPCv5ZXy0ocK1ONWdVTU8UPwT7VbJvN0nHTu
	 hi26rqTUsW2J5o30utClP9D6n8TnUm2RXdKkuc4z/faV8cMRAD+Uk67wkrYRgWO9Vq
	 ebI34hrhy6OLl+B4X66ZAXeHAyAK+3VhMocVs8kvkgMT+TJySoadPwFnrhJ3ERCeky
	 FhAqW/ddS2MQ0FPUSYaQsyrCktk/ZCvK5DZ1+4cd4MvaatmRGHCvbt/XkTomFukeOV
	 7BEacu8e1vT0ApU1tzsTrKT5pIXZeZxdyRjmV98drnIDzoppuYyD7sbj7ciAZnge0M
	 foEoNfu+7CVEA==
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
Subject: [PATCH 6.1.y] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Tue,  8 Dec 2026 12:41:25 -0500
Message-ID: <20261208174118.3236916-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026120707-stout-scalping-86bf@gregkh>
References: <2026120707-stout-scalping-86bf@gregkh>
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
index 5611d127363e4..bf5d6555aee62 100644
--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -307,7 +307,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);
-- 
2.53.0

