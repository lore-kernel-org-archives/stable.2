Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649787;
	b=JRyhacVool5sK9N5v6diTC1KDj0wlQtwPyA9glR7Bp7dljX5/YVbM63rdqc1/SYHhn/w
	 PqQhiWGhb2bmeK/TeBChU+69n84BjxBN3S9ta6Vvj6zMjK8BSP4ZmbvlmcclLCH6Kq+os
	 7yi4Jvz64SU28nl+u5zwpf3v+rU4aNQNACv+QLz9oO39W+q9uw163E5fAGJNXcC0TBIzS
	 g0g94cfrO+IIuj1JF+/ScG9+QUYP7k7c+Op7zguPrL1wqHPdRpJ5E48KV9iyGFT7WaWWK
	 /h9KwRO0AenI6fa4TB/AMeyWphT7E11FJ15HdKE8d6lQiU9/kC1xi0ryllgpBxDR9Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649787;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0Dui7do7DaCEp5l7So1bNcBFO2JnTvT8boy78Mc19qo=;
	b=vBjSFzXSRLy38SnaI4Notqqb5J6wEX33R+ZCkuwOysQbI0ricOLizFEIr/09jG7plEpK
	 jaY0MJhQaoQt1nk+8kf232mC26UTkr5am6w4FsI9PhdtZ4wokPeWvcq3QD0jdArYlEgLC
	 +xe5cojeYOeySZ3k2BO1g+Vc6ugUG2XcLhsBKa6DvV+HTIr8Rg0QQyzumGRn0JdTiduMY
	 E28Ks2BsNX9as74tDmHgZmU4ma8gY+exJXHtXGIoNBbpn9k7ccHTqm5NlRaz3R3AI59Sg
	 EKpPOIjBGGvlez3pWlctGV3gXcr0nl566Vs85QoTTuUI7VrLJErK2NAAqhgcIYJuqpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y38AjHHo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7B2606A33D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y38AjHHo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF24F1F00A11;
	Mon,  7 Dec 2026 13:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649787;
	bh=0Dui7do7DaCEp5l7So1bNcBFO2JnTvT8boy78Mc19qo=;
	h=Subject:To:Cc:From:Date;
	b=Y38AjHHoBz0jwpEvmFvv6P2WKJQcfe6J5JVG0WFwgBh+Rj5NMSP4XfNF/7Hfp65U3
	 gwPiOgiUDhZntDtLOiIpLrxjS9LFFcS+VOQs/Kq7cgKBCGOOHzhM6fOQgTXSrY/DHQ
	 qxGIoH9crZTUUUvwSMupPLASi+ICQYby3n0FZjc0=
Subject: FAILED: patch "[PATCH] mm: use PFN_PHYS() in phys_mem_access_prot()" failed to apply to 7.3-stable tree
To: ivanrwcm25@gmail.com,akpm@linux-foundation.org,david@kernel.org,jannh@google.com,liam@infradead.org,ljs@kernel.org,mhocko@suse.com,pfalcato@suse.de,rppt@kernel.org,stable@vger.kernel.org,surenb@google.com,vbabka@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:23:05 +0900
Message-ID: <2026120705-icky-dotted-7cb5@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x fe7e4ee305cf62f86e2545b7f657949399af8aeb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120705-icky-dotted-7cb5@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fe7e4ee305cf62f86e2545b7f657949399af8aeb Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>
Date: Fri, 13 Nov 2026 16:38:12 -0300
Subject: [PATCH] mm: use PFN_PHYS() in phys_mem_access_prot()
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

diff --git a/mm/char-mem.c b/mm/char-mem.c
index c5761ddedbd7..53ce0034a4c1 100644
--- a/mm/char-mem.c
+++ b/mm/char-mem.c
@@ -272,7 +272,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);

