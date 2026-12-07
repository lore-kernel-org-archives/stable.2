Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649853;
	b=ads9l9YxwNk9eeRJ0DGfuJjuV9AtZGASDSEFClT92R0z9XR+G1gAfcm52ariU7whjSgr
	 NppKrtHaycvxrQoBoDfZNf6AZplJ1fLPkXlEGT9UdoVTL8I76Bbo7HnCVeS3s50XkMqIz
	 P2kmxRwvYFZGkbdvyQ9csqWsZpgaoD8qtS8CPa8rO86zSqr1qAUN18scZgAhHsxodiCL5
	 ZCYQxOJjjiRtlt3i84au6Kfhr2q7/WETMD8oK+SGKgyoh7ZCWD1zBOoYtyXNaefnVvkQz
	 0cpfgDaJt96hp47Xi3Eks9kkCRI269Yi35Bl7UQVVKq5z3mo77aZzgRSXyGn5j/1VfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649853;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=rTrg4DNXLOA5P/414Cg7sUX8kvIgY5/HcAhvXCWDPgM=;
	b=SQ7SE13RFkHxRDrTvCHaz2TYUT4SLS83z3ANvnOe92MXieMt9w0x6e2X8TINRb5NQ51Q
	 9+F5OKpB6y6XRPGuN7latu5PY5Tok4hT3+t970kkyE4G2qPFYBdWSLYSGqTc22+Dj7M82
	 xC/E6ju6SPeramxv6Jd87mSBCPbsmiFcsPd5wmH4yYSdjpercYatwd9ib8NZA4iIStJV5
	 NmlMcgSt+jZ/mkZ4f8E3WBtRWTy+y1osGxzZLP5KJgIJK1q9ivBW/pbLQp/Fj02XyekXP
	 DMeM/i6REwGPttOJbXWU2XLZZU0B1AHqdfuoMSEEv31sIcaDmSoAF+5boJchnZD6OwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h2KreekT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B390C606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h2KreekT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 340FB1F00936;
	Mon,  7 Dec 2026 13:24:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649853;
	bh=rTrg4DNXLOA5P/414Cg7sUX8kvIgY5/HcAhvXCWDPgM=;
	h=Subject:To:Cc:From:Date;
	b=h2KreekTeRFslIjQN6zsPwLfCHXJD6vxUb7LztN56aEF9khslZ9QIEwS6tpSV704W
	 Rsw8loPGvF5IcqmJ2XJ2B/qtMPxMU1gLRAD/JJ0SH6GcrWeA+8rgeCJGA7Mj1O3iRn
	 0/hNlR5zzgYYaXgA+UOm3oI7KJfD1uUK1UAK5uYc=
Subject: FAILED: patch "[PATCH] net: skbuff: limit folio refcount when splicing pages into" failed to apply to 6.1-stable tree
To: david@kernel.org,pfalcato@suse.de,willemb@google.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:24:11 +0900
Message-ID: <2026120711-reabsorb-smasher-6ee8@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 7cdb6670b716c39b1fdb7e033d2f0f2b5d602ba2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120711-reabsorb-smasher-6ee8@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 7cdb6670b716c39b1fdb7e033d2f0f2b5d602ba2 Mon Sep 17 00:00:00 2001
From: "David Hildenbrand (Arm)" <david@kernel.org>
Date: Thu, 26 Nov 2026 22:18:39 +0100
Subject: [PATCH] net: skbuff: limit folio refcount when splicing pages into
 skbs

Various networking features use MSG_SPLICE_PAGES to add pages to skbs,
whereby skb_append_pagefrags() takes a page reference for each fragment it
adds. Pages spliced from pipes were already checked when entering the
pipe, but in-kernel users like sunrpc pass pagecache pages directly. This
allows for exceeding folio refcount limits.

This is not specific to large pagecache folios, but with them it is a
lot easier to reach the refcount limit, as page table mappings can cheaply
create many references.

Let's use try_get_page() in skb_append_pagefrags() and fail with -EFAULT.
Don't use -EMSGSIZE, as TCP would just retry with a new skb. The only
caller, skb_splice_from_iter(), handles that.

For nfsd, such a failure while sending a reply tears down the
connection. That can only happen if someone pushed the refcount of an
exported folio close to the limit, so it's not relevant in practice;
nfsd could handle that more gracefully in the future.

Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Acked-by: Pedro Falcato <pfalcato@suse.de>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261126-skb_refcount_overflow-v2-3-a6f600a5634a@kernel.org
Reviewed-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 2ac85b472e0a..d390651d7c27 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4714,8 +4714,13 @@ int skb_append_pagefrags(struct sk_buff *skb, struct page *page,
 	if (skb_can_coalesce(skb, i, page, offset)) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], size);
 	} else if (i < max_frags) {
+		/*
+		 * Don't use -EMSGSIZE, as callers would just retry with a new
+		 * skb.
+		 */
+		if (!try_get_page(page))
+			return -EFAULT;
 		skb_zcopy_downgrade_managed(skb);
-		get_page(page);
 		skb_fill_page_desc_noacc(skb, i, page, offset, size);
 	} else {
 		return -EMSGSIZE;
@@ -7639,8 +7644,9 @@ static void skb_splice_csum_page(struct sk_buff *skb, struct page *page,
  * possible, copying them to fragments if not possible (such as if they're slab
  * pages).
  *
- * Returns the amount of data spliced/copied or -EMSGSIZE if there's
- * insufficient space in the buffer to transfer anything.
+ * Returns the amount of data spliced/copied, -EMSGSIZE if there's
+ * insufficient space in the buffer to transfer anything, or -EFAULT if we
+ * could not take a page reference.
  */
 ssize_t skb_splice_from_iter(struct sk_buff *skb, struct iov_iter *iter,
 			     ssize_t maxsize)

