Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797686789;
	b=aG9KwNHbcbvyJROw3sDDjHMATyw6COliueCq/dUuwignCotzfs1s/Egn6iiv27pQ/Wo1
	 Zznqmd7C2pCoiRII/8PxWrO4cad04Gp5S+00C5pLdqd1NmBcGFTKP5lH+gVN1m4QOVUqU
	 VO98HnyAZq86p0BvFaORPR6ZYcZ+GsBp24XWmOJUmCsXzvAkbaXL7vVT5gOtVRyVtb5Eg
	 CuGzJQOO/7AGzuwI/iN2E9GyY+XHYwqEFGTXeAdLM/p0CQsc6jwv9QgADvJLLSQwslECd
	 gpHDdUjuwb16QlOIFhqsUtHuu8vVnl0mruXRoKcdrug0Gu9BrOAHDaIQcwvP3gKpI+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797686789;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zfdlXi5dP/NkQNKZzmoW+lsU2nxDdnSwzU+7g9psdXg=;
	b=UkXL05quOEAdU7uocd27C4MdeiUbi8ic0fabiuCSyTQUh61yCpH9MKtZT66MHUsBNIM5
	 6e3IH9k8iOuIQLwUEFS/kz7RhOVbZ9pydiCp/uW4vRO7saONCXx1fjZOX/n/uq2TrmfUr
	 i9txROWDo/bqhh6FWpLWuJihfMqfbpX+HnzA8XeEyl83sX6zVR4uN29iWMpSNYA8cIeyO
	 J/oD2GYPNNR8wjhqgE8fk4N8CpO6umGEkriSj8h7AzJRaXgJDjYa49sD258nsqi3eUALT
	 fCft6pfyxWenDIE+hSquBD+MVfhLljurwW33n0m8oDrsSpQDgdq1jiv59lcxNfncH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IYVJhKOq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3961606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IYVJhKOq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C829E1F000D9;
	Sat, 19 Dec 2026 13:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797686789;
	bh=zfdlXi5dP/NkQNKZzmoW+lsU2nxDdnSwzU+7g9psdXg=;
	h=Subject:To:Cc:From:Date;
	b=IYVJhKOqW4J5zHJPXwDUFhBM0tTsiMuYC5AvhQwTv3nUUSiVP/1r0tNC55iaib2D3
	 u8txEmMI+HYXGMd/fU/tPTe14vZX0LY6cRwoR5fXw+dSyiLnp9Ep5nfuZaaBgy2v0t
	 BVnQQvYMb78d6xPmzj7C2QpirhTh57RDsgEyT8Nw=
Subject: FAILED: patch "[PATCH] uprobes: Fix 32-bit offset truncation in" failed to apply to 6.18-stable tree
To: ndokutovich@gmail.com,mhiramat@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:17:34 +0100
Message-ID: <2026121934-overlap-carton-9c98@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 82bfb65d8a7ce5b6c12a85a2fee694b73a9a55dc
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121934-overlap-carton-9c98@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 82bfb65d8a7ce5b6c12a85a2fee694b73a9a55dc Mon Sep 17 00:00:00 2001
From: Nikolai Dokutovich <ndokutovich@gmail.com>
Date: Wed, 16 Dec 2026 01:16:43 +0300
Subject: [PATCH] uprobes: Fix 32-bit offset truncation in
 find_active_uprobe_speculative()

find_active_uprobe_speculative() computes the probed file offset as:

    offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
             (bp_vaddr - vma->vm_start);

The shift is performed in unsigned long before the cast to loff_t.  On
32-bit kernels pgoff_t is 32 bits, so mapping offsets at or above 4 GiB
lose their upper bits.  The speculative lookup then searches for a uprobe
at the truncated offset: if a uprobe exists there in the same inode,
handle_swbp() treats the trap as a hit for that uprobe, runs the wrong
consumer, and emulates or single-steps the wrong saved instruction from
uprobe->arch instead of delivering SIGTRAP (or handling a real high-offset
uprobe).  If no uprobe exists at the truncated offset, a real high-offset
uprobe misses the speculative path and falls back to mmap_read_lock().

Use vaddr_to_offset(), which casts the page offset to loff_t before
shifting and matches find_active_uprobe_rcu().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
is registered at file offset 0 (on a nop instruction), the file is mapped
at offset 0 and at 4 GiB, and an int3 is executed in the 4 GiB mapping.
Before the fix the offset-0 trace event fires and the int3 is skipped
(child exits 42); after the fix no event fires and the child is killed by
SIGTRAP.

Link: https://lore.kernel.org/all/20261215221644.79-1-ndokutovich@gmail.com/

Fixes: e0925f2dc4de ("uprobes: add speculative lockless VMA-to-inode-to-uprobe resolution")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..5c089c3fc660 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -2484,8 +2484,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;

