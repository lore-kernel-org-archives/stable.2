Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797872348;
	b=LWXcpppif10clMbrPGkApPmDCxBpKZzaGRvPvy04GvyQODS+8I3Njrx84VxcEoSkKXOl
	 WcT07ez8W37Vzb7pljVTHnqVh3QFMC6VhFbSKrEV2B+eCwFkMWcQjdjtR9JKDMP+MnY2v
	 NCFqpasIVr/P+c6mJypNORMFe4oC4Uxs0wtJH1+f7VcIX4Y4Lxa8gESmh61LjSZ3Hhmmn
	 Ppzs1fhVEYye0ikl2hcI6HRnfJY5HOyJaBzHJRrBr3/heXguG6SAc7Pwowe87NNr4YplB
	 ZH6nrRoGPDC9fvLE9GR1ZmieenJtZ8LdGwEs1Yt0azKjwC2WxQNfpxSqeynf+qItoaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797872348;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hSx4oY7NBhZX4+/AlOlAtrfKxP2VeFrcrPnqQxfWSjw=;
	b=eGU++ayHYOdykH2EywNfc4BuoU1e5tQ+Sb4yqcEmZ5C4AqdxY9KNe5EdsnjLOeAoKoVF
	 /sgbqiiwcTVMFuw6ktcFkVM8YDO0LaQdnAN8aLzebtowTVFIlI0AlxLpHRWvBAWuMh7mz
	 GmlTFqBpMCr9rOlgyMAvqcj+j0X29slSVcZig7Q4mByPfhAihru5aOmETzg5KW2aUWNXN
	 Hq+ZER8YdJjtGeOQaFuVnmxj4+mO072YxhgctOhY/lnp3A6dMotj/m9qHZJClHdt4Zj+M
	 UlsxQJJhGnExwk4EW7gtz+jyWA3mODcZyeCr64xkyc7ZifVjiWyNI/R98u+om4CdKXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRVR2poF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF666606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:59:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZRVR2poF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE511F000DB;
	Mon, 21 Dec 2026 16:59:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797872347;
	bh=hSx4oY7NBhZX4+/AlOlAtrfKxP2VeFrcrPnqQxfWSjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZRVR2poF1bXwf5H7qAucyamA94Cy4xDnOfiNer2rYjNKKZVrEb9s74lvzYm+nZHby
	 twd9YTWBJN7ONuhFuQMWzxsdyz1qwa7W+yw/1+mOky2ak5q9SMFrh8i80AQMVCXO+X
	 EsmqIWNTYGlb6bmbWbKfOEQhNZqLiaFfOxyts8T1KGc5JiuRotSq0EoLqOxTaEwtvd
	 dhKKNuo3w363IhFPJROyV8GBQEzIyp4uTkhCG4PnpkluPr71Xez8upEwiIQd7Xbbxy
	 m+hAfTF72aLiW6XBlj4znzIqu1WrtyazvOzWuDBZrXuXV4akVRIOmKglKFksRWW0+I
	 eEKwc6bbptOfw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Janosch Frank <frankja@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] KVM: s390: Fix noinstr for sie64a()
Date: Mon, 21 Dec 2026 11:59:05 -0500
Message-ID: <20261221165654.285064-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122029-frigidly-snort-42e1@gregkh>
References: <2026122029-frigidly-snort-42e1@gregkh>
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

From: Claudio Imbrenda <imbrenda@linux.ibm.com>

[ Upstream commit 98fdfb5130f70a143a59f6f9c674e8901062c746 ]

The sie64a() wrapper for __sie64a() converts the virtual address of the
state description to a physical address using virt_to_phys(), and is
called by kvm_s390_enter_exit_sie(), which is marked noinstr.

But virt_to_phys() is not inline, is not marked noinstr, and calls
common code that is not marked noinstr.

Fix by passing the physical address to kvm_s390_enter_exit_sie() as
parameter, so it can be evaluated with instrumentation.

The wrapper is now useless and can be removed, since __sie64a() is now
called directly.

Fixes: 57d88f02eb44 ("KVM: s390: Rework guest entry logic")
Cc: stable@vger.kernel.org
Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
Reviewed-by: Steffen Eiden <seiden@linux.ibm.com>
Signed-off-by: Janosch Frank <frankja@linux.ibm.com>
[ sashal: Adjusted the patch to match the file layout before the upstream reorganization. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/include/asm/kvm_host.h | 7 +------
 arch/s390/kvm/kvm-s390.c         | 7 ++++---
 arch/s390/kvm/vsie.c             | 3 ++-
 3 files changed, 7 insertions(+), 10 deletions(-)

diff --git a/arch/s390/include/asm/kvm_host.h b/arch/s390/include/asm/kvm_host.h
index c2ba3d4398c53..c87e938f4df89 100644
--- a/arch/s390/include/asm/kvm_host.h
+++ b/arch/s390/include/asm/kvm_host.h
@@ -706,17 +706,12 @@ void kvm_arch_crypto_set_masks(struct kvm *kvm, unsigned long *apm,
 int __sie64a(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *sie_block, u64 *rsa,
 	     unsigned long gasce);
 
-static inline int sie64a(struct kvm_s390_sie_block *sie_block, u64 *rsa, unsigned long gasce)
-{
-	return __sie64a(virt_to_phys(sie_block), sie_block, rsa, gasce);
-}
-
 extern char sie_exit;
 
 bool kvm_s390_pv_is_protected(struct kvm *kvm);
 bool kvm_s390_pv_cpu_is_protected(struct kvm_vcpu *vcpu);
 
-extern int kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+extern int kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				   u64 *gprs, unsigned long gasce);
 
 extern int kvm_s390_gisc_register(struct kvm *kvm, u32 gisc);
diff --git a/arch/s390/kvm/kvm-s390.c b/arch/s390/kvm/kvm-s390.c
index ed08e2f3a8ec5..a5edf751a10dd 100644
--- a/arch/s390/kvm/kvm-s390.c
+++ b/arch/s390/kvm/kvm-s390.c
@@ -5066,7 +5066,7 @@ static int vcpu_post_run(struct kvm_vcpu *vcpu, int exit_reason)
 	return vcpu_post_run_handle_fault(vcpu);
 }
 
-int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+int noinstr kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				    u64 *gprs, unsigned long gasce)
 {
 	int ret;
@@ -5082,7 +5082,7 @@ int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
 	 * use the low-level arch_local_irq_*() helpers to enable/disable IRQs.
 	 */
 	arch_local_irq_enable();
-	ret = sie64a(scb, gprs, gasce);
+	ret = __sie64a(sie_block_phys, scb, gprs, gasce);
 	arch_local_irq_disable();
 
 	guest_state_exit_irqoff();
@@ -5123,7 +5123,8 @@ static int __vcpu_run(struct kvm_vcpu *vcpu)
 		guest_timing_enter_irqoff();
 		__disable_cpu_timer_accounting(vcpu);
 
-		exit_reason = kvm_s390_enter_exit_sie(vcpu->arch.sie_block,
+		exit_reason = kvm_s390_enter_exit_sie(virt_to_phys(vcpu->arch.sie_block),
+						      vcpu->arch.sie_block,
 						      vcpu->run->s.regs.gprs,
 						      vcpu->arch.gmap->asce);
 
diff --git a/arch/s390/kvm/vsie.c b/arch/s390/kvm/vsie.c
index 56e82253bb7df..c408057b1e17e 100644
--- a/arch/s390/kvm/vsie.c
+++ b/arch/s390/kvm/vsie.c
@@ -1183,7 +1183,8 @@ static int do_vsie_run(struct kvm_vcpu *vcpu, struct vsie_page *vsie_page)
 	if (!kvm_s390_vcpu_sie_inhibited(vcpu)) {
 		local_irq_disable();
 		guest_timing_enter_irqoff();
-		rc = kvm_s390_enter_exit_sie(scb_s, vcpu->run->s.regs.gprs, vsie_page->gmap->asce);
+		rc = kvm_s390_enter_exit_sie(virt_to_phys(scb_s), scb_s,
+					     vcpu->run->s.regs.gprs, vsie_page->gmap->asce);
 		guest_timing_exit_irqoff();
 		local_irq_enable();
 	}
-- 
2.53.0

