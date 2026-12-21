Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865121;
	b=H2WGdOLbhq+zzrR5T42/qIhwNFS/0f11c5IAFCmfQLIQpaociHHBzaYKGNzy/FTWoHIp
	 5maP+K1gXSuXHxIiwDcrvpUsnTelBv8Xkkei52oT3l0oL9xU4RJpeE1adA+85Y14IBj8g
	 /wBApWlPGhmBYHkZ4y7UzLsQaYqb3hpPRQ0NXdEp20nSUHeoWRxyUENg+XarkDAb2ddRx
	 mc1fZpEn5GFAMQsbM9uIwwZJLDRepulDm9S71/E/6kLjKsYD/A0m6bEDn1HVSJMc+5EJ/
	 cheRh8Ly7PsCNCKxzn7aN2Cg40dmBbmWiZnwiEXil43P6hC5pxfTc3RLLBuVl4f6N6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865121;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1po/6kDQgjtFf5jOVz1+cWOH8ePIpfYcsz12u+YX6Ek=;
	b=m1Vn86Ne2STrptGxBIGHjs6z9J8Gz3XQ+iG+LZXacVNGZFhbSvkXhhnjS75Fd+5GLeAJ
	 IDP+XLGpySJQ/dk9ejchPIBmtA+mBy460DhzlTVHaDzOXTJbiBz3CaZR4lan/85FLLB/T
	 0+1KhQklhBLlwOruyq31cCMvKRX+eKov5LpPsu8GjHSlx5cWPEp+bXMeg+HrsSFitN6er
	 HpvFp3/ZWOFi1xC8HrTlmxSy8G3xw3LWkolAwgDJl4HYM3dGMcTwtbR8prIG9iCpfvRYF
	 5RG0IxEe3l48tMsKevP9JK6BLA0U66pJy8/wBFnxT0Fr0cuCgWZIgTYTvqZJMwl2iMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGg61+uO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB6B606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 14:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BGg61+uO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0DED1F000D9;
	Mon, 21 Dec 2026 14:58:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865121;
	bh=1po/6kDQgjtFf5jOVz1+cWOH8ePIpfYcsz12u+YX6Ek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BGg61+uOIKRjB7L/snqR1mejnKETGUatVVh6JoxNz1MES9qctfNYUmTZxZe0Njo4C
	 vIgA4x1YYoVMf2gsylPmtvBoEfu9uK0Eb8wblZ98rnkGhCEs4UVHamSkknqzjxYNca
	 qyn2v5o5kwDD3FveownVx2QhneyCEJr6WWwVSchr3zMxGcB2kMjRdUOJea0dWdKm8W
	 InLSfVMf2TFN8Mjkfzzg36nwRpUZvHIC9VYvCCjE/8KS991qNirkfvBJuqzzoHCjcx
	 wAWbAeBOTt0XjAB/U/3VABQmCKdh58dUtrEIbElmSZcKCVgkR/vJ20gvrFhMHb0TpT
	 S3vtHQjYSYy1g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aashish Sharma <aashish@aashishsharma.net>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 21 Dec 2026 09:58:39 -0500
Message-ID: <20261221145807.3167025-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122002-unfailing-entrench-5882@gregkh>
References: <2026122002-unfailing-entrench-5882@gregkh>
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
[ sashal: Skipped deleting the kvm_uninit_stage2_mmu() call because it was already absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/include/asm/kvm_mmu.h | 1 -
 arch/arm64/kvm/arm.c             | 4 +++-
 arch/arm64/kvm/mmu.c             | 6 ------
 arch/arm64/kvm/nested.c          | 2 +-
 4 files changed, 4 insertions(+), 9 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index e4069f2ce6423..93c8e1a164e07 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -175,7 +175,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 1cf6b60382003..abe203441988b 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -218,7 +218,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -269,6 +269,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index e8029ac82da74..a0b126c7929e1 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -995,12 +995,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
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
index ce98827ad6f46..0d6d05f2a9808 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -1205,7 +1205,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*
-- 
2.53.0

