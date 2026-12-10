Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915789;
	b=QeW5nU+5p6oG94SOW+XSN4fGGjXgFmthHCnKNY3Bb0E7xsuDtA9ZNoATH0Xwly+WYPnV
	 hjkQT05N+izA9tGjOU80JeaniEQEftRLPC+ZMVt7hYWstzTnm2h43x5Nog3V8NtwoBGZ1
	 TnoctkS5CTii7UUeZI5aQA6C2fhxWIvyNvrKPEPUi6iBlH14rC0yOW59TJ0qPC+OnTbII
	 ipZBp1tZG2wIZ3nTo0NkygNmxX1dmcUJHZHiYFPrgOF34i/lUZfwj5vQpEpg7ZnEbC/w6
	 V6uphTemMcx1XA/B8uxnL4FBCj8vO/2irv7wbctbgbfmiy9bk7i1YVtewmvjLJsSsQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915789;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MlMfrWsQgOSl2YnRpN+VG7MjdtBI7bpQBXKeRxQqGXw=;
	b=CSLenxdHjU1nlW/nXUvJQx5RYIdE2ONHNF7PJH0ubcslzlArEdvnpccNTsip+ZDOJuIv
	 ANO7juSjsZXzp0Gz3lyX3kgRbC5d5JNtaLVuxPZlPo0+AmG9qIwHe6ZxX0nS/VKORSfm5
	 Vz1rFyFb/yjxCm1Ts0HR8ULZbH1aBWAQ53BfzJZ61KkR3K8vUORSDeKb6re6fXBe4h1YC
	 KKa9l0PvPR6GvrXRK3mVx8IcouZRs1462CWEr6ACP1k68/urucZR32A9+rkDtf+DNffpZ
	 0LyFD6DHevs2fWvlSZumBfx8g0u9RClPv5RilT3IDKEslDwXA9LnZ+scNL8gZEoCz/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx8+0BT4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6D8C606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 15:16:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gx8+0BT4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 990661F0092B;
	Thu, 10 Dec 2026 15:16:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796915789;
	bh=MlMfrWsQgOSl2YnRpN+VG7MjdtBI7bpQBXKeRxQqGXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gx8+0BT4Sz++rvPjKwkmu1Z3liMyhCn/zcUKPyzDf1BtD7aT3JCP41jEOXZq+QOtv
	 7A/NRxYsWQAFIVu7O5jVLfEVIa3aQ1TjoJbwN9fl7o3LyeBAJ7r7crtXxOYffYEUR+
	 wA64/R27VGTJCZ9MhWn1qrD1HVWILTRnU8Xb2bRdLPGd1q3TPCzUgxRxs05R1AG5zs
	 zJLTgENVz/1MS5V+wI3iq/sXWmshpXeOu6lmjYHKIR4BBx/DymUyXJv+4Uy+yxsT74
	 T+Lrd7eV+/DcJs4/z3+gdCKQboS57G1koYlplVaQRa8DWo0g0ka2EksvqF6zHK0ImV
	 ucGVhA8Ns+iGw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Henry Martin <bsdhenrymartin@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] mm: report all-zero cachestat for DAX mappings
Date: Thu, 10 Dec 2026 10:16:27 -0500
Message-ID: <20261210151609.3387758-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121044-array-confident-8eee@gregkh>
References: <2026121044-array-confident-8eee@gregkh>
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

[ sashal: Retained the explicit fdput(f) after the DAX guard in cachestat() in place of upstream’s automatic file reference release. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/filemap.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index c8bdbbfe52e96..9790e5f7cb011 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4451,7 +4451,8 @@ static inline bool can_do_cachestat(struct file *f)
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4504,7 +4505,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int, fd,
 		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
 	memset(&cs, 0, sizeof(struct cachestat));
 	mapping = fd_file(f)->f_mapping;
-	filemap_cachestat(mapping, first_index, last_index, &cs);
+
+	/* DAX mappings have no page cache; report all zeros. */
+	if (!dax_mapping(mapping))
+		filemap_cachestat(mapping, first_index, last_index, &cs);
 	fdput(f);
 
 	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
-- 
2.53.0

