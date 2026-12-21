Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866102;
	b=eNlLUmX/APOO5ODFFGevaiIEMyGIJOwLetdkJdwBGS6NW+egq67kw9sAQUMhxKbpKSbk
	 prU0ah02F+MlOSu90zYkSjbva94mcfa3eTaU2dLWfjN/NBF+CHAN9FuFuQlKd4xPKLQdb
	 b6TEG/drcZPzIJHWg+h4r+uW8M87C4I1+b4YX6kmIif0Ajdu1E8oLNXJW2fotXt8IuNrD
	 hg/wO08cIBZ9XiSCsDpwPk4UP+3g7YjodN+a8uT6ubBbSGr6vNLNjYb/HBGerX6Gyv7oo
	 T9+KSgebH04adeuITuor3KZVFAne6vCOCFXiuSKg/MLs+27HKCRBcLB1Z/R4gSc/hkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XXA8SZG1nHGGsLPNj9O2buNi2PQ08IO5b+CsmTy3gIA=;
	b=Ni21DJYLNtWRsy/2esmnOBoXkCadmVECrqs2uBGJLTkurljKTQ/cq3GR94ICUjX+ZgKS
	 mvdrx5/LVcJBEZlfybexzubCure6VJ1qDlWu4EybrvkqzxjSGN7DQBfWNlWttjvm3gShf
	 FNYo+iIqhEBRDFREX7SkDTFXx9dtEancvsUTwlILmd4PplrfTrTDGyvl0Rs+0Lskb3JT2
	 tcKJoMJ7mqDm71sPj3quQoRMeDIJzCh0/mQEuk1SaZAHtmD4hyb2Mv32zX3TOSOQtvY+B
	 NkiXxI9l1TUaQEasRT5BfWaiXz7AUoYQJk1GX2/A4r+qng3E0r23oYJdOgZJvge/OhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNUd3JiY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE2DC606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HNUd3JiY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25611F000D9;
	Mon, 21 Dec 2026 15:15:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866101;
	bh=XXA8SZG1nHGGsLPNj9O2buNi2PQ08IO5b+CsmTy3gIA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HNUd3JiYPisPK0wgSlPR4Rdqx73+TkCkGCY9HBoNiqQFRO25o2ILVqeNviK6rBwaG
	 S2KtGe4VdyvqhIGbFlGUmIpJ79/l+Q3m9jk/SdllWNEQZZULK7qc4bOQLdbUNm95f7
	 VjSthTtDc0IwNTklA/h2u3KKpU76h5t462612j/fMTYmN6Q6bDG84tpqkiECWBUN0f
	 YmYg0gxEliHdidJOLsmNG9vhJ75TWFfQ3VfV65XCJthwJ0UibI3k2bEKKwPu6Da/v2
	 t92A70D292o1PWMJGZlTQyLzIrQDA5+e4cJRpRv9fMm84DnejOyEyXsiki3dnTOhsv
	 sLwILx9AhrgJQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aashish Sharma <aashish@aashishsharma.net>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 21 Dec 2026 10:14:59 -0500
Message-ID: <20261221151433.3320265-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122003-deviator-hungry-d675@gregkh>
References: <2026122003-deviator-hungry-d675@gregkh>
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

From: Aashish Sharma <aashish@aashishsharma.net>

[ Upstream commit 69d2d6dede2d6e424c58d74031a2680994374b73 ]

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
[ sashal: Added the calls directly because kvm_arch_destroy_vm() had no kvm_uninit_stage2_mmu() call to replace. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/include/asm/kvm_mmu.h | 1 -
 arch/arm64/kvm/arm.c             | 4 +++-
 arch/arm64/kvm/mmu.c             | 6 ------
 arch/arm64/kvm/nested.c          | 2 +-
 4 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 66d93e320ec8e..67743c115622f 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -173,7 +173,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index ec59faa70f97e..554d6b81f4d17 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -217,7 +217,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -268,6 +268,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 6655ffbf20656..5827427d673dd 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -983,12 +983,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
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
index 44c1fa416d2b6..567138ed6cd8d 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -810,7 +810,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*
-- 
2.53.0

