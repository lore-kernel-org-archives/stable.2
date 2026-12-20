Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796973;
	b=K7RlfSqgzSzAVKANoeNpdEp/7H+lXEEszNcqroiXqZLYEbzB/V3wA1YiYVsLayrnSHrp
	 tydJvLnYbfOxCwvZbxwOzQd6ixAEwgl7K2uaBOEmA2vzHwrEHzLZI/lhM7taha2yoKYom
	 H34ll1JPu/dtYZOQlNszaCkLPnBbSw8qnWY4oT4WsesA/I0QO9+JA0YmhNgKfD6uZq3TB
	 w6EXPRLopyo/sr8M25YMr2U9bFFCZSGiguriM7c+XNaunKKMJRAdHIVpBfcpE3t29vjsw
	 YFnWpUPM3i60PWtMSi4S8AQShFLs1Y3YtQnTsyH4UTbld5snZ6cRyDRpqgza1oZRpDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796973;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LbY9V/81If/SZQvgP44LnN6nmCdX7/1wxcVeEdQAbFg=;
	b=4WgqRYG/2s863uguHFRzU5F6wuwQTHjS4lqDHoEepRw0uA6cdTTshyyg1ppuBL24V9cG
	 z/8vCak4h6v2BCVvZu+bvM6Wh/S5afo/BpwtyDp0G/CzLe2eNFZvpgPH6TmISoTr+4iEi
	 lPh5XvRNmpDrMjg7vv0GeVWTl1Sy58G2zAWgfYo85p4Q09Meu7/a1PJGCbOlYM3U+5vzh
	 txRBEWxe5ycVUkOiQ7d1e7QbdZQXseEZMmb5ULfkuxVSSsSmp8CI6phYy5UJqUNWuAk3f
	 9dIGKdrhHHWS6TaY4/TIfQ7koHtpEQ7FnSjm5p8wnlKro6ijGgVKbe2F0EYxXW38OHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vZoFvW+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27CF606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 20:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vZoFvW+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C10711F000D9;
	Sun, 20 Dec 2026 20:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796973;
	bh=LbY9V/81If/SZQvgP44LnN6nmCdX7/1wxcVeEdQAbFg=;
	h=Subject:To:Cc:From:Date;
	b=vZoFvW+j7+/dOi+SjZ+MYu+cLmTJxowPFGQYp8aEsH90G1XMeLqEgCvO+GIEJ/xqf
	 3FxVXeq3HBPGfYNaPhMI3mn9H4GoFGc9mOd4kzIoYYFImVimlrNC1zo18YnbnqjDuO
	 3sXizf71pS3/6mS2f/9Myo5GUVsyJ7YCLl11RrK4=
Subject: FAILED: patch "[PATCH] KVM: arm64: Do not free split_page_cache in" failed to apply to 6.12-stable tree
To: aashish@aashishsharma.net,maz@kernel.org,weilin.chang@arm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:55:03 +0100
Message-ID: <2026122003-deviator-hungry-d675@gregkh>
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
git cherry-pick -x 69d2d6dede2d6e424c58d74031a2680994374b73
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122003-deviator-hungry-d675@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 69d2d6dede2d6e424c58d74031a2680994374b73 Mon Sep 17 00:00:00 2001
From: Aashish Sharma <aashish@aashishsharma.net>
Date: Mon, 30 Nov 2026 14:16:38 -0800
Subject: [PATCH] KVM: arm64: Do not free split_page_cache in
 kvm_arch_flush_shadow_all()

kvm_arch_flush_shadow_all() is called from the MMU notifier ->release()
callback, which can run concurrently from __mmu_notifier_release() and
mmu_notifier_unregister() when the last mm and KVM fd references are
dropped at the same time. Calling kvm_uninit_stage2_mmu() there invokes
kvm_mmu_free_memory_cache() without locking, which is not thread-safe
and can double-free split_page_cache.

Remove kvm_uninit_stage2_mmu() and call kvm_free_stage2_pgd() directly
in kvm_arch_flush_shadow_all() and on the kvm_arch_init_vm() error path
(where split_page_cache is still empty). Keep freeing both the stage-2
PGD and split_page_cache in kvm_arch_destroy_vm(), which runs once after
mmu_notifier_unregister() completes and all VM references are gone (see
commit a3ca3bfd01b7 ("KVM: arm64: Destroy stage-2 page-table in
kvm_arch_destroy_vm()")).

Fixes: e7bf7a490c68 ("KVM: arm64: Split huge pages when dirty logging is enabled")
Cc: stable@vger.kernel.org # 6.6.x: a3ca3bfd01b7: KVM: arm64: Destroy stage-2 page-table in kvm_arch_destroy_vm()
Suggested-by: Wei-Lin Chang <weilin.chang@arm.com>
Signed-off-by: Aashish Sharma <aashish@aashishsharma.net>
Reviewed-by: Wei-Lin Chang <weilin.chang@arm.com>
Link: https://patch.msgid.link/20261130221638.3810805-1-aashish@aashishsharma.net
Signed-off-by: Marc Zyngier <maz@kernel.org>

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 32392abf2e21..69de28228c7f 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -189,7 +189,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b81202..9dfa1a81e5c2 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -303,7 +303,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -354,7 +354,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index bab44021654a..a0619b71b068 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1117,12 +1117,6 @@ out_free_pgtable:
 	return err;
 }
 
-void kvm_uninit_stage2_mmu(struct kvm *kvm)
-{
-	kvm_free_stage2_pgd(&kvm->arch.mmu);
-	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
-}
-
 static void stage2_unmap_memslot(struct kvm *kvm,
 				 struct kvm_memory_slot *memslot)
 {
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index 3864539186b1..a22f717ac8f2 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1479,7 +1479,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*

