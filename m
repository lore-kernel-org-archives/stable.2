Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796895655;
	b=V7Sbx7OVIyYANOHI6p2Z1NI9JY1e0vAn0R6EDnQqy9AXdKrqTTBIb+clmirB9Y6RcGBt
	 GlpTuvHR8AVqCpgXGrZMSLTsURu5Ru5Xc1gomfswUIVno080MiXrLD085H9lcqeeuL0gi
	 /r1DMIxV7aDQ7/CtHtaEYPCkPXVYWY+oArBoBZLf3pRQJ9u/ljPhalOVJbXrrQPAoLnAD
	 LPH8e8q3i9Gky2Bv+Wq4mGvUz6aLJLAPcOuPukqk1eLI1joUSjQb1GGrdEuzJJJlArCkN
	 8UcM5Ufk0tW9VkEOrH5U3iAU5IIK6rRLBMVmttQAqshJt7WXaz0a+A6Zer8Q0QRxq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895655;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5+BOYuf6lsfQQd1zUZeNLpHGSvWLCGILoEkxwd1/bak=;
	b=bOPaCkSOk5ZoNmQzFdVqcevtx8kUwSDtjll8AkB7XWJqrRHYwlaeEEWZhluB1pphACRo
	 Io9OFSo7vgWrASBwYYjFvhfiuEsFMs1wVM/ATqFyvF4L2cBWnzGXjjHu8ZXyV2F7FVAkN
	 EFCC30SPCd6RsqNdS6Jxly/5kvOXp+TSeCICA38Sdb/5bGfyHaUO+9N7nyekVlcYu1HYZ
	 eRA8Ur4qDWsAJdcninCerlWtHY3FVfP7mU2QKDB48aj5z5GmJqRSx0oQ5bI3TCeGoWexh
	 /DYnLcFN1+0+lPswCNCCP6DAqrFY+YUdVQxp73i/A79TXRRrEgNGA+7wbaG5fp3eN4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0h34pcCo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACC78606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:40:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0h34pcCo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C18401F00A11;
	Thu, 10 Dec 2026 09:40:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796895655;
	bh=5+BOYuf6lsfQQd1zUZeNLpHGSvWLCGILoEkxwd1/bak=;
	h=Subject:To:Cc:From:Date;
	b=0h34pcCoCaGVcn9d/7W1htMVsOBNsLelNIIYaEbMTapdDZGfNyQoGONO+4f0ERGbX
	 ctkCdqHqtN8+7NGntsVHxQnhLJnz1tRBGGUCVFLse94Ei5Ls6cQusw0pyYw9WnnP2y
	 frajokmznY6fkFJLpj148gY/me1Kp5bXMHxIVVMM=
Subject: FAILED: patch "[PATCH] mm: report all-zero cachestat for DAX mappings" failed to apply to 6.6-stable tree
To: bsdhenrymartin@gmail.com,akpm@linux-foundation.org,hannes@cmpxchg.org,jack@suse.cz,nphamcs@gmail.com,stable@vger.kernel.org,willy@infradead.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 10:40:44 +0100
Message-ID: <2026121044-contort-portside-7805@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x a0b98d51112dc0f369c26d0b5db0e5a787d431cc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121044-contort-portside-7805@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

