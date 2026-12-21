Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867356;
	b=o4j4+lEIbIzq4VUPWOURkJowGVXS6eLNmbJrNEgEaEg/JwqHVU7jJKbJkUAPzad+zk5i
	 4yOSx4V/5B6FWNRk0irPzgDWzvL44UrBPYu0HBVRq3S8/1xL/eeiUrQX3Y23ES2UW7rtv
	 75qG7ssSGndq+ZOZXhiXPQqATzXatqaugfEhg4A5HLzJQBRP5Ima7mVDSCuFMCt/Gvl8S
	 WNjqiBAGXrY2vZuhZX3tPfvZVFX9yAeDemQDITnRPfxbypB/Daig8by6gGE8939duD1TH
	 Wzk4wKHjHmg6SkFJceKkgBeEqaQvbVdfOWxu1+t9XNgxc1izpL0rZ9Ixar3ZE2jstrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867356;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yTnA+8PVlGI9OiWuxqAj0ZeIulLChCmUxpj/ZR8lIQ0=;
	b=cX8EkfRGolq+R1JRBJUNVaR7sbQdf3BfSAlH0Puv3POW5jybA5r4PxO3fbUAjeNZ+F5a
	 Fe49kQemlzbUJrmMDH1z6PEdhTQVD4pEpBWeptk8kuUUUuKE1nJZSc16vomT8ced9a3vs
	 DCdZlChGD1GotxHisF5MjhRQASQLxKdaQAq9UyzravvVzj0V6XI5lt4Ko7lLVURkqJLWE
	 NbppW4nygr6f5rEp1JtMJGsOAi23E07hpYMjcTyzZMu0gqliwVR2CIVKPZydP1Pwhw7HK
	 vY6j/gF5VmYqx64V7IEoKi6ZP6mhIJrgWzhkQA8pSCG6V6SuZdIk6ogCYmCFUBMb1wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mosYSb06;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67031606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:35:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mosYSb06
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAF071F000D9;
	Mon, 21 Dec 2026 15:35:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867356;
	bh=yTnA+8PVlGI9OiWuxqAj0ZeIulLChCmUxpj/ZR8lIQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mosYSb066eANfk5hpgitP1Cm0BFreCf+D+ooOUWHg+TWpB7iYLAIAI0IOerlz+n4X
	 2mnA/3Orqfh+qBs9g9cy6WK6F0tRfU3kFWIxGKHKVNoo3EJTQwN3+NNBOkg3cA9Ci6
	 tZxZyzimvZJE165EiXaoeanTDrqVlAq/N+m1FPi4PGT9Uw4FtW7OxMpQOybuqqlLwY
	 93oYiV6XB+VlexJ6rC+U60nN+zz1mdqFBmM61x9eVmKAVl/0RbZhfYHbqSBQXKEZak
	 rIdmpXDYAsua0W1ertQFRTV/1akVjPKA77t+4RjE70ZxuI/4kA8q4GCtxDO5dOczRc
	 OdBqG9RJe+Nag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dan Carpenter <dan@pereq.eu>,
	Marc Zyngier <maz@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] KVM: arm64: Load no-access permissions when S1PIE or S1POE is hidden
Date: Mon, 21 Dec 2026 10:35:54 -0500
Message-ID: <20261221153522.3705234-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122015-antidote-failing-a0c0@gregkh>
References: <2026122015-antidote-failing-a0c0@gregkh>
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

From: Dan Carpenter <dan@pereq.eu>

[ Upstream commit 5dad65aaafc66ecba797d09b6cbd05f48998b2ed ]

A VMM can offer FEAT_TCR2 to a guest but hide FEAT_S1PIE or FEAT_S1POE,
for example to keep the VM migratable.

But the complication is that the guest can still write to the PIE, POE
and E0POE bits in TCR2_EL1, and when those bits are set the CPU uses
the permission registers.  So the guest runs with the permissions that
another VM left in PIR_EL1, PIRE0_EL1 and POR_EL1, or with the VMM's
POR_EL0.  By checking which accesses fault, the guest can work out
another VM's permission settings.  This is a kind of small information
leak.

Currently, KVM doesn't save or load PIR_EL1, PIRE0_EL1, POR_EL1 and
POR_EL0 for a guest where S1PIE or S1POE is hidden.  After this patch,
KVM switches these registers whenever the CPU has the feature, even for
a guest that doesn't have it: PIR_EL1, PIRE0_EL1 and POR_EL1 when the
vcpu is loaded and put, and POR_EL0, which the VMM uses, on every guest
entry and exit.  For a guest that doesn't have the feature, KVM loads 0
instead of the guest's value.  A permission of 0 allows no access, so if
the guest sets PIE, POE or E0POE anyway, the accesses all fault and the
information leak is gone.

Fixes: 58627b722ee2 ("KVM: arm64: Make PIR{,E0}_EL1 UNDEF if S1PIE is not advertised to the guest")
Fixes: b86c9bea6349 ("KVM: arm64: Save/restore POE registers")
Cc: stable@vger.kernel.org
Signed-off-by: Dan Carpenter <dan@pereq.eu>
Link: https://patch.msgid.link/20261202-nv-tcr2-v4_send-v4-2-6baf9cfdae8e@pereq.eu
[maz: slightly simplify the effective register value handling]
Signed-off-by: Marc Zyngier <maz@kernel.org>
[ sashal: Inlined the permission checks using the existing host context pointer instead of adding helper functions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h | 37 +++++++++++++++-------
 1 file changed, 25 insertions(+), 12 deletions(-)

diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index 1579a3c08a36b..939f1d33b0b6c 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -16,14 +16,12 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 
-static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt);
-
 static inline void __sysreg_save_common_state(struct kvm_cpu_context *ctxt)
 {
 	ctxt_sys_reg(ctxt, MDSCR_EL1)	= read_sysreg(mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
+	if (system_supports_poe())
 		ctxt_sys_reg(ctxt, POR_EL0)	= read_sysreg_s(SYS_POR_EL0);
 }
 
@@ -93,12 +91,12 @@ static inline void __sysreg_save_el1_state(struct kvm_cpu_context *ctxt)
 	if (ctxt_has_tcrx(ctxt)) {
 		ctxt_sys_reg(ctxt, TCR2_EL1)	= read_sysreg_el1(SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
 			ctxt_sys_reg(ctxt, PIR_EL1)	= read_sysreg_el1(SYS_PIR);
 			ctxt_sys_reg(ctxt, PIRE0_EL1)	= read_sysreg_el1(SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
+		if (system_supports_poe())
 			ctxt_sys_reg(ctxt, POR_EL1)	= read_sysreg_el1(SYS_POR);
 	}
 	ctxt_sys_reg(ctxt, ESR_EL1)	= read_sysreg_el1(SYS_ESR);
@@ -137,13 +135,21 @@ static inline void __sysreg_save_el2_return_state(struct kvm_cpu_context *ctxt)
 		ctxt_sys_reg(ctxt, DISR_EL1) = read_sysreg_s(SYS_VDISR_EL2);
 }
 
+/*
+ * A guest can turn on TCR2_EL1.PIE, POE or E0POE even when the feature is
+ * hidden from it.  Give it permissions of 0, which allow no access, instead
+ * of whatever another context left in the registers.
+ */
 static inline void __sysreg_restore_common_state(struct kvm_cpu_context *ctxt)
 {
 	write_sysreg(ctxt_sys_reg(ctxt, MDSCR_EL1),  mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
-		write_sysreg_s(ctxt_sys_reg(ctxt, POR_EL0),	SYS_POR_EL0);
+	if (system_supports_poe()) {
+		bool hidden = host_data_ptr(host_ctxt) != ctxt && !ctxt_has_s1poe(ctxt);
+
+		write_sysreg_s(hidden ? 0 : ctxt_sys_reg(ctxt, POR_EL0), SYS_POR_EL0);
+	}
 }
 
 static inline void __sysreg_restore_user_state(struct kvm_cpu_context *ctxt)
@@ -176,15 +182,22 @@ static inline void __sysreg_restore_el1_state(struct kvm_cpu_context *ctxt)
 	write_sysreg_el1(ctxt_sys_reg(ctxt, TTBR0_EL1),	SYS_TTBR0);
 	write_sysreg_el1(ctxt_sys_reg(ctxt, TTBR1_EL1),	SYS_TTBR1);
 	if (ctxt_has_tcrx(ctxt)) {
+		bool guest = host_data_ptr(host_ctxt) != ctxt;
+
 		write_sysreg_el1(ctxt_sys_reg(ctxt, TCR2_EL1),	SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIR_EL1),	SYS_PIR);
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIRE0_EL1),	SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			bool hidden = guest && !ctxt_has_s1pie(ctxt);
+
+			write_sysreg_el1(hidden ? 0 : ctxt_sys_reg(ctxt, PIR_EL1), SYS_PIR);
+			write_sysreg_el1(hidden ? 0 : ctxt_sys_reg(ctxt, PIRE0_EL1), SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
-			write_sysreg_el1(ctxt_sys_reg(ctxt, POR_EL1),	SYS_POR);
+		if (system_supports_poe()) {
+			bool hidden = guest && !ctxt_has_s1poe(ctxt);
+
+			write_sysreg_el1(hidden ? 0 : ctxt_sys_reg(ctxt, POR_EL1), SYS_POR);
+		}
 	}
 	write_sysreg_el1(ctxt_sys_reg(ctxt, ESR_EL1),	SYS_ESR);
 	write_sysreg_el1(ctxt_sys_reg(ctxt, AFSR0_EL1),	SYS_AFSR0);
-- 
2.53.0

