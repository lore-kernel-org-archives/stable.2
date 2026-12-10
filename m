Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916179;
	b=UQhi9D2W3ZGU98N5CXiOVi8NXUs56MsDWN5LmyXvv6HNkWqAk+TNw/tk9xIY9UYr7BTM
	 JoA7CyfXNcs0GjJTcBhpydqUNPi9rxL8cvXlPYbrPrCQhvr9yZz4qGzZKEPqC270UrTsf
	 86JCnmv1iSe6535+mDr7+5EcBNktOxUUQ6LAiRRsxvqJNuFe5/RMzRTBy7ppkh446Omp8
	 nqm/+3h1hjvKssVb+VLW/I09mY5m2FYmkX6aGOcT7phMyfo1xxoUWdU5BbbTNrWZpUyey
	 B+/enmGLfv0zSPJhx1vfMGoKWsa9/OWHAdIgWCTXOoAE1ErObJKCCRmq+WdNV2z7yNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916179;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KWoZ7NWmNwKa53R1TdwmwrU7hypTjR8Xg/cvG3OswVA=;
	b=ZNQPXaqu32UwQmrC+tNEw5nXsreJq93+8LLcsJVhzySfLeOdm3wgM/O5GBEa/gpYBUO2
	 JpUW6HJzxw+r2LOjBN1xHxaroZ+k6UYg2rgAsGhWEiJFtfoqHUu7r1cilCwYpseDpDbj1
	 dn9+KyZvw1rr4LrWYI5+Z1Ai7IWtsdK2vDlHPP06KVfG9IQ65xhiAnDLbPChmmlmieHLu
	 tOGfI+S3bRySNMt7CyxniHFOWAMKX5GW138th1h10WSA0pCenbrzucEBRFXRjgDV2v/VH
	 c3MgOcPA8sPtTHEe58a+znS+tHdoxK4WXDKfhZCBHE2J5N7IrROu1gO100uFLrCnBew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVj71ItE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C1A606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVj71ItE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 705E51F00936;
	Thu, 10 Dec 2026 15:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916179;
	bh=KWoZ7NWmNwKa53R1TdwmwrU7hypTjR8Xg/cvG3OswVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NVj71ItEy2H3zYnECVKIfr1QGGtwRa4vnUwJI38GL62cOM8gGixye6+2h+OVIhj5x
	 KmsDszfK/Y+x250qCwS61FHHyuwfgrtMuF4AKM2IVNg+ZjOxQxuox+iFRUDZ+vjwOo
	 0d0vGUkRBwBMzZRTr0ex34jcUM3zxV5SyTCwh6rxgz7t5qik0UmtiAJpBF9tUIGXA5
	 c0nl3l6YBNcrJqkSNQu56TSLuuE9yEjkDh7ihuCxQ/c9bJv57cTJSXbQ0f9QZ1LicF
	 4ZhyY6R32QP6HKPsCDRFdgQ4EIO5HAsfyaQwiiEOFv8V8oyvMA/f64KKW+fltXzkvm
	 SifinzqZ8HocQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm: report all-zero cachestat for DAX mappings
Date: Thu, 10 Dec 2026 10:22:57 -0500
Message-ID: <20261210152231.3394661-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121044-contort-portside-7805@gregkh>
References: <2026121044-contort-portside-7805@gregkh>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

[ Upstream commit a0b98d51112dc0f369c26d0b5db0e5a787d431cc ]

filemap_cachestat() treats every xarray value entry as a workingset
shadow.  On DAX mappings, value entries are DAX exceptional entries: same
value bit, different bit layout (flags in the low bits, pfn above).
Decoded as a shadow, a DAX entry yields a bogus node id; NODE_DATA() for
it can be NULL, and lru_gen_test_recent() then dereferences it:

  Oops: general protection fault
  RIP: 0010:lru_gen_test_recent+0xde/0x300
  Call Trace:
   workingset_test_recent
   filemap_cachestat
   __x64_sys_cachestat

Any writable file on a DAX mount triggers this once an mmap write fault
has populated entries.

DAX mappings have no page cache, so none of the cachestat fields make
sense for them.  Skip the xarray walk for them and report all zeros, and
document the behaviour in the syscall's kernel-doc.

This issue was discovered by Tencent CodeBuddy Security.

Link: https://patch.msgid.link/20261125030432.274396-1-bsdhenrymartin@gmail.com
Fixes: cf264e1329fb ("cachestat: implement cachestat syscall")
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: <stable@vger.kernel.org>

 mm/filemap.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

[ sashal: Used f.file instead of fd_file(f) while keeping fdput(f) outside the dax_mapping() guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/filemap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index ebac2fb355b65..4ce29cda728f7 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4343,7 +4343,8 @@ static inline bool can_do_cachestat(struct file *f)
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4396,7 +4397,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int, fd,
 		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
 	memset(&cs, 0, sizeof(struct cachestat));
 	mapping = f.file->f_mapping;
-	filemap_cachestat(mapping, first_index, last_index, &cs);
+
+	/* DAX mappings have no page cache; report all zeros. */
+	if (!dax_mapping(mapping))
+		filemap_cachestat(mapping, first_index, last_index, &cs);
 	fdput(f);
 
 	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
-- 
2.53.0

