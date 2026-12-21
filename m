Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797866867;
	b=4rVnE98mAgHAf2OxaBoS1msxu23OmLrzj58/gOa4y+ld90SywPvWK3Yd2ypYLXwN4z3F
	 jrqSXSp8PzuOYjTUA+0bdAYEpsniyCGd+NljURm/IP4PG09gYJ+M1nhEAfeDauDbkpBaE
	 n9Bs6+SIWoo5ZyeVgCgQjqv7DRNJtcB1deEr/Y+VIg4M28WvH4cdoNI0rtgkRPHbQTKEb
	 Qyg4G09WaJXYUihJqsEOvYtxKn1mqkL1A1Aud5ZE31/58AyUdhZu/fmHrMJp02/I/lY79
	 lRdnYKGErfOkv2LPvZ7x4Z94FHkoKk+gu9MrXWZ4boo+jXyb/cs0j8ADBZBKQ3GHIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797866867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PbtybpOhsfVI16ke9BN3SFsG87ivYu9m4PaLT5JIkVo=;
	b=MU3qw2CfUC8SG6cJJ8j1LdZ0MX800Sv6Lbg5rw4WBD3qQnnjMaDFbIxXFW0M9Ak5zxml
	 Ua4smx23ySFC0VwFWwBNtw7BmeqUMQlZcZx6W/m0E13+BWwd4Nl9WkGETyyH1xcBMrret
	 jgbaBetYmzWAEcJ1WPl75whTBdzISa+EsU2mYXr/Jnj/48rvgyTVxY7QJemNcUBT+5Lw5
	 K2+Lg/kpiwoe23Dj/tBe+sTxxNMQLVjymUYiEkP/P+x8NrCGYDl735WXiVrGDNzoJRjeI
	 D5OTZaYLIWaZt2Wixx5fHFchE7vvrKtelBiKaqs73eTMo7uuoUBC07z1OJL6mgQvM4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klC+ODH1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E52B6606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klC+ODH1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90A31F000D9;
	Mon, 21 Dec 2026 15:27:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797866866;
	bh=PbtybpOhsfVI16ke9BN3SFsG87ivYu9m4PaLT5JIkVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=klC+ODH11hjfZiqGxt/cDEB5SlJL7sKMUlj4XnSGUdJ/tpPOQ+WHSJj3z+hNgejeM
	 xYh26GFsZPFMOTTBCTutWU6M+BlyifOAfFokHLtxnhAbenhVGc+bE7D67AQFjYJj8W
	 cMXE6PKNocGpzuutx8kMu+OP/W//CXMyl5TGUm455WYOl1Lt8SxQxACPsWXBpL1Ge6
	 xrrCR78l89Ifa84QTwJZjCa2E/xMkTvCDrj5ErJsgApEkzCifYBY4VlmEkTk6i/d71
	 MZ+gfUfk3oq9HCzZYkZY0GG+9keJ4gyLlaXgdpA+GWhNuxeNUvYcJrlGTfG0HDqycK
	 jqU4ce0UHIyFg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Aashish Sharma <aashish@aashishsharma.net>,
	Wei-Lin Chang <weilin.chang@arm.com>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] KVM: arm64: Do not free split_page_cache in kvm_arch_flush_shadow_all()
Date: Mon, 21 Dec 2026 10:27:44 -0500
Message-ID: <20261221152702.3504975-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122003-mystify-atop-47f3@gregkh>
References: <2026122003-mystify-atop-47f3@gregkh>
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
[ sashal: Applied the cleanup calls directly in kvm_arch_destroy_vm() to match the older KVM teardown flow. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/include/asm/kvm_mmu.h | 1 -
 arch/arm64/kvm/arm.c             | 2 ++
 arch/arm64/kvm/mmu.c             | 8 +-------
 3 files changed, 3 insertions(+), 8 deletions(-)

diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index 888c5f9020107..8309a432145e9 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -173,7 +173,6 @@ void __init free_hyp_pgds(void);
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 9ff2984d203fe..b19c9e256aa1e 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -204,6 +204,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_vcpus(kvm);
 
 	kvm_unshare_hyp(kvm, kvm + 1);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index 47f76a78ba1f4..f293b28dcc03e 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -932,12 +932,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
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
@@ -2054,7 +2048,7 @@ void kvm_arch_memslots_updated(struct kvm *kvm, u64 gen)
 
 void kvm_arch_flush_shadow_all(struct kvm *kvm)
 {
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 void kvm_arch_flush_shadow_memslot(struct kvm *kvm,
-- 
2.53.0

