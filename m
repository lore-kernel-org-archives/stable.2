Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895647;
	b=Jcj0NYo/J2b7MxDLsyogLr6kzuVAzCcBxHIiB9t5CxiwS8J7C1og5ZAwPbflx99hKbQv
	 JHDUScmCJd5wx5pd0ZqeW5jNWpOIkRauQ8mnYMEIwQZ/rUOIa4midOxoe2MOrbrLmNl2R
	 xt3F6jeYeI+c11xDTD5RSNdKFoQQ5x+kHv368OpLazJKWdUB6H/T/zfmUE7uefHV0Qu5N
	 X5sw5HIY/yTMrsr2QojwX1Nx62Agh20Wu5Iesk6uLceDjG8dsBSVcDVln/0zlTtwdnavp
	 yYUUh3gRB4n97+qaOjjHJuu9V1BvufWq7DltPwU1C0dbi0kDDdDuP4L8rhuE9URBfqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895647;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EA4gU8SmdVebi1flnNHrLyhEe2DF9ohenA/P16bkesU=;
	b=xeQhfsLG8WaxN267lcasHOd1tS4n0UEdgNulNo7CQjtHj+R/MnzbVmqtLwjbmbDF8bmQ
	 dSux/eO1zgNuzIfGL5k8IzajIbdGv0tlgsaBw1O82ywubwkZpDN2v5gLJhgN8hkCidxJw
	 VOP6EBZCOeSJyaM6ulB6Qoyz28ZX/peJxAi4Fhw/gyxeMVSI0XBcmfEkUsWE6rysQme9s
	 ViR8SbO2YFJuXCgkxql79CnUz3KBdDbR2jE5dqfYg8Tu6Y0wY1geRMMWRNwzQMARcHs9c
	 tpHMmsIOGap0lBXWJApVaZT3Ukk7z+512R0VdCPy1fhmf/FnNUnWj1AbXmagp5g7CGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fd+qIH+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AF9606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fd+qIH+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D2D81F0092B;
	Thu, 10 Dec 2026 09:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796895647;
	bh=EA4gU8SmdVebi1flnNHrLyhEe2DF9ohenA/P16bkesU=;
	h=Subject:To:Cc:From:Date;
	b=fd+qIH+ToItkjRJTHZneZAsFCKcAcSnBqNf/UnnJjb/OMJTdRXAshmOVYCdP4ABBo
	 xLVf2XOJIjdVaap0+0Z1PBeI2MphTknFTZA11YzhRLyHtyARflTWOkATy7/DZVYt6Z
	 X/DV9Ikn6kj7M85BdyWEf1wfBMfFtVvTkke9RpSg=
Subject: FAILED: patch "[PATCH] mm: report all-zero cachestat for DAX mappings" failed to apply to 6.12-stable tree
To: bsdhenrymartin@gmail.com,akpm@linux-foundation.org,hannes@cmpxchg.org,jack@suse.cz,nphamcs@gmail.com,stable@vger.kernel.org,willy@infradead.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:40:44 +0100
Message-ID: <2026121044-array-confident-8eee@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x a0b98d51112dc0f369c26d0b5db0e5a787d431cc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121044-array-confident-8eee@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From a0b98d51112dc0f369c26d0b5db0e5a787d431cc Mon Sep 17 00:00:00 2001
From: Henry Martin <bsdhenrymartin@gmail.com>
Date: Wed, 25 Nov 2026 11:04:32 +0800
Subject: [PATCH] mm: report all-zero cachestat for DAX mappings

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

diff --git a/mm/filemap.c b/mm/filemap.c
index 3bf31cc9d270..5895c9a7bd4c 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -4789,7 +4789,8 @@ static inline bool can_do_cachestat(struct file *f)
  * The `flags` argument is unused for now, but is included for future
  * extensibility. User should pass 0 (i.e no flag specified).
  *
- * Currently, hugetlbfs is not supported.
+ * Currently, hugetlbfs is not supported.  DAX mappings have no page
+ * cache, so cachestat() always reports all zeros for them.
  *
  * Because the status of a page can change after cachestat() checks it
  * but before it returns to the application, the returned values may
@@ -4834,7 +4835,10 @@ SYSCALL_DEFINE4(cachestat, unsigned int, fd,
 		csr.len == 0 ? ULONG_MAX : (csr.off + csr.len - 1) >> PAGE_SHIFT;
 	memset(&cs, 0, sizeof(struct cachestat));
 	mapping = fd_file(f)->f_mapping;
-	filemap_cachestat(mapping, first_index, last_index, &cs);
+
+	/* DAX mappings have no page cache; report all zeros. */
+	if (!dax_mapping(mapping))
+		filemap_cachestat(mapping, first_index, last_index, &cs);
 
 	if (copy_to_user(cstat, &cs, sizeof(struct cachestat)))
 		return -EFAULT;

