Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796649796;
	b=glOlsRFnGucwcKANxZfSnI221V9pAh/6BssE+/bQ63U+nLtdAxgmu+eOI9IjuMm0nWSv
	 cTrtnc/ofI134OKXKlJm8eMOJCN9hVcrZhug5KIlvcpvT2B27xZx6eSB81a/2qiXkQAjU
	 PbJH7tSCJoZGGLHHZAK2+EpP050ZrVEZEBpPBw6BTH8otfrDlgmIk+I49+U1EP/95ZrFM
	 1pNh3xzzHkBwM9xUzSUL3fZig6usv+7U8tp9Q3Qt+xH1lCgx5NUGqQbVy1dfn3uSCdNDE
	 lvCqNkaoqgfCjb/Gw7Rpo4LL28/OxYZC6/aAfyP2FpUdmh6gqj6n3akKYE2PRXtmPuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796649796;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FKvAdxTZPraSO+VlxlHmltQLqIrYNrYbv/DF/ekz9VA=;
	b=rGM7nHw5bw4SOTrdYP0QnkXJMfzee51tIlbINJiEaU2U/pjRHD5LXC9XhvJJHHGuImkH
	 yr9/qK23rcPtQKmz9THGmnDYNp0fgMsbA+nVD2/whnpR+D/FVMRruUfBif0JrkVFDyfV+
	 +3debyxWNDSCrKN1YZ/RTSjWNqD41VOaB7qc7BmIRHvpEHpolFP7GbHv6oZs//ISgaGCO
	 zRNnGl2ktMQCg8v8jGV/QoKR8VhAkiUwTst7nKUhQuZDnA7aYiPuZ5JmTHaQWaxKcHbOL
	 ek+hRlsEvMboOqBjQ/+7sshPV4GDNfq0e+vUboRNgDZDlty2d4J6zodQDFB3EH7e9wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="c424/QC0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C26C8606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:23:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c424/QC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E18D1F0093B;
	Mon,  7 Dec 2026 13:23:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796649796;
	bh=FKvAdxTZPraSO+VlxlHmltQLqIrYNrYbv/DF/ekz9VA=;
	h=Subject:To:Cc:From:Date;
	b=c424/QC0Yz0EwAkfA62rO2dfeM9jVQFSTXvjELqEqcg05GS0ac8taZUUnHIhWda9I
	 mcqbHWyphCqb35dlY3WJxXuUMi/lC1Ee5ZSOArxThwYgZ2c2a07zdCqsFDRKvKIqQg
	 rG2t5nEDdFp2nCmPuVIrJ2M1JgE/Nzm1K0VcqA9s=
Subject: FAILED: patch "[PATCH] mm: use PFN_PHYS() in phys_mem_access_prot()" failed to apply to 6.6-stable tree
To: ivanrwcm25@gmail.com,akpm@linux-foundation.org,david@kernel.org,jannh@google.com,liam@infradead.org,ljs@kernel.org,mhocko@suse.com,pfalcato@suse.de,rppt@kernel.org,stable@vger.kernel.org,surenb@google.com,vbabka@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Mon, 07 Dec 2026 22:23:07 +0900
Message-ID: <2026120707-felt-tip-climate-77c7@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x fe7e4ee305cf62f86e2545b7f657949399af8aeb
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120707-felt-tip-climate-77c7@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

