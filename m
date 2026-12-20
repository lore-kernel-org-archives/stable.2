Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796984;
	b=Z4S8wHk68PYfnsxA0hmq7BMdRcQMoUxs7zEADX+SqonY7eH46/ETc/RBlsBSvEH0kuiQ
	 1LUJEM4Iz+IS1Jqt5PImKekZwk9DQzQCxN3CjrBSVCfFV8YuD4ilbi0aEc83SM3UO9BdS
	 tsKmVwCqHNRqEvit6ouWhuOIHvsiJUYPzKa7HHeZok1Vuy0PVmWVUnBKtkJ3JACq/uXga
	 abPrbyKiOgTiFyikKHJvaT54rkq7OHyR37DX/ccgzbItTtW5SLTFJmgh1S8tQV0O3A7D0
	 n2jkxN9zL51LekLTegY6KNjDUw22ucHgqbC8gX9K1s6PlB70RZdsAaFtIe/dnxzJ01w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796984;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=a0jfPg5VezPS40jz9iZIqKwQ4QCgcm/iY4WtI30/At0=;
	b=vGEDhwdr7IkNcAij40baJcoPcGYEr1gtSN5s0MGP/ma0C3r+3hV8AYVssaB+Yt8fjHxN
	 G6mU7uw0IsAd2ZkMwXhjzDcLCIrpfxcYCYEQ3IEowiVfonQAdf5c2Y/9DChvHKHBjm2W9
	 H7As9HvRpZaOreqxn2Ni5zqB0fs49UDaoEdIEo7BgRQCscNNqJLhBmnlKAbfnld4RRZ53
	 ElX3mr5qSgSAxNH0vk4m2foshbulSTlBBU/Narf/qHY06Cnfpv4p3dnPoqb79ZHNkPyou
	 xSdngltqrVCuKGmATfC4gv7kG6k9qTLNkJ4HGcreOzPd60HXc9E79tKVy6J3wmtY91w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eq4Wa3Qw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E819D606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eq4Wa3Qw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DF91F000D9;
	Sun, 20 Dec 2026 20:03:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796983;
	bh=a0jfPg5VezPS40jz9iZIqKwQ4QCgcm/iY4WtI30/At0=;
	h=Subject:To:Cc:From:Date;
	b=eq4Wa3Qwuul7TS9K1gLyVdEMI3TFZ3WdMJd+EStl8prz5CGx74yKqmZOJ4NF0qPGX
	 BiVYwQbH+k4e6K0Yi8P2IrkFsPWQyTRvrg5ABDoZT9YZBS5HDe+uENeUV+AfdOjg0l
	 8cZ3mRRBCUtouXVjEmM/6cC3sdEc4CEOTu92tuTw=
Subject: FAILED: patch "[PATCH] KVM: arm64: Fix THP block mapping when the PMD level is" failed to apply to 6.6-stable tree
To: fuad.tabba@linux.dev,maz@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:55:26 +0100
Message-ID: <2026122026-provolone-briskness-6150@gregkh>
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
git cherry-pick -x fb92b5981ae3c0c2ecea37c234c73d821cfff005
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122026-provolone-briskness-6150@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From fb92b5981ae3c0c2ecea37c234c73d821cfff005 Mon Sep 17 00:00:00 2001
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Mon, 23 Nov 2026 10:35:04 +0000
Subject: [PATCH] KVM: arm64: Fix THP block mapping when the PMD level is
 folded

When a THP backs guest memory, transparent_hugepage_adjust() rounds the
faulting gfn and pfn down to the THP's first page, and KVM maps the
whole THP with a PMD_SIZE block. However, the rounding uses a mask of
PTRS_PER_PMD - 1, and PTRS_PER_PMD is 1 when the PMD level is folded
(64K pages with a 42-bit VA, or 16K pages with a 36-bit VA). KVM then
maps PMD_SIZE worth of pages starting at the faulting page, and the
guest gets the host memory that follows the THP. With pKVM, the
hypervisor rejects the unaligned block, so the guest doesn't get that
memory.

Before the conversion to the generic page-table API, the unrounded pfn
went into a block descriptor, where the address bits below the block
size aren't part of the output address, so only the THP was mapped.

Round to PMD_SIZE >> PAGE_SHIFT pages instead.

Fixes: 6f745f1bb5bf2 ("KVM: arm64: Convert user_mem_abort() to generic page-table API")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Link: https://patch.msgid.link/20261123103505.1006067-2-fuad.tabba@linux.dev
Signed-off-by: Marc Zyngier <maz@kernel.org>

diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 1db10d8d6db7..bab44021654a 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1573,9 +1573,9 @@ transparent_hugepage_adjust(const struct kvm_s2_fault_desc *s2fd, kvm_pfn_t *pfn
 		if (sz < PMD_SIZE)
 			return PAGE_SIZE;
 
-		gfn &= ~(PTRS_PER_PMD - 1);
+		gfn = ALIGN_DOWN(gfn, PMD_SIZE >> PAGE_SHIFT);
 		*gfnp = gfn;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;

