Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798020604;
	b=imOnFax3atF5AL489rNa3OpY6vQ7abDRnvZyAMEuWqIk0gF4pBHOeanX553nnpk2zm09
	 c1QlfY3irDXGQUr80v0Mz7EcXxcFnMAn8MdX5q1WUWajFyxBSCPzE3sZjyC4BjFo2gh37
	 v7bc/eZy8u9A5Alv2e6bKn6+G7W1OU4KLhgTzMl7eiu1I6cNIdUK6uGEklobMnZYxjTn3
	 EDdQR8b3aGQI+YPQ+h4zLIxiPxg0YmN8WaNmZjxzTQZzsqehnQ5e7skNdGCc7i2Id2hJY
	 NICnpDQxtNQa3GwvPeJMx8CT8zprjmSnzCsel9J3QT8PLKasBImRBYjk+v5DAPWoLhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798020604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Blwf+MEheE7iL22PLdKs9h70xaRtqhHTvuOi/osusTs=;
	b=H9z9It9GpQdNjxwzeCUzwFkgahRe+CWSAfr1Wmz5eotGQCmI0jtzCMnU4nJPZxwkfuNc
	 7RAkYofPYm09V1Er72xyqEYf1T+YXki4cGvV6/hVy/W/BqKC9UZLB4aluFhwzEn0xmS3L
	 K6l81F86OC2om+qe5Xp7s9Sk+XcJ9NxMNwk2aAAw1d0IyGuiUOOfC2G2cHg+RAogie6Ln
	 TXyWaMg5qQW7PpcAxznjkutIl/c3uKprc6IJ/SE2yMLvTLUw491YJYRhgVTGBA1AEebEB
	 W0vW3Vk9eC82lMvg/lOf2FKO9OJ6TpRGrdiQ3TkkVkfY+/EHhhlsdAvNJzTW4Ov2gWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hr6zIs9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2295606A68B;
	Wed, 23 Dec 2026 10:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hr6zIs9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63A4D1F000DB;
	Wed, 23 Dec 2026 10:10:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1798020604;
	bh=Blwf+MEheE7iL22PLdKs9h70xaRtqhHTvuOi/osusTs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hr6zIs9dRHO8XJsqe5Um0Uw/R43j/bW84h60bDmmyazHcEjwCWRZ9PfGJQiGVAiJa
	 MsVYAf0JjRfmAZemSGICY0S6WJgRL1n4xePDv5Nobv8HXsFmM9Wg5aYMJRLmK7yEwu
	 zJsLO9NBWOBm0xG/4SZ4lsEKGvZJQk1rq7vKad5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	torvalds@linux-foundation.org,
	stable@vger.kernel.org
Cc: lwn@lwn.net,
	jslaby@suse.cz,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: Linux 7.3.11
Date: Wed, 23 Dec 2026 11:10:30 +0100
Message-ID: <2026122330-baggie-showpiece-0754@gregkh>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122330-neatness-manned-1fdd@gregkh>
References: <2026122330-neatness-manned-1fdd@gregkh>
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

diff --git a/Documentation/filesystems/fsverity.rst b/Documentation/filesystems/fsverity.rst
index e5d38439bf58..0c6b58f66f38 100644
--- a/Documentation/filesystems/fsverity.rst
+++ b/Documentation/filesystems/fsverity.rst
@@ -153,7 +153,12 @@ FS_IOC_ENABLE_VERITY causes the filesystem to build a Merkle tree for
 the file and persist it to a filesystem-specific location associated
 with the file, then mark the file as a verity file.  This ioctl may
 take a long time to execute on large files, and it is interruptible by
-fatal signals.
+fatal signals.  The inode lock is held for the duration, so other
+operations on the file that need it (e.g. chmod, chown, unlink, and
+direct I/O reads) will wait until the ioctl finishes.  This includes a
+concurrent FS_IOC_ENABLE_VERITY on the same file, which waits and then
+fails with EEXIST if the first one succeeded.  (Older kernels instead
+fail immediately with EBUSY in this case.)
 
 FS_IOC_ENABLE_VERITY checks for write access to the inode.  However,
 it must be executed on an O_RDONLY file descriptor and no processes
@@ -172,7 +177,6 @@ FS_IOC_ENABLE_VERITY can fail with the following errors:
 - ``EACCES``: the process does not have write access to the file
 - ``EBADF``: the file descriptor is not open for reading
 - ``EBADMSG``: the builtin signature is malformed
-- ``EBUSY``: this ioctl is already running on the file
 - ``EEXIST``: the file already has verity enabled
 - ``EFAULT``: the caller provided inaccessible memory
 - ``EFBIG``: the file is too large to enable verity on
diff --git a/Documentation/networking/bridge.rst b/Documentation/networking/bridge.rst
index c1e6ea52c9e5..dded1a6edd60 100644
--- a/Documentation/networking/bridge.rst
+++ b/Documentation/networking/bridge.rst
@@ -277,8 +277,9 @@ Netfilter
 =========
 
 The bridge netfilter module is a legacy feature that allows to filter bridged
-packets with iptables and ip6tables. Its use is discouraged. Users should
-consider using nftables for packet filtering.
+packets with iptables and ip6tables. This feature is scheduled for removal and
+not available in user namespaces. Consider using nftables for packet filtering
+instead.
 
 The older ebtables tool is more feature-limited compared to nftables, but
 just like nftables it doesn't need this module either to function.
diff --git a/Makefile b/Makefile
index ffe0993fbed4..182a83fc2b72 100644
--- a/Makefile
+++ b/Makefile
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: GPL-2.0
 VERSION = 7
 PATCHLEVEL = 3
-SUBLEVEL = 10
+SUBLEVEL = 11
 EXTRAVERSION =
 NAME = Baby Opossum Posse
 
@@ -645,6 +645,9 @@ export RUSTC_BOOTSTRAP := 1
 # Allows finding `.clippy.toml` in out-of-srctree builds.
 export CLIPPY_CONF_DIR := $(srctree)
 
+# Don't leave .pyc files in the source tree.
+export PYTHONDONTWRITEBYTECODE := 1
+
 export ARCH SRCARCH CONFIG_SHELL BASH HOSTCC KBUILD_HOSTCFLAGS CROSS_COMPILE LD CC HOSTPKG_CONFIG
 export RUSTC RUSTDOC RUSTFMT RUSTC_OR_CLIPPY_QUIET RUSTC_OR_CLIPPY BINDGEN LLVM_LINK
 export HOSTRUSTC KBUILD_HOSTRUSTFLAGS
diff --git a/arch/arm/include/asm/fixmap.h b/arch/arm/include/asm/fixmap.h
index 707068f852c2..2d623537320e 100644
--- a/arch/arm/include/asm/fixmap.h
+++ b/arch/arm/include/asm/fixmap.h
@@ -2,10 +2,14 @@
 #ifndef _ASM_FIXMAP_H
 #define _ASM_FIXMAP_H
 
-#define FIXADDR_START		0xffc80000UL
-#define FIXADDR_END		0xfff00000UL
+#include <linux/const.h>
+
+#define FIXADDR_START		UL(0xffc80000)
+#define FIXADDR_END		UL(0xfff00000)
 #define FIXADDR_TOP		(FIXADDR_END - PAGE_SIZE)
 
+#ifndef __ASSEMBLER__
+
 #include <linux/pgtable.h>
 #include <asm/kmap_size.h>
 
@@ -63,4 +67,6 @@ void __init early_fixmap_init(void);
 static inline void early_fixmap_init(void) { }
 
 #endif
+
+#endif /* !__ASSEMBLER__ */
 #endif
diff --git a/arch/arm/mm/pv-fixup-asm.S b/arch/arm/mm/pv-fixup-asm.S
index 1d9f52c71ad0..4894dff3a0fe 100644
--- a/arch/arm/mm/pv-fixup-asm.S
+++ b/arch/arm/mm/pv-fixup-asm.S
@@ -9,6 +9,7 @@
 #include <linux/pgtable.h>
 #include <asm/asm-offsets.h>
 #include <asm/cp15.h>
+#include <asm/fixmap.h>
 #include <asm/page.h>
 
 	.section ".idmap.text", "ax"
@@ -50,6 +51,15 @@ ENTRY(lpae_pgtables_remap_asm)
 	adc	r5, r5, r1
 	strd	r4, r5, [r7]
 
+	/* Update level 2 entry for the early fixmap (points to bm_pte) */
+	add	r7, r2, #0x1000
+	movw	r3, #((FIXADDR_TOP >> SECTION_SHIFT) << L2_ORDER)
+	add	r7, r7, r3
+	ldrd	r4, r5, [r7]
+	adds	r4, r4, r0
+	adc	r5, r5, r1
+	strd	r4, r5, [r7]
+
 	/* Update level 1 entries */
 	mov	r6, #4
 	mov	r7, r2
diff --git a/arch/arm/nwfpe/fpa11.h b/arch/arm/nwfpe/fpa11.h
index d51195d41f5b..25c327a73a27 100644
--- a/arch/arm/nwfpe/fpa11.h
+++ b/arch/arm/nwfpe/fpa11.h
@@ -13,13 +13,12 @@
 #define GET_FPA11() ((FPA11 *)(&current_thread_info()->fpstate))
 
 /*
- * The processes registers are always at the very top of the 8K
- * stack+task struct.  Use the same method as 'current' uses to
- * reach them.
+ * The process's registers are saved at the top of its kernel stack.
  */
-#define GET_USERREG() ((struct pt_regs *)(THREAD_START_SP + (unsigned long)current_thread_info()) - 1)
+#define GET_USERREG() task_pt_regs(current)
 
 #include <linux/thread_info.h>
+#include <linux/sched/task_stack.h>
 
 /* includes */
 #include "fpsr.h"		/* FP control and status register definitions */
diff --git a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
index 85ef492ffeae..fc4d714a96ea 100644
--- a/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun55i-a523.dtsi
@@ -129,8 +129,7 @@ gpu: gpu@1800000 {
 		pio: pinctrl@2000000 {
 			compatible = "allwinner,sun55i-a523-pinctrl";
 			reg = <0x2000000 0x800>;
-			interrupts = <GIC_SPI 67 IRQ_TYPE_LEVEL_HIGH>,
-				     <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
+			interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 71 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 73 IRQ_TYPE_LEVEL_HIGH>,
 				     <GIC_SPI 75 IRQ_TYPE_LEVEL_HIGH>,
diff --git a/arch/arm64/include/asm/kvm_host.h b/arch/arm64/include/asm/kvm_host.h
index d7caf8c4a11e..cca370d6baed 100644
--- a/arch/arm64/include/asm/kvm_host.h
+++ b/arch/arm64/include/asm/kvm_host.h
@@ -1251,6 +1251,7 @@ int __kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 
 int __kvm_arm_vcpu_set_events(struct kvm_vcpu *vcpu,
 			      struct kvm_vcpu_events *events);
+void commit_pending_events(struct kvm_vcpu *vcpu);
 
 void kvm_arm_halt_guest(struct kvm *kvm);
 void kvm_arm_resume_guest(struct kvm *kvm);
diff --git a/arch/arm64/include/asm/kvm_mmu.h b/arch/arm64/include/asm/kvm_mmu.h
index ac2b0637692a..489f4133ad2d 100644
--- a/arch/arm64/include/asm/kvm_mmu.h
+++ b/arch/arm64/include/asm/kvm_mmu.h
@@ -176,7 +176,6 @@ void kvm_stage2_wp_range(struct kvm_s2_mmu *mmu, phys_addr_t addr, phys_addr_t e
 
 void stage2_unmap_vm(struct kvm *kvm);
 int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long type);
-void kvm_uninit_stage2_mmu(struct kvm *kvm);
 void kvm_free_stage2_pgd(struct kvm_s2_mmu *mmu);
 int kvm_phys_addr_ioremap(struct kvm *kvm, phys_addr_t guest_ipa,
 			  phys_addr_t pa, unsigned long size, bool writable);
diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 9b773ab0b51d..564b097a74f9 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -281,7 +281,7 @@ int kvm_arch_init_vm(struct kvm *kvm, unsigned long type)
 	return 0;
 
 err_uninit_mmu:
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 	kvm_destroy_nested(kvm);
 err_free_cpumask:
 	free_cpumask_var(kvm->arch.supported_cpus);
@@ -332,7 +332,8 @@ void kvm_arch_destroy_vm(struct kvm *kvm)
 	if (is_protected_kvm_enabled())
 		pkvm_destroy_hyp_vm(kvm);
 
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
+	kvm_mmu_free_memory_cache(&kvm->arch.mmu.split_page_cache);
 	kvm_destroy_mpidr_data(kvm);
 
 	kfree(kvm->arch.sysreg_masks);
diff --git a/arch/arm64/kvm/at.c b/arch/arm64/kvm/at.c
index 0926426b8798..9efea72ee08a 100644
--- a/arch/arm64/kvm/at.c
+++ b/arch/arm64/kvm/at.c
@@ -91,11 +91,18 @@ static enum trans_regime compute_translation_regime(struct kvm_vcpu *vcpu, u32 o
 static u64 effective_tcr2(struct kvm_vcpu *vcpu, enum trans_regime regime)
 {
 	if (regime == TR_EL10) {
+		u64 val;
+
 		if (vcpu_has_nv(vcpu) &&
 		    !(__vcpu_sys_reg(vcpu, HCRX_EL2) & HCRX_EL2_TCR2En))
 			return 0;
 
-		return vcpu_read_sys_reg(vcpu, TCR2_EL1);
+		val = vcpu_read_sys_reg(vcpu, TCR2_EL1);
+		if (!kvm_has_s1pie(vcpu->kvm))
+			val &= ~TCR2_EL1_PIE;
+		if (!kvm_has_s1poe(vcpu->kvm))
+			val &= ~(TCR2_EL1_POE | TCR2_EL1_E0POE);
+		return val;
 	}
 
 	return vcpu_read_sys_reg(vcpu, TCR2_EL2);
@@ -422,8 +429,8 @@ static int setup_s1_walk(struct kvm_vcpu *vcpu, struct s1_walk_info *wi,
 	return -EFAULT;
 
 transfault:
-	/* Translation Fault on start level */
-	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(wi->sl), false);
+	/* Translation Fault on level 0 */
+	fail_s1_walk(wr, ESR_ELx_FSC_FAULT_L(0), false);
 	return -EFAULT;
 }
 
@@ -1384,6 +1391,23 @@ static int handle_at_slow(struct kvm_vcpu *vcpu, u32 op, u64 vaddr, u64 *par)
 	return 0;
 }
 
+/*
+ * Load the guest's TCR2_EL2 and return the original TCR2 so we can restore
+ * it after running the AT command.
+ */
+static u64 load_guest_tcr2(struct kvm_vcpu *vcpu)
+{
+	u64 orig = read_sysreg_el1(SYS_TCR2);
+
+	/*
+	 * TCR2 features are not always exposed to the guests.  If they
+	 * aren't exposed then the bits are RES0.
+	 */
+	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);
+
+	return orig;
+}
+
 /*
  * Return the PAR_EL1 value as the result of a valid translation.
  *
@@ -1395,9 +1419,9 @@ static int handle_at_slow(struct kvm_vcpu *vcpu, u32 op, u64 vaddr, u64 *par)
  */
 static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 {
+	bool fail, mmu_cs, tcr2_cs, por_el0_cs;
 	struct mmu_config config;
 	struct kvm_s2_mmu *mmu;
-	bool fail, mmu_cs;
 	u64 par;
 
 	par = SYS_PAR_EL1_F;
@@ -1419,8 +1443,18 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	 */
 	mmu_cs = (vcpu_has_nv(vcpu) &&
 		  !(vcpu_el2_e2h_is_set(vcpu) && vcpu_el2_tge_is_set(vcpu)));
-	if (!mmu_cs)
+	if (!mmu_cs) {
+		tcr2_cs = vcpu_has_nv(vcpu) && cpus_have_final_cap(ARM64_HAS_TCR2);
+		if (tcr2_cs)
+			config.tcr2 = load_guest_tcr2(vcpu);
+		por_el0_cs = vcpu_has_nv(vcpu) && kvm_has_s1poe(vcpu->kvm);
+		if (por_el0_cs) {
+			config.por_el0 = read_sysreg_s(SYS_POR_EL0);
+			write_sysreg_s(vcpu_read_sys_reg(vcpu, POR_EL0), SYS_POR_EL0);
+		}
+
 		goto skip_mmu_switch;
+	}
 
 	/*
 	 * Obtaining the S2 MMU for a L2 is horribly racy, and we may not
@@ -1437,8 +1471,9 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TTBR1_EL1),	SYS_TTBR1);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR_EL1),	SYS_TCR);
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, MAIR_EL1),	SYS_MAIR);
+	if (cpus_have_final_cap(ARM64_HAS_TCR2))
+		write_sysreg_el1(effective_tcr2(vcpu, TR_EL10), SYS_TCR2);
 	if (kvm_has_tcr2(vcpu->kvm)) {
-		write_sysreg_el1(vcpu_read_sys_reg(vcpu, TCR2_EL1), SYS_TCR2);
 		if (kvm_has_s1pie(vcpu->kvm)) {
 			write_sysreg_el1(vcpu_read_sys_reg(vcpu, PIR_EL1), SYS_PIR);
 			write_sysreg_el1(vcpu_read_sys_reg(vcpu, PIRE0_EL1), SYS_PIRE0);
@@ -1449,6 +1484,7 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		}
 	}
 	write_sysreg_el1(vcpu_read_sys_reg(vcpu, SCTLR_EL1),	SYS_SCTLR);
+	kvm_arm_vmid_update(&mmu->vmid);
 	__load_stage2(mmu);
 
 skip_mmu_switch:
@@ -1487,8 +1523,16 @@ static u64 __kvm_at_s1e01_fast(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 
 	write_sysreg_hcr(HCR_HOST_VHE_FLAGS);
 
-	if (mmu_cs)
+	if (mmu_cs) {
+		kvm_arm_vmid_update(&vcpu->arch.hw_mmu->vmid);
+		config.vttbr = kvm_get_vttbr(vcpu->arch.hw_mmu);
 		__mmu_config_restore(&config);
+	} else {
+		if (tcr2_cs)
+			write_sysreg_el1(config.tcr2, SYS_TCR2);
+		if (por_el0_cs)
+			write_sysreg_s(config.por_el0, SYS_POR_EL0);
+	}
 
 	return par;
 }
@@ -1544,7 +1588,7 @@ int __kvm_at_s1e2(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 	 * switching context behind everybody's back, disable interrupts...
 	 */
 	scoped_guard(write_lock_irqsave, &vcpu->kvm->mmu_lock) {
-		u64 val, hcr;
+		u64 val, hcr, orig_tcr2;
 		bool fail;
 
 		val = hcr = read_sysreg(hcr_el2);
@@ -1554,6 +1598,9 @@ int __kvm_at_s1e2(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		if (!vcpu_el2_e2h_is_set(vcpu))
 			val |= HCR_NV | HCR_NV1;
 
+		if (cpus_have_final_cap(ARM64_HAS_TCR2))
+			orig_tcr2 = load_guest_tcr2(vcpu);
+
 		write_sysreg_hcr(val);
 		isb();
 
@@ -1577,6 +1624,9 @@ int __kvm_at_s1e2(struct kvm_vcpu *vcpu, u32 op, u64 vaddr)
 		if (!fail)
 			par = read_sysreg_par();
 
+		if (cpus_have_final_cap(ARM64_HAS_TCR2))
+			write_sysreg_el1(orig_tcr2, SYS_TCR2);
+
 		write_sysreg_hcr(hcr);
 		isb();
 	}
diff --git a/arch/arm64/kvm/emulate-nested.c b/arch/arm64/kvm/emulate-nested.c
index f59d89d04eca..c9569ecd7ddb 100644
--- a/arch/arm64/kvm/emulate-nested.c
+++ b/arch/arm64/kvm/emulate-nested.c
@@ -2913,7 +2913,7 @@ static int kvm_inject_nested(struct kvm_vcpu *vcpu, u64 esr_el2,
 	 * Make sure the exception actually took place before we load
 	 * the new context.
 	 */
-	__kvm_adjust_pc(vcpu);
+	commit_pending_events(vcpu);
 
 	kvm_arch_vcpu_load(vcpu, smp_processor_id());
 	vcpu_clear_flag(vcpu, IN_NESTED_EXCEPTION);
diff --git a/arch/arm64/kvm/guest.c b/arch/arm64/kvm/guest.c
index b01d6622b872..bc06e6cc9a4c 100644
--- a/arch/arm64/kvm/guest.c
+++ b/arch/arm64/kvm/guest.c
@@ -764,7 +764,7 @@ int __kvm_arm_vcpu_get_events(struct kvm_vcpu *vcpu,
 	return 0;
 }
 
-static void commit_pending_events(struct kvm_vcpu *vcpu)
+void commit_pending_events(struct kvm_vcpu *vcpu)
 {
 	if (!vcpu_get_flag(vcpu, PENDING_EXCEPTION))
 		return;
diff --git a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
index c382848d3194..407515d08233 100644
--- a/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
+++ b/arch/arm64/kvm/hyp/include/hyp/sysreg-sr.h
@@ -16,8 +16,6 @@
 #include <asm/kvm_hyp.h>
 #include <asm/kvm_mmu.h>
 
-static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt);
-
 static inline struct kvm_vcpu *ctxt_to_vcpu(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu = ctxt->__hyp_running_vcpu;
@@ -59,7 +57,7 @@ static inline void __sysreg_save_common_state(struct kvm_cpu_context *ctxt)
 	*ctxt_mdscr_el1(ctxt)	= read_sysreg(mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
+	if (system_supports_poe())
 		ctxt_sys_reg(ctxt, POR_EL0)	= read_sysreg_s(SYS_POR_EL0);
 }
 
@@ -109,6 +107,21 @@ static inline bool ctxt_has_s1poe(struct kvm_cpu_context *ctxt)
 	return kvm_has_s1poe(kern_hyp_va(vcpu->kvm));
 }
 
+/*
+ * A guest can turn on TCR2_EL1.PIE, POE or E0POE even when the feature is
+ * hidden from it.  Give it permissions of 0, which allow no access, instead
+ * of whatever another context left in the registers.
+ */
+static inline u64 ctxt_effective_s1pie_reg_val(struct kvm_cpu_context *ctxt, enum vcpu_sysreg reg)
+{
+	return ctxt_is_guest(ctxt) && !ctxt_has_s1pie(ctxt) ? 0 : ctxt_sys_reg(ctxt, reg);
+}
+
+static inline u64 ctxt_effective_s1poe_reg_val(struct kvm_cpu_context *ctxt, enum vcpu_sysreg reg)
+{
+	return ctxt_is_guest(ctxt) && !ctxt_has_s1poe(ctxt) ? 0 : ctxt_sys_reg(ctxt, reg);
+}
+
 static inline bool ctxt_has_ras(struct kvm_cpu_context *ctxt)
 {
 	struct kvm_vcpu *vcpu;
@@ -141,12 +154,12 @@ static inline void __sysreg_save_el1_state(struct kvm_cpu_context *ctxt)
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
@@ -202,8 +215,8 @@ static inline void __sysreg_restore_common_state(struct kvm_cpu_context *ctxt)
 	write_sysreg(*ctxt_mdscr_el1(ctxt),  mdscr_el1);
 
 	// POR_EL0 can affect uaccess, so must be saved/restored early.
-	if (ctxt_has_s1poe(ctxt))
-		write_sysreg_s(ctxt_sys_reg(ctxt, POR_EL0),	SYS_POR_EL0);
+	if (system_supports_poe())
+		write_sysreg_s(ctxt_effective_s1poe_reg_val(ctxt, POR_EL0), SYS_POR_EL0);
 }
 
 static inline void __sysreg_restore_user_state(struct kvm_cpu_context *ctxt)
@@ -240,13 +253,13 @@ static inline void __sysreg_restore_el1_state(struct kvm_cpu_context *ctxt,
 	if (ctxt_has_tcrx(ctxt)) {
 		write_sysreg_el1(ctxt_sys_reg(ctxt, TCR2_EL1),	SYS_TCR2);
 
-		if (ctxt_has_s1pie(ctxt)) {
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIR_EL1),	SYS_PIR);
-			write_sysreg_el1(ctxt_sys_reg(ctxt, PIRE0_EL1),	SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIR_EL1), SYS_PIR);
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIRE0_EL1), SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(ctxt))
-			write_sysreg_el1(ctxt_sys_reg(ctxt, POR_EL1),	SYS_POR);
+		if (system_supports_poe())
+			write_sysreg_el1(ctxt_effective_s1poe_reg_val(ctxt, POR_EL1), SYS_POR);
 	}
 	write_sysreg_el1(ctxt_sys_reg(ctxt, ESR_EL1),	SYS_ESR);
 	write_sysreg_el1(ctxt_sys_reg(ctxt, AFSR0_EL1),	SYS_AFSR0);
diff --git a/arch/arm64/kvm/hyp/vhe/sysreg-sr.c b/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
index 0c4ef1ce32ae..457785d9b53a 100644
--- a/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
+++ b/arch/arm64/kvm/hyp/vhe/sysreg-sr.c
@@ -133,15 +133,17 @@ static void __sysreg_restore_vel2_state(struct kvm_vcpu *vcpu)
 	}
 
 	if (ctxt_has_tcrx(&vcpu->arch.ctxt)) {
+		struct kvm_cpu_context *ctxt = &vcpu->arch.ctxt;
+
 		write_sysreg_el1(__vcpu_sys_reg(vcpu, TCR2_EL2), SYS_TCR2);
 
-		if (ctxt_has_s1pie(&vcpu->arch.ctxt)) {
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIR_EL2), SYS_PIR);
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, PIRE0_EL2), SYS_PIRE0);
+		if (cpus_have_final_cap(ARM64_HAS_S1PIE)) {
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIR_EL2), SYS_PIR);
+			write_sysreg_el1(ctxt_effective_s1pie_reg_val(ctxt, PIRE0_EL2), SYS_PIRE0);
 		}
 
-		if (ctxt_has_s1poe(&vcpu->arch.ctxt))
-			write_sysreg_el1(__vcpu_sys_reg(vcpu, POR_EL2), SYS_POR);
+		if (system_supports_poe())
+			write_sysreg_el1(ctxt_effective_s1poe_reg_val(ctxt, POR_EL2), SYS_POR);
 	}
 
 	write_sysreg_el1(__vcpu_sys_reg(vcpu, ESR_EL2),		SYS_ESR);
diff --git a/arch/arm64/kvm/mmu.c b/arch/arm64/kvm/mmu.c
index cae133805c76..f82ce0f8fd40 100644
--- a/arch/arm64/kvm/mmu.c
+++ b/arch/arm64/kvm/mmu.c
@@ -1055,12 +1055,6 @@ int kvm_init_stage2_mmu(struct kvm *kvm, struct kvm_s2_mmu *mmu, unsigned long t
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
@@ -1467,9 +1461,9 @@ transparent_hugepage_adjust(const struct kvm_s2_fault_desc *s2fd, kvm_pfn_t *pfn
 		if (sz < PMD_SIZE)
 			return PAGE_SIZE;
 
-		gfn &= ~(PTRS_PER_PMD - 1);
+		gfn = ALIGN_DOWN(gfn, PMD_SIZE >> PAGE_SHIFT);
 		*gfnp = gfn;
-		pfn &= ~(PTRS_PER_PMD - 1);
+		pfn = ALIGN_DOWN(pfn, PMD_SIZE >> PAGE_SHIFT);
 		*pfnp = pfn;
 
 		return PMD_SIZE;
diff --git a/arch/arm64/kvm/nested.c b/arch/arm64/kvm/nested.c
index bbd7042082b6..d5344d29b21b 100644
--- a/arch/arm64/kvm/nested.c
+++ b/arch/arm64/kvm/nested.c
@@ -701,6 +701,13 @@ unsigned long compute_tlb_inval_range(struct kvm_s2_mmu *mmu, u64 val)
 	 */
 	max_size = __ttl_to_size(ttl);
 
+	/*
+	 * IMPDEF behaviour: treat subpage TTL-annotated TLBI as the largest
+	 * possible invalidation. Don't try this at home, kids!
+	 */
+	if (max_size < PAGE_SIZE)
+		max_size = 0;
+
 	if (!max_size) {
 		/* Compute the maximum extent of the invalidation */
 		switch (vtcr_to_tg0_pgsize(kvm, mmu->tlb_vtcr)) {
@@ -1336,7 +1343,7 @@ void kvm_arch_flush_shadow_all(struct kvm *kvm)
 		if (!WARN_ON(atomic_read(&mmu->refcnt)))
 			kvm_free_stage2_pgd(mmu);
 	}
-	kvm_uninit_stage2_mmu(kvm);
+	kvm_free_stage2_pgd(&kvm->arch.mmu);
 }
 
 /*
diff --git a/arch/arm64/kvm/sys_regs.c b/arch/arm64/kvm/sys_regs.c
index cac62ed43767..8c9cda7cf499 100644
--- a/arch/arm64/kvm/sys_regs.c
+++ b/arch/arm64/kvm/sys_regs.c
@@ -3834,7 +3834,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	EL2_REG_VNCR(VMPIDR_EL2, reset_unknown, 0),
 	EL2_REG(SCTLR_EL2, access_rw, reset_val, SCTLR_EL2_RES1),
 	EL2_REG(ACTLR_EL2, access_rw, reset_val, 0),
-	EL2_REG_FILTERED(SCTLR2_EL2, access_vm_reg, reset_val, 0,
+	EL2_REG_FILTERED(SCTLR2_EL2, access_rw, reset_val, 0,
 			 sctlr2_el2_visibility),
 	EL2_REG_VNCR(HCR_EL2, reset_hcr, 0),
 	EL2_REG(MDCR_EL2, access_mdcr, reset_mdcr, 0),
@@ -3843,7 +3843,7 @@ static const struct sys_reg_desc sys_reg_descs[] = {
 	EL2_REG_VNCR_FILT(HFGRTR_EL2, fgt_visibility),
 	EL2_REG_VNCR_FILT(HFGWTR_EL2, fgt_visibility),
 	EL2_REG_VNCR(HFGITR_EL2, reset_val, 0),
-	EL2_REG_VNCR(HACR_EL2, reset_val, 0),
+	EL2_REG(HACR_EL2, access_rw, reset_val, 0),
 
 	EL2_REG_FILTERED(ZCR_EL2, access_zcr_el2, reset_val, 0,
 			 sve_el2_visibility),
@@ -4810,7 +4810,7 @@ static const struct sys_reg_desc cp15_regs[] = {
 	{ CP15_PMU_SYS_REG(DIRECT, 0, 14, 15, 7), .access = access_pmu_evtyper },
 
 	{ Op1(1), CRn( 0), CRm( 0), Op2(0), access_ccsidr },
-	{ Op1(1), CRn( 0), CRm( 0), Op2(1), access_clidr },
+	{ Op1(1), CRn( 0), CRm( 0), Op2(1), access_clidr, NULL, CLIDR_EL1 },
 
 	/* CCSIDR2 */
 	{ Op1(1), CRn( 0), CRm( 0),  Op2(2), undef_access },
diff --git a/arch/loongarch/include/asm/hw_breakpoint.h b/arch/loongarch/include/asm/hw_breakpoint.h
index f4478936787d..c8a9aa264080 100644
--- a/arch/loongarch/include/asm/hw_breakpoint.h
+++ b/arch/loongarch/include/asm/hw_breakpoint.h
@@ -116,8 +116,8 @@ extern void arch_uninstall_hw_breakpoint(struct perf_event *bp);
 extern int hw_breakpoint_slots(int type);
 extern void hw_breakpoint_pmu_read(struct perf_event *bp);
 
-bool breakpoint_handler(struct pt_regs *regs);
-bool watchpoint_handler(struct pt_regs *regs);
+void breakpoint_handler(struct pt_regs *regs);
+void watchpoint_handler(struct pt_regs *regs);
 
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
 extern void ptrace_hw_copy_thread(struct task_struct *task);
diff --git a/arch/loongarch/kernel/cacheinfo.c b/arch/loongarch/kernel/cacheinfo.c
index 8e231b0d2cd6..334d116e4c29 100644
--- a/arch/loongarch/kernel/cacheinfo.c
+++ b/arch/loongarch/kernel/cacheinfo.c
@@ -11,11 +11,11 @@
 
 int init_cache_level(unsigned int cpu)
 {
-	int cache_present = current_cpu_data.cache_leaves_present;
+	int cache_present = cpu_data[cpu].cache_leaves_present;
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 
 	this_cpu_ci->num_levels =
-		current_cpu_data.cache_leaves[cache_present - 1].level;
+		cpu_data[cpu].cache_leaves[cache_present - 1].level;
 	this_cpu_ci->num_leaves = cache_present;
 
 	return 0;
@@ -67,10 +67,10 @@ static void cache_cpumap_setup(unsigned int cpu)
 
 int populate_cache_leaves(unsigned int cpu)
 {
-	int i, cache_present = current_cpu_data.cache_leaves_present;
+	int i, cache_present = cpu_data[cpu].cache_leaves_present;
 	struct cpu_cacheinfo *this_cpu_ci = get_cpu_cacheinfo(cpu);
 	struct cacheinfo *this_leaf = this_cpu_ci->info_list;
-	struct cache_desc *cd, *cdesc = current_cpu_data.cache_leaves;
+	struct cache_desc *cd, *cdesc = cpu_data[cpu].cache_leaves;
 
 	for (i = 0; i < cache_present; i++) {
 		cd = cdesc + i;
diff --git a/arch/loongarch/kernel/ftrace.c b/arch/loongarch/kernel/ftrace.c
index 8c3ec1bc7aad..acdd5f1f8426 100644
--- a/arch/loongarch/kernel/ftrace.c
+++ b/arch/loongarch/kernel/ftrace.c
@@ -36,7 +36,7 @@ static int ftrace_get_parent_ra_addr(unsigned long insn_addr, int *ra_off)
 		limit--;
 
 		if (is_ra_save_ins(insn))
-			*ra_off = -((1 << 12) - insn->reg2i12_format.immediate);
+			*ra_off = insn->reg2i12_format.immediate;
 
 	} while (!is_stack_alloc_ins(insn) && limit);
 
diff --git a/arch/loongarch/kernel/hw_breakpoint.c b/arch/loongarch/kernel/hw_breakpoint.c
index df149ff06dd5..ad677c985a38 100644
--- a/arch/loongarch/kernel/hw_breakpoint.c
+++ b/arch/loongarch/kernel/hw_breakpoint.c
@@ -485,11 +485,10 @@ NOKPROBE_SYMBOL(update_bp_registers);
 /*
  * Debug exception handlers.
  */
-bool breakpoint_handler(struct pt_regs *regs)
+void breakpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *bp, **slots;
 
 	slots = this_cpu_ptr(bp_on_reg);
@@ -499,27 +498,20 @@ bool breakpoint_handler(struct pt_regs *regs)
 			bp = slots[i];
 			if (bp == NULL)
 				continue;
-
 			perf_bp_event(bp, regs);
-			if (bp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_FWPS_SKIP, LOONGARCH_CSR_FWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(breakpoint_handler);
 
-bool watchpoint_handler(struct pt_regs *regs)
+void watchpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *wp, **slots;
 
 	slots = this_cpu_ptr(wp_on_reg);
@@ -529,19 +521,13 @@ bool watchpoint_handler(struct pt_regs *regs)
 			wp = slots[i];
 			if (wp == NULL)
 				continue;
-
 			perf_bp_event(wp, regs);
-			if (wp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_MWPS_SKIP, LOONGARCH_CSR_MWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(watchpoint_handler);
 
diff --git a/arch/loongarch/kernel/kgdb.c b/arch/loongarch/kernel/kgdb.c
index e7b59f8a4b05..160cd16a354c 100644
--- a/arch/loongarch/kernel/kgdb.c
+++ b/arch/loongarch/kernel/kgdb.c
@@ -298,13 +298,18 @@ static int get_step_address(struct pt_regs *regs, unsigned long *next_addr)
 	char cj_val;
 	unsigned int si, si_l, si_h, rd, rj, cj;
 	unsigned long pc = instruction_pointer(regs);
-	union loongarch_instruction *ip = (union loongarch_instruction *)pc;
+	union loongarch_instruction insn, *ip = &insn;
 
 	if (pc & 3) {
 		pr_warn("%s: invalid pc 0x%lx\n", __func__, pc);
 		return -EINVAL;
 	}
 
+	if (larch_insn_read((void *)pc, &insn.word)) {
+		pr_warn_ratelimited("%s: failed to read pc 0x%lx\n", __func__, pc);
+		return -EINVAL;
+	}
+
 	*next_addr = pc + LOONGARCH_INSN_SIZE;
 
 	si_h = ip->reg0i26_format.immediate_h;
diff --git a/arch/loongarch/kernel/lbt.S b/arch/loongarch/kernel/lbt.S
index 71678912d24c..208abc82960d 100644
--- a/arch/loongarch/kernel/lbt.S
+++ b/arch/loongarch/kernel/lbt.S
@@ -118,7 +118,7 @@ EXPORT_SYMBOL_GPL(_restore_lbt_context)
  */
 SYM_FUNC_START(_save_ftop_context)
 	x86mftop	t1
-	st.w		t1, a0, 0
+	EX	st.w	t1, a0, 0
 	li.w		a0, 0			# success
 	jr		ra
 SYM_FUNC_END(_save_ftop_context)
@@ -128,7 +128,7 @@ EXPORT_SYMBOL_GPL(_save_ftop_context)
  * a0: ftop
  */
 SYM_FUNC_START(_restore_ftop_context)
-	ld.w		t1, a0, 0
+	EX	ld.w	t1, a0, 0
 	andi		t1, t1, 0x7
 	la.pcrel	a0, 1f
 	alsl.d		a0, t1, a0, 3
diff --git a/arch/loongarch/kernel/module.c b/arch/loongarch/kernel/module.c
index 7d4d571ee55e..2981de0f2839 100644
--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -355,13 +355,36 @@ static int apply_r_larch_pcadd(struct module *mod, u32 *location, Elf_Addr v,
 static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
 			long *rela_stack, size_t *rela_stack_top, unsigned int type)
 {
+	s32 offset_hi20;
+	Elf_Addr pc = (Elf_Addr)location;
 	union loongarch_instruction *insn = (union loongarch_instruction *)location;
+#ifdef CONFIG_64BIT
+	Elf_Addr anchor;
+	ptrdiff_t offset_rem;
+
+	/*
+	 * In the 64-bit sequence
+	 *
+	 *	pcalau12i  rd, %pc_hi20(sym)
+	 *	addi.d     rt, $zero, %pc_lo12(sym)
+	 *	lu32i.d    rt, %pc64_lo20(sym)
+	 *	lu52i.d    rt, rt, %pc64_hi12(sym)
+	 *
+	 * the upper bits are relative to the page of the pcalau12i, not of
+	 * lu32i.d or lu52i.d (psABI v2.30).  The sequence may cross a page
+	 * boundary, so compute them from the pcalau12i.
+	 */
+	if (type == R_LARCH_PCALA64_LO20)
+		pc -= 8;
+	else if (type == R_LARCH_PCALA64_HI12)
+		pc -= 12;
+#endif
+
 	/* Use s32 for a sign-extension deliberately. */
-	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
-			  (void *)((Elf_Addr)location & ~0xfff);
+	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
 #ifdef CONFIG_64BIT
-	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
-	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
+	anchor = (pc & ~0xfff) + offset_hi20;
+	offset_rem = (void *)v - (void *)anchor;
 #endif
 
 	switch (type) {
diff --git a/arch/loongarch/kernel/ptrace.c b/arch/loongarch/kernel/ptrace.c
index be38430f7e28..910904664c73 100644
--- a/arch/loongarch/kernel/ptrace.c
+++ b/arch/loongarch/kernel/ptrace.c
@@ -535,6 +535,12 @@ static struct perf_event *ptrace_hbp_get_initialised_bp(unsigned int note_type,
 
 	if (!bp)
 		bp = ptrace_hbp_create(note_type, tsk, idx);
+	else {
+		if (!IS_ERR(bp) && bp->overflow_handler != ptrace_hbptriggered) {
+			bp->overflow_handler = ptrace_hbptriggered;
+			counter_arch_bp(bp)->mask = 0;
+		}
+	}
 
 	return bp;
 }
@@ -1061,6 +1067,7 @@ static int set_single_step(struct task_struct *tsk, unsigned long addr)
 	} else {
 		int err;
 
+		bp->overflow_handler = ptrace_triggered;
 		attr = bp->attr;
 		attr.bp_addr = addr;
 
diff --git a/arch/loongarch/kernel/signal.c b/arch/loongarch/kernel/signal.c
index d4151d2fb82e..d6183eb42082 100644
--- a/arch/loongarch/kernel/signal.c
+++ b/arch/loongarch/kernel/signal.c
@@ -373,6 +373,11 @@ static int protected_save_fpu_context(struct extctx_layout *extctx)
 	uint64_t __user *fcc	= &fpu_ctx->fcc;
 	uint32_t __user *fcsr	= &fpu_ctx->fcsr;
 
+	err |= __put_user(FPU_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->fpu.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_fpu_owner();
 		if (is_fpu_owner())
@@ -380,10 +385,6 @@ static int protected_save_fpu_context(struct extctx_layout *extctx)
 		else
 			err = copy_fpu_to_sigcontext(fpu_ctx);
 		unlock_fpu_owner();
-
-		err |= __put_user(FPU_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->fpu.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the FPU context and try again */
@@ -442,6 +443,11 @@ static int protected_save_lsx_context(struct extctx_layout *extctx)
 	uint64_t __user *fcc	= &lsx_ctx->fcc;
 	uint32_t __user *fcsr	= &lsx_ctx->fcsr;
 
+	err |= __put_user(LSX_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->lsx.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_fpu_owner();
 		if (is_lsx_enabled())
@@ -452,10 +458,6 @@ static int protected_save_lsx_context(struct extctx_layout *extctx)
 			err = copy_lsx_to_sigcontext(lsx_ctx);
 		}
 		unlock_fpu_owner();
-
-		err |= __put_user(LSX_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->lsx.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the LSX context and try again */
@@ -518,6 +520,11 @@ static int protected_save_lasx_context(struct extctx_layout *extctx)
 	uint64_t __user *fcc	= &lasx_ctx->fcc;
 	uint32_t __user *fcsr	= &lasx_ctx->fcsr;
 
+	err |= __put_user(LASX_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->lasx.size, &info->size);
+	if (err)
+		return err;
+
 	while (1) {
 		lock_fpu_owner();
 		if (is_lasx_enabled())
@@ -530,10 +537,6 @@ static int protected_save_lasx_context(struct extctx_layout *extctx)
 			err = copy_lasx_to_sigcontext(lasx_ctx);
 		}
 		unlock_fpu_owner();
-
-		err |= __put_user(LASX_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->lasx.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the LASX context and try again */
@@ -597,7 +600,12 @@ static int protected_save_lbt_context(struct extctx_layout *extctx)
 	struct lbt_context __user *lbt_ctx =
 		(struct lbt_context *)get_ctx_through_ctxinfo(info);
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
-	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
+	uint32_t __user *ftop	= (uint32_t *)&lbt_ctx->ftop;
+
+	err |= __put_user(LBT_CTX_MAGIC, &info->magic);
+	err |= __put_user(extctx->lbt.size, &info->size);
+	if (err)
+		return err;
 
 	while (1) {
 		lock_lbt_owner();
@@ -610,14 +618,10 @@ static int protected_save_lbt_context(struct extctx_layout *extctx)
 		else
 			err |= copy_ftop_to_sigcontext(lbt_ctx);
 		unlock_lbt_owner();
-
-		err |= __put_user(LBT_CTX_MAGIC, &info->magic);
-		err |= __put_user(extctx->lbt.size, &info->size);
-
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */
-		err = __put_user(0, &regs[0]) | __put_user(0, eflags);
+		err = __put_user(0, &regs[0]) | __put_user(0, ftop);
 
 		if (err)
 			return err;
@@ -633,7 +637,7 @@ static int protected_restore_lbt_context(struct extctx_layout *extctx)
 	struct lbt_context __user *lbt_ctx =
 		(struct lbt_context *)get_ctx_through_ctxinfo(info);
 	uint64_t __user *regs	= (uint64_t *)&lbt_ctx->regs;
-	uint32_t __user *eflags	= (uint32_t *)&lbt_ctx->eflags;
+	uint32_t __user *ftop	= (uint32_t *)&lbt_ctx->ftop;
 
 	while (1) {
 		lock_lbt_owner();
@@ -650,7 +654,7 @@ static int protected_restore_lbt_context(struct extctx_layout *extctx)
 		if (likely(!err))
 			break;
 		/* Touch the LBT context and try again */
-		err = __get_user(tmp, &regs[0]) | __get_user(tmp, eflags);
+		err = __get_user(tmp, &regs[0]) | __get_user(tmp, ftop);
 
 		if (err)
 			return err;
@@ -700,6 +704,9 @@ static int parse_extcontext(struct sigcontext __user *sc, struct extctx_layout *
 	struct sctx_info __user *info = (struct sctx_info __user *)&sc->sc_extcontext;
 
 	while(1) {
+		if (!IS_ALIGNED((unsigned long)info, 16))
+			goto invalid;
+
 		err |= __get_user(magic, &info->magic);
 		err |= __get_user(size, &info->size);
 		if (err)
@@ -907,6 +914,11 @@ SYSCALL_DEFINE0(rt_sigreturn)
 	struct rt_sigframe __user *frame;
 
 	regs = current_pt_regs();
+
+	/* Signal frames are 16-byte aligned by get_sigframe(). */
+	if (!IS_ALIGNED(regs->regs[3], 16))
+		goto badframe;
+
 	frame = (struct rt_sigframe __user *)regs->regs[3];
 	if (!access_ok(frame, sizeof(*frame)))
 		goto badframe;
diff --git a/arch/loongarch/kernel/traps.c b/arch/loongarch/kernel/traps.c
index 20ce2c8d77a1..6e32f338d6cf 100644
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -516,6 +516,7 @@ static int process_fpemu_return(int sig, void __user *fault_addr, unsigned long
 asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 {
 	int sig;
+	unsigned long cause;
 	void __user *fault_addr;
 	irqentry_state_t state = irqentry_enter(regs);
 
@@ -524,7 +525,8 @@ asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 		goto out;
 
 	/* Clear FCSR.Cause before enabling interrupts */
-	write_fcsr(LOONGARCH_FCSR0, fcsr & ~mask_fcsr_x(fcsr));
+	cause = mask_fcsr_x(fcsr);
+	write_fcsr(LOONGARCH_FCSR0, fcsr & ~cause);
 	local_irq_enable();
 
 	die_if_kernel("FP exception in kernel code", regs);
@@ -533,7 +535,7 @@ asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 	fault_addr = (void __user *) regs->csr_era;
 
 	/* Send a signal if required.  */
-	process_fpemu_return(sig, fault_addr, fcsr);
+	process_fpemu_return(sig, fault_addr, cause);
 
 out:
 	local_irq_disable();
@@ -564,8 +566,10 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
 	irqentry_state_t state = irqentry_enter(regs);
 
 #ifndef CONFIG_ARCH_STRICT_ALIGN
-	die_if_kernel("Kernel ale access", regs);
-	force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	if (!fixup_exception(regs)) {
+		die_if_kernel("Kernel ale access", regs);
+		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	}
 #else
 	bool pie = regs_irqs_disabled(regs);
 	unsigned int *pc;
@@ -594,8 +598,10 @@ asmlinkage void noinstr do_ale(struct pt_regs *regs)
 	goto out;
 
 sigbus:
-	die_if_kernel("Kernel ale access", regs);
-	force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	if (!fixup_exception(regs)) {
+		die_if_kernel("Kernel ale access", regs);
+		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	}
 out:
 	if (!pie)
 		local_irq_disable();
@@ -815,8 +821,6 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 #ifndef CONFIG_HAVE_HW_BREAKPOINT
 	pr_warn("Hardware watch point handler not implemented!\n");
 #else
-	bool need_sigtrap = !!current->ptrace;
-
 	if (kgdb_breakpoint_handler(regs))
 		goto out;
 
@@ -852,13 +856,13 @@ asmlinkage void noinstr do_watch(struct pt_regs *regs)
 				goto out;
 			}
 		}
+
+		if (current->ptrace)
+			force_sig(SIGTRAP);
 	} else {
-		need_sigtrap |= breakpoint_handler(regs);
-		need_sigtrap |= watchpoint_handler(regs);
+		breakpoint_handler(regs);
+		watchpoint_handler(regs);
 	}
-
-	if (need_sigtrap)
-		force_sig(SIGTRAP);
 out:
 #endif
 	irqentry_exit(regs, state);
diff --git a/arch/loongarch/kernel/unaligned.c b/arch/loongarch/kernel/unaligned.c
index cc929c9fe7e9..82f53b199f45 100644
--- a/arch/loongarch/kernel/unaligned.c
+++ b/arch/loongarch/kernel/unaligned.c
@@ -491,6 +491,10 @@ void emulate_load_store_insn(struct pt_regs *regs, void __user *addr, unsigned i
 	return;
 
 sigbus:
+	/* Did we have an exception handler installed? */
+	if (fixup_exception(regs))
+		return;
+
 	die_if_kernel("Unhandled kernel unaligned access", regs);
 	force_sig(SIGBUS);
 
diff --git a/arch/loongarch/kernel/unwind_orc.c b/arch/loongarch/kernel/unwind_orc.c
index 9cfb5bb1991f..784edf6a73c3 100644
--- a/arch/loongarch/kernel/unwind_orc.c
+++ b/arch/loongarch/kernel/unwind_orc.c
@@ -366,7 +366,7 @@ static inline unsigned long bt_address(unsigned long ra)
 	}
 #endif
 
-	if (ra >= eentry && ra < eentry +  EXCCODE_INT_END * VECSIZE) {
+	if (ra >= eentry && ra < eentry + (EXCCODE_INT_END + 1) * VECSIZE) {
 		unsigned long func;
 		unsigned long type = (ra - eentry) / VECSIZE;
 		unsigned long offset = (ra - eentry) % VECSIZE;
diff --git a/arch/loongarch/mm/fault.c b/arch/loongarch/mm/fault.c
index 2c93d33356e5..f54749cb5f2a 100644
--- a/arch/loongarch/mm/fault.c
+++ b/arch/loongarch/mm/fault.c
@@ -58,7 +58,7 @@ static int __kprobes spurious_fault(unsigned long write, unsigned long address)
 	if (!pmd_present(pmdp_get(pmd)))
 		return 0;
 
-	if (pmd_leaf(*pmd)) {
+	if (pmd_leaf(pmdp_get(pmd))) {
 		return write ? pmd_write(pmdp_get(pmd)) : 1;
 	} else {
 		pte = pte_offset_kernel(pmd, address);
diff --git a/arch/loongarch/mm/tlb.c b/arch/loongarch/mm/tlb.c
index aaf7d685cc2a..a83960b2706b 100644
--- a/arch/loongarch/mm/tlb.c
+++ b/arch/loongarch/mm/tlb.c
@@ -40,25 +40,21 @@ EXPORT_SYMBOL(local_flush_tlb_kernel);
  */
 void local_flush_tlb_mm(struct mm_struct *mm)
 {
-	int cpu;
-
-	preempt_disable();
-
-	cpu = smp_processor_id();
+	int cpu = get_cpu();
 
 	if (asid_valid(mm, cpu))
 		drop_mmu_context(mm, cpu);
 	else
 		cpumask_clear_cpu(cpu, mm_cpumask(mm));
 
-	preempt_enable();
+	put_cpu();
 }
 
 void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 	unsigned long end)
 {
+	int cpu = get_cpu();
 	struct mm_struct *mm = vma->vm_mm;
-	int cpu = smp_processor_id();
 
 	if (asid_valid(mm, cpu)) {
 		unsigned long size, flags;
@@ -67,9 +63,9 @@ void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 		start = round_down(start, PAGE_SIZE << 1);
 		end = round_up(end, PAGE_SIZE << 1);
 		size = (end - start) >> (PAGE_SHIFT + 1);
-		if (size <= (current_cpu_data.tlbsizestlbsets ?
-			     current_cpu_data.tlbsize / 8 :
-			     current_cpu_data.tlbsize / 2)) {
+		if (size <= (cpu_data[cpu].tlbsizestlbsets ?
+			     cpu_data[cpu].tlbsize / 8 :
+			     cpu_data[cpu].tlbsize / 2)) {
 			int asid = cpu_asid(cpu, mm);
 
 			while (start < end) {
@@ -83,6 +79,8 @@ void local_flush_tlb_range(struct vm_area_struct *vma, unsigned long start,
 	} else {
 		cpumask_clear_cpu(cpu, mm_cpumask(mm));
 	}
+
+	put_cpu();
 }
 
 void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
@@ -112,7 +110,7 @@ void local_flush_tlb_kernel_range(unsigned long start, unsigned long end)
 
 void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 {
-	int cpu = smp_processor_id();
+	int cpu = get_cpu();
 
 	if (asid_valid(vma->vm_mm, cpu)) {
 		int newpid;
@@ -123,6 +121,8 @@ void local_flush_tlb_page(struct vm_area_struct *vma, unsigned long page)
 	} else {
 		cpumask_clear_cpu(cpu, mm_cpumask(vma->vm_mm));
 	}
+
+	put_cpu();
 }
 
 /*
diff --git a/arch/loongarch/net/bpf_jit.c b/arch/loongarch/net/bpf_jit.c
index 5aaf52d9e89f..932a021f8c69 100644
--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -1352,8 +1352,8 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 			move_imm(ctx, t1, imm, is32);
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, stw, t1, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrw, t1, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrw, t1, dst, off >> 2);
 			} else {
 				move_imm(ctx, t2, off, is32);
 				emit_insn(ctx, stxw, t1, dst, t2);
@@ -1363,8 +1363,8 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 			move_imm(ctx, t1, imm, is32);
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, std, t1, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrd, t1, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrd, t1, dst, off >> 2);
 			} else {
 				move_imm(ctx, t2, off, is32);
 				emit_insn(ctx, stxd, t1, dst, t2);
@@ -1412,8 +1412,8 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 		case BPF_W:
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, stw, src, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrw, src, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrw, src, dst, off >> 2);
 			} else {
 				move_imm(ctx, t1, off, is32);
 				emit_insn(ctx, stxw, src, dst, t1);
@@ -1422,8 +1422,8 @@ static int build_insn(const struct bpf_insn *insn, struct jit_ctx *ctx, bool ext
 		case BPF_DW:
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, std, src, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrd, src, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrd, src, dst, off >> 2);
 			} else {
 				move_imm(ctx, t1, off, is32);
 				emit_insn(ctx, stxd, src, dst, t1);
diff --git a/arch/loongarch/net/bpf_jit.h b/arch/loongarch/net/bpf_jit.h
index bb58c42c2f2a..c494b0648e8e 100644
--- a/arch/loongarch/net/bpf_jit.h
+++ b/arch/loongarch/net/bpf_jit.h
@@ -45,13 +45,17 @@ do {										\
 } while (0)
 
 #define is_signed_imm12(val)	signed_imm_check(val, 12)
-#define is_signed_imm14(val)	signed_imm_check(val, 14)
 #define is_signed_imm16(val)	signed_imm_check(val, 16)
 #define is_signed_imm26(val)	signed_imm_check(val, 26)
 #define is_signed_imm32(val)	signed_imm_check(val, 32)
 #define is_signed_imm52(val)	signed_imm_check(val, 52)
 #define is_unsigned_imm12(val)	unsigned_imm_check(val, 12)
 
+static inline bool is_aligned_signed_imm16(int val)
+{
+	return !(val & 3) && is_signed_imm16(val);
+}
+
 static inline int bpf2la_offset(int bpf_insn, int off, const struct jit_ctx *ctx)
 {
 	/* BPF JMP offset is relative to the next instruction */
diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
index c7555447149b..dbf1befa1cd1 100644
--- a/arch/riscv/kernel/stacktrace.c
+++ b/arch/riscv/kernel/stacktrace.c
@@ -52,11 +52,14 @@ void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
 	int graph_idx = 0;
 	int level = 0;
 
+	if (!task)
+		task = current;
+
 	if (regs) {
 		fp = frame_pointer(regs);
 		sp = user_stack_pointer(regs);
 		pc = instruction_pointer(regs);
-	} else if (task == NULL || task == current) {
+	} else if (task == current) {
 		fp = (unsigned long)__builtin_frame_address(0);
 		sp = current_stack_pointer;
 		pc = (unsigned long)walk_stackframe;
diff --git a/arch/s390/include/asm/dis.h b/arch/s390/include/asm/dis.h
index c18ed6091914..3118ea7f8337 100644
--- a/arch/s390/include/asm/dis.h
+++ b/arch/s390/include/asm/dis.h
@@ -11,7 +11,7 @@
 
 #include <asm/dis-defs.h>
 
-static inline int insn_length(unsigned char code)
+static __always_inline int insn_length(unsigned char code)
 {
 	return ((((int) code + 64) >> 7) + 1) << 1;
 }
diff --git a/arch/s390/include/asm/kprobes.h b/arch/s390/include/asm/kprobes.h
index 01f1682a73b7..048a7d52d6a8 100644
--- a/arch/s390/include/asm/kprobes.h
+++ b/arch/s390/include/asm/kprobes.h
@@ -20,10 +20,9 @@
 
 #define BREAKPOINT_INSTRUCTION	0x0002
 
-#define FIXUP_PSW_NORMAL	0x08
-#define FIXUP_BRANCH_NOT_TAKEN	0x04
-#define FIXUP_RETURN_REGISTER	0x02
-#define FIXUP_NOT_REQUIRED	0x01
+#define FIXUP_PSW_NORMAL	0x04
+#define FIXUP_BRANCH_NOT_TAKEN	0x02
+#define FIXUP_RETURN_REGISTER	0x01
 
 int probe_is_prohibited_opcode(u16 *insn);
 int probe_get_fixup_type(u16 *insn);
diff --git a/arch/s390/include/asm/kvm_host_s390.h b/arch/s390/include/asm/kvm_host_s390.h
index cd692f8fb764..8fdb03b5b38a 100644
--- a/arch/s390/include/asm/kvm_host_s390.h
+++ b/arch/s390/include/asm/kvm_host_s390.h
@@ -689,17 +689,12 @@ void kvm_arch_crypto_set_masks(struct kvm *kvm, unsigned long *apm,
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
diff --git a/arch/s390/include/uapi/asm/uvdevice.h b/arch/s390/include/uapi/asm/uvdevice.h
index 4947f26ad9fb..d3cf0aa9fef9 100644
--- a/arch/s390/include/uapi/asm/uvdevice.h
+++ b/arch/s390/include/uapi/asm/uvdevice.h
@@ -96,7 +96,7 @@ enum UVIO_IOCTL_NR {
 #define UVIO_IOCTL_RETR_SECRET		UVIO_IOCTL(UVIO_IOCTL_RETR_SECRET_NR)
 
 #define UVIO_SUPP_CALL(nr)		(1ULL << (nr))
-#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UDEV_INFO_NR)
+#define UVIO_SUPP_UDEV_INFO		UVIO_SUPP_CALL(UVIO_IOCTL_UVDEV_INFO_NR)
 #define UVIO_SUPP_ATT			UVIO_SUPP_CALL(UVIO_IOCTL_ATT_NR)
 #define UVIO_SUPP_ADD_SECRET		UVIO_SUPP_CALL(UVIO_IOCTL_ADD_SECRET_NR)
 #define UVIO_SUPP_LIST_SECRETS		UVIO_SUPP_CALL(UVIO_IOCTL_LIST_SECRETS_NR)
diff --git a/arch/s390/kernel/kprobes.c b/arch/s390/kernel/kprobes.c
index e806b124e4ba..b30d4c6a00f1 100644
--- a/arch/s390/kernel/kprobes.c
+++ b/arch/s390/kernel/kprobes.c
@@ -460,6 +460,9 @@ int kprobe_exceptions_notify(struct notifier_block *self,
 	struct pt_regs *regs = args->regs;
 	int ret = NOTIFY_DONE;
 
+	if (user_mode(regs))
+		return NOTIFY_DONE;
+
 	if (regs->psw.mask & (PSW_MASK_IO | PSW_MASK_EXT))
 		local_irq_disable();
 
diff --git a/arch/s390/kvm/gmap/dat.c b/arch/s390/kvm/gmap/dat.c
index ff80d02c9f56..44beaf367df7 100644
--- a/arch/s390/kvm/gmap/dat.c
+++ b/arch/s390/kvm/gmap/dat.c
@@ -328,6 +328,7 @@ static int dat_split_crste(struct kvm_s390_mmu_cache *mc, union crste *crstep,
 		init = old;
 		init.h.tt--;
 		if (old.h.fc) {
+			init.val &= ~_SEGMENT_INDEX;
 			for (i = 0; i < _CRST_ENTRIES; i++)
 				table->crstes[i].val = init.val | i * HPAGE_SIZE;
 		} else {
@@ -451,7 +452,7 @@ int dat_entry_walk(struct kvm_s390_mmu_cache *mc, gfn_t gfn, union asce asce, in
 			return entry.tok.type == _DAT_TOKEN_PIC ? entry.tok.par : -EFAULT;
 		if (walk_level == TABLE_TYPE_REGION3 &&
 		    continue_anyway && !entry.pud.h.fc && !entry.h.i) {
-			walk_level = TABLE_TYPE_PAGE_TABLE;
+			walk_level = TABLE_TYPE_SEGMENT;
 			allocate = false;
 		}
 		if (walk_level == TABLE_TYPE_REGION3 || ((leaf || any) && entry.pud.h.fc))
@@ -1301,7 +1302,7 @@ static long __dat_set_cmma_pte(union pte *ptep, gfn_t gfn, gfn_t next, struct da
 	struct dat_set_cmma_state *state = walk->priv;
 	union pgste pgste, tmp;
 
-	tmp.val = (state->bits[gfn - walk->start] << 24) & state->mask;
+	tmp.val = ((unsigned long)state->bits[gfn - walk->start] << 24) & state->mask;
 
 	pgste = pgste_get_lock(ptep);
 	pgste.usage = tmp.usage;
diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
index 90389d47ba4e..d840500b442d 100644
--- a/arch/s390/kvm/gmap/dat.h
+++ b/arch/s390/kvm/gmap/dat.h
@@ -437,7 +437,9 @@ static inline union crste _crste_fc0(kvm_pfn_t pfn, int tt)
  */
 static inline union crste _crste_fc1(kvm_pfn_t pfn, int tt, bool writable, bool dirty)
 {
-	union crste res = { .val = PFN_PHYS(pfn) & _SEGMENT_MASK };
+	union crste res = {
+		.val = PFN_PHYS(pfn) & (tt == TABLE_TYPE_REGION3 ? _REGION3_MASK : _SEGMENT_MASK),
+	};
 
 	res.h.tt = tt;
 	res.h.p = !dirty;
@@ -503,6 +505,7 @@ struct guest_fault {
 	bool attempt_pfault;	/* Attempt a pfault first */
 	bool valid;		/* This entry contains valid data */
 	bool crste_region3;     /* Whether crstep refers to a region3 entry */
+	bool guest_originated;	/* Fault event actually generated by guest operation */
 	void (*callback)(struct guest_fault *f);
 	void *priv;
 };
diff --git a/arch/s390/kvm/gmap/faultin.c b/arch/s390/kvm/gmap/faultin.c
index 1dc79807012c..b89df978ce32 100644
--- a/arch/s390/kvm/gmap/faultin.c
+++ b/arch/s390/kvm/gmap/faultin.c
@@ -37,8 +37,8 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 	struct kvm_s390_mmu_cache *mc = NULL;
 	struct kvm_memory_slot *slot;
 	unsigned long inv_seq;
-	int rc = -EAGAIN;
-	int foll;
+	bool cmm_first_fault;
+	int foll, rc;
 
 	foll = f->write_attempt ? FOLL_WRITE : 0;
 	foll |= f->attempt_pfault ? FOLL_NOWAIT : 0;
@@ -53,6 +53,8 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 	scoped_guard(read_lock, &kvm->mmu_lock) {
 		if (gmap_try_fixup_minor(kvm->arch.gmap, f) == 0)
 			return 0;
+		cmm_first_fault = uses_cmm(kvm->arch.gmap) && f->guest_originated && !f->ptep &&
+				  f->crstep && crste_none(READ_ONCE(*f->crstep));
 	}
 
 	if (!mc) {
@@ -62,6 +64,27 @@ int kvm_s390_faultin_gfn(struct kvm_vcpu *vcpu, struct kvm *kvm, struct guest_fa
 		mc = local_mc;
 	}
 
+	/*
+	 * For guest-originated faults when CMMA is active, if no leaf
+	 * tables were present, allocate the page table only, do not also
+	 * fault-in the memory.
+	 */
+	if (cmm_first_fault) {
+		int flags = DAT_WALK_ALLOC;
+
+		rc = kvm_s390_mmu_cache_topup(mc);
+		if (rc)
+			return rc;
+		scoped_guard(read_lock, &kvm->mmu_lock) {
+			flags |= uses_skeys(kvm->arch.gmap) ? DAT_WALK_USES_SKEYS : 0;
+			rc = dat_entry_walk(mc, f->gfn, kvm->arch.gmap->asce, flags,
+					    TABLE_TYPE_PAGE_TABLE, &f->crstep, &f->ptep);
+			if (!rc)
+				return 0;
+		}
+	}
+
+	rc = -EAGAIN;
 	while (rc == -EAGAIN) {
 		f->valid = false;
 		inv_seq = kvm->mmu_invalidate_seq;
diff --git a/arch/s390/kvm/gmap/gmap.c b/arch/s390/kvm/gmap/gmap.c
index 3f3fa864cc36..ee56a4397c78 100644
--- a/arch/s390/kvm/gmap/gmap.c
+++ b/arch/s390/kvm/gmap/gmap.c
@@ -298,19 +298,23 @@ static long gmap_clear_young_pte(union pte *ptep, gfn_t gfn, gfn_t end, struct d
 		return 0;
 
 	pgste = pgste_get_lock(ptep);
-	if (!pgste.prefix_notif || gmap_mkold_prefix(p->gmap, gfn, end)) {
-		new = pte;
-		new.h.i = 1;
-		new.s.y = 0;
-		if ((new.s.d || !new.h.p) && !new.s.s)
-			folio_set_dirty(pfn_folio(pte.h.pfra));
-		new.s.d = 0;
-		new.h.p = 1;
-
-		pgste.prefix_notif = 0;
-		pgste = __dat_ptep_xchg(ptep, pgste, new, gfn, walk->asce, uses_skeys(p->gmap));
+	pte = READ_ONCE(*ptep);
+	if (pte.s.pr && (pte.s.y || !pte.h.i)) {
+		if (!pgste.prefix_notif || gmap_mkold_prefix(p->gmap, gfn, end)) {
+			new = pte;
+			new.h.i = 1;
+			new.s.y = 0;
+			if ((new.s.d || !new.h.p) && !new.s.s)
+				folio_set_dirty(pfn_folio(pte.h.pfra));
+			new.s.d = 0;
+			new.h.p = 1;
+
+			pgste.prefix_notif = 0;
+			pgste = __dat_ptep_xchg(ptep, pgste, new, gfn, walk->asce,
+						uses_skeys(p->gmap));
+		}
+		p->young = 1;
 	}
-	p->young = 1;
 	pgste_set_unlock(ptep, pgste);
 	return 0;
 }
@@ -462,8 +466,9 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
 						  struct gmap *gmap)
 {
 	union pte pte = READ_ONCE(*ptep);
+	bool zero = pgste.zero;
 
-	if (!pte.s.pr || (pte.h.p && !pte.s.sd))
+	if ((pte.h.p || pte.h.i) && !pte.s.sd)
 		return pgste;
 
 	/*
@@ -471,9 +476,11 @@ static union pgste __pte_test_and_clear_softdirty(union pte *ptep, union pgste p
 	 * running, do not reset the protection, leave it marked as dirty.
 	 */
 	if (!pgste.prefix_notif || gmap_mkold_prefix(gmap, gfn, gfn + 1)) {
-		pte.h.p = 1;
+		if (!pte.h.i)
+			pte.h.p = 1;
 		pte.s.sd = 0;
 		pgste = gmap_ptep_xchg(gmap, ptep, pte, pgste, gfn);
+		pgste.zero = zero;
 	}
 
 	mark_page_dirty(gmap->kvm, gfn);
@@ -503,9 +510,9 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
 		return 1;
 	do {
 		crste = READ_ONCE(*table);
-		if (!crste.h.fc)
+		if (!crste.h.fc && !crste.h.i)
 			return 0;
-		if (crste.h.p && !crste.s.fc1.sd)
+		if ((crste.h.p || crste.h.i) && !crste.s.fc1.sd)
 			return 0;
 
 		/*
@@ -513,10 +520,11 @@ static long _crste_test_and_clear_softdirty(union crste *table, gfn_t gfn, gfn_t
 		 * currently running, do not reset the protection, leave it marked as
 		 * dirty.
 		 */
-		if (crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
+		if (crste.h.fc && crste.s.fc1.prefix_notif && !gmap_mkold_prefix(gmap, gfn, end))
 			break;
 		new = crste;
-		new.h.p = 1;
+		if (!crste.h.i)
+			new.h.p = 1;
 		new.s.fc1.sd = 0;
 	} while (!gmap_crstep_xchg_atomic(gmap, table, crste, new, gfn));
 
@@ -658,7 +666,8 @@ static inline bool gmap_2g_allowed(struct gmap *gmap, struct guest_fault *f,
 	return test_bit(GMAP_FLAG_ALLOW_HPAGE_2G, &gmap->flags) &&
 	       !((f->gfn ^ f->pfn) & ~_REGION3_FR_MASK) &&
 	       slot->base_gfn <= ALIGN_DOWN(f->gfn, _PAGES_PER_REGION3) &&
-	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3);
+	       slot->base_gfn + slot->npages >= ALIGN(f->gfn + 1, _PAGES_PER_REGION3) &&
+	       gmap->asce.dt > ASCE_TYPE_SEGMENT;
 }
 
 /**
@@ -707,7 +716,7 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 		pgste = pgste_get_lock(f->ptep);
 		oldpte = *f->ptep;
 		newpte = _pte(f->pfn, f->writable, f->write_attempt | oldpte.s.d, !f->page);
-		newpte.s.sd = oldpte.s.sd;
+		newpte.s.sd |= oldpte.s.sd;
 		oldpte.s.sd = 0;
 		if (oldpte.val == _PTE_EMPTY.val || oldpte.h.pfra == f->pfn) {
 			pgste = gmap_ptep_xchg(gmap, f->ptep, newpte, pgste, f->gfn);
@@ -723,8 +732,8 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 			newval = _crste_fc1(f->pfn, oldval.h.tt, f->writable,
 					    f->write_attempt | oldval.s.fc1.d);
 			newval.s.fc1.s = !f->page;
-			newval.s.fc1.sd = oldval.s.fc1.sd;
-			if (oldval.val != _CRSTE_EMPTY(oldval.h.tt).val &&
+			newval.s.fc1.sd |= oldval.s.fc1.sd;
+			if (!crste_none(oldval) &&
 			    crste_origin_large(oldval) != crste_origin_large(newval))
 				return -EAGAIN;
 			f->crste_region3 = is_pud(newval);
@@ -736,22 +745,92 @@ static int _gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, int leve
 	return rc;
 }
 
+/**
+ * gmap_get_userspace_page_size() - Check the actual page size of the mapping
+ * @kvm: the guest
+ * @gfn: the guest address whose page size is to be checked
+ * @slot: the KVM memslot containing @gfn
+ *
+ * Manually walk the userspace page tables to find out the page size.
+ *
+ * This is safe because kvm->mmu_lock is being held; being a (r/w) spinlock,
+ * preemption is disabled while it is being held.
+ * Due to RCU-deferred freeing of page tables, that is enough to guarantee
+ * that the userspace tables won't disappear while being walked.
+ *
+ * Context: kvm->mmu_lock must be held.
+ * Return:
+ * * TABLE_TYPE_REGION3 if userspace is mapping with a large pud,
+ * * TABLE_TYPE_SEGMENT if userspace is mapping with a large pmd,
+ * * TABLE_TYPE_PAGE_TABLE otherwise, including missing mappings.
+ */
+static int gmap_get_userspace_page_size(struct kvm *kvm, gfn_t gfn, struct kvm_memory_slot *slot)
+{
+	hva_t hva;
+	pgd_t pgd;
+	p4d_t p4d;
+	pud_t pud;
+	pmd_t pmd;
+
+	lockdep_assert_held(&kvm->mmu_lock);
+
+	hva = __gfn_to_hva_memslot(slot, gfn);
+
+	pgd = READ_ONCE(*pgd_offset(kvm->mm, hva));
+	if (pgd_none(pgd))
+		return TABLE_TYPE_PAGE_TABLE;
+
+	p4d = READ_ONCE(*p4d_offset(&pgd, hva));
+	if (p4d_none(p4d) || !p4d_present(p4d))
+		return TABLE_TYPE_PAGE_TABLE;
+
+	pud = READ_ONCE(*pud_offset(&p4d, hva));
+	if (pud_none(pud) || !pud_present(pud))
+		return TABLE_TYPE_PAGE_TABLE;
+	if (pud_leaf(pud))
+		return TABLE_TYPE_REGION3;
+
+	pmd = READ_ONCE(*pmd_offset(&pud, hva));
+	if (pmd_none(pmd) || !pmd_present(pmd))
+		return TABLE_TYPE_PAGE_TABLE;
+	if (pmd_leaf(pmd))
+		return TABLE_TYPE_SEGMENT;
+
+	return TABLE_TYPE_PAGE_TABLE;
+}
+
+static int gmap_determine_fault_page_size(struct gmap *gmap, struct guest_fault *f,
+					  struct kvm_memory_slot *slot)
+{
+	unsigned int order;
+	int level;
+
+	if (!f->page)
+		return TABLE_TYPE_PAGE_TABLE;
+
+	order = folio_order(page_folio(f->page));
+	level = TABLE_TYPE_PAGE_TABLE;
+
+	if (order >= get_order(_REGION3_SIZE) && gmap_2g_allowed(gmap, f, slot))
+		level = TABLE_TYPE_REGION3;
+	else if (order >= get_order(_SEGMENT_SIZE) && gmap_1m_allowed(gmap, f, slot))
+		level = TABLE_TYPE_SEGMENT;
+
+	if (level == TABLE_TYPE_PAGE_TABLE)
+		return level;
+
+	return min(level, gmap_get_userspace_page_size(gmap->kvm, f->gfn, slot));
+}
+
 int gmap_link(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, struct guest_fault *f,
 	      struct kvm_memory_slot *slot)
 {
-	unsigned int order;
 	int level;
 
 	lockdep_assert_held(&gmap->kvm->mmu_lock);
 
-	level = TABLE_TYPE_PAGE_TABLE;
-	if (f->page) {
-		order = folio_order(page_folio(f->page));
-		if (order >= get_order(_REGION3_SIZE) && gmap_2g_allowed(gmap, f, slot))
-			level = TABLE_TYPE_REGION3;
-		else if (order >= get_order(_SEGMENT_SIZE) && gmap_1m_allowed(gmap, f, slot))
-			level = TABLE_TYPE_SEGMENT;
-	}
+	level = gmap_determine_fault_page_size(gmap, f, slot);
+
 	return _gmap_link(mc, gmap, level, f);
 }
 
@@ -820,7 +899,10 @@ static int gmap_ucas_translate_simple(struct gmap *gmap, gpa_t *gaddr, union crs
  * This allows ucontrol VMs to use the normal fault resolution path, like
  * normal VMs.
  *
- * Return: %0 in case of success, otherwise %-EREMOTE.
+ * Return:
+ * * %0 in case of success,
+ * * %-ENOMEM if running out of memory,
+ * * otherwise %-EREMOTE.
  */
 int gmap_ucas_translate(struct kvm_s390_mmu_cache *mc, struct gmap *gmap, gpa_t *gaddr)
 {
@@ -1196,6 +1278,27 @@ static void gmap_unshadow(struct gmap *sg)
 	gmap_put(sg);
 }
 
+/**
+ * gmap_unshadow_all() - Remove all shadow gmaps of a parent gmap.
+ * @parent: The parent gmap.
+ *
+ * Shadow gmaps map host frames directly and do not hold references to them.
+ * Use this when parent gmap entries are removed without raising vsie
+ * unshadow events, e.g. when a memslot is deleted or moved.
+ *
+ * Context: Takes parent->children_lock; kvm->mmu_lock may be held.
+ */
+void gmap_unshadow_all(struct gmap *parent)
+{
+	struct gmap *sg, *next;
+
+	guard(spinlock)(&parent->children_lock);
+	list_for_each_entry_safe(sg, next, &parent->children, list) {
+		if (is_shadow(sg))
+			gmap_unshadow(sg);
+	}
+}
+
 void _gmap_handle_vsie_unshadow_event(struct gmap *parent, gfn_t gfn)
 {
 	struct vsie_rmap *rmap, *rnext, *head;
diff --git a/arch/s390/kvm/gmap/gmap.h b/arch/s390/kvm/gmap/gmap.h
index 8f47f29c89fd..eeb57493a649 100644
--- a/arch/s390/kvm/gmap/gmap.h
+++ b/arch/s390/kvm/gmap/gmap.h
@@ -110,6 +110,7 @@ int gmap_insert_rmap(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gfn_t p_gfn
 int gmap_protect_rmap(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gfn_t p_gfn, gfn_t r_gfn,
 		      kvm_pfn_t pfn, int level, bool wr);
 void _gmap_handle_vsie_unshadow_event(struct gmap *parent, gfn_t gfn);
+void gmap_unshadow_all(struct gmap *parent);
 struct gmap *gmap_create_shadow(struct kvm_s390_mmu_cache *mc, struct gmap *gmap,
 				union asce asce, int edat_level);
 void gmap_split_huge_pages(struct gmap *gmap);
diff --git a/arch/s390/kvm/gmap/kvm_mmu.c b/arch/s390/kvm/gmap/kvm_mmu.c
index c2ffb5e59ec6..5583b68dd272 100644
--- a/arch/s390/kvm/gmap/kvm_mmu.c
+++ b/arch/s390/kvm/gmap/kvm_mmu.c
@@ -101,8 +101,16 @@ int s390_kvm_mmu_prepare_memory_region(struct kvm *kvm,
 	}
 	scoped_guard(write_lock, &kvm->mmu_lock) {
 		kvm_s390_update_cmma_dirty(kvm, old);
-		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE)
+		if (change == KVM_MR_DELETE || change == KVM_MR_MOVE) {
 			rc = dat_delete_slot(kvm->arch.gmap->asce, old->base_gfn, old->npages);
+			/*
+			 * The parent entries were removed without vsie unshadow
+			 * events, and shadow gmaps do not hold references to
+			 * the host frames they map. Drop all shadows before
+			 * userspace can unmap the memory of the old slot.
+			 */
+			gmap_unshadow_all(kvm->arch.gmap);
+		}
 		if (!rc && (change == KVM_MR_MOVE || change == KVM_MR_CREATE))
 			rc = dat_create_slot(mc, kvm->arch.gmap->asce, new->base_gfn, new->npages);
 	}
diff --git a/arch/s390/kvm/s390/gaccess.c b/arch/s390/kvm/s390/gaccess.c
index 405345ccc4f1..0ca75a047ba6 100644
--- a/arch/s390/kvm/s390/gaccess.c
+++ b/arch/s390/kvm/s390/gaccess.c
@@ -1435,7 +1435,8 @@ static int _do_shadow_pte(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_t
 	newpte = _pte(f->pfn, f->writable, !p, ptep_h->s.s);
 	newpte.s.d |= ptep_h->s.d;
 	newpte.s.sd |= ptep_h->s.sd;
-	newpte.h.p &= ptep_h->h.p;
+	if (ptep_h->s.pr)
+		newpte.h.p &= ptep_h->h.p;
 	if (!newpte.h.p && !f->writable) {
 		rc = -EOPNOTSUPP;
 	} else {
@@ -1481,6 +1482,8 @@ static int _do_shadow_crste(struct kvm_s390_mmu_cache *mc, struct gmap *sg, gpa_
 		if (sg->invalidated)
 			return -EAGAIN;
 		oldcrste = READ_ONCE(*host);
+		if (!crste_leaf(oldcrste))
+			return -EAGAIN;
 		newcrste = _crste_fc1(f->pfn, oldcrste.h.tt, f->writable, !p);
 		newcrste.s.fc1.d |= oldcrste.s.fc1.d;
 		newcrste.s.fc1.sd |= oldcrste.s.fc1.sd;
diff --git a/arch/s390/kvm/s390/interrupt.c b/arch/s390/kvm/s390/interrupt.c
index f892f4307883..f13d47f38b09 100644
--- a/arch/s390/kvm/s390/interrupt.c
+++ b/arch/s390/kvm/s390/interrupt.c
@@ -243,17 +243,21 @@ static inline void gisa_clear_ipm(struct kvm_s390_gisa *gisa)
  */
 static inline u8 gisa_get_ipm_or_restore_iam(struct kvm_s390_gisa_interrupt *gi)
 {
+	struct kvm_s390_gisa *origin;
 	u8 pending_mask, alert_mask;
 	u64 word, _word;
 
-	word = READ_ONCE(gi->origin->u64.word[0]);
+	origin = READ_ONCE(gi->origin);
+	if (!origin)
+		return 0;
+	word = READ_ONCE(origin->u64.word[0]);
 	do {
 		alert_mask = READ_ONCE(gi->alert.mask);
 		pending_mask = (u8)(word >> 24) & alert_mask;
 		if (pending_mask)
 			return pending_mask;
 		_word = (word & ~0xffUL) | alert_mask;
-	} while (!try_cmpxchg(&gi->origin->u64.word[0], &word, _word));
+	} while (!try_cmpxchg(&origin->u64.word[0], &word, _word));
 
 	return 0;
 }
@@ -1132,6 +1136,7 @@ static int __must_check __deliver_io(struct kvm_vcpu *vcpu,
 	struct kvm_s390_float_interrupt *fi;
 	struct kvm_s390_gisa_interrupt *gi = &vcpu->kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti = NULL;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_io_info io;
 	u32 isc;
 	int rc = 0;
@@ -1174,7 +1179,8 @@ static int __must_check __deliver_io(struct kvm_vcpu *vcpu,
 		goto out;
 	}
 
-	if (gi->origin && gisa_tac_ipm_gisc(gi->origin, isc)) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && gisa_tac_ipm_gisc(origin, isc)) {
 		/*
 		 * in case an adapter interrupt was not delivered
 		 * in SIE context KVM will handle the delivery
@@ -1278,7 +1284,7 @@ int kvm_s390_handle_wait(struct kvm_vcpu *vcpu)
 		return -EOPNOTSUPP; /* disabled wait */
 	}
 
-	if (gi->origin &&
+	if (READ_ONCE(gi->origin) &&
 	    (gisa_get_ipm_or_restore_iam(gi) &
 	     vcpu->arch.sie_block->gcr[6] >> 24))
 		return 0;
@@ -1712,25 +1718,23 @@ static struct kvm_s390_interrupt_info *get_top_io_int(struct kvm *kvm,
 	return inti;
 }
 
-static int get_top_gisa_isc(struct kvm *kvm, u64 isc_mask, u32 schid)
+static int get_top_gisa_isc(struct kvm_s390_gisa *origin, u64 isc_mask, u32 schid)
 {
-	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	unsigned long active_mask;
 	int isc;
 
 	if (schid)
-		goto out;
-	if (!gi->origin)
-		goto out;
+		return -EINVAL;
+	if (!origin)
+		return -EINVAL;
 
-	active_mask = (isc_mask & gisa_get_ipm(gi->origin) << 24) << 32;
+	active_mask = (isc_mask & (unsigned long)gisa_get_ipm(origin) << 24) << 32;
 	while (active_mask) {
 		isc = __fls(active_mask) ^ (BITS_PER_LONG - 1);
-		if (gisa_tac_ipm_gisc(gi->origin, isc))
+		if (gisa_tac_ipm_gisc(origin, isc))
 			return isc;
 		clear_bit_inv(isc, &active_mask);
 	}
-out:
 	return -EINVAL;
 }
 
@@ -1751,11 +1755,13 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 {
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti, *tmp_inti;
+	struct kvm_s390_gisa *origin;
 	int isc;
 
+	origin = READ_ONCE(gi->origin);
 	inti = get_top_io_int(kvm, isc_mask, schid);
 
-	isc = get_top_gisa_isc(kvm, isc_mask, schid);
+	isc = get_top_gisa_isc(origin, isc_mask, schid);
 	if (isc < 0)
 		/* no AI in GISA */
 		goto out;
@@ -1767,7 +1773,7 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 	/* both types of interrupts present */
 	if (int_word_to_isc(inti->io.io_int_word) <= isc) {
 		/* classical IO int with higher priority */
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 		goto out;
 	}
 gisa_out:
@@ -1775,11 +1781,24 @@ struct kvm_s390_interrupt_info *kvm_s390_get_io_int(struct kvm *kvm,
 	if (tmp_inti) {
 		tmp_inti->type = KVM_S390_INT_IO(1, 0, 0, 0);
 		tmp_inti->io.io_int_word = isc_to_int_word(isc);
-		if (inti)
-			kvm_s390_reinject_io_int(kvm, inti);
+		if (inti && kvm_s390_reinject_io_int(kvm, inti)) {
+			/*
+			 * The maximum number of pending interrupts is so
+			 * high that this is impossible in practice during
+			 * normal guest operation.
+			 * If this happens anyway, deliver the lower
+			 * priority interrupt, instead of discarding it. It
+			 * is still technically a violation of the
+			 * architecture, but it's not as bad as dropping an
+			 * interrupt entirely.
+			 */
+			kfree(tmp_inti);
+			gisa_set_ipm_gisc(origin, isc);
+			goto out;
+		}
 		inti = tmp_inti;
 	} else
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 out:
 	return inti;
 }
@@ -1876,6 +1895,7 @@ static int __inject_io(struct kvm *kvm, struct kvm_s390_interrupt_info *inti)
 {
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct list_head *list;
 	int isc;
 	unsigned long flags;
@@ -1889,9 +1909,10 @@ static int __inject_io(struct kvm *kvm, struct kvm_s390_interrupt_info *inti)
 	 * This is ok as the code will pick interrupts from both "lists"
 	 * for delivery.
 	 */
-	if (gi->origin && inti->type & KVM_S390_INT_IO_AI_MASK) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && inti->type & KVM_S390_INT_IO_AI_MASK) {
 		VM_EVENT(kvm, 4, "%s isc %1u", "inject: I/O (AI/gisa)", isc);
-		gisa_set_ipm_gisc(gi->origin, isc);
+		gisa_set_ipm_gisc(origin, isc);
 		kfree(inti);
 		return 0;
 	}
@@ -2221,6 +2242,7 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 	struct kvm_s390_gisa_interrupt *gi = &kvm->arch.gisa_int;
 	struct kvm_s390_interrupt_info *inti;
 	struct kvm_s390_float_interrupt *fi;
+	struct kvm_s390_gisa *origin;
 	struct kvm_s390_irq *buf;
 	struct kvm_s390_irq *irq;
 	int max_irqs;
@@ -2243,14 +2265,15 @@ static int get_all_floating_irqs(struct kvm *kvm, u8 __user *usrbuf, u64 len)
 
 	max_irqs = len / sizeof(struct kvm_s390_irq);
 
-	if (gi->origin && gisa_get_ipm(gi->origin)) {
+	origin = READ_ONCE(gi->origin);
+	if (origin && gisa_get_ipm(origin)) {
 		for (i = 0; i <= MAX_ISC; i++) {
 			if (n == max_irqs) {
 				/* signal userspace to try again */
 				ret = -ENOMEM;
 				goto out_nolock;
 			}
-			if (gisa_test_ipm_gisc(gi->origin, i)) {
+			if (gisa_test_ipm_gisc(origin, i)) {
 				irq = (struct kvm_s390_irq *) &buf[n];
 				irq->type = KVM_S390_INT_IO(1, 0, 0, 0);
 				irq->u.io.io_int_word = isc_to_int_word(i);
@@ -3488,7 +3511,7 @@ void kvm_s390_gisa_destroy(struct kvm *kvm)
 	if (gisa_set_iam(gi->origin, gi->alert.mask))
 		process_gib_alert_list();
 	hrtimer_cancel(&gi->timer);
-	gi->origin = NULL;
+	WRITE_ONCE(gi->origin, NULL);
 	VM_EVENT(kvm, 3, "gisa 0x%p destroyed", gisa);
 }
 
diff --git a/arch/s390/kvm/s390/priv.c b/arch/s390/kvm/s390/priv.c
index b3cb2c2c3aa7..cde9e66e1726 100644
--- a/arch/s390/kvm/s390/priv.c
+++ b/arch/s390/kvm/s390/priv.c
@@ -1237,33 +1237,31 @@ static int handle_essa(struct kvm_vcpu *vcpu)
 						: ESSA_SET_STABLE_IF_RESIDENT))
 		return kvm_s390_inject_program_int(vcpu, PGM_SPECIFICATION);
 
+	if (!uses_cmm(vcpu->arch.gmap))
+		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
+
+	/* Racy best-effort check, needs to be checked again properly with the lock */
 	if (!READ_ONCE(vcpu->kvm->arch.migration_mode)) {
 		/*
 		 * CMMA is enabled in the KVM settings, but is disabled in
-		 * the SIE block and in the mm_context, and we are not doing
-		 * a migration. Enable CMMA in the mm_context.
-		 * Since we need to take a write lock to write to the context
-		 * to avoid races with storage keys handling, we check if the
-		 * value really needs to be written to; if the value is
-		 * already correct, we do nothing and avoid the lock.
-		 */
-		set_bit(GMAP_FLAG_USES_CMM, &vcpu->arch.gmap->flags);
-		/*
-		 * If we are here, we are supposed to have CMMA enabled in
-		 * the SIE block. Enabling CMMA works on a per-CPU basis,
-		 * while the context use_cmma flag is per process.
-		 * It's possible that the context flag is enabled and the
-		 * SIE flag is not, so we set the flag always; if it was
-		 * already set, nothing changes, otherwise we enable it
-		 * on this CPU too.
+		 * the SIE block. Enable CMMA in the SIE block if not in
+		 * migration mode. In case of races, the ECB2_CMMA bit will
+		 * be cleared again when KVM_REQ_START_MIGRATION is
+		 * processed, before entering SIE again.
 		 */
 		vcpu->arch.sie_block->ecb2 |= ECB2_CMMA;
 		/* Retry the ESSA instruction */
 		kvm_s390_retry_instr(vcpu);
 	} else {
-		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock)
+		scoped_guard(mutex, &vcpu->kvm->slots_arch_lock) {
+			if (!vcpu->kvm->arch.migration_mode) {
+				/* Retry the ESSA instruction */
+				kvm_s390_retry_instr(vcpu);
+				return 0;
+			}
 			scoped_guard(read_lock, &vcpu->kvm->mmu_lock)
 				i = __do_essa(vcpu, orc);
+		}
 		if (i < 0)
 			return i;
 		/* Account for the possible extra cbrl entry */
diff --git a/arch/s390/kvm/s390/s390.c b/arch/s390/kvm/s390/s390.c
index e4912db67adc..a003071eb252 100644
--- a/arch/s390/kvm/s390/s390.c
+++ b/arch/s390/kvm/s390/s390.c
@@ -2349,6 +2349,8 @@ static int kvm_s390_set_cmma_bits(struct kvm *kvm,
 	if (r)
 		return -EFAULT;
 
+	set_bit(GMAP_FLAG_USES_CMM, &kvm->arch.gmap->flags);
+
 	do {
 		r = kvm_s390_mmu_cache_topup(mc);
 		if (r)
@@ -2359,8 +2361,6 @@ static int kvm_s390_set_cmma_bits(struct kvm *kvm,
 		}
 	} while (r == -ENOMEM);
 
-	set_bit(GMAP_FLAG_USES_CMM, &kvm->arch.gmap->flags);
-
 	return r <= 0 ? r : -EFAULT;
 }
 
@@ -2991,6 +2991,10 @@ int kvm_arch_vm_ioctl(struct file *filp, unsigned int ioctl, unsigned long arg)
 		r = -EFAULT;
 		if (copy_from_user(&args, argp, sizeof(args)))
 			break;
+		if (kvm_is_ucontrol(kvm)) {
+			r = -EINVAL;
+			break;
+		}
 		mutex_lock(&kvm->slots_arch_lock);
 		r = kvm_s390_set_cmma_bits(kvm, &args);
 		mutex_unlock(&kvm->slots_arch_lock);
@@ -4316,8 +4320,9 @@ static int kvm_s390_fixup_prefix(struct kvm_vcpu *vcpu)
 	gfn_t gfn;
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn_simple(vcpu, NULL, gfn, true);
@@ -4351,7 +4356,7 @@ static int kvm_s390_handle_requests(struct kvm_vcpu *vcpu)
 		rc = kvm_s390_fixup_prefix(vcpu);
 		if (rc) {
 			kvm_make_request(KVM_REQ_REFRESH_GUEST_PREFIX, vcpu);
-			return rc;
+			return rc > 0 ? -EFAULT : rc;
 		}
 		goto retry;
 	}
@@ -4616,11 +4621,13 @@ static int vcpu_dat_fault_handler(struct kvm_vcpu *vcpu, gpa_t gaddr, bool wr)
 	struct guest_fault f = {
 		.write_attempt = wr,
 		.attempt_pfault = pfault_enabled(vcpu->arch.gmap),
+		.guest_originated = true,
 	};
 	int rc;
 
-	if (vcpu_ucontrol_translate(vcpu, &gaddr))
-		return -EREMOTE;
+	rc = vcpu_ucontrol_translate(vcpu, &gaddr);
+	if (rc)
+		return rc;
 	f.gfn = gpa_to_gfn(gaddr);
 
 	rc = kvm_s390_faultin_gfn(vcpu, NULL, &f);
@@ -4742,7 +4749,7 @@ static int vcpu_post_run(struct kvm_vcpu *vcpu, int sie_return)
 	return vcpu_post_run_handle_fault(vcpu);
 }
 
-int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
+int noinstr kvm_s390_enter_exit_sie(phys_addr_t sie_block_phys, struct kvm_s390_sie_block *scb,
 				    u64 *gprs, unsigned long gasce)
 {
 	int ret;
@@ -4754,7 +4761,7 @@ int noinstr kvm_s390_enter_exit_sie(struct kvm_s390_sie_block *scb,
 	 * tracing that entry to the guest will enable host IRQs, and exit from
 	 * the guest will disable host IRQs.
 	 */
-	ret = sie64a(scb, gprs, gasce);
+	ret = __sie64a(sie_block_phys, scb, gprs, gasce);
 
 	guest_state_exit_irqoff();
 
@@ -4804,7 +4811,8 @@ static int __vcpu_run(struct kvm_vcpu *vcpu)
 		guest_timing_enter_irqoff();
 		__disable_cpu_timer_accounting(vcpu);
 
-		sie_return = kvm_s390_enter_exit_sie(vcpu->arch.sie_block,
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(vcpu->arch.sie_block),
+						     vcpu->arch.sie_block,
 						     vcpu->run->s.regs.gprs,
 						     vcpu->arch.gmap->asce.val);
 
diff --git a/arch/s390/kvm/s390/vsie.c b/arch/s390/kvm/s390/vsie.c
index 41e12cf1f6ab..4649acf86747 100644
--- a/arch/s390/kvm/s390/vsie.c
+++ b/arch/s390/kvm/s390/vsie.c
@@ -1246,7 +1246,8 @@ static int do_vsie_run(struct kvm_vcpu *vcpu, struct vsie_page *vsie_page, struc
 			goto xfer_to_guest_mode_check;
 		}
 		guest_timing_enter_irqoff();
-		sie_return = kvm_s390_enter_exit_sie(scb_s, vcpu->run->s.regs.gprs, sg->asce.val);
+		sie_return = kvm_s390_enter_exit_sie(virt_to_phys(scb_s), scb_s,
+						     vcpu->run->s.regs.gprs, sg->asce.val);
 		guest_timing_exit_irqoff();
 		local_irq_enable();
 	}
diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index 049300b68ddd..0e20acdbde22 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -16,8 +16,10 @@ int probe_is_prohibited_opcode(u16 *insn)
 	switch (insn[0] >> 8) {
 	case 0x0c:	/* bassm */
 	case 0x0b:	/* bsm	 */
-	case 0x83:	/* diag  */
 	case 0x44:	/* ex	 */
+	case 0x80:	/* ssm   */
+	case 0x82:	/* lpsw  */
+	case 0x83:	/* diag  */
 	case 0xac:	/* stnsm */
 	case 0xad:	/* stosm */
 		return -EINVAL;
@@ -26,10 +28,18 @@ int probe_is_prohibited_opcode(u16 *insn)
 		case 0x00: /* exrl   */
 			return -EINVAL;
 		}
+		break;
+	case 0xeb:
+		switch (insn[2] & 0xff) {
+		case 0x71: /* lpswey */
+			return -EINVAL;
+		}
+		break;
 	}
 	switch (insn[0]) {
 	case 0x0101:	/* pr	 */
 	case 0xb25a:	/* bsa	 */
+	case 0xb2b2:	/* lpswe */
 	case 0xb240:	/* bakr  */
 	case 0xb258:	/* bsg	 */
 	case 0xb218:	/* pc	 */
@@ -70,12 +80,9 @@ int probe_get_fixup_type(u16 *insn)
 	case 0x87:	/* bxle	*/
 		fixup = FIXUP_BRANCH_NOT_TAKEN;
 		break;
-	case 0x82:	/* lpsw	*/
-		fixup = FIXUP_NOT_REQUIRED;
-		break;
-	case 0xb2:	/* lpswe */
-		if ((insn[0] & 0xff) == 0xb2)
-			fixup = FIXUP_NOT_REQUIRED;
+	case 0xb9:	/* bctgr */
+		if ((insn[0] & 0xff) == 0x46)
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
 		break;
 	case 0xa7:	/* bras	*/
 		if ((insn[0] & 0x0f) == 0x05)
@@ -85,6 +92,14 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0x0f) == 0x05)	/* brasl */
 			fixup |= FIXUP_RETURN_REGISTER;
 		break;
+	case 0xe3:
+		switch (insn[2] & 0xff) {
+		case 0x46: /* bctg */
+		case 0x47: /* bic  */
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+			break;
+		}
+		break;
 	case 0xeb:
 		switch (insn[2] & 0xff) {
 		case 0x44: /* bxhg  */
@@ -93,10 +108,6 @@ int probe_get_fixup_type(u16 *insn)
 			break;
 		}
 		break;
-	case 0xe3:	/* bctg	*/
-		if ((insn[2] & 0xff) == 0x46)
-			fixup = FIXUP_BRANCH_NOT_TAKEN;
-		break;
 	case 0xec:
 		switch (insn[2] & 0xff) {
 		case 0xe4: /* cgrb  */
@@ -114,6 +125,7 @@ int probe_get_fixup_type(u16 *insn)
 	}
 	return fixup;
 }
+NOKPROBE_SYMBOL(probe_get_fixup_type);
 
 int probe_is_insn_relative_long(u16 *insn)
 {
@@ -159,3 +171,4 @@ int probe_is_insn_relative_long(u16 *insn)
 	}
 	return false;
 }
+NOKPROBE_SYMBOL(probe_is_insn_relative_long);
diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index b2109b37ea7f..79299cb8d4d5 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -1026,7 +1026,6 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 			goto err;
 	}
 
-	type->pmus = pmus;
 	type->unconstrainted = (struct event_constraint)
 		__EVENT_CONSTRAINT(0, (1ULL << type->num_counters) - 1,
 				0, type->num_counters, 0, 0);
@@ -1051,6 +1050,7 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 		type->events_group = &attr_group->group;
 	}
 
+	type->pmus = pmus;
 	type->pmu_group = &uncore_pmu_attr_group;
 
 	if (type->set_mapping)
diff --git a/arch/x86/hyperv/irqdomain.c b/arch/x86/hyperv/irqdomain.c
index b3ad50a874dc..6d790636c8b9 100644
--- a/arch/x86/hyperv/irqdomain.c
+++ b/arch/x86/hyperv/irqdomain.c
@@ -316,6 +316,7 @@ static bool hv_init_dev_msi_info(struct device *dev, struct irq_domain *domain,
 		return false;
 
 	chip->flags |= IRQCHIP_SKIP_SET_WAKE | IRQCHIP_MOVE_DEFERRED;
+	chip->irq_retrigger = irq_chip_retrigger_hierarchy;
 
 	info->ops->msi_prepare = pci_msi_prepare;
 
diff --git a/arch/x86/kvm/cpuid.c b/arch/x86/kvm/cpuid.c
index b73ec77cd84b..d79484edbbfe 100644
--- a/arch/x86/kvm/cpuid.c
+++ b/arch/x86/kvm/cpuid.c
@@ -430,14 +430,8 @@ void kvm_vcpu_after_set_cpuid(struct kvm_vcpu *vcpu)
 	guest_cpu_cap_change(vcpu, X86_FEATURE_GBPAGES, allow_gbpages);
 
 	best = kvm_find_cpuid_entry(vcpu, 1);
-	if (best && apic) {
-		if (cpuid_entry_has(best, X86_FEATURE_TSC_DEADLINE_TIMER))
-			apic->lapic_timer.timer_mode_mask = 3 << 17;
-		else
-			apic->lapic_timer.timer_mode_mask = 1 << 17;
-
+	if (best && apic)
 		kvm_apic_set_version(vcpu);
-	}
 
 	vcpu->arch.guest_supported_xcr0 = cpuid_get_supported_xcr0(vcpu);
 	vcpu->arch.guest_supported_xss = cpuid_get_supported_xss(vcpu);
diff --git a/arch/x86/kvm/lapic.c b/arch/x86/kvm/lapic.c
index cd7743e8ec42..18798299f534 100644
--- a/arch/x86/kvm/lapic.c
+++ b/arch/x86/kvm/lapic.c
@@ -647,6 +647,12 @@ void kvm_apic_after_set_mcg_cap(struct kvm_vcpu *vcpu)
 	kvm_apic_set_version(vcpu);
 }
 
+static __always_inline unsigned int kvm_apic_get_lvtt_mode_mask(struct kvm_lapic *apic)
+{
+	return BIT(17) |
+	       (guest_cpu_cap_has(apic->vcpu, X86_FEATURE_TSC_DEADLINE_TIMER) ? BIT(18) : 0);
+}
+
 static const unsigned int apic_lvt_mask[KVM_APIC_MAX_NR_LVT_ENTRIES] = {
 	[LVT_TIMER] = LVT_MASK,      /* timer mode mask added at runtime */
 	[LVT_THERMAL_MONITOR] = LVT_MASK | APIC_MODE_MASK,
@@ -1897,40 +1903,75 @@ static void cancel_hv_timer(struct kvm_lapic *apic);
 
 static void cancel_apic_timer(struct kvm_lapic *apic)
 {
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	/*
+	 * Cancel the hypervisor timer *before* canceling the hrimter, as KVM
+	 * can fall back to the hrtimer if the hypervisor timer is in-use and
+	 * the vCPU task is preempted+migrated (KVM must re-arm the hypervisor
+	 * timer if the vCPU is migrated to a different pCPU).
+	 */
 	preempt_disable();
 	if (apic->lapic_timer.hv_timer_in_use)
 		cancel_hv_timer(apic);
 	preempt_enable();
-	atomic_set(&apic->lapic_timer.pending, 0);
+	hrtimer_cancel(&apic->lapic_timer.timer);
 }
 
-static void __kvm_lapic_reset_timer(struct kvm_lapic *apic)
+static void __kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 {
 	struct kvm_timer *ktimer = &apic->lapic_timer;
 
 	cancel_apic_timer(apic);
 
+	/*
+	 * Preserve expired_tscdeadline if the timer itself is NOT pending and
+	 * KVM isn't reloading all APIC state.  If a pending timer IRQ has been
+	 * moved from the timer to the PIR, IRR, or ISR, but hasn't been fully
+	 * delivered to the guest, then the expiration time is still needed by
+	 * kvm_wait_lapic_expire().  If the timer itself is pending, then that
+	 * pending IRQ is being dropped (and apic_timer_fn() already clobbered
+	 * expired_tscdeadline if there was an in-flight timer IRQ elsewhere).
+	 */
+	if (atomic_read(&ktimer->pending) || is_full_reload)
+		ktimer->expired_tscdeadline = 0;
+
+	atomic_set(&ktimer->pending, 0);
+
 	ktimer->period = 0;
 	ktimer->target_expiration = 0;
-	ktimer->expired_tscdeadline = 0;
 }
 
-static void kvm_lapic_reset_timer(struct kvm_lapic *apic)
+static void kvm_lapic_reset_timer(struct kvm_lapic *apic, bool is_full_reload)
 {
-	__kvm_lapic_reset_timer(apic);
+	__kvm_lapic_reset_timer(apic, is_full_reload);
 	apic->lapic_timer.tscdeadline = 0;
 }
 
 static void apic_update_lvtt(struct kvm_lapic *apic)
 {
 	u32 timer_mode = kvm_lapic_get_reg(apic, APIC_LVTT) &
-			apic->lapic_timer.timer_mode_mask;
+			 kvm_apic_get_lvtt_mode_mask(apic);
+
+	switch (timer_mode) {
+	case APIC_LVT_TIMER_ONESHOT:
+	case APIC_LVT_TIMER_PERIODIC:
+	case APIC_LVT_TIMER_TSCDEADLINE:
+		break;
+	default:
+		/*
+		 * Force the default mode (one-shot, because it's '0') if the
+		 * requested mode is reserved.  Architecturally, the result is
+		 * undefined, but forcing one-shot matches what would happen if
+		 * the vCPU were saved and restored into a new vCPU structure,
+		 * i.e. helps avoid spurious mode changes across save/restore.
+		 */
+		timer_mode = APIC_LVT_TIMER_ONESHOT;
+		break;
+	}
 
 	if (apic->lapic_timer.timer_mode != timer_mode) {
 		if (apic_lvtt_tscdeadline(apic) != (timer_mode ==
 				APIC_LVT_TIMER_TSCDEADLINE)) {
-			kvm_lapic_reset_timer(apic);
+			kvm_lapic_reset_timer(apic, false);
 			kvm_lapic_set_reg(apic, APIC_TMICT, 0);
 		}
 		apic->lapic_timer.timer_mode = timer_mode;
@@ -2358,6 +2399,8 @@ static void start_sw_timer(struct kvm_lapic *apic)
 		start_sw_period(apic);
 	else if (apic_lvtt_tscdeadline(apic))
 		start_sw_tscdeadline(apic);
+	else
+		WARN_ON_ONCE(1);
 	trace_kvm_hv_timer_state(apic->vcpu->vcpu_id, false);
 }
 
@@ -2397,7 +2440,14 @@ EXPORT_SYMBOL_FOR_KVM_INTERNAL(kvm_lapic_expired_hv_timer);
 
 void kvm_lapic_switch_to_hv_timer(struct kvm_vcpu *vcpu)
 {
-	restart_apic_timer(vcpu->arch.apic);
+	struct kvm_lapic *apic = vcpu->arch.apic;
+
+	guard(preempt)();
+
+	if (!apic_lvtt_period(apic) && atomic_read(&apic->lapic_timer.pending))
+		return;
+
+	start_hv_timer(apic);
 }
 
 void kvm_lapic_switch_to_sw_timer(struct kvm_vcpu *vcpu)
@@ -2552,7 +2602,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 	case APIC_LVTT:
 		if (!kvm_apic_sw_enabled(apic))
 			val |= APIC_LVT_MASKED;
-		val &= (apic_lvt_mask[LVT_TIMER] | apic->lapic_timer.timer_mode_mask);
+		val &= (apic_lvt_mask[LVT_TIMER] | kvm_apic_get_lvtt_mode_mask(apic));
 		kvm_lapic_set_reg(apic, APIC_LVTT, val);
 		apic_update_lvtt(apic);
 		break;
@@ -2561,7 +2611,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 		if (apic_lvtt_tscdeadline(apic))
 			break;
 
-		cancel_apic_timer(apic);
+		kvm_lapic_reset_timer(apic, false);
 		kvm_lapic_set_reg(apic, APIC_TMICT, val);
 		start_apic_timer(apic);
 		break;
@@ -2573,7 +2623,7 @@ static int kvm_lapic_reg_write(struct kvm_lapic *apic, u32 reg, u32 val)
 		update_divide_count(apic);
 		if (apic->divide_count != old_divisor &&
 				apic->lapic_timer.period) {
-			hrtimer_cancel(&apic->lapic_timer.timer);
+			cancel_apic_timer(apic);
 			update_target_expiration(apic, old_divisor);
 			restart_apic_timer(apic);
 		}
@@ -2779,7 +2829,7 @@ void kvm_set_lapic_tscdeadline_msr(struct kvm_vcpu *vcpu, u64 data)
 	if (!kvm_apic_present(vcpu) || !apic_lvtt_tscdeadline(apic))
 		return;
 
-	hrtimer_cancel(&apic->lapic_timer.timer);
+	kvm_lapic_reset_timer(apic, false);
 	apic->lapic_timer.tscdeadline = data;
 	start_apic_timer(apic);
 }
@@ -3014,7 +3064,7 @@ void kvm_lapic_reset(struct kvm_vcpu *vcpu, bool init_event)
 	if (!apic)
 		return;
 
-	kvm_lapic_reset_timer(apic);
+	kvm_lapic_reset_timer(apic, true);
 
 	/* The xAPIC ID is set at RESET even if the APIC was already enabled. */
 	if (!init_event)
@@ -3352,7 +3402,7 @@ int kvm_apic_set_state(struct kvm_vcpu *vcpu, struct kvm_lapic_state *s)
 		return r;
 	}
 
-	__kvm_lapic_reset_timer(apic);
+	__kvm_lapic_reset_timer(apic, true);
 
 	memcpy(vcpu->arch.apic->regs, s->regs, sizeof(*s));
 
diff --git a/arch/x86/kvm/lapic.h b/arch/x86/kvm/lapic.h
index bd1098c89d99..7cf3d50d301a 100644
--- a/arch/x86/kvm/lapic.h
+++ b/arch/x86/kvm/lapic.h
@@ -84,7 +84,6 @@ struct kvm_timer {
 	s64 period; 				/* unit: ns */
 	ktime_t target_expiration;
 	u32 timer_mode;
-	u32 timer_mode_mask;
 	u64 tscdeadline;
 	u64 expired_tscdeadline;
 	u32 timer_advance_ns;
diff --git a/arch/x86/kvm/mmu.h b/arch/x86/kvm/mmu.h
index b2a295a9f084..ae659b360604 100644
--- a/arch/x86/kvm/mmu.h
+++ b/arch/x86/kvm/mmu.h
@@ -354,6 +354,20 @@ static inline bool kvm_memslots_have_rmaps(struct kvm *kvm)
 	return !tdp_mmu_enabled || kvm_shadow_root_allocated(kvm);
 }
 
+int __kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu);
+
+static inline int kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu)
+{
+	if (likely(vcpu->arch.mmu->root.hpa != INVALID_PAGE) ||
+	    vcpu->arch.mmu->root_role.direct)
+		return 0;
+
+	if (kvm_shadow_root_allocated(vcpu->kvm))
+		return 0;
+
+	return __kvm_mmu_prepare_shadow_root(vcpu);
+}
+
 static inline gfn_t gfn_to_index(gfn_t gfn, gfn_t base_gfn, int level)
 {
 	/* KVM_HPAGE_GFN_SHIFT(PG_LEVEL_4K) must be 0. */
diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 419c4483f90c..828862395bbc 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -2442,7 +2442,7 @@ static struct kvm_mmu_page *__kvm_mmu_get_shadow_page(struct kvm *kvm,
 	/*
 	 * No need for memory barriers, unlike in kvm_get_mmu_page_hash(), as
 	 * mmu_page_hash must be set prior to creating the first shadow root,
-	 * i.e. reaching this point is fully serialized by slots_arch_lock.
+	 * i.e. reaching this point is fully serialized by slots_lock.
 	 */
 	BUG_ON(!kvm->arch.mmu_page_hash);
 	sp_list = &kvm->arch.mmu_page_hash[kvm_page_table_hashfn(gfn)];
@@ -4094,20 +4094,19 @@ static int kvm_mmu_alloc_page_hash(struct kvm *kvm)
 	return 0;
 }
 
-static int mmu_first_shadow_root_alloc(struct kvm *kvm)
+static int mmu_first_shadow_root_alloc(struct kvm_vcpu *vcpu)
 {
+	struct kvm *kvm = vcpu->kvm;
 	struct kvm_memslots *slots;
 	struct kvm_memory_slot *slot;
 	int r = 0, i, bkt;
 
-	/*
-	 * Check if this is the first shadow root being allocated before
-	 * taking the lock.
-	 */
-	if (kvm_shadow_root_allocated(kvm))
-		return 0;
+	kvm_vcpu_srcu_read_unlock(vcpu);
+
+	lockdep_assert_once(!debug_lockdep_rcu_enabled() ||
+			    !srcu_read_lock_held(&kvm->srcu));
 
-	mutex_lock(&kvm->slots_arch_lock);
+	mutex_lock(&kvm->slots_lock);
 
 	/* Recheck, under the lock, whether this is the first shadow root. */
 	if (kvm_shadow_root_allocated(kvm))
@@ -4155,7 +4154,8 @@ static int mmu_first_shadow_root_alloc(struct kvm *kvm)
 	smp_store_release(&kvm->arch.shadow_root_allocated, true);
 
 out_unlock:
-	mutex_unlock(&kvm->slots_arch_lock);
+	mutex_unlock(&kvm->slots_lock);
+	kvm_vcpu_srcu_read_lock(vcpu);
 	return r;
 }
 
@@ -4168,6 +4168,9 @@ static int mmu_alloc_shadow_roots(struct kvm_vcpu *vcpu)
 	int quadrant, i, r;
 	hpa_t root;
 
+	if (KVM_BUG_ON(!kvm_shadow_root_allocated(vcpu->kvm), vcpu->kvm))
+		return -EIO;
+
 	root_pgd = kvm_mmu_get_guest_pgd(vcpu, w);
 	root_gfn = (root_pgd & __PT_BASE_ADDR_MASK) >> PAGE_SHIFT;
 
@@ -4191,10 +4194,6 @@ static int mmu_alloc_shadow_roots(struct kvm_vcpu *vcpu)
 		}
 	}
 
-	r = mmu_first_shadow_root_alloc(vcpu->kvm);
-	if (r)
-		return r;
-
 	write_lock(&vcpu->kvm->mmu_lock);
 	r = make_mmu_pages_available(vcpu);
 	if (r < 0)
@@ -4351,6 +4350,11 @@ static int mmu_alloc_special_roots(struct kvm_vcpu *vcpu)
 #endif
 }
 
+int __kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu)
+{
+	return mmu_first_shadow_root_alloc(vcpu);
+}
+
 static bool is_unsync_root(hpa_t root)
 {
 	struct kvm_mmu_page *sp;
diff --git a/arch/x86/kvm/mmu/page_track.c b/arch/x86/kvm/mmu/page_track.c
index 7e8195a311bb..6ece6ecbbca0 100644
--- a/arch/x86/kvm/mmu/page_track.c
+++ b/arch/x86/kvm/mmu/page_track.c
@@ -195,7 +195,7 @@ static int kvm_enable_external_write_tracking(struct kvm *kvm)
 	if (kvm->arch.vm_type == KVM_X86_TDX_VM)
 		return -EOPNOTSUPP;
 
-	mutex_lock(&kvm->slots_arch_lock);
+	mutex_lock(&kvm->slots_lock);
 
 	/*
 	 * Check for *any* write tracking user (not just external users) under
@@ -229,7 +229,7 @@ static int kvm_enable_external_write_tracking(struct kvm *kvm)
 	 */
 	smp_store_release(&kvm->arch.external_write_tracking_enabled, true);
 out_unlock:
-	mutex_unlock(&kvm->slots_arch_lock);
+	mutex_unlock(&kvm->slots_lock);
 	return r;
 }
 
diff --git a/arch/x86/kvm/x86.c b/arch/x86/kvm/x86.c
index 960e16692382..6be8c925413c 100644
--- a/arch/x86/kvm/x86.c
+++ b/arch/x86/kvm/x86.c
@@ -8262,6 +8262,10 @@ static int vcpu_enter_guest(struct kvm_vcpu *vcpu)
 		}
 	}
 
+	r = kvm_mmu_prepare_shadow_root(vcpu);
+	if (r)
+		goto cancel_injection;
+
 	r = kvm_mmu_reload(vcpu);
 	if (unlikely(r)) {
 		goto cancel_injection;
diff --git a/block/bdev.c b/block/bdev.c
index c9a3d7832c42..897445caa28f 100644
--- a/block/bdev.c
+++ b/block/bdev.c
@@ -1127,7 +1127,7 @@ struct file *bdev_file_open_by_path(const char *path, blk_mode_t mode,
 	file = bdev_file_open_by_dev(dev, mode, holder, hops);
 	if (!IS_ERR(file) && (mode & BLK_OPEN_WRITE)) {
 		if (bdev_read_only(file_bdev(file))) {
-			fput(file);
+			bdev_fput(file);
 			file = ERR_PTR(-EACCES);
 		}
 	}
diff --git a/crypto/algif_hash.c b/crypto/algif_hash.c
index 6e8b5fb82a7f..0d3ec5760de6 100644
--- a/crypto/algif_hash.c
+++ b/crypto/algif_hash.c
@@ -23,7 +23,7 @@ static const struct af_alg_allowlist_entry hash_allowlist[] = {
 	{ "hmac(sha224)" }, /* iwd */
 	{ "hmac(sha256)" }, /* iwd */
 	{ "hmac(sha384)" }, /* iwd */
-	{ "hmac(sha512)" }, /* iwd, sha512hmac */
+	{ "hmac(sha512)", AF_ALG_UNPRIVILEGED }, /* iwd, sha512hmac */
 	{ "md4" }, /* iwd */
 	{ "md5" }, /* iwd */
 	{ "sha1", AF_ALG_UNPRIVILEGED }, /* iwd, iproute2 < 7.0 */
diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index be3ceb8c51a0..988b8464e069 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -895,7 +895,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -936,7 +936,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 
diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 4ea4ddedd91f..6eff1476f49d 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -108,9 +108,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 
 		data.reg = FFH_CPPC_SBI_REG(reg->address);
 
-		ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
-		if (ret)
-			return ret;
+		if (irqs_disabled()) {
+			if (WARN_ON_ONCE(cpu != smp_processor_id()))
+				return -EPERM;
+
+			sbi_cppc_read(&data);
+		} else {
+			ret = smp_call_function_single(cpu, sbi_cppc_read, &data, 1);
+			if (ret)
+				return ret;
+		}
+
 		if (data.ret.error)
 			return sbi_err_map_linux_errno(data.ret.error);
 
@@ -120,9 +128,17 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 	} else if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_CSR) {
 		data.reg = FFH_CPPC_CSR_NUM(reg->address);
 
-		ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
-		if (ret)
-			return ret;
+		if (irqs_disabled()) {
+			if (WARN_ON_ONCE(cpu != smp_processor_id()))
+				return -EPERM;
+
+			cppc_ffh_csr_read(&data);
+		} else {
+			ret = smp_call_function_single(cpu, cppc_ffh_csr_read, &data, 1);
+			if (ret)
+				return ret;
+		}
+
 		if (data.ret.error)
 			return data.ret.error;
 
diff --git a/drivers/amba/bus.c b/drivers/amba/bus.c
index d721d64a9858..bf0bc4f70134 100644
--- a/drivers/amba/bus.c
+++ b/drivers/amba/bus.c
@@ -324,7 +324,7 @@ static void amba_shutdown(struct device *dev)
 
 static int amba_dma_configure(struct device *dev)
 {
-	struct amba_driver *drv = to_amba_driver(dev->driver);
+	struct device_driver *drv = READ_ONCE(dev->driver);
 	enum dev_dma_attr attr;
 	int ret = 0;
 
@@ -335,8 +335,8 @@ static int amba_dma_configure(struct device *dev)
 		ret = acpi_dma_configure(dev, attr);
 	}
 
-	/* @drv may not be valid when we're called from the IOMMU layer */
-	if (!ret && dev->driver && !drv->driver_managed_dma) {
+	/* @dev->driver may not be valid when we're called from the IOMMU layer */
+	if (!ret && drv && !to_amba_driver(drv)->driver_managed_dma) {
 		ret = iommu_device_use_default_domain(dev);
 		if (ret)
 			arch_teardown_dma_ops(dev);
diff --git a/drivers/crypto/intel/iaa/iaa_crypto.h b/drivers/crypto/intel/iaa/iaa_crypto.h
index 56985e395263..172f28aeb279 100644
--- a/drivers/crypto/intel/iaa/iaa_crypto.h
+++ b/drivers/crypto/intel/iaa/iaa_crypto.h
@@ -68,6 +68,9 @@ struct iaa_device {
 	struct list_head		list;
 	struct idxd_device		*idxd;
 
+	/* IDXD_OP_FLAG_CC if the device supports cache control, else 0 */
+	u32				cache_control;
+
 	struct iaa_device_compression_mode	*compression_modes[IAA_COMP_MODES_MAX];
 
 	int				n_wq;
diff --git a/drivers/crypto/intel/iaa/iaa_crypto_main.c b/drivers/crypto/intel/iaa/iaa_crypto_main.c
index c9ab4b83ae02..3824b2240311 100644
--- a/drivers/crypto/intel/iaa/iaa_crypto_main.c
+++ b/drivers/crypto/intel/iaa/iaa_crypto_main.c
@@ -545,6 +545,14 @@ static struct iaa_device *add_iaa_device(struct idxd_device *idxd)
 		return NULL;
 
 	iaa_device->idxd = idxd;
+	/*
+	 * Cache control (CC=1) hints the device to allocate its writes in the
+	 * cache. It is optional: a device that does not advertise Cache Control
+	 * Support (Memory) in GENCAP fails each descriptor with CC=1 with an
+	 * invalid flags error.
+	 */
+	if (idxd->hw.gen_cap.cache_control_mem)
+		iaa_device->cache_control = IDXD_OP_FLAG_CC;
 
 	list_add_tail(&iaa_device->list, &iaa_devices);
 
@@ -1194,7 +1202,7 @@ static int iaa_compress(struct crypto_tfm *tfm,	struct acomp_req *req,
 	desc = idxd_desc->iax_hw;
 
 	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
-		IDXD_OP_FLAG_RD_SRC2_AECS | IDXD_OP_FLAG_CC;
+		IDXD_OP_FLAG_RD_SRC2_AECS | iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_COMPRESS;
 	desc->compr_flags = IAA_COMP_FLAGS;
 	desc->priv = 0;
@@ -1347,7 +1355,8 @@ static int iaa_compress_verify(struct crypto_tfm *tfm, struct acomp_req *req,
 
 	/* Verify (optional) - decompress and check crc, suppress dest write */
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->decompr_flags = IAA_DECOMP_FLAGS | IAA_DECOMP_SUPPRESS_OUTPUT;
 	desc->priv = 0;
@@ -1431,7 +1440,8 @@ static int iaa_decompress(struct crypto_tfm *tfm, struct acomp_req *req,
 	}
 	desc = idxd_desc->iax_hw;
 
-	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR | IDXD_OP_FLAG_CC;
+	desc->flags = IDXD_OP_FLAG_CRAV | IDXD_OP_FLAG_RCR |
+		      iaa_device->cache_control;
 	desc->opcode = IAX_OPCODE_DECOMPRESS;
 	desc->max_dst_size = PAGE_SIZE;
 	desc->decompr_flags = IAA_DECOMP_FLAGS;
diff --git a/drivers/crypto/nx/nx-common-powernv.c b/drivers/crypto/nx/nx-common-powernv.c
index d6185740ff93..92995af3ff29 100644
--- a/drivers/crypto/nx/nx-common-powernv.c
+++ b/drivers/crypto/nx/nx-common-powernv.c
@@ -895,11 +895,8 @@ static int __init find_nx_device_tree(struct device_node *dn, int chip_id,
 {
 	int ret = 0;
 
-	if (of_device_is_compatible(dn, devname)) {
+	if (of_device_is_compatible(dn, devname))
 		ret  = vas_cfg_coproc_info(dn, chip_id, vasid, type, ct);
-		if (ret)
-			of_node_put(dn);
-	}
 
 	return ret;
 }
diff --git a/drivers/firewire/ohci.c b/drivers/firewire/ohci.c
index 88eaa0566d3e..2c3dd3f50141 100644
--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -3144,6 +3144,7 @@ static void ohci_free_iso_context(struct fw_iso_context *base)
 	int index;
 
 	ohci_stop_iso(base);
+	disable_work_sync(&base->work);
 	context_release(&ctx->context);
 
 	if (base->type != FW_ISO_CONTEXT_RECEIVE_MULTICHANNEL) {
diff --git a/drivers/firewire/sbp2.c b/drivers/firewire/sbp2.c
index 31ee94ecb892..7a55cf047cc1 100644
--- a/drivers/firewire/sbp2.c
+++ b/drivers/firewire/sbp2.c
@@ -31,6 +31,7 @@
 #include <linux/module.h>
 #include <linux/moduleparam.h>
 #include <linux/scatterlist.h>
+#include <linux/sched/mm.h>
 #include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
@@ -551,22 +552,30 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 {
 	struct fw_device *device = target_parent_device(lu->tgt);
 	struct sbp2_management_orb *orb;
-	unsigned int timeout;
+	unsigned int timeout, noio_flags;
+	__be32 *response_buf;
 	int retval = -ENOMEM;
 
 	if (function == SBP2_LOGOUT_REQUEST && fw_device_is_shutdown(device))
 		return 0;
 
-	orb = kzalloc_obj(*orb, GFP_NOIO);
+	/*
+	 * A reconnect runs while I/O to the device is stalled, so memory
+	 * reclaim must not issue I/O here. A scope also covers allocations
+	 * nested in dma_alloc_coherent().
+	 */
+	noio_flags = memalloc_noio_save();
+
+	orb = kzalloc_obj(*orb, GFP_KERNEL);
 	if (orb == NULL)
-		return -ENOMEM;
+		goto fail_alloc_orb;
 
 	kref_init(&orb->base.kref);
-	orb->response_bus =
-		dma_map_single(device->card->device, &orb->response,
-			       sizeof(orb->response), DMA_FROM_DEVICE);
-	if (dma_mapping_error(device->card->device, orb->response_bus))
-		goto fail_mapping_response;
+	response_buf = dma_alloc_coherent(device->card->device,
+					  sizeof(orb->response),
+					  &orb->response_bus, GFP_KERNEL);
+	if (!response_buf)
+		goto fail_alloc_response;
 
 	orb->request.response.high = 0;
 	orb->request.response.low  = cpu_to_be32(orb->response_bus);
@@ -633,12 +642,15 @@ static int sbp2_send_management_orb(struct sbp2_logical_unit *lu, int node_id,
 	dma_unmap_single(device->card->device, orb->base.request_bus,
 			 sizeof(orb->request), DMA_TO_DEVICE);
  fail_mapping_request:
-	dma_unmap_single(device->card->device, orb->response_bus,
-			 sizeof(orb->response), DMA_FROM_DEVICE);
- fail_mapping_response:
+	memcpy(orb->response, response_buf, sizeof(orb->response));
+	dma_free_coherent(device->card->device, sizeof(orb->response),
+			  response_buf, orb->response_bus);
+ fail_alloc_response:
 	if (response)
 		memcpy(response, orb->response, sizeof(orb->response));
 	kref_put(&orb->base.kref, free_orb);
+ fail_alloc_orb:
+	memalloc_noio_restore(noio_flags);
 
 	return retval;
 }
diff --git a/drivers/gpio/gpio-davinci.c b/drivers/gpio/gpio-davinci.c
index b482af43e998..0aaa081357ab 100644
--- a/drivers/gpio/gpio-davinci.c
+++ b/drivers/gpio/gpio-davinci.c
@@ -43,7 +43,9 @@ typedef struct irq_chip *(*gpio_get_irq_chip_cb_t)(unsigned int irq);
 
 #define BINTEN	0x8 /* GPIO Interrupt Per-Bank Enable Register */
 
-static unsigned int offset_array[5] = {0x10, 0x38, 0x60, 0x88, 0xb0};
+static unsigned int offset_array[MAX_REGS_BANKS] = {
+	0x10, 0x38, 0x60, 0x88, 0xb0,
+};
 
 struct davinci_gpio_irq_data {
 	void __iomem			*regs;
@@ -179,6 +181,8 @@ static int davinci_gpio_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, ret, "Failed to get the number of GPIOs\n");
 	if (ngpio == 0)
 		return dev_err_probe(dev, -EINVAL, "How many GPIOs?\n");
+	if (ngpio > MAX_REGS_BANKS * 32)
+		return dev_err_probe(dev, -EINVAL, "Too many GPIOs\n");
 
 	/*
 	 * If there are unbanked interrupts then the number of
diff --git a/drivers/gpio/gpio-grgpio.c b/drivers/gpio/gpio-grgpio.c
index e4fa84e22726..10543f86d252 100644
--- a/drivers/gpio/gpio-grgpio.c
+++ b/drivers/gpio/gpio-grgpio.c
@@ -387,12 +387,11 @@ static int grgpio_probe(struct platform_device *ofdev)
 	 */
 	irqmap = (s32 *)of_get_property(np, "irqmap", &size);
 	if (irqmap) {
-		if (size < gc->ngpio) {
-			dev_err(dev,
-				"irqmap shorter than ngpio (%d < %d)\n",
-				size, gc->ngpio);
-			return -EINVAL;
-		}
+		if (size < gc->ngpio * (int)sizeof(*irqmap))
+			return dev_err_probe(dev, -EINVAL,
+					     "irqmap shorter than ngpio (%d < %d)\n",
+					     size,
+					     gc->ngpio * (int)sizeof(*irqmap));
 
 		priv->domain = irq_domain_create_linear(dev_fwnode(&ofdev->dev), gc->ngpio,
 							&grgpio_irq_domain_ops, priv);
@@ -408,13 +407,17 @@ static int grgpio_probe(struct platform_device *ofdev)
 
 		for (i = 0; i < gc->ngpio; i++) {
 			struct grgpio_lirq *lirq;
+			int index;
 			int ret;
 
 			lirq = &priv->lirqs[i];
-			lirq->index = irqmap[i];
-
-			if (lirq->index < 0)
+			index = irqmap[i];
+			if (index < 0 || index >= GRGPIO_MAX_NGPIO) {
+				lirq->index = -1;
 				continue;
+			}
+
+			lirq->index = index;
 
 			ret = platform_get_irq(ofdev, lirq->index);
 			if (ret <= 0) {
diff --git a/drivers/gpio/gpio-mpsse.c b/drivers/gpio/gpio-mpsse.c
index bf9ec17d5d58..f9b783ed6a9c 100644
--- a/drivers/gpio/gpio-mpsse.c
+++ b/drivers/gpio/gpio-mpsse.c
@@ -11,6 +11,7 @@
 #include <linux/gpio/driver.h>
 #include <linux/mutex.h>
 #include <linux/rcupdate.h>
+#include <linux/slab.h>
 #include <linux/spinlock.h>
 #include <linux/usb.h>
 
@@ -135,18 +136,19 @@ static int mpsse_bulk_xfer(struct usb_interface *intf, struct bulk_desc *desc)
 static int mpsse_write(struct usb_interface *intf,
 		       u8 *buf, size_t len)
 {
-	int ret;
+	u8 *tx_buf __free(kfree) = kmemdup(buf, len, GFP_KERNEL);
 	struct bulk_desc desc;
 
+	if (!tx_buf)
+		return -ENOMEM;
+
 	desc.len_actual = 0;
 	desc.tx = true;
-	desc.data = buf;
+	desc.data = tx_buf;
 	desc.len = len;
 	desc.timeout = MPSSE_WRITE_TIMEOUT;
 
-	ret = mpsse_bulk_xfer(intf, &desc);
-
-	return ret;
+	return mpsse_bulk_xfer(intf, &desc);
 }
 
 static int mpsse_read(struct usb_interface *intf, u8 *buf, size_t len)
diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 94345bf7f396..e3903556bd63 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -721,6 +721,7 @@ static int mvebu_pwm_get_state(struct pwm_chip *chip,
 
 	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset, &u);
 	state->enabled = !!(u & BIT(pwm->hwpwm));
+	state->polarity = PWM_POLARITY_NORMAL;
 
 	spin_unlock_irqrestore(&mvpwm->lock, flags);
 
@@ -1044,20 +1045,17 @@ mvebu_gpio_restore_irq_masks(struct mvebu_gpio_chip *mvchip, u32 level_cache,
 	}
 }
 
-static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
+/*
+ * The per-CPU mask registers are saved and restored in the normal phase:
+ * suspend_device_irqs() and resume_device_irqs() mask and unmask lines on
+ * the running CPU only, so the masks must be saved before the former and
+ * restored after the latter, once the irqchip cache has every line back.
+ */
+static int mvebu_gpio_suspend(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 	int i;
 
-	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
-		    &mvchip->out_reg);
-	regmap_read(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
-		    &mvchip->io_conf_reg);
-	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
-		    &mvchip->blink_en_reg);
-	regmap_read(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
-		    &mvchip->in_pol_reg);
-
 	switch (mvchip->soc_variant) {
 	case MVEBU_GPIO_SOC_VARIANT_ORION:
 	case MVEBU_GPIO_SOC_VARIANT_A8K:
@@ -1090,24 +1088,12 @@ static int mvebu_gpio_suspend(struct platform_device *pdev, pm_message_t state)
 		BUG();
 	}
 
-	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
-		mvebu_pwm_suspend(mvchip);
-
 	return 0;
 }
 
-static int mvebu_gpio_resume(struct platform_device *pdev)
+static int mvebu_gpio_resume(struct device *dev)
 {
-	struct mvebu_gpio_chip *mvchip = platform_get_drvdata(pdev);
-
-	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
-		     mvchip->out_reg);
-	regmap_write(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
-		     mvchip->io_conf_reg);
-	regmap_write(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
-		     mvchip->blink_en_reg);
-	regmap_write(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
-		     mvchip->in_pol_reg);
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
 
 	/*
 	 * genirq skips mask_irq() for a line it already considers masked, so
@@ -1129,6 +1115,46 @@ static int mvebu_gpio_resume(struct platform_device *pdev)
 					     gc->chip_types[1].mask_cache_priv);
 	}
 
+	return 0;
+}
+
+/*
+ * The line configuration is restored in the noirq phase, before
+ * resume_device_irqs() unmasks any line, so that no line is unmasked
+ * with its polarity or direction still at the reset value.
+ */
+static int mvebu_gpio_suspend_noirq(struct device *dev)
+{
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
+
+	regmap_read(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
+		    &mvchip->out_reg);
+	regmap_read(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
+		    &mvchip->io_conf_reg);
+	regmap_read(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
+		    &mvchip->blink_en_reg);
+	regmap_read(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
+		    &mvchip->in_pol_reg);
+
+	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
+		mvebu_pwm_suspend(mvchip);
+
+	return 0;
+}
+
+static int mvebu_gpio_resume_noirq(struct device *dev)
+{
+	struct mvebu_gpio_chip *mvchip = dev_get_drvdata(dev);
+
+	regmap_write(mvchip->regs, GPIO_OUT_OFF + mvchip->offset,
+		     mvchip->out_reg);
+	regmap_write(mvchip->regs, GPIO_IO_CONF_OFF + mvchip->offset,
+		     mvchip->io_conf_reg);
+	regmap_write(mvchip->regs, GPIO_BLINK_EN_OFF + mvchip->offset,
+		     mvchip->blink_en_reg);
+	regmap_write(mvchip->regs, GPIO_IN_POL_OFF + mvchip->offset,
+		     mvchip->in_pol_reg);
+
 	if (IS_REACHABLE(CONFIG_PWM) && mvchip->mvpwm)
 		mvebu_pwm_resume(mvchip);
 
@@ -1410,13 +1436,18 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 	return 0;
 }
 
+static const struct dev_pm_ops mvebu_gpio_pm_ops = {
+	SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend, mvebu_gpio_resume)
+	NOIRQ_SYSTEM_SLEEP_PM_OPS(mvebu_gpio_suspend_noirq,
+				  mvebu_gpio_resume_noirq)
+};
+
 static struct platform_driver mvebu_gpio_driver = {
 	.driver		= {
 		.name		= "mvebu-gpio",
 		.of_match_table = mvebu_gpio_of_match,
+		.pm		= pm_sleep_ptr(&mvebu_gpio_pm_ops),
 	},
 	.probe		= mvebu_gpio_probe,
-	.suspend        = mvebu_gpio_suspend,
-	.resume         = mvebu_gpio_resume,
 };
 builtin_platform_driver(mvebu_gpio_driver);
diff --git a/drivers/gpio/gpio-nomadik.c b/drivers/gpio/gpio-nomadik.c
index 208fed631975..88e450de8748 100644
--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -417,7 +417,7 @@ void nmk_gpio_dbg_show_one(struct seq_file *s, struct pinctrl_dev *pctldev,
 		[NMK_GPIO_ALT_C + 4]	= "altC4",
 	};
 
-	char *label = gpiochip_dup_line_label(chip, offset);
+	char *label __free(kfree) = gpiochip_dup_line_label(chip, offset);
 	if (IS_ERR(label))
 		return;
 
diff --git a/drivers/gpio/gpio-pcie-idio-24.c b/drivers/gpio/gpio-pcie-idio-24.c
index b99f4863443d..0b9d22ae3d52 100644
--- a/drivers/gpio/gpio-pcie-idio-24.c
+++ b/drivers/gpio/gpio-pcie-idio-24.c
@@ -6,6 +6,8 @@
  * This driver supports the following ACCES devices: PCIe-IDIO-24,
  * PCIe-IDI-24, PCIe-IDO-24, and PCIe-IDIO-12.
  */
+
+#include <linux/bitmap.h>
 #include <linux/bits.h>
 #include <linux/device.h>
 #include <linux/err.h>
@@ -71,7 +73,7 @@
 
 #define CONTROL_REG_OUT_MODE BIT(1)
 
-#define COS_ENABLE_RISING BIT(1)
+#define COS_ENABLE_RISING BIT(0)
 #define COS_ENABLE_FALLING BIT(4)
 #define COS_ENABLE_BOTH (COS_ENABLE_RISING | COS_ENABLE_FALLING)
 
@@ -298,6 +300,8 @@ static int idio_24_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	const size_t pci_bar_index = 2;
 	const char *const name = pci_name(pdev);
 	struct gpio_regmap_config gpio_config = {};
+	DECLARE_BITMAP(fixed_direction_output, IDIO_24_NGPIO);
+	DECLARE_BITMAP(fixed_direction_mask, IDIO_24_NGPIO);
 	void __iomem *pex8311_regs;
 	void __iomem *idio_24_regs;
 	struct regmap *intcsr_map;
@@ -378,6 +382,12 @@ static int idio_24_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 	gpio_config.reg_mask_xlate = idio_24_reg_mask_xlate;
 	gpio_config.drvdata = idio24gpio->map;
 
+	/* FET Outputs and Isolated Inputs have a fixed direction */
+	bitmap_from_u64(fixed_direction_mask, GENMASK_U64(47, 0));
+	bitmap_from_u64(fixed_direction_output, GENMASK_U64(23, 0));
+	gpio_config.fixed_direction_mask = fixed_direction_mask;
+	gpio_config.fixed_direction_output = fixed_direction_output;
+
 	return PTR_ERR_OR_ZERO(devm_gpio_regmap_register(dev, &gpio_config));
 }
 
diff --git a/drivers/gpio/gpio-rockchip.c b/drivers/gpio/gpio-rockchip.c
index 714604c11d78..a620c98718de 100644
--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -613,13 +613,17 @@ static int rockchip_gpiolib_register(struct rockchip_pin_bank *bank)
 		struct device_node *pctlnp = of_get_parent(bank->of_node);
 		struct pinctrl_dev *pctldev = NULL;
 
-		if (!pctlnp)
-			return -ENODATA;
+		if (!pctlnp) {
+			ret = -ENODATA;
+			goto fail;
+		}
 
 		pctldev = of_pinctrl_get(pctlnp);
 		of_node_put(pctlnp);
-		if (!pctldev)
-			return -ENODEV;
+		if (!pctldev) {
+			ret = -ENODEV;
+			goto fail;
+		}
 
 		ret = gpiochip_add_pin_range(gc, dev_name(pctldev->dev), 0,
 					     bank->pin_base, bank->nr_pins);
diff --git a/drivers/gpio/gpio-uniphier.c b/drivers/gpio/gpio-uniphier.c
index 0574dde5b5bb..471d4888f89a 100644
--- a/drivers/gpio/gpio-uniphier.c
+++ b/drivers/gpio/gpio-uniphier.c
@@ -4,6 +4,7 @@
 //   Author: Masahiro Yamada <yamada.masahiro@socionext.com>
 
 #include <linux/bits.h>
+#include <linux/cleanup.h>
 #include <linux/gpio/driver.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
@@ -29,7 +30,7 @@ struct uniphier_gpio_priv {
 	struct irq_chip irq_chip;
 	struct irq_domain *domain;
 	void __iomem *regs;
-	spinlock_t lock;
+	raw_spinlock_t lock;
 	u32 saved_vals[];
 };
 
@@ -59,15 +60,13 @@ static void uniphier_gpio_get_bank_and_mask(unsigned int offset,
 static void uniphier_gpio_reg_update(struct uniphier_gpio_priv *priv,
 				     unsigned int reg, u32 mask, u32 val)
 {
-	unsigned long flags;
 	u32 tmp;
 
-	spin_lock_irqsave(&priv->lock, flags);
+	guard(raw_spinlock_irqsave)(&priv->lock);
 	tmp = readl(priv->regs + reg);
 	tmp &= ~mask;
 	tmp |= mask & val;
 	writel(tmp, priv->regs + reg);
-	spin_unlock_irqrestore(&priv->lock, flags);
 }
 
 static void uniphier_gpio_bank_write(struct gpio_chip *chip, unsigned int bank,
@@ -375,7 +374,7 @@ static int uniphier_gpio_probe(struct platform_device *pdev)
 	if (IS_ERR(priv->regs))
 		return PTR_ERR(priv->regs);
 
-	spin_lock_init(&priv->lock);
+	raw_spin_lock_init(&priv->lock);
 
 	chip = &priv->chip;
 	chip->label = dev_name(dev);
diff --git a/drivers/gpio/gpiolib-acpi-core.c b/drivers/gpio/gpiolib-acpi-core.c
index 220f0ac4204e..c5e49915603e 100644
--- a/drivers/gpio/gpiolib-acpi-core.c
+++ b/drivers/gpio/gpiolib-acpi-core.c
@@ -1027,10 +1027,17 @@ int acpi_dev_gpio_irq_wake_get_by(struct acpi_device *adev, const char *con_id,
 		struct acpi_gpio_info info = {};
 		struct gpio_desc *desc;
 
-		/* Ignore -EPROBE_DEFER, it only matters if idx matches */
-		desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
-		if (IS_ERR(desc) && PTR_ERR(desc) != -EPROBE_DEFER)
-			return PTR_ERR(desc);
+		struct gpio_device *gdev __free(gpio_device_put) = NULL;
+		scoped_guard(srcu, &gpio_devices_srcu) {
+			desc = __acpi_find_gpio(fwnode, con_id, i, true, &info);
+			if (IS_ERR(desc)) {
+				/* Ignore -EPROBE_DEFER, it only matters if idx matches */
+				if (PTR_ERR(desc) != -EPROBE_DEFER)
+					return PTR_ERR(desc);
+			} else {
+				gdev = gpio_device_get(desc->gdev);
+			}
+		}
 
 		if (info.gpioint && idx++ == index) {
 			unsigned long lflags = GPIO_LOOKUP_FLAGS_DEFAULT;
diff --git a/drivers/gpio/gpiolib.c b/drivers/gpio/gpiolib.c
index ddd0dec27748..2013d508e17b 100644
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -102,7 +102,7 @@ static LIST_HEAD(gpio_devices);
 /* Protects the GPIO device list against concurrent modifications. */
 static DEFINE_MUTEX(gpio_devices_lock);
 /* Ensures coherence during read-only accesses to the list of GPIO devices. */
-DEFINE_STATIC_SRCU(gpio_devices_srcu);
+DEFINE_SRCU(gpio_devices_srcu);
 
 const char *const gpio_suffixes[] = { "gpios", "gpio", NULL };
 
@@ -426,6 +426,15 @@ bool gpiod_is_equal(const struct gpio_desc *desc, const struct gpio_desc *other)
 }
 EXPORT_SYMBOL_GPL(gpiod_is_equal);
 
+/*
+ * -ENOTSUPP is a kernel-internal error code that must not reach user-space.
+ * Some drivers return it from their callbacks so convert it to -EOPNOTSUPP.
+ */
+static int gpiochip_sanitize_errno(int ret)
+{
+	return ret == -ENOTSUPP ? -EOPNOTSUPP : ret;
+}
+
 static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 {
 	int ret;
@@ -437,7 +446,7 @@ static int gpiochip_get_direction(struct gpio_chip *gc, unsigned int offset)
 
 	ret = gc->get_direction(gc, offset);
 	if (ret < 0)
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 
 	if (ret != GPIO_LINE_DIRECTION_OUT && ret != GPIO_LINE_DIRECTION_IN)
 		ret = -EBADE;
@@ -479,6 +488,9 @@ int gpiod_get_direction(struct gpio_desc *desc)
 	    test_bit(GPIOD_FLAG_IS_OUT, &flags))
 		return 0;
 
+	if (!guard.gc->get_direction)
+		return -EOPNOTSUPP;
+
 	ret = gpiochip_get_direction(guard.gc, offset);
 	if (ret < 0)
 		return ret;
@@ -1217,7 +1229,7 @@ int gpiochip_add_data_with_key(struct gpio_chip *gc, void *data,
 	gc->gpiodev = gdev;
 	gpiochip_set_data(gc, data);
 
-	ret = ida_alloc(&gpio_ida, GFP_KERNEL);
+	ret = ida_alloc_max(&gpio_ida, GPIO_DEV_MAX - 1, GFP_KERNEL);
 	if (ret < 0)
 		goto err_free_gdev;
 	gdev->id = ret;
@@ -2999,7 +3011,7 @@ static int gpiochip_direction_input(struct gpio_chip *gc, unsigned int offset)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
@@ -3016,7 +3028,7 @@ static int gpiochip_direction_output(struct gpio_chip *gc, unsigned int offset,
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 /**
@@ -3107,7 +3119,7 @@ static int gpiochip_set(struct gpio_chip *gc, unsigned int offset, int value)
 	if (ret > 0)
 		ret = -EBADE;
 
-	return ret;
+	return gpiochip_sanitize_errno(ret);
 }
 
 static int gpiod_direction_output_raw_commit(struct gpio_desc *desc, int value)
@@ -3458,6 +3470,9 @@ static int gpiochip_get(struct gpio_chip *gc, unsigned int offset)
 
 	/* Make sure this is called after checking for gc->get(). */
 	ret = gc->get(gc, offset);
+	if (ret < 0)
+		return gpiochip_sanitize_errno(ret);
+
 	if (ret > 1) {
 		gpiochip_warn(gc,
 			"invalid return value from gc->get(): %d, consider fixing the driver\n",
@@ -3520,7 +3535,7 @@ static int gpio_chip_get_multiple(struct gpio_chip *gc,
 		ret = gc->get_multiple(gc, mask, bits);
 		if (ret > 0)
 			return -EBADE;
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	if (gc->get) {
@@ -3545,6 +3560,33 @@ static bool gpio_device_chip_cmp(struct gpio_device *gdev, struct gpio_chip *gc)
 	return gc == srcu_dereference(gdev->chip, &gdev->srcu);
 }
 
+/*
+ * Validate array_info against desc_array and its size.
+ * It should immediately follow desc_array if both
+ * have been obtained from the same gpiod_get_array() call.
+ */
+static bool gpio_array_fastpath_valid(unsigned int array_size,
+				      struct gpio_desc **desc_array,
+				      struct gpio_array *array_info)
+{
+	if (!array_info)
+		return false;
+
+	if (array_info->desc != desc_array)
+		return false;
+
+	if (array_size > array_info->size)
+		return false;
+
+	if ((void *)array_info != desc_array + array_info->size)
+		return false;
+
+	if (BITS_TO_LONGS(array_info->gdev->ngpio) > BITS_TO_LONGS(array_size))
+		return false;
+
+	return true;
+}
+
 int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 				  unsigned int array_size,
 				  struct gpio_desc **desc_array,
@@ -3554,15 +3596,7 @@ int gpiod_get_array_value_complex(bool raw, bool can_sleep,
 	struct gpio_chip *gc;
 	int ret, i = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    BITS_TO_LONGS(array_info->gdev->ngpio) <= BITS_TO_LONGS(array_size) &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
@@ -3872,7 +3906,7 @@ static int gpiochip_set_multiple(struct gpio_chip *gc,
 		if (ret > 0)
 			ret = -EBADE;
 
-		return ret;
+		return gpiochip_sanitize_errno(ret);
 	}
 
 	/* set outputs if the corresponding mask bit is set */
@@ -3894,14 +3928,7 @@ int gpiod_set_array_value_complex(bool raw, bool can_sleep,
 	struct gpio_chip *gc;
 	int i = 0, ret = 0;
 
-	/*
-	 * Validate array_info against desc_array and its size.
-	 * It should immediately follow desc_array if both
-	 * have been obtained from the same gpiod_get_array() call.
-	 */
-	if (array_info && array_info->desc == desc_array &&
-	    array_size <= array_info->size &&
-	    (void *)array_info == desc_array + array_info->size) {
+	if (gpio_array_fastpath_valid(array_size, desc_array, array_info)) {
 		if (!can_sleep)
 			WARN_ON(array_info->gdev->can_sleep);
 
diff --git a/drivers/gpio/gpiolib.h b/drivers/gpio/gpiolib.h
index 8dd8ea747f8a..c4a390231086 100644
--- a/drivers/gpio/gpiolib.h
+++ b/drivers/gpio/gpiolib.h
@@ -283,6 +283,8 @@ int gpiochip_get_ngpios(struct gpio_chip *gc, struct device *dev);
 struct gpio_desc *gpiochip_get_desc(struct gpio_chip *gc, unsigned int hwnum);
 const char *gpiod_get_label(struct gpio_desc *desc);
 
+extern struct srcu_struct gpio_devices_srcu;
+
 /* With descriptor prefix */
 
 #define __gpiod_pr(level, desc, fmt, ...) \
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
index 6e5709e641c2..840c4d9b9dda 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.c
@@ -504,6 +504,17 @@ uint32_t amdgpu_amdkfd_get_fw_version(struct amdgpu_device *adev,
 	return 0;
 }
 
+/*
+ * Size of the GTT-backed pool reported on APUs. TTM may be configured above
+ * physical RAM, but KFD will not allocate beyond its system memory limit, so
+ * don't report more than that.
+ */
+static u64 amdgpu_amdkfd_gtt_pool_size(void)
+{
+	return ALIGN_DOWN(min((u64)ttm_tt_pages_limit() << PAGE_SHIFT,
+			      amdgpu_amdkfd_system_mem_limit()), PAGE_SIZE);
+}
+
 void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
 				      struct kfd_local_mem_info *mem_info,
 				      struct amdgpu_xcp *xcp)
@@ -518,7 +529,7 @@ void amdgpu_amdkfd_get_local_mem_info(struct amdgpu_device *adev,
 			mem_info->local_mem_size_private =
 					KFD_XCP_MEMORY_SIZE(adev, xcp->id);
 	} else if (adev->apu_prefer_gtt) {
-		mem_info->local_mem_size_public = (ttm_tt_pages_limit() << PAGE_SHIFT);
+		mem_info->local_mem_size_public = amdgpu_amdkfd_gtt_pool_size();
 		mem_info->local_mem_size_private = 0;
 	} else {
 		mem_info->local_mem_size_public = adev->gmc.visible_vram_size;
@@ -856,7 +867,7 @@ u64 amdgpu_amdkfd_xcp_memory_size(struct amdgpu_device *adev, int xcp_id)
 
 		return ALIGN_DOWN(tmp, PAGE_SIZE);
 	} else if (adev->apu_prefer_gtt) {
-		return (ttm_tt_pages_limit() << PAGE_SHIFT);
+		return amdgpu_amdkfd_gtt_pool_size();
 	} else {
 		return adev->gmc.real_vram_size;
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
index 8e0b3db5c15e..0dcf0ff8f860 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd.h
@@ -102,7 +102,10 @@ struct kgd_mem {
 /* KFD Memory Eviction */
 struct amdgpu_amdkfd_fence {
 	struct dma_fence base;
+	/* mm of the task that acquired the VM, for amdkfd_fence_check_mm() */
 	struct mm_struct *mm;
+	/* mm the KFD context was created with, the eviction lookup key */
+	struct mm_struct *process_mm;
 	spinlock_t lock;
 	char timeline_name[TASK_COMM_LEN];
 	uint16_t context_id;
@@ -200,6 +203,7 @@ int amdgpu_queue_mask_bit_to_set_resource_bit(struct amdgpu_device *adev,
 
 struct amdgpu_amdkfd_fence *amdgpu_amdkfd_fence_create(u64 context,
 				struct mm_struct *mm,
+				struct mm_struct *process_mm,
 				u16 context_id);
 
 int amdgpu_amdkfd_drm_client_create(struct amdgpu_device *adev);
@@ -401,6 +405,7 @@ void amdgpu_amdkfd_release_notify(struct amdgpu_bo *bo);
 void amdgpu_amdkfd_account_vram_pin(struct amdgpu_bo *bo, int xcp_id);
 void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id);
 void amdgpu_amdkfd_reserve_system_mem(uint64_t size);
+u64 amdgpu_amdkfd_system_mem_limit(void);
 #else
 static inline
 void amdgpu_amdkfd_gpuvm_init_mem_limits(void)
@@ -427,6 +432,11 @@ static inline
 void amdgpu_amdkfd_account_vram_unpin(struct amdgpu_bo *bo, int xcp_id)
 {
 }
+
+static inline u64 amdgpu_amdkfd_system_mem_limit(void)
+{
+	return U64_MAX;
+}
 #endif
 
 #if IS_ENABLED(CONFIG_HSA_AMD_SVM)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c
index 9b10d015671c..6801bfb47b98 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_fence.c
@@ -62,6 +62,7 @@ static atomic_t fence_seq = ATOMIC_INIT(0);
 
 struct amdgpu_amdkfd_fence *amdgpu_amdkfd_fence_create(u64 context,
 				struct mm_struct *mm,
+				struct mm_struct *process_mm,
 				u16 context_id)
 {
 	struct amdgpu_amdkfd_fence *fence;
@@ -70,9 +71,11 @@ struct amdgpu_amdkfd_fence *amdgpu_amdkfd_fence_create(u64 context,
 	if (fence == NULL)
 		return NULL;
 
-	/* This reference gets released in amdkfd_fence_release */
+	/* These references get released in amdkfd_fence_release */
 	mmgrab(mm);
 	fence->mm = mm;
+	mmgrab(process_mm);
+	fence->process_mm = process_mm;
 	get_task_comm(fence->timeline_name, current);
 	spin_lock_init(&fence->lock);
 	fence->context_id = context_id;
@@ -126,7 +129,7 @@ static bool amdkfd_fence_enable_signaling(struct dma_fence *f)
 	if (dma_fence_is_signaled(f))
 		return true;
 
-	if (!kgd2kfd_schedule_evict_and_restore_process(fence->mm, fence->context_id, f))
+	if (!kgd2kfd_schedule_evict_and_restore_process(fence->process_mm, fence->context_id, f))
 		return true;
 	return false;
 }
@@ -150,6 +153,7 @@ static void amdkfd_fence_release(struct dma_fence *f)
 		return; /* Not an amdgpu_amdkfd_fence */
 
 	mmdrop(fence->mm);
+	mmdrop(fence->process_mm);
 	kfree_rcu(f, rcu);
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
index d5b676c6e711..4283b140f6d5 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_amdkfd_gpuvm.c
@@ -130,6 +130,15 @@ void amdgpu_amdkfd_gpuvm_init_mem_limits(void)
 		(kfd_mem_limit.max_ttm_mem_limit >> 20));
 }
 
+/* Returns U64_MAX if the system memory limit is disabled or not yet set up. */
+u64 amdgpu_amdkfd_system_mem_limit(void)
+{
+	if (no_system_mem_limit || !kfd_mem_limit.max_system_mem_limit)
+		return U64_MAX;
+
+	return kfd_mem_limit.max_system_mem_limit;
+}
+
 void amdgpu_amdkfd_reserve_system_mem(uint64_t size)
 {
 	kfd_mem_limit.system_mem_used += size;
@@ -1433,9 +1442,13 @@ static int init_kfd_vm(struct amdgpu_vm *vm, void **process_info,
 		INIT_LIST_HEAD(&info->userptr_valid_list);
 		INIT_LIST_HEAD(&info->userptr_inval_list);
 
+		/* The lookup key differs from current->mm after execve(). A
+		 * context already released by its MMU notifier has no mm.
+		 */
 		info->eviction_fence =
 			amdgpu_amdkfd_fence_create(dma_fence_context_alloc(1),
 						   current->mm,
+						   process->mm ?: current->mm,
 						   process->context_id);
 		if (!info->eviction_fence) {
 			pr_err("Failed to create eviction fence\n");
@@ -1732,6 +1745,16 @@ size_t amdgpu_amdkfd_get_available_memory(struct amdgpu_device *adev,
 					   adev->kfd.vram_used_aligned[xcp_id]);
 	spin_unlock(&kfd_mem_limit.mem_limit_lock);
 
+	/*
+	 * In GTT mode, KFD allocations are backed by ordinary system pages, so
+	 * memory used elsewhere on the host is not available to the GPU either.
+	 * KFD only tracks its own usage, so also bound the reported value by the
+	 * host's available memory. This affects reporting only, not the limits.
+	 */
+	if (adev->apu_prefer_gtt && !no_system_mem_limit)
+		available = min_t(size_t, available,
+				  (size_t)si_mem_available() << PAGE_SHIFT);
+
 	return available;
 }
 
@@ -3143,6 +3166,7 @@ int amdgpu_amdkfd_gpuvm_restore_process_bos(void *info, struct dma_fence __rcu *
 			amdgpu_amdkfd_fence_create(
 				process_info->eviction_fence->base.context,
 				process_info->eviction_fence->mm,
+				process_info->eviction_fence->process_mm,
 				process_info->context_id);
 
 		if (!new_fence) {
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
index ccc36040a6f3..fdaf11f942c1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ctx.c
@@ -425,15 +425,15 @@ void amdgpu_ctx_fini(struct kref *ref)
 		}
 	}
 
-	if (drm_dev_enter(adev_to_drm(adev), &idx)) {
-		mutex_lock(&adev->pm.stable_pstate_ctx_lock);
-		if (adev->pm.stable_pstate_ctx == ctx) {
+	mutex_lock(&adev->pm.stable_pstate_ctx_lock);
+	if (adev->pm.stable_pstate_ctx == ctx) {
+		if (drm_dev_enter(adev_to_drm(adev), &idx)) {
 			__amdgpu_ctx_set_stable_pstate(ctx, ctx->stable_pstate);
-			adev->pm.stable_pstate_ctx = NULL;
+			drm_dev_exit(idx);
 		}
-		mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
-		drm_dev_exit(idx);
+		adev->pm.stable_pstate_ctx = NULL;
 	}
+	mutex_unlock(&adev->pm.stable_pstate_ctx_lock);
 
 	kfree(ctx);
 }
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index 499597d01b6c..1170145a6165 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5021,6 +5021,10 @@ int amdgpu_device_mode1_reset(struct amdgpu_device *adev)
 	smp_mb();
 
 	amdgpu_device_load_pci_state(adev->pdev);
+
+	/* enable BM back */
+	pci_set_master(adev->pdev);
+
 	ret = amdgpu_psp_wait_for_bootloader(adev);
 	if (ret)
 		goto mode1_reset_failed;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
index c4c21dbbbdbf..614c112062e8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_gart.c
@@ -200,11 +200,11 @@ int amdgpu_gart_table_ram_alloc(struct amdgpu_device *adev)
 	adev->gart.ptr = page_to_virt(p);
 	/* Make GART table accessible in VMID0 */
 	ret = amdgpu_ttm_alloc_gart(&adev->gart.bo->tbo);
+	amdgpu_bo_unreserve(bo);
 	if (ret)
 		amdgpu_gart_table_ram_free(adev);
-	amdgpu_bo_unreserve(bo);
 
-	return 0;
+	return ret;
 
 error_resv:
 	amdgpu_bo_unreserve(bo);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
index 37cf1b808950..28e13edc129b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ras.c
@@ -1493,7 +1493,8 @@ int amdgpu_ras_reset_error_count(struct amdgpu_device *adev,
 		return -EOPNOTSUPP;
 
 	/* skip ras error reset in gpu reset */
-	if (amdgpu_in_reset(adev) || amdgpu_ras_in_recovery(adev))
+	if ((amdgpu_in_reset(adev) || amdgpu_ras_in_recovery(adev)) &&
+	     amdgpu_uniras_enabled(adev))
 		return -EOPNOTSUPP;
 
 	if (block_obj->hw_ops->reset_ras_error_count)
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
index 05220a690b16..c1f59056fdae 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ring.c
@@ -375,6 +375,7 @@ int amdgpu_ring_init(struct amdgpu_device *adev, struct amdgpu_ring *ring,
 		if (r) {
 			dev_err(adev->dev, "(%d) ring create failed\n", r);
 			kvfree(ring->ring_backup);
+			ring->ring_backup = NULL;
 			return r;
 		}
 		amdgpu_ring_clear_ring(ring);
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 62dd8c289029..5b51c7b22036 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1410,7 +1410,7 @@ bool amdgpu_ttm_tt_is_userptr(struct ttm_tt *ttm)
 {
 	struct amdgpu_ttm_tt *gtt = ttm_to_amdgpu_ttm_tt(ttm);
 
-	if (gtt == NULL || !gtt->userptr)
+	if (gtt == NULL || !gtt->usertask)
 		return false;
 
 	return true;
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
index 7c4a395a3bc6..a63619317edf 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c
@@ -51,7 +51,7 @@
 #include "mes_userqueue.h"
 #include "amdgpu_userq_fence.h"
 
-#define GFX11_NUM_GFX_RINGS		2
+#define GFX11_NUM_GFX_RINGS		1
 #define GFX11_MEC_HPD_SIZE	2048
 
 #define RLCG_UCODE_LOADING_START_ADDRESS	0x00002000L
@@ -1644,11 +1644,7 @@ static int gfx_v11_0_sw_init(struct amdgpu_ip_block *ip_block)
 	case IP_VERSION(11, 7, 0):
 	case IP_VERSION(11, 7, 1):
 		adev->gfx.me.num_me = 1;
-		if (adev->gfx.rs64_enable ||
-		    adev->gmc.tmz_enabled)
-			adev->gfx.me.num_pipe_per_me = 1;
-		else
-			adev->gfx.me.num_pipe_per_me = 2;
+		adev->gfx.me.num_pipe_per_me = 1;
 		adev->gfx.me.num_queue_per_pipe = 2;
 		adev->gfx.mec.num_mec = 1;
 		adev->gfx.mec.num_pipe_per_mec = 4;
@@ -2990,8 +2986,8 @@ static int gfx_v11_0_config_mec_cache_rs64(struct amdgpu_device *adev, uint64_t
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 		     upper_32_bits(addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
@@ -4089,8 +4085,8 @@ static int gfx_v11_0_cp_compute_load_microcode_rs64(struct amdgpu_device *adev)
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 		     upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc21_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
@@ -5428,16 +5424,7 @@ static int gfx_v11_0_early_init(struct amdgpu_ip_block *ip_block)
 		adev->gfx.num_gfx_rings = 1;
 		adev->gfx.num_compute_rings = 0;
 	} else {
-		/* rs64 only supports one gfx pipe */
-		if (adev->gfx.rs64_enable) {
-			adev->gfx.num_gfx_rings = 1;
-		} else {
-			/* FW doesn't support TMZ on gfx pipe1 */
-			if (adev->gmc.tmz_enabled)
-				adev->gfx.num_gfx_rings = 1;
-			else
-				adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
-		}
+		adev->gfx.num_gfx_rings = GFX11_NUM_GFX_RINGS;
 		adev->gfx.num_compute_rings = min(amdgpu_gfx_get_num_kcq(adev),
 						  AMDGPU_MAX_COMPUTE_RINGS);
 	}
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
index 9983ce964e60..b79be67fdbc5 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_0.c
@@ -2928,8 +2928,8 @@ static int gfx_v12_0_cp_compute_load_microcode_rs64(struct amdgpu_device *adev)
 		WREG32_SOC15(GC, 0, regCP_CPC_IC_BASE_HI,
 			     upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc24_grbm_select(adev, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, 0, regCP_MEC_DC_OP_CNTL);
diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index b26ba60ae00c..3ff343e000ea 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -2316,8 +2316,8 @@ static int gfx_v12_1_xcc_cp_compute_load_microcode_rs64(struct amdgpu_device *ad
 		WREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_CPC_IC_BASE_HI,
 				upper_32_bits(adev->gfx.mec.mec_fw_gpu_addr));
 	}
-	mutex_unlock(&adev->srbm_mutex);
 	soc_v1_0_grbm_select(adev, 0, 0, 0, 0, GET_INST(GC, xcc_id));
+	mutex_unlock(&adev->srbm_mutex);
 
 	/* Trigger an invalidation of the L1 instruction caches */
 	tmp = RREG32_SOC15(GC, GET_INST(GC, xcc_id), regCP_MEC_DC_OP_CNTL);
diff --git a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
index f1098118d5c0..0a52a03eb012 100644
--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -647,6 +647,8 @@ static int mes_v12_1_misc_op(struct amdgpu_mes *mes,
 			MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
 		misc_pkt.change_config.option.bits.limit_single_process =
 			input->change_config.option.limit_single_process;
+		/* The scheduler pipe is the one that enforces this. */
+		pipe = AMDGPU_MES_SCHED_PIPE;
 		break;
 	default:
 		DRM_ERROR("unsupported misc op (%d) \n", input->op);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
index e8f2fa830e8e..15f2f30c1c4d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_chardev.c
@@ -3471,8 +3471,10 @@ static inline int kfd_profiler_pmc(struct kfd_process *p,
 	/* Enable/disable perfcount if requested */
 	mutex_lock(&p->mutex);
 	pdd = kfd_process_device_data_by_id(p, args->gpu_id);
-	dqm = pdd->dev->dqm;
 	mutex_unlock(&p->mutex);
+	if (!pdd)
+		return -EINVAL;
+	dqm = pdd->dev->dqm;
 
 	dqm->ops.set_perfcount(dqm, args->perfcount_enable);
 	return status;
@@ -3674,8 +3676,15 @@ static long kfd_ioctl(struct file *filep, unsigned int cmd, unsigned long arg)
 		ptrace_attached = true;
 	rcu_read_unlock();
 
-	if (process->lead_thread != current->group_leader
-	    && !ptrace_attached) {
+	/*
+	 * The fd must be used by the task that opened it, with the address
+	 * space it was opened in. A fd that survives execve() (no O_CLOEXEC)
+	 * keeps the group leader, but current->mm is then a new mm and the old
+	 * one is torn down by the MMU notifier, which also destroys the
+	 * queue manager.
+	 */
+	if ((process->lead_thread != current->group_leader ||
+	     process->mm != current->mm) && !ptrace_attached) {
 		dev_dbg(kfd_device, "Using KFD FD in wrong process\n");
 		retcode = -EBADF;
 		goto err_i1;
@@ -3798,7 +3807,9 @@ static int kfd_mmap(struct file *filep, struct vm_area_struct *vma)
 	if (!process)
 		return -ESRCH;
 
-	if (process->lead_thread != current->group_leader)
+	/* Same check as kfd_ioctl(): refuse a fd inherited across execve() */
+	if (process->lead_thread != current->group_leader ||
+	    process->mm != current->mm)
 		return -EBADF;
 
 	mmap_offset = vma->vm_pgoff << PAGE_SHIFT;
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_device.c b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
index 43029b2022c0..2cabf126c37d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_device.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_device.c
@@ -779,7 +779,7 @@ bool kgd2kfd_device_init(struct kfd_dev *kfd,
 	    (!kfd->device_info.no_atomic_fw_version ||
 	     kfd->mec_fw_version < kfd->device_info.no_atomic_fw_version)) {
 		dev_info(kfd_device,
-			 "skipped device %x:%x, PCI rejects atomics %d<%d\n",
+			 "skipped device %x:%x, PCI rejects atomics %u<%u\n",
 			 kfd->adev->pdev->vendor, kfd->adev->pdev->device,
 			 kfd->mec_fw_version,
 			 kfd->device_info.no_atomic_fw_version);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
index 6c9bafa3962e..b588d14c2c5d 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v10.c
@@ -226,9 +226,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 		m->cp_hqd_ctx_save_control = 0;
 
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
index 5709949de2eb..637b0e696c96 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v11.c
@@ -263,9 +263,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	if (mm->dev->kfd->cwsr_enabled)
 		m->cp_hqd_ctx_save_control = 0;
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
index aea80266d254..c3f069c27409 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v12.c
@@ -238,6 +238,13 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	if (mm->dev->kfd->cwsr_enabled)
 		m->cp_hqd_ctx_save_control = 0;
 
+	if (minfo) {
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
+			m->compute_perfcount_enable = 1;
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
+			m->compute_perfcount_enable = 0;
+	}
+
 	update_cu_mask(mm, mqd, minfo);
 	set_priority(m, q);
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
index fca43017ee7e..d84f7b409638 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_v9.c
@@ -323,9 +323,9 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 		m->cp_hqd_ctx_save_control = 0;
 
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
@@ -336,10 +336,10 @@ static void update_mqd(struct mqd_manager *mm, void *mqd,
 	set_priority(m, q);
 
 	if (minfo && KFD_GC_VERSION(mm->dev) >= IP_VERSION(9, 4, 2)) {
-		if (minfo->update_flag & UPDATE_FLAG_IS_GWS)
+		if (minfo->update_flag & UPDATE_FLAG_GWS_ENABLE)
 			m->compute_resource_limits |=
 				COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
-		else
+		else if (minfo->update_flag & UPDATE_FLAG_GWS_DISABLE)
 			m->compute_resource_limits &=
 				~COMPUTE_RESOURCE_LIMITS__FORCE_SIMD_DIST_MASK;
 	}
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
index 5ead0d5613b6..a406358ba88f 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_mqd_manager_vi.c
@@ -239,9 +239,9 @@ static void __update_mqd(struct mqd_manager *mm, void *mqd,
 			atc_bit << CP_HQD_CTX_SAVE_CONTROL__ATC__SHIFT |
 			mtype << CP_HQD_CTX_SAVE_CONTROL__MTYPE__SHIFT;
 	if (minfo) {
-		if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_ENABLE)
+		if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_ENABLE)
 			m->compute_perfcount_enable = 1;
-		else if (minfo->update_flag == UPDATE_FLAG_PERFCOUNT_DISABLE)
+		else if (minfo->update_flag & UPDATE_FLAG_PERFCOUNT_DISABLE)
 			m->compute_perfcount_enable = 0;
 	}
 
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index 2b7df777d25b..d4fcb007c186 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -354,9 +354,9 @@ struct kfd_dev {
 	bool init_complete;
 
 	/* Firmware versions */
-	uint16_t mec_fw_version;
-	uint16_t mec2_fw_version;
-	uint16_t sdma_fw_version;
+	uint32_t mec_fw_version;
+	uint32_t mec2_fw_version;
+	uint32_t sdma_fw_version;
 
 	/* CWSR */
 	bool cwsr_enabled;
@@ -566,11 +566,12 @@ struct queue_properties {
 			    !(q).is_suspended)
 
 enum mqd_update_flag {
-	UPDATE_FLAG_DBG_WA_ENABLE = 1,
-	UPDATE_FLAG_DBG_WA_DISABLE = 2,
-	UPDATE_FLAG_IS_GWS = 4, /* quirk for gfx9 IP */
-	UPDATE_FLAG_PERFCOUNT_ENABLE = 5,
-	UPDATE_FLAG_PERFCOUNT_DISABLE = 6,
+	UPDATE_FLAG_DBG_WA_ENABLE = BIT(0),
+	UPDATE_FLAG_DBG_WA_DISABLE = BIT(1),
+	UPDATE_FLAG_GWS_ENABLE = BIT(2), /* quirk for gfx9 IP */
+	UPDATE_FLAG_GWS_DISABLE = BIT(3),
+	UPDATE_FLAG_PERFCOUNT_ENABLE = BIT(4),
+	UPDATE_FLAG_PERFCOUNT_DISABLE = BIT(5),
 };
 
 struct mqd_update_info {
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process.c b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
index bf1cd9593e31..294922d316c5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -1399,6 +1399,7 @@ static void kfd_process_table_remove(struct kfd_process *p)
 
 void kfd_process_notifier_release_internal(struct kfd_process *p)
 {
+	struct mm_struct *mm = p->mm;
 	int i;
 
 	kfd_process_table_remove(p);
@@ -1448,6 +1449,9 @@ void kfd_process_notifier_release_internal(struct kfd_process *p)
 		srcu_read_unlock(&kfd_processes_srcu, idx);
 	}
 
+	if (p->context_id != KFD_CONTEXT_ID_PRIMARY && mm)
+		mmdrop(mm);
+
 	if (p->context_id == KFD_CONTEXT_ID_PRIMARY)
 		mmu_notifier_put(&p->mmu_notifier);
 }
@@ -1753,6 +1757,10 @@ struct kfd_process *create_process(const struct task_struct *thread, bool primar
 		goto err_alloc_id;
 	}
 
+	/* The primary's MMU notifier holds its mm; a secondary holds its own */
+	if (!primary)
+		mmgrab(process->mm);
+
 	kfd_unref_process(process);
 
 	INIT_WORK(&process->debug_event_workarea, debug_event_write_work_handler);
diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
index 9316a5fceefd..4c5a84447503 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process_queue_manager.c
@@ -160,7 +160,7 @@ int pqm_set_gws(struct process_queue_manager *pqm, unsigned int qid,
 	}
 
 	pdd->qpd.num_gws = gws ? dev->adev->gds.gws_size : 0;
-	minfo.update_flag = gws ? UPDATE_FLAG_IS_GWS : 0;
+	minfo.update_flag = gws ? UPDATE_FLAG_GWS_ENABLE : UPDATE_FLAG_GWS_DISABLE;
 
 	return pqn->q->device->dqm->ops.update_queue(pqn->q->device->dqm,
 							pqn->q, &minfo);
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
index 2a6b48e24869..3e9e73948b61 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_debugfs.c
@@ -921,8 +921,13 @@ static int dmub_tracebuffer_show(struct seq_file *m, void *data)
 	if (adev->dm.dmub_srv)
 		fw_meta_info = &adev->dm.dmub_srv->meta_info;
 
-	tbuf_size = fw_meta_info ? fw_meta_info->trace_buffer_size :
-				   DMUB_TRACE_BUFFER_SIZE;
+	tbuf_size = fb_info->fb[DMUB_WINDOW_5_TRACEBUFF].size;
+	if (fw_meta_info && fw_meta_info->trace_buffer_size)
+		tbuf_size = min(tbuf_size, fw_meta_info->trace_buffer_size);
+	if (tbuf_size < sizeof(struct dmub_debugfs_trace_header) +
+			sizeof(struct dmub_debugfs_trace_entry))
+		return 0;
+
 	max_entries = (tbuf_size - sizeof(struct dmub_debugfs_trace_header)) /
 		      sizeof(struct dmub_debugfs_trace_entry);
 
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index e1cc617eeda5..f56e890d5ad5 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -341,6 +341,12 @@ STATIC_IFN_KUNIT void dm_helpers_construct_old_payload(
 
 	*old_payload = *new_payload;
 
+	if (new_payload->vc_start_slot < 0) {
+		old_payload->time_slots = 0;
+		old_payload->pbn = 0;
+		return;
+	}
+
 	/* Set correct time_slots/PBN of old payload.
 	 * other fields (delete & dsc_enabled) in
 	 * struct drm_dp_mst_atomic_payload are don't care fields
diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 7261317d4c0f..f6eff7b44b74 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -946,12 +946,10 @@ static uint16_t get_fec_overhead_multiplier(struct dc_link *dc_link)
 	return fec_overhead_multiplier_x1000;
 }
 
-static int kbps_to_peak_pbn(int kbps, uint16_t fec_overhead_multiplier_x1000)
+static int kbps_to_peak_pbn(uint32_t kbps, uint16_t fec_overhead_multiplier_x1000)
 {
-	u64 peak_kbps = kbps;
+	u64 peak_kbps = (u64)kbps * 1006 * fec_overhead_multiplier_x1000;
 
-	peak_kbps *= 1006;
-	peak_kbps *= fec_overhead_multiplier_x1000;
 	peak_kbps = div_u64(peak_kbps, 1000 * 1000);
 	return (int) DIV64_U64_ROUND_UP(peak_kbps * 64, (54 * 8 * 1000));
 }
@@ -1085,50 +1083,55 @@ static int increase_dsc_bpp(struct drm_atomic_commit *state,
 		link_timeslots_used = 0;
 
 		for (i = 0; i < count; i++)
-			link_timeslots_used += DIV_ROUND_UP(vars[i + k].pbn, dfixed_trunc(mst_state->pbn_div));
+			link_timeslots_used += DIV_ROUND_UP(dfixed_const(vars[i + k].pbn),
+							    mst_state->pbn_div.full);
 
 		fair_pbn_alloc =
-			(63 - link_timeslots_used) / remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
+			(mst_state->total_avail_slots - link_timeslots_used) /
+			remaining_to_increase * dfixed_trunc(mst_state->pbn_div);
 
 		if (initial_slack[next_index] > fair_pbn_alloc) {
-			vars[next_index].pbn += fair_pbn_alloc;
+			vars[next_index + k].pbn += fair_pbn_alloc;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = bpp_x16_from_pbn(params[next_index], vars[next_index].pbn);
+				vars[next_index + k].bpp_x16 =
+					bpp_x16_from_pbn(params[next_index],
+							 vars[next_index + k].pbn);
 			} else {
-				vars[next_index].pbn -= fair_pbn_alloc;
+				vars[next_index + k].pbn -= fair_pbn_alloc;
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
 		} else {
-			vars[next_index].pbn += initial_slack[next_index];
+			vars[next_index + k].pbn += initial_slack[next_index];
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0)
 				return ret;
 
 			ret = drm_dp_mst_atomic_check(state);
 			if (ret == 0) {
-				vars[next_index].bpp_x16 = params[next_index].bw_range.max_target_bpp_x16;
+				vars[next_index + k].bpp_x16 =
+					params[next_index].bw_range.max_target_bpp_x16;
 			} else {
-				vars[next_index].pbn -= initial_slack[next_index];
+				vars[next_index + k].pbn -= initial_slack[next_index];
 				ret = drm_dp_atomic_find_time_slots(state,
 								    params[next_index].port->mgr,
 								    params[next_index].port,
-								    vars[next_index].pbn);
+								    vars[next_index + k].pbn);
 				if (ret < 0)
 					return ret;
 			}
@@ -1186,31 +1189,32 @@ static int try_disable_dsc(struct drm_atomic_commit *state,
 			break;
 
 		DRM_DEBUG_DRIVER("MST_DSC index #%d, try no compression\n", next_index);
-		var_pbn = vars[next_index].pbn;
-		vars[next_index].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps, fec_overhead_multiplier_x1000);
+		var_pbn = vars[next_index + k].pbn;
+		vars[next_index + k].pbn = kbps_to_peak_pbn(params[next_index].bw_range.stream_kbps,
+							    fec_overhead_multiplier_x1000);
 		ret = drm_dp_atomic_find_time_slots(state,
 						    params[next_index].port->mgr,
 						    params[next_index].port,
-						    vars[next_index].pbn);
+						    vars[next_index + k].pbn);
 		if (ret < 0) {
 			DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 						__func__, __LINE__, next_index, ret);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			return ret;
 		}
 
 		ret = drm_dp_mst_atomic_check(state);
 		if (ret == 0) {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, greedily disable dsc\n", next_index);
-			vars[next_index].dsc_enabled = false;
-			vars[next_index].bpp_x16 = 0;
+			vars[next_index + k].dsc_enabled = false;
+			vars[next_index + k].bpp_x16 = 0;
 		} else {
 			DRM_DEBUG_DRIVER("MST_DSC index #%d, restore optimized pbn value\n", next_index);
-			vars[next_index].pbn = var_pbn;
+			vars[next_index + k].pbn = var_pbn;
 			ret = drm_dp_atomic_find_time_slots(state,
 							    params[next_index].port->mgr,
 							    params[next_index].port,
-							    vars[next_index].pbn);
+							    vars[next_index + k].pbn);
 			if (ret < 0) {
 				DRM_DEBUG_DRIVER("%s:%d MST_DSC index #%d, failed to set pbn to the state, %d\n",
 							__func__, __LINE__, next_index, ret);
@@ -1282,14 +1286,20 @@ static void build_frl_mst_dsc_params(struct amdgpu_dm_connector *aconnector,
 			// with all supported bpp within the range limit
 			params->bw_range.max_target_bpp_x16 = min(stream->timing.dsc_cfg.bits_per_pixel, dsc_policy->max_target_bpp * 16);
 			params->bw_range.min_target_bpp_x16 = min_bpp_x16;
-			params->bw_range.max_kbps = (params->bw_range.max_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
-			params->bw_range.min_kbps = (params->bw_range.min_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
+			params->bw_range.max_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.max_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
+			params->bw_range.min_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.min_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
 		} else if (!stream->sink->dsc_caps.dsc_dec_caps.is_vic_all_bpp &&
 				min_bpp_x16 <= stream->timing.dsc_cfg.bits_per_pixel &&
 				max_bpp_x16 >= stream->timing.dsc_cfg.bits_per_pixel) {
 			// with selected bpp only within the range limit
 			params->bw_range.max_target_bpp_x16 = stream->timing.dsc_cfg.bits_per_pixel;
-			params->bw_range.max_kbps = (params->bw_range.max_target_bpp_x16 * stream->timing.pix_clk_100hz + 159) / 160;
+			params->bw_range.max_kbps =
+				DIV_ROUND_UP_ULL((u64)params->bw_range.max_target_bpp_x16 *
+						 stream->timing.pix_clk_100hz, 160);
 			params->bw_range.min_target_bpp_x16 = params->bw_range.max_target_bpp_x16;
 			params->bw_range.min_kbps = params->bw_range.max_kbps;
 		}
diff --git a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
index 75d39cb26dba..7940c4c7e2df 100644
--- a/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
+++ b/drivers/gpu/drm/amd/display/dc/clk_mgr/dcn315/dcn315_clk_mgr.c
@@ -599,6 +599,29 @@ static void dcn315_enable_pme_wa(struct clk_mgr *clk_mgr_base)
 	dcn315_smu_enable_pme_wa(clk_mgr);
 }
 
+static void dcn315_set_low_power_state(struct clk_mgr *clk_mgr_base)
+{
+	int display_count;
+	struct clk_mgr_internal *clk_mgr = TO_CLK_MGR_INTERNAL(clk_mgr_base);
+	struct dc *dc = clk_mgr_base->ctx->dc;
+	struct dc_state *context = dc->current_state;
+
+	if (clk_mgr_base->clks.pwr_state != DCN_PWR_STATE_LOW_POWER) {
+		display_count = dcn315_get_active_display_cnt_wa(dc, context);
+		/* if we can go lower, go lower */
+		if (display_count == 0) {
+			union display_idle_optimization_u idle_info = { 0 };
+
+			idle_info.idle_info.df_request_disabled = 1;
+			idle_info.idle_info.phy_ref_clk_off = 1;
+			idle_info.idle_info.s0i2_rdy = 1;
+			dcn315_smu_set_display_idle_optimization(clk_mgr, idle_info.data);
+			/* update power state */
+			clk_mgr_base->clks.pwr_state = DCN_PWR_STATE_LOW_POWER;
+		}
+	}
+}
+
 static struct clk_mgr_funcs dcn315_funcs = {
 	.get_dp_ref_clk_frequency = dce12_get_dp_ref_freq_khz,
 	.get_dtb_ref_clk_frequency = dcn31_get_dtb_ref_freq_khz,
@@ -606,7 +629,8 @@ static struct clk_mgr_funcs dcn315_funcs = {
 	.init_clocks = dcn31_init_clocks,
 	.enable_pme_wa = dcn315_enable_pme_wa,
 	.are_clock_states_equal = dcn31_are_clock_states_equal,
-	.notify_wm_ranges = dcn315_notify_wm_ranges
+	.notify_wm_ranges = dcn315_notify_wm_ranges,
+	.set_low_power_state = dcn315_set_low_power_state
 };
 extern struct clk_mgr_funcs dcn3_fpga_funcs;
 
diff --git a/drivers/gpu/drm/amd/pm/amdgpu_pm.c b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
index c0e677328af5..c0edbeac4c6f 100644
--- a/drivers/gpu/drm/amd/pm/amdgpu_pm.c
+++ b/drivers/gpu/drm/amd/pm/amdgpu_pm.c
@@ -3350,44 +3350,51 @@ static ssize_t amdgpu_hwmon_show_vddnb_label(struct device *dev,
 }
 
 static int amdgpu_hwmon_get_power(struct device *dev,
-				  enum amd_pp_sensors sensor)
+				  enum amd_pp_sensors sensor, u32 *val)
 {
 	struct amdgpu_device *adev = dev_get_drvdata(dev);
 	u32 query = 0;
 	int r;
 
+	if (!val)
+		return -EINVAL;
+
 	r = amdgpu_pm_get_sensor_generic(adev, sensor, (void *)&query);
 	if (r)
 		return r;
 
 	/* convert to microwatts */
-	return query * 1000;
+	*val = query * 1000;
+
+	return 0;
 }
 
 static ssize_t amdgpu_hwmon_show_power_avg(struct device *dev,
 					   struct device_attribute *attr,
 					   char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_AVG_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_input(struct device *dev,
 					     struct device_attribute *attr,
 					     char *buf)
 {
-	ssize_t val;
+	u32 val;
+	int r;
 
-	val = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER);
-	if (val < 0)
-		return val;
+	r = amdgpu_hwmon_get_power(dev, AMDGPU_PP_SENSOR_GPU_INPUT_POWER, &val);
+	if (r)
+		return r;
 
-	return sysfs_emit(buf, "%zd\n", val);
+	return sysfs_emit(buf, "%u\n", val);
 }
 
 static ssize_t amdgpu_hwmon_show_power_cap_generic(struct device *dev,
diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
index f8ca5eb9adc6..0ae235a37802 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu11/navi10_ppt.c
@@ -470,6 +470,60 @@ static int navi10_store_powerplay_table(struct smu_context *smu)
 	return 0;
 }
 
+static bool navi14_needs_trained_uclk(struct amdgpu_device *adev)
+{
+	struct pci_dev *pdev = adev->pdev;
+
+	return pdev->vendor == PCI_VENDOR_ID_ATI &&
+		pdev->device == 0x7340 &&
+		pdev->subsystem_vendor == PCI_VENDOR_ID_APPLE &&
+		(pdev->subsystem_device == 0x020f ||
+		 pdev->subsystem_device == 0x0210);
+}
+
+/*
+ * The pptable of these boards lists other UCLK levels than the VBIOS trained
+ * the UMC p-state sets at, and the SMU hangs switching into such a level.
+ */
+static void navi14_use_trained_uclk_levels(struct smu_context *smu)
+{
+	struct amdgpu_device *adev = smu->adev;
+	PPTable_t *pptable = smu->smu_table.driver_pptable;
+	struct atom_umc_info_v3_3 *umc_info;
+	uint16_t trained[NUM_UCLK_DPM_LEVELS];
+	uint16_t size;
+	uint8_t frev, crev;
+	int index, i;
+
+	if (!navi14_needs_trained_uclk(adev) ||
+	    pptable->DpmDescriptor[PPCLK_UCLK].NumDiscreteLevels != NUM_UCLK_DPM_LEVELS)
+		return;
+
+	index = get_index_into_master_table(atom_master_list_of_data_tables_v2_1,
+					    umc_info);
+	if (amdgpu_atombios_get_data_table(adev, index, &size, &frev, &crev,
+					   (uint8_t **)&umc_info) ||
+	    frev != 3 || crev != 3 || size < sizeof(*umc_info))
+		return;
+
+	for (i = 0; i < NUM_UCLK_DPM_LEVELS; i++) {
+		trained[i] = le32_to_cpu(umc_info->pstate_uclk_10khz[MAX_UCLK_DPM_LEVEL - i]) / 100;
+		if (!trained[i] || (i && trained[i] <= trained[i - 1]))
+			return;
+	}
+
+	for (i = 0; i < NUM_UCLK_DPM_LEVELS; i++) {
+		if (pptable->FreqTableUclk[i] == trained[i])
+			continue;
+		dev_info(adev->dev, "UCLK level %d: %u MHz -> %u MHz, as trained by the VBIOS\n",
+			 i, pptable->FreqTableUclk[i], trained[i]);
+		pptable->FreqTableUclk[i] = trained[i];
+	}
+
+	pptable->DcModeMaxFreq[PPCLK_UCLK] = min(pptable->DcModeMaxFreq[PPCLK_UCLK],
+						 trained[MAX_UCLK_DPM_LEVEL]);
+}
+
 static int navi10_setup_pptable(struct smu_context *smu)
 {
 	int ret = 0;
@@ -482,6 +536,8 @@ static int navi10_setup_pptable(struct smu_context *smu)
 	if (ret)
 		return ret;
 
+	navi14_use_trained_uclk_levels(smu);
+
 	ret = navi10_append_powerplay_table(smu);
 	if (ret)
 		return ret;
diff --git a/drivers/gpu/drm/bridge/ite-it66121.c b/drivers/gpu/drm/bridge/ite-it66121.c
index 51fc68ffdf8f..b403ebd0f634 100644
--- a/drivers/gpu/drm/bridge/ite-it66121.c
+++ b/drivers/gpu/drm/bridge/ite-it66121.c
@@ -356,6 +356,8 @@ static void it66121_hw_reset(struct it66121_ctx *ctx)
 	gpiod_set_value(ctx->gpio_reset, 1);
 	msleep(20);
 	gpiod_set_value(ctx->gpio_reset, 0);
+	/* Post-reset delay not specified, value found by testing */
+	msleep(20);
 }
 
 static inline int it66121_preamble_ddc(struct it66121_ctx *ctx)
diff --git a/drivers/gpu/drm/drm_edid.c b/drivers/gpu/drm/drm_edid.c
index 85d1b4e84976..2b620c197346 100644
--- a/drivers/gpu/drm/drm_edid.c
+++ b/drivers/gpu/drm/drm_edid.c
@@ -578,7 +578,7 @@ static const struct drm_display_mode drm_dmt_modes[] = {
 	/* 0x52 - 1920x1080@60Hz */
 	{ DRM_MODE("1920x1080", DRM_MODE_TYPE_DRIVER, 148500, 1920, 2008,
 		   2052, 2200, 0, 1080, 1084, 1089, 1125, 0,
-		   DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC) },
+		   DRM_MODE_FLAG_PHSYNC | DRM_MODE_FLAG_PVSYNC) },
 	/* 0x44 - 1920x1200@60Hz RB */
 	{ DRM_MODE("1920x1200", DRM_MODE_TYPE_DRIVER, 154000, 1920, 1968,
 		   2000, 2080, 0, 1200, 1203, 1209, 1235, 0,
diff --git a/drivers/gpu/drm/drm_vblank.c b/drivers/gpu/drm/drm_vblank.c
index 8cc8d018d353..111cdc6f1816 100644
--- a/drivers/gpu/drm/drm_vblank.c
+++ b/drivers/gpu/drm/drm_vblank.c
@@ -1303,7 +1303,9 @@ EXPORT_SYMBOL(drm_crtc_vblank_put);
  *
  * This waits for one vblank to pass on @crtc, using the irq driver interfaces.
  * It is a failure to call this when the vblank irq for @crtc is disabled, e.g.
- * due to lack of driver support or because the crtc is off.
+ * due to lack of driver support or because the crtc is off. The wait terminates
+ * early with an error if drm_crtc_vblank_off() disables the vblank irq before
+ * a vblank passes.
  *
  * Returns: 0 on success, negative error on failures.
  */
@@ -1323,14 +1325,22 @@ int drm_crtc_wait_one_vblank(struct drm_crtc *crtc)
 	last = drm_vblank_count(dev, pipe);
 
 	ret = wait_event_timeout(vblank->queue,
-				 last != drm_vblank_count(dev, pipe),
+				 last != drm_vblank_count(dev, pipe) ||
+				 !READ_ONCE(vblank->enabled),
 				 msecs_to_jiffies(1000));
 
 	drm_WARN(dev, ret == 0, "vblank wait timed out on crtc %i\n", pipe);
 
+	if (!ret)
+		ret = -ETIMEDOUT;
+	else if (last == drm_vblank_count(dev, pipe))
+		ret = -EINVAL; /* drm_crtc_vblank_off() ended the wait */
+	else
+		ret = 0;
+
 	drm_vblank_put(dev, pipe);
 
-	return ret ? 0 : -ETIMEDOUT;
+	return ret;
 }
 EXPORT_SYMBOL(drm_crtc_wait_one_vblank);
 
diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/exynos_dp.c
index e1c9e2946b8a..aae19cc99287 100644
--- a/drivers/gpu/drm/exynos/exynos_dp.c
+++ b/drivers/gpu/drm/exynos/exynos_dp.c
@@ -33,8 +33,6 @@
 
 #include "exynos_drm_crtc.h"
 
-#define to_dp(nm)	container_of(nm, struct exynos_dp_device, nm)
-
 struct exynos_dp_device {
 	struct drm_encoder         encoder;
 	struct drm_device          *drm_dev;
@@ -44,39 +42,20 @@ struct exynos_dp_device {
 	struct analogix_dp_plat_data plat_data;
 };
 
-static int exynos_dp_crtc_clock_enable(struct analogix_dp_plat_data *plat_data,
-				bool enable)
-{
-	struct exynos_dp_device *dp = to_dp(plat_data);
-	struct drm_encoder *encoder = &dp->encoder;
-
-	if (!encoder->crtc)
-		return -EPERM;
-
-	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), enable);
-
-	return 0;
-}
-
-static int exynos_dp_poweron(struct analogix_dp_plat_data *plat_data)
-{
-	return exynos_dp_crtc_clock_enable(plat_data, true);
-}
-
-static int exynos_dp_poweroff(struct analogix_dp_plat_data *plat_data)
-{
-	return exynos_dp_crtc_clock_enable(plat_data, false);
-}
-
 static void exynos_dp_mode_set(struct drm_encoder *encoder,
 			       struct drm_display_mode *mode,
 			       struct drm_display_mode *adjusted_mode)
 {
 }
 
-static void exynos_dp_nop(struct drm_encoder *encoder)
+static void exynos_dp_enable(struct drm_encoder *encoder)
+{
+	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), true);
+}
+
+static void exynos_dp_disable(struct drm_encoder *encoder)
 {
-	/* do nothing */
+	exynos_drm_pipe_clk_enable(to_exynos_crtc(encoder->crtc), false);
 }
 
 static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
@@ -85,8 +64,8 @@ static const struct drm_encoder_funcs exynos_dp_encoder_funcs = {
 
 static const struct drm_encoder_helper_funcs exynos_dp_encoder_helper_funcs = {
 	.mode_set = exynos_dp_mode_set,
-	.enable = exynos_dp_nop,
-	.disable = exynos_dp_nop,
+	.enable = exynos_dp_enable,
+	.disable = exynos_dp_disable,
 };
 
 static int exynos_dp_bind(struct device *dev, struct device *master, void *data)
@@ -185,8 +164,6 @@ static int exynos_dp_probe(struct platform_device *pdev)
 
 	/* The remote port can be either a panel or a bridge */
 	dp->plat_data.dev_type = EXYNOS_DP;
-	dp->plat_data.power_on = exynos_dp_poweron;
-	dp->plat_data.power_off = exynos_dp_poweroff;
 	dp->plat_data.ops = &exynos_dp_ops;
 
 out:
diff --git a/drivers/gpu/drm/exynos/exynos_drm_dpi.c b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
index 0683236aa5df..804b3fa176d1 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -174,12 +174,15 @@ static int exynos_dpi_parse_dt(struct exynos_dpi *ctx)
 		of_node_put(np);
 
 		vm = devm_kzalloc(dev, sizeof(*ctx->vm), GFP_KERNEL);
-		if (!vm)
+		if (!vm) {
+			of_node_put(ctx->panel_node);
 			return -ENOMEM;
+		}
 
 		ret = of_get_videomode(dn, vm, 0);
 		if (ret < 0) {
 			devm_kfree(dev, vm);
+			of_node_put(ctx->panel_node);
 			return ret;
 		}
 
@@ -242,6 +245,8 @@ struct drm_encoder *exynos_dpi_probe(struct device *dev)
 
 	if (ctx->panel_node) {
 		ctx->panel = of_drm_find_panel(ctx->panel_node);
+		of_node_put(ctx->panel_node);
+		ctx->panel_node = NULL;
 		if (IS_ERR(ctx->panel))
 			return ERR_CAST(ctx->panel);
 	}
diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 695d3515d421..fc784341f403 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1049,12 +1049,18 @@ static void fimd_dp_clock_enable(struct exynos_drm_clk *clk, bool enable)
 	struct fimd_context *ctx = container_of(clk, struct fimd_context,
 						dp_clk);
 	u32 val = enable ? DP_MIE_CLK_DP_ENABLE : DP_MIE_CLK_DISABLE;
+	int ret;
 
 	if (enable == ctx->dp_clk_enabled)
 		return;
 
-	if (enable)
-		pm_runtime_resume_and_get(ctx->dev);
+	if (enable) {
+		ret = pm_runtime_resume_and_get(ctx->dev);
+		if (ret < 0) {
+			dev_warn(ctx->dev, "failed to enable FIMD device: %d\n", ret);
+			return;
+		}
+	}
 
 	ctx->dp_clk_enabled = enable;
 	writel(val, ctx->regs + DP_MIE_CLKCON);
diff --git a/drivers/gpu/drm/exynos/exynos_drm_gem.c b/drivers/gpu/drm/exynos/exynos_drm_gem.c
index 0208c9259572..acb8def747de 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_gem.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_gem.c
@@ -80,7 +80,7 @@ static void exynos_drm_free_buf(struct exynos_drm_gem *exynos_gem)
 		return;
 	}
 
-	DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(0x%pad), size(0x%zx)\n",
+	DRM_DEV_DEBUG_KMS(dev->dev, "dma_addr(%pad), size(0x%zx)\n",
 			  &exynos_gem->dma_addr, exynos_gem->base.size);
 
 	dma_free_attrs(drm_dev_dma_dev(dev), exynos_gem->base.size, exynos_gem->cookie,
diff --git a/drivers/gpu/drm/exynos/exynos_drm_plane.c b/drivers/gpu/drm/exynos/exynos_drm_plane.c
index 5c04ef87e400..62aaf68f8a1f 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_plane.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_plane.c
@@ -242,6 +242,13 @@ static int exynos_plane_atomic_check(struct drm_plane *plane,
 	if (!new_plane_state->crtc || !new_plane_state->fb)
 		return 0;
 
+	/*
+	 * A zero destination width/height divides by zero in
+	 * exynos_plane_mode_set(); the DRM core only bounds these from above.
+	 */
+	if (!new_plane_state->crtc_w || !new_plane_state->crtc_h)
+		return -EINVAL;
+
 	/* translate state into exynos_state */
 	exynos_plane_mode_set(exynos_state);
 
diff --git a/drivers/gpu/drm/exynos/exynos_drm_scaler.c b/drivers/gpu/drm/exynos/exynos_drm_scaler.c
index c8a1b6b0a29c..dc8189685945 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_scaler.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_scaler.c
@@ -372,8 +372,10 @@ static int scaler_commit(struct exynos_drm_ipp *ipp,
 	if (ret < 0)
 		return ret;
 
-	if (scaler_reset(scaler))
+	if (scaler_reset(scaler)) {
+		pm_runtime_put(scaler->dev);
 		return -EIO;
+	}
 
 	scaler->task = task;
 
diff --git a/drivers/gpu/drm/exynos/exynos_hdmi.c b/drivers/gpu/drm/exynos/exynos_hdmi.c
index 1db93ed5873d..dc6d584e0115 100644
--- a/drivers/gpu/drm/exynos/exynos_hdmi.c
+++ b/drivers/gpu/drm/exynos/exynos_hdmi.c
@@ -893,8 +893,10 @@ static int hdmi_get_modes(struct drm_connector *connector)
 	drm_edid = drm_edid_read_ddc(connector, hdata->ddc_adpt);
 
 	ret = drm_edid_connector_update(connector, drm_edid);
-	if (ret)
+	if (ret) {
+		drm_edid_free(drm_edid);
 		return 0;
+	}
 
 	cec_notifier_set_phys_addr(hdata->notifier, info->source_physical_address);
 
diff --git a/drivers/gpu/drm/hyperv/hyperv_drm_modeset.c b/drivers/gpu/drm/hyperv/hyperv_drm_modeset.c
index 1855749c1e41..317f3e89358d 100644
--- a/drivers/gpu/drm/hyperv/hyperv_drm_modeset.c
+++ b/drivers/gpu/drm/hyperv/hyperv_drm_modeset.c
@@ -303,6 +303,29 @@ static const struct drm_mode_config_funcs hv_drm_mode_config_funcs = {
 	.atomic_commit = drm_atomic_helper_commit,
 };
 
+/*
+ * Like drm_atomic_helper_commit_tail(), but wait for the commit's vblank
+ * events rather than for the vblank counter to advance. The host can delay
+ * the vblank timer for longer than drm_atomic_helper_wait_for_vblanks()
+ * waits before warning.
+ */
+static void hv_drm_atomic_commit_tail(struct drm_atomic_commit *state)
+{
+	struct drm_device *dev = state->dev;
+
+	drm_atomic_helper_commit_modeset_disables(dev, state);
+	drm_atomic_helper_commit_planes(dev, state, 0);
+	drm_atomic_helper_commit_modeset_enables(dev, state);
+	drm_atomic_helper_fake_vblank(state);
+	drm_atomic_helper_commit_hw_done(state);
+	drm_atomic_helper_wait_for_flip_done(dev, state);
+	drm_atomic_helper_cleanup_planes(dev, state);
+}
+
+static const struct drm_mode_config_helper_funcs hv_drm_mode_config_helper_funcs = {
+	.atomic_commit_tail = hv_drm_atomic_commit_tail,
+};
+
 int hv_drm_mode_config_init(struct hv_drm_device *hv)
 {
 	struct drm_device *dev = &hv->dev;
@@ -323,6 +346,7 @@ int hv_drm_mode_config_init(struct hv_drm_device *hv)
 	dev->mode_config.prefer_shadow = 0;
 
 	dev->mode_config.funcs = &hv_drm_mode_config_funcs;
+	dev->mode_config.helper_private = &hv_drm_mode_config_helper_funcs;
 
 	ret = hv_drm_pipe_init(hv);
 	if (ret) {
diff --git a/drivers/gpu/drm/i915/display/skl_scaler.c b/drivers/gpu/drm/i915/display/skl_scaler.c
index 7994b983d509..7e65c4fffbc0 100644
--- a/drivers/gpu/drm/i915/display/skl_scaler.c
+++ b/drivers/gpu/drm/i915/display/skl_scaler.c
@@ -145,7 +145,7 @@ skl_scaler_mode_valid(struct intel_display *display,
 
 	if (num_joined_pipes < 2 && output_format == INTEL_OUTPUT_FORMAT_YCBCR420) {
 		skl_scaler_max_src_size(display, &max_w, &max_h);
-		if (mode->hdisplay > max_h)
+		if (mode->hdisplay > max_w)
 			return MODE_NO_420;
 	}
 
diff --git a/drivers/gpu/drm/i915/i915_perf.c b/drivers/gpu/drm/i915/i915_perf.c
index 19b82427aa41..abda7b1c4956 100644
--- a/drivers/gpu/drm/i915/i915_perf.c
+++ b/drivers/gpu/drm/i915/i915_perf.c
@@ -3900,15 +3900,25 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
 	if (param->flags & I915_PERF_FLAG_FD_NONBLOCK)
 		f_flags |= O_NONBLOCK;
 
+	/*
+	 * Enable the stream before installing the fd. Once the fd is visible
+	 * to userspace, file operations can run concurrently with this thread
+	 * and they only take stream->lock, which is not held here. In
+	 * particular, an I915_PERF_IOCTL_DISABLE racing with the middle of
+	 * i915_perf_enable_locked() could clear stream->enabled and cancel a
+	 * poll timer that has not been started yet, leaving the stream with
+	 * enabled == false and the timer armed. Nothing would then cancel that
+	 * timer before the stream is freed on release.
+	 */
+	if (!(param->flags & I915_PERF_FLAG_DISABLED))
+		i915_perf_enable_locked(stream);
+
 	stream_fd = anon_inode_getfd("[i915_perf]", &fops, stream, f_flags);
 	if (stream_fd < 0) {
 		ret = stream_fd;
-		goto err_flags;
+		goto err_enable;
 	}
 
-	if (!(param->flags & I915_PERF_FLAG_DISABLED))
-		i915_perf_enable_locked(stream);
-
 	/* Take a reference on the driver that will be kept with stream_fd
 	 * until its release.
 	 */
@@ -3916,6 +3926,8 @@ i915_perf_open_ioctl_locked(struct i915_perf *perf,
 
 	return stream_fd;
 
+err_enable:
+	i915_perf_disable_locked(stream);
 err_flags:
 	if (stream->ops->destroy)
 		stream->ops->destroy(stream);
@@ -4716,7 +4728,7 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
 		drm_dbg(&perf->i915->drm,
 			"Failed to create sysfs entry for OA config\n");
 		err = oa_config->id;
-		goto sysfs_err;
+		goto remove_sysfs;
 	}
 	id = oa_config->id;
 
@@ -4726,6 +4738,8 @@ int i915_perf_add_config_ioctl(struct drm_device *dev, void *data,
 
 	return id;
 
+remove_sysfs:
+	sysfs_remove_group(perf->metrics_kobj, &oa_config->sysfs_metric);
 sysfs_err:
 	mutex_unlock(&perf->metrics_lock);
 reg_err:
diff --git a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
index 1a891bd33fa3..f534429d4e4b 100644
--- a/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
+++ b/drivers/gpu/drm/nouveau/include/nvhw/ref/gh100/pri_nv_xal_ep.h
@@ -5,6 +5,15 @@
 #ifndef __gh100_pri_nv_xal_ep_h__
 #define __gh100_pri_nv_xal_ep_h__
 
+#define NV_XAL_EP_UFLUSH_FB_FLUSH                                              0x0010f800
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN                                              30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED                                    0x0010f804
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_TOKEN                                    30:0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS                                  31:31
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_IDLE                               0x0
+#define NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED_STATUS_BUSY                               0x1
+#define NV_XAL_EP_MEMOP_MAX_OUTSTANDING                                               140
+
 #define NV_XAL_EP_BAR0_WINDOW_BASE_SHIFT                                         0x000010
 #define NV_XAL_EP_BAR0_WINDOW_BASE                                                   21:0
 #define NV_XAL_EP_BAR0_WINDOW                                                  0x0010fd40
diff --git a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
index 874a5080ba06..cc55cd4f25b4 100644
--- a/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
+++ b/drivers/gpu/drm/nouveau/include/nvkm/subdev/bar.h
@@ -34,4 +34,6 @@ int gk20a_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct
 int gm107_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int gm20b_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
 int tu102_bar_new(struct nvkm_device *, enum nvkm_subdev_type, int inst, struct nvkm_bar **);
+int gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type,
+		  int inst, struct nvkm_bar **pbar);
 #endif
diff --git a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
index a2ed8c4fe52a..582284ea67eb 100644
--- a/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
+++ b/drivers/gpu/drm/nouveau/nvkm/engine/device/base.c
@@ -2686,7 +2686,7 @@ nv177_chipset = {
 static const struct nvkm_device_chip
 nv180_chipset = {
 	.name = "GH100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fault    = { 0x00000001, tu102_fault_new },
 	.fb       = { 0x00000001, gh100_fb_new },
 	.fsp      = { 0x00000001, gh100_fsp_new },
@@ -2807,7 +2807,7 @@ nv197_chipset = {
 static const struct nvkm_device_chip
 nv1a0_chipset = {
 	.name = "GB100",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2822,7 +2822,7 @@ nv1a0_chipset = {
 static const struct nvkm_device_chip
 nv1a2_chipset = {
 	.name = "GB102",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb100_fb_new },
 	.fsp      = { 0x00000001, gb100_fsp_new },
 	.gsp      = { 0x00000001, gb100_gsp_new },
@@ -2837,7 +2837,7 @@ nv1a2_chipset = {
 static const struct nvkm_device_chip
 nv1b2_chipset = {
 	.name = "GB202",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2853,7 +2853,7 @@ nv1b2_chipset = {
 static const struct nvkm_device_chip
 nv1b3_chipset = {
 	.name = "GB203",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2869,7 +2869,7 @@ nv1b3_chipset = {
 static const struct nvkm_device_chip
 nv1b5_chipset = {
 	.name = "GB205",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2885,7 +2885,7 @@ nv1b5_chipset = {
 static const struct nvkm_device_chip
 nv1b6_chipset = {
 	.name = "GB206",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
@@ -2901,7 +2901,7 @@ nv1b6_chipset = {
 static const struct nvkm_device_chip
 nv1b7_chipset = {
 	.name = "GB207",
-	.bar      = { 0x00000001, tu102_bar_new },
+	.bar      = { 0x00000001, gh100_bar_new },
 	.fb       = { 0x00000001, gb202_fb_new },
 	.fsp      = { 0x00000001, gb202_fsp_new },
 	.gsp      = { 0x00000001, gb202_gsp_new },
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
index 8faee3317a74..01b3f29ebad2 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/Kbuild
@@ -7,3 +7,4 @@ nvkm-y += nvkm/subdev/bar/gk20a.o
 nvkm-y += nvkm/subdev/bar/gm107.o
 nvkm-y += nvkm/subdev/bar/gm20b.o
 nvkm-y += nvkm/subdev/bar/tu102.o
+nvkm-y += nvkm/subdev/bar/gh100.o
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
new file mode 100644
index 000000000000..6d02772e9947
--- /dev/null
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c
@@ -0,0 +1,64 @@
+// SPDX-License-Identifier: MIT
+/*
+ * Copyright 2026 Valve Corp.
+ */
+#include "gf100.h"
+
+#include <nvhw/drf.h>
+#include <nvhw/ref/gh100/pri_nv_xal_ep.h>
+#include <subdev/gsp.h>
+#include <subdev/timer.h>
+
+static bool
+check_completed_token(struct nvkm_device *device, u32 start_token)
+{
+	u32 v = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH_COMPLETED);
+	u32 completed_token;
+
+	completed_token = NVVAL_GET(v, NV_XAL_EP_UFLUSH, FB_FLUSH_COMPLETED, TOKEN);
+
+	/* Token advanced past ours - our flush is done regardless of BUSY. */
+	if (((start_token - completed_token) &
+	     DRF_MASK(NV_XAL_EP_UFLUSH_FB_FLUSH_TOKEN)) >
+	    NV_XAL_EP_MEMOP_MAX_OUTSTANDING)
+		return true;
+
+	if (NVDEF_TEST(v, NV_XAL_EP_UFLUSH, FB_FLUSH_COMPLETED, STATUS, ==, BUSY))
+		return false;
+
+	return true;
+}
+
+static void
+gh100_bar_flush(struct nvkm_bar *bar)
+{
+	struct nvkm_device *device = bar->subdev.device;
+	u32 start_token;
+
+	start_token = nvkm_rd32(device, NV_XAL_EP_UFLUSH_FB_FLUSH);
+	start_token = NVVAL_GET(start_token, NV_XAL_EP_UFLUSH, FB_FLUSH, TOKEN);
+
+	nvkm_msec(device, 2000,
+		if (check_completed_token(device, start_token))
+			break;
+	);
+}
+
+static const struct nvkm_bar_func
+gh100_bar = {
+	.dtor = gf100_bar_dtor,
+	.oneinit = gf100_bar_oneinit,
+	.bar1.vmm = gf100_bar_bar1_vmm,
+	.bar2.vmm = gf100_bar_bar2_vmm,
+	.flush = gh100_bar_flush,
+};
+
+int
+gh100_bar_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
+	      struct nvkm_bar **pbar)
+{
+	if (!nvkm_gsp_rm(device->gsp))
+		return -ENODEV;
+
+	return r535_bar_new_(&gh100_bar, device, type, inst, pbar);
+}
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
index 5774bfa8d96d..b1ef4617699a 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/bar/priv.h
@@ -24,6 +24,7 @@ struct nvkm_bar_func {
 	} bar1, bar2;
 
 	void (*flush)(struct nvkm_bar *);
+	void (*hw_flush)(struct nvkm_bar *bar);
 };
 
 void nv50_bar_bar1_fini(struct nvkm_bar *);
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
index 9b907d9e80af..a2ade31f055d 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -35,14 +35,19 @@
 static void
 r535_bar_flush(struct nvkm_bar *bar)
 {
-	/* Use NV_PFLUSH in resume path - needed on R570 to flush writes before
-	 * BAR2 page tables have been restored.
+	/* Use the hardware PRI flush in resume path - needed on R570 to flush
+	 * writes before BAR2 page tables have been restored.
 	 */
 	if (unlikely(!bar->bar2)) {
-		g84_bar_flush(bar);
+		if (bar->func->hw_flush)
+			bar->func->hw_flush(bar);
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 
@@ -205,6 +210,7 @@ r535_bar_new_(const struct nvkm_bar_func *hw, struct nvkm_device *device,
 	rm->bar2.wait = r535_bar_bar2_wait;
 	rm->bar2.vmm = hw->bar2.vmm;
 	rm->flush = r535_bar_flush;
+	rm->hw_flush = hw->flush;
 
 	ret = gf100_bar_new_(rm, device, type, inst, &bar);
 	if (ret) {
diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
index 190c082b12c8..ac1e612d1ae1 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c
@@ -704,6 +704,9 @@ nvkm_vmm_ptes_unmap(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page,
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	mutex_lock(&vmm->mutex.map);
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap", false, pfn,
 		      NULL, NULL, NULL,
@@ -765,6 +768,9 @@ __nvkm_vmm_ptes_unmap_put(struct nvkm_vmm *vmm, const struct nvkm_vmm_page *page
 {
 	const struct nvkm_vmm_desc_func *func = page->desc->func;
 
+	if (vmm->bootstrapped && (page->type & NVKM_VMM_PAGE_SPARSE))
+		sparse = true;
+
 	nvkm_vmm_iter(vmm, page, addr, size, "unmap + unref",
 		      false, pfn, nvkm_vmm_unref_ptes, NULL, NULL,
 		      sparse ? func->sparse : func->invalid ? func->invalid :
@@ -1948,13 +1954,19 @@ nvkm_vmm_boot(struct nvkm_vmm *vmm)
 	while (page[1].shift)
 		page++;
 
-	ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	if (page->type & NVKM_VMM_PAGE_SPARSE) {
+		mutex_lock(&vmm->mutex.ref);
+		ret = nvkm_vmm_ptes_sparse_get(vmm, page, vmm->start, limit);
+		mutex_unlock(&vmm->mutex.ref);
+	} else {
+		ret = nvkm_vmm_ptes_get(vmm, page, vmm->start, limit);
+	}
 	if (ret)
 		return ret;
 
+	vmm->bootstrapped = true;
 	nvkm_vmm_iter(vmm, page, vmm->start, limit, "bootstrap", false, false,
 		      nvkm_vmm_boot_ptes, NULL, NULL, NULL);
-	vmm->bootstrapped = true;
 	return 0;
 }
 
diff --git a/drivers/gpu/drm/vkms/vkms_formats.c b/drivers/gpu/drm/vkms/vkms_formats.c
index 4d5fcaeb82c5..26061db5319c 100644
--- a/drivers/gpu/drm/vkms/vkms_formats.c
+++ b/drivers/gpu/drm/vkms/vkms_formats.c
@@ -32,7 +32,7 @@
  * With this function, the caller just have to extract the correct pixel from the block.
  */
 static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x, int y,
-				 int plane_index, int *offset, int *rem_x, int *rem_y)
+				 int plane_index, size_t *offset, int *rem_x, int *rem_y)
 {
 	struct drm_framebuffer *fb = frame_info->fb;
 	const struct drm_format_info *format = frame_info->fb->format;
@@ -45,8 +45,8 @@ static void packed_pixels_offset(const struct vkms_frame_info *frame_info, int x
 
 	int block_x = x / drm_format_info_block_width(format, plane_index);
 	int block_y = y / drm_format_info_block_height(format, plane_index);
-	int block_pitch = fb->pitches[plane_index] * drm_format_info_block_height(format,
-										  plane_index);
+	size_t block_pitch = (size_t)fb->pitches[plane_index] *
+			     drm_format_info_block_height(format, plane_index);
 	*rem_x = x % drm_format_info_block_width(format, plane_index);
 	*rem_y = y % drm_format_info_block_height(format, plane_index);
 	*offset = fb->offsets[plane_index] +
@@ -75,7 +75,7 @@ static void packed_pixels_addr(const struct vkms_frame_info *frame_info,
 			       int x, int y, int plane_index, u8 **addr, int *rem_x,
 			       int *rem_y)
 {
-	int offset;
+	size_t offset;
 
 	packed_pixels_offset(frame_info, x, y, plane_index, &offset, rem_x, rem_y);
 	*addr = (u8 *)frame_info->map[0].vaddr + offset;
@@ -128,7 +128,8 @@ static int get_block_step_bytes(struct drm_framebuffer *fb, enum pixel_read_dire
 static void packed_pixels_addr_1x1(const struct vkms_frame_info *frame_info,
 				   int x, int y, int plane_index, u8 **addr)
 {
-	int offset, rem_x, rem_y;
+	size_t offset;
+	int rem_x, rem_y;
 
 	WARN_ONCE(drm_format_info_block_width(frame_info->fb->format,
 					      plane_index) != 1,
diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
index d713c7de846b..b0d8f6fb5ed5 100644
--- a/drivers/gpu/drm/xe/xe_guc_log.c
+++ b/drivers/gpu/drm/xe/xe_guc_log.c
@@ -7,6 +7,8 @@
 
 #include <linux/error-injection.h>
 
+#include <linux/mmzone.h>
+#include <linux/string.h>
 #include <linux/utsname.h>
 #include <drm/drm_managed.h>
 
@@ -22,8 +24,6 @@
 #include "xe_mmio.h"
 #include "xe_module.h"
 
-#define GUC_LOG_CHUNK_SIZE			SZ_2M
-
 /* Magic keys define */
 #define GUC_LFD_DRIVER_KEY_STREAMING		0x8086AAAA474C5346
 #define GUC_LFD_LOG_BUFFER_MARKER_2		0xDEADFEED
@@ -42,6 +42,13 @@
 #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
 #define GUC_LOG_BUFFER_INIT_CONFIG		3
 
+/* Keep under PAGE_ALLOC_COSTLY_ORDER to improve reliability of guc log capture
+ * under memory fragmentation and near-OOM.
+ */
+#define GUC_LOG_CHUNK_SIZE			SZ_16K
+static_assert(GUC_LOG_CHUNK_SIZE >= GUC_LOG_BUFFER_STATE_HEADER_LENGTH);
+static_assert(GUC_LOG_CHUNK_SIZE < (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER));
+
 struct guc_log_buffer_entry_list {
 	u32 offset;
 	u32 rd_ptr;
@@ -113,11 +120,12 @@ log_to_xe(struct xe_guc_log *log)
 
 static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *log, bool atomic)
 {
+	gfp_t gfp = atomic ? GFP_ATOMIC : (GFP_KERNEL | __GFP_RETRY_MAYFAIL);
 	struct xe_guc_log_snapshot *snapshot;
 	size_t remain;
 	int i;
 
-	snapshot = kzalloc_obj(*snapshot, atomic ? GFP_ATOMIC : GFP_KERNEL);
+	snapshot = kzalloc_obj(*snapshot, gfp);
 	if (!snapshot)
 		return NULL;
 
@@ -130,7 +138,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
 	snapshot->num_chunks = DIV_ROUND_UP(snapshot->size, GUC_LOG_CHUNK_SIZE);
 
 	snapshot->copy = kzalloc_objs(*snapshot->copy, snapshot->num_chunks,
-				      atomic ? GFP_ATOMIC : GFP_KERNEL);
+				      gfp);
 	if (!snapshot->copy)
 		goto fail_snap;
 
@@ -138,7 +146,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
 	for (i = 0; i < snapshot->num_chunks; i++) {
 		size_t size = min(GUC_LOG_CHUNK_SIZE, remain);
 
-		snapshot->copy[i] = kmalloc(size, atomic ? GFP_ATOMIC : GFP_KERNEL);
+		snapshot->copy[i] = kmalloc(size, gfp);
 		if (!snapshot->copy[i])
 			goto fail_copy;
 		remain -= size;
@@ -499,47 +507,54 @@ xe_guc_log_add_log_event(struct drm_printer *p, struct xe_guc_log_snapshot *snap
 	return size;
 }
 
+static bool
+xe_guc_log_has_nonzero(struct xe_guc_log_snapshot *snapshot, size_t offset,
+		       size_t buf_size)
+{
+	size_t chunk_from = offset % GUC_LOG_CHUNK_SIZE;
+	u32 chunk_id = offset / GUC_LOG_CHUNK_SIZE;
+	size_t remain = buf_size;
+
+	while (remain) {
+		size_t len = min(GUC_LOG_CHUNK_SIZE - chunk_from, remain);
+
+		if (memchr_inv(snapshot->copy[chunk_id] + chunk_from, 0, len))
+			return true;
+
+		remain -= len;
+		chunk_id++;
+		chunk_from = 0;
+	}
+
+	return false;
+}
+
 static int
 xe_guc_log_add_crash_dump(struct drm_printer *p, struct xe_guc_log_snapshot *snapshot,
 			  struct guc_lic_save *config)
 {
 	struct guc_log_buffer_entry_list *entry;
-	int chunk_from, chunk_id;
-	int from, to, i;
-	size_t size = 0;
-	u32 *buf32;
+	struct guc_lfd_data lfd;
+	size_t size;
 
 	entry = &config->entry[GUC_LOG_TYPE_CRASH_DUMP];
 
-	/* Skip zero sized crash dump */
-	if (!entry->buf_size)
+	/* Skip zero sized or all-zero crash dump */
+	if (!entry->buf_size ||
+	    !xe_guc_log_has_nonzero(snapshot, entry->offset, entry->buf_size))
 		return 0;
 
-	/* Check if crash dump section are all zero */
-	from = entry->offset;
-	to = entry->offset + entry->buf_size;
-	chunk_from = from % GUC_LOG_CHUNK_SIZE;
-	chunk_id = from / GUC_LOG_CHUNK_SIZE;
-	buf32 = snapshot->copy[chunk_id] + chunk_from;
-
-	for (i = 0; i < entry->buf_size / sizeof(u32); i++)
-		if (buf32[i])
-			break;
-
-	/* Buffer has non-zero data? */
-	if (i < entry->buf_size / sizeof(u32)) {
-		struct guc_lfd_data lfd;
+	size = xe_guc_log_add_lfd_header(&lfd);
+	lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
+	/* Calculate data length */
+	lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
+	/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
+	lfd_output_binary(p, (char *)&lfd, size);
 
-		size = xe_guc_log_add_lfd_header(&lfd);
-		lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
-		/* Calculate data length */
-		lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
-		/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
-		lfd_output_binary(p, (char *)&lfd, size);
+	/* rd/wr ptr is not used for crash dump */
+	xe_guc_log_print_chunks(p, snapshot, entry->offset,
+				entry->offset + entry->buf_size);
 
-		/* rd/wr ptr is not used for crash dump */
-		xe_guc_log_print_chunks(p, snapshot, from, to);
-	}
 	return size;
 }
 
diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 6bbb7f8abbef..572618746669 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1997,6 +1997,12 @@ static const struct xe_sched_backend_ops xe_sched_ops = {
 	.process_msg = guc_exec_queue_process_msg,
 };
 
+static long guc_exec_queue_job_timeout(struct xe_exec_queue *q)
+{
+	return (q->vm && xe_vm_in_lr_mode(q->vm)) ? MAX_SCHEDULE_TIMEOUT :
+		msecs_to_jiffies(q->sched_props.job_timeout_ms);
+}
+
 static int guc_exec_queue_init(struct xe_exec_queue *q)
 {
 	struct xe_gpu_scheduler *sched;
@@ -2023,8 +2029,7 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
 	for (i = 0; i < MAX_STATIC_MSG_TYPE; ++i)
 		INIT_LIST_HEAD(&ge->static_msgs[i].link);
 
-	timeout = (q->vm && xe_vm_in_lr_mode(q->vm)) ? MAX_SCHEDULE_TIMEOUT :
-		  msecs_to_jiffies(q->sched_props.job_timeout_ms);
+	timeout = guc_exec_queue_job_timeout(q);
 
 	err = alloc_guc_id(guc, q);
 	if (err)
@@ -2886,6 +2891,9 @@ static void guc_exec_queue_start(struct xe_exec_queue *q)
 						     xe_lrc_ring_head(q->lrc[i]));
 			}
 		}
+		/* Only kernel queues survive a TDR with a zeroed timeout */
+		if (q->flags & EXEC_QUEUE_FLAG_KERNEL)
+			sched->base.timeout = guc_exec_queue_job_timeout(q);
 		xe_sched_resubmit_jobs(sched);
 	}
 
diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
index 1bddfaf0fb9f..53e0713fca5a 100644
--- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
+++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
@@ -188,9 +188,17 @@ static int xe_late_bind_fw_num_fans(struct xe_late_bind *late_bind, u32 *num_fan
 {
 	struct xe_device *xe = late_bind_to_xe(late_bind);
 	struct xe_tile *root_tile = xe_device_get_root_tile(xe);
+	int ret = 0;
 
-	return xe_pcode_read(root_tile,
-			     PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
+	ret = xe_pcode_read(root_tile,
+			    PCODE_MBOX(FAN_SPEED_CONTROL, FSC_READ_NUM_FANS, 0), num_fans, NULL);
+	if (ret) {
+		*num_fans = 0;
+		return ret;
+	}
+	*num_fans = hweight32(*num_fans);
+
+	return 0;
 }
 
 void xe_late_bind_wait_for_worker_completion(struct xe_late_bind *late_bind)
diff --git a/drivers/hv/hv_kvp.c b/drivers/hv/hv_kvp.c
index 336b278b2182..813bec5340f4 100644
--- a/drivers/hv/hv_kvp.c
+++ b/drivers/hv/hv_kvp.c
@@ -825,5 +825,8 @@ void hv_kvp_deinit(void)
 
 	hv_kvp_cancel_work();
 
-	hvutil_transport_destroy(hvt);
+	if (hvt) {
+		hvutil_transport_destroy(hvt);
+		hvt = NULL;
+	}
 }
diff --git a/drivers/hv/hv_snapshot.c b/drivers/hv/hv_snapshot.c
index 847dc69e8250..a827cef1d07f 100644
--- a/drivers/hv/hv_snapshot.c
+++ b/drivers/hv/hv_snapshot.c
@@ -456,5 +456,8 @@ void hv_vss_deinit(void)
 
 	hv_vss_cancel_work();
 
-	hvutil_transport_destroy(hvt);
+	if (hvt) {
+		hvutil_transport_destroy(hvt);
+		hvt = NULL;
+	}
 }
diff --git a/drivers/hv/mshv_root_hv_call.c b/drivers/hv/mshv_root_hv_call.c
index cb55d4d4be2e..c082ca45d651 100644
--- a/drivers/hv/mshv_root_hv_call.c
+++ b/drivers/hv/mshv_root_hv_call.c
@@ -651,8 +651,18 @@ int hv_unmap_vp_state_page(u64 partition_id, u32 vp_index, u32 type,
 {
 	int ret = hv_call_unmap_vp_state_page(partition_id, vp_index, type, input_vtl);
 
-	if (mshv_use_overlay_gpfn() && state_page)
-		__free_page(state_page);
+	if (mshv_use_overlay_gpfn() && state_page) {
+		/*
+		 * If the unmap failed, the hypervisor may still be using the
+		 * page as an overlay. Leak it rather than handing it back to
+		 * the page allocator.
+		 */
+		if (ret)
+			pr_err("%s: failed to unmap partition %llu vp %u state page type %u, leaking page: %d\n",
+			       __func__, partition_id, vp_index, type, ret);
+		else
+			__free_page(state_page);
+	}
 
 	return ret;
 }
@@ -1003,8 +1013,18 @@ int hv_unmap_stats_page(enum hv_stats_object_type type,
 
 	ret = hv_call_unmap_stats_page(type, identity);
 
-	if (mshv_use_overlay_gpfn() && page_addr)
-		__free_page(virt_to_page(page_addr));
+	if (mshv_use_overlay_gpfn() && page_addr) {
+		/*
+		 * If the unmap failed, the hypervisor may still be updating the
+		 * overlay page. Leak it rather than handing it back to the page
+		 * allocator.
+		 */
+		if (ret)
+			pr_err("%s: failed to unmap stats page type %u, leaking page: %d\n",
+			       __func__, type, ret);
+		else
+			__free_page(virt_to_page(page_addr));
+	}
 
 	return ret;
 }
diff --git a/drivers/hv/mshv_vtl_main.c b/drivers/hv/mshv_vtl_main.c
index 2d4fe24cecbf..6fde8c6ddbac 100644
--- a/drivers/hv/mshv_vtl_main.c
+++ b/drivers/hv/mshv_vtl_main.c
@@ -715,6 +715,10 @@ static int mshv_vtl_ioctl_return_to_lower_vtl(void)
 		}
 
 		local_irq_save(irq_flags);
+		if (xfer_to_guest_mode_work_pending()) {
+			local_irq_restore(irq_flags);
+			continue;
+		}
 		if (READ_ONCE(mshv_vtl_this_run()->cancel)) {
 			local_irq_restore(irq_flags);
 			preempt_enable();
diff --git a/drivers/hv/vmbus_drv.c b/drivers/hv/vmbus_drv.c
index c8330fffb138..97cb33e63dad 100644
--- a/drivers/hv/vmbus_drv.c
+++ b/drivers/hv/vmbus_drv.c
@@ -662,21 +662,21 @@ hv_vmbus_dev_match(const struct hv_vmbus_device_id *id, const guid_t *guid)
 }
 
 static const struct hv_vmbus_device_id *
-hv_vmbus_dynid_match(struct hv_driver *drv, const guid_t *guid)
+hv_vmbus_dynid_match(struct hv_driver *drv, const guid_t *guid,
+		     struct hv_vmbus_device_id *id_copy)
 {
-	const struct hv_vmbus_device_id *id = NULL;
-	struct vmbus_dynid *dynid;
+	scoped_guard(spinlock, &drv->dynids.lock) {
+		struct vmbus_dynid *dynid;
 
-	spin_lock(&drv->dynids.lock);
-	list_for_each_entry(dynid, &drv->dynids.list, node) {
-		if (guid_equal(&dynid->id.guid, guid)) {
-			id = &dynid->id;
-			break;
+		list_for_each_entry(dynid, &drv->dynids.list, node) {
+			if (guid_equal(&dynid->id.guid, guid)) {
+				memcpy(id_copy, &dynid->id, sizeof(*id_copy));
+				return id_copy;
+			}
 		}
 	}
-	spin_unlock(&drv->dynids.lock);
 
-	return id;
+	return NULL;
 }
 
 static const struct hv_vmbus_device_id vmbus_device_null;
@@ -686,7 +686,8 @@ static const struct hv_vmbus_device_id vmbus_device_null;
  * If there is no match, return NULL.
  */
 static const struct hv_vmbus_device_id *hv_vmbus_get_id(const struct hv_driver *drv,
-							struct hv_device *dev)
+							struct hv_device *dev,
+							struct hv_vmbus_device_id *id_copy)
 {
 	const guid_t *guid = &dev->dev_type;
 	const struct hv_vmbus_device_id *id;
@@ -698,7 +699,7 @@ static const struct hv_vmbus_device_id *hv_vmbus_get_id(const struct hv_driver *
 		return NULL;
 
 	/* Look at the dynamic ids first, before the static ones */
-	id = hv_vmbus_dynid_match((struct hv_driver *)drv, guid);
+	id = hv_vmbus_dynid_match((struct hv_driver *)drv, guid, id_copy);
 	if (!id)
 		id = hv_vmbus_dev_match(drv->id_table, guid);
 
@@ -738,7 +739,7 @@ static const struct hv_vmbus_device_id *hv_vmbus_get_id(const struct hv_driver *
  */
 static int vmbus_add_dynid(struct hv_driver *drv, guid_t *guid)
 {
-	struct vmbus_dynid *dynid;
+	struct vmbus_dynid *dynid, *existing;
 
 	dynid = kzalloc_obj(*dynid);
 	if (!dynid)
@@ -746,9 +747,16 @@ static int vmbus_add_dynid(struct hv_driver *drv, guid_t *guid)
 
 	dynid->id.guid = *guid;
 
-	spin_lock(&drv->dynids.lock);
-	list_add_tail(&dynid->node, &drv->dynids.list);
-	spin_unlock(&drv->dynids.lock);
+	scoped_guard(spinlock, &drv->dynids.lock) {
+		list_for_each_entry(existing, &drv->dynids.list, node) {
+			if (guid_equal(&existing->id.guid, guid)) {
+				kfree(dynid);
+				return -EEXIST;
+			}
+		}
+
+		list_add_tail(&dynid->node, &drv->dynids.list);
+	}
 
 	return driver_attach(&drv->driver);
 }
@@ -781,9 +789,6 @@ static ssize_t new_id_store(struct device_driver *driver, const char *buf,
 	if (retval)
 		return retval;
 
-	if (hv_vmbus_dynid_match(drv, &guid))
-		return -EEXIST;
-
 	retval = vmbus_add_dynid(drv, &guid);
 	if (retval)
 		return retval;
@@ -840,13 +845,14 @@ ATTRIBUTE_GROUPS(vmbus_drv);
 static int vmbus_match(struct device *device, const struct device_driver *driver)
 {
 	const struct hv_driver *drv = drv_to_hv_drv(driver);
+	struct hv_vmbus_device_id id_copy;
 	struct hv_device *hv_dev = device_to_hv_device(device);
 
 	/* The hv_sock driver handles all hv_sock offers. */
 	if (is_hvsock_channel(hv_dev->channel))
 		return drv->hvsock;
 
-	if (hv_vmbus_get_id(drv, hv_dev))
+	if (hv_vmbus_get_id(drv, hv_dev, &id_copy))
 		return 1;
 
 	return 0;
@@ -861,9 +867,13 @@ static int vmbus_probe(struct device *child_device)
 	struct hv_driver *drv =
 			drv_to_hv_drv(child_device->driver);
 	struct hv_device *dev = device_to_hv_device(child_device);
+	struct hv_vmbus_device_id dev_id_copy;
 	const struct hv_vmbus_device_id *dev_id;
 
-	dev_id = hv_vmbus_get_id(drv, dev);
+	dev_id = hv_vmbus_get_id(drv, dev, &dev_id_copy);
+	if (!dev_id && !is_hvsock_channel(dev->channel))
+		return -ENODEV;
+
 	if (drv->probe) {
 		ret = drv->probe(dev, dev_id);
 		if (ret != 0)
diff --git a/drivers/hwmon/adm1029.c b/drivers/hwmon/adm1029.c
index 6cb0a238e059..32635f9bfdfa 100644
--- a/drivers/hwmon/adm1029.c
+++ b/drivers/hwmon/adm1029.c
@@ -169,17 +169,19 @@ fan_show(struct device *dev, struct device_attribute *devattr, char *buf)
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adm1029_data *data = adm1029_update_device(dev);
+	/* fan1_min and fan2_min (index 2, 3) use the divisor of fan1 and fan2 */
+	int div = attr->index % ARRAY_SIZE(data->fan_div);
 	u16 val;
 
 	mutex_lock(&data->update_lock);
 	if (data->fan[attr->index] == 0 ||
-	    (data->fan_div[attr->index] & 0xC0) == 0 ||
+	    (data->fan_div[div] & 0xC0) == 0 ||
 	    data->fan[attr->index] == 255) {
 		mutex_unlock(&data->update_lock);
 		return sprintf(buf, "0\n");
 	}
 
-	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[attr->index])
+	val = 1880 * 120 / DIV_FROM_REG(data->fan_div[div])
 	    / data->fan[attr->index];
 	mutex_unlock(&data->update_lock);
 	return sprintf(buf, "%d\n", val);
diff --git a/drivers/hwmon/adt7462.c b/drivers/hwmon/adt7462.c
index 376331f7fa17..fd85f150f1f9 100644
--- a/drivers/hwmon/adt7462.c
+++ b/drivers/hwmon/adt7462.c
@@ -694,11 +694,9 @@ static struct adt7462_data *adt7462_update_device(struct device *dev)
 	}
 
 	for (i = 0; i < ADT7462_FAN_COUNT; i++)
-		data->fan[i] = adt7462_read_word_data(client,
-						ADT7462_REG_FAN(i));
+		WRITE_ONCE(data->fan[i], adt7462_read_word_data(client, ADT7462_REG_FAN(i)));
 
-	data->fan_enabled = i2c_smbus_read_byte_data(client,
-					ADT7462_REG_FAN_ENABLE);
+	WRITE_ONCE(data->fan_enabled, i2c_smbus_read_byte_data(client, ADT7462_REG_FAN_ENABLE));
 
 	for (i = 0; i < ADT7462_PWM_COUNT; i++)
 		data->pwm[i] = i2c_smbus_read_byte_data(client,
@@ -988,7 +986,7 @@ static ssize_t alarm_show(struct device *dev,
 
 static int fan_enabled(struct adt7462_data *data, int fan)
 {
-	return data->fan_enabled & (1 << fan);
+	return READ_ONCE(data->fan_enabled) & (1 << fan);
 }
 
 static ssize_t fan_min_show(struct device *dev,
@@ -1040,13 +1038,15 @@ static ssize_t fan_show(struct device *dev, struct device_attribute *devattr,
 {
 	struct sensor_device_attribute *attr = to_sensor_dev_attr(devattr);
 	struct adt7462_data *data = adt7462_update_device(dev);
+	u16 fan;
 
+	fan = READ_ONCE(data->fan[attr->index]);
 	if (!fan_enabled(data, attr->index) ||
-	    !FAN_DATA_VALID(data->fan[attr->index]))
+	    !FAN_DATA_VALID(fan))
 		return sprintf(buf, "0\n");
 
 	return sprintf(buf, "%d\n",
-		       FAN_PERIOD_TO_RPM(data->fan[attr->index]));
+		       FAN_PERIOD_TO_RPM(fan));
 }
 
 static ssize_t force_pwm_max_show(struct device *dev,
diff --git a/drivers/hwmon/aspeed-pwm-tacho.c b/drivers/hwmon/aspeed-pwm-tacho.c
index bfce589c3fb1..378ed8c27792 100644
--- a/drivers/hwmon/aspeed-pwm-tacho.c
+++ b/drivers/hwmon/aspeed-pwm-tacho.c
@@ -841,15 +841,15 @@ static int aspeed_create_pwm_cooling(struct device *dev,
 	}
 	snprintf(cdev->name, MAX_CDEV_NAME_LEN, "%pOFn%d", child, pwm_port);
 
+	cdev->priv = priv;
+	cdev->pwm_port = pwm_port;
+
 	cdev->tcdev = devm_thermal_of_child_cooling_device_register(dev, child,
 								    cdev->name, cdev,
 								    &aspeed_pwm_cool_ops);
 	if (IS_ERR(cdev->tcdev))
 		return PTR_ERR(cdev->tcdev);
 
-	cdev->priv = priv;
-	cdev->pwm_port = pwm_port;
-
 	priv->cdev[pwm_port] = cdev;
 
 	return 0;
diff --git a/drivers/hwmon/hwmon.c b/drivers/hwmon/hwmon.c
index c75081227912..47370b707479 100644
--- a/drivers/hwmon/hwmon.c
+++ b/drivers/hwmon/hwmon.c
@@ -560,8 +560,10 @@ static const struct attribute *hwmon_genattr(const void *drvdata,
 	hattr->ops = ops;
 
 	dattr = &hattr->dev_attr;
-	dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
-	dattr->store_const = hwmon_attr_store;
+	if (mode & 0444)
+		dattr->show_const = is_string ? hwmon_attr_show_string : hwmon_attr_show;
+	if (mode & 0222)
+		dattr->store_const = hwmon_attr_store;
 
 	a = &dattr->attr;
 	sysfs_attr_init(a);
diff --git a/drivers/hwmon/lm93.c b/drivers/hwmon/lm93.c
index d58a3c2a8593..3fc69d5366b5 100644
--- a/drivers/hwmon/lm93.c
+++ b/drivers/hwmon/lm93.c
@@ -703,7 +703,8 @@ static int lm93_interval_map[10] = {
 
 static int LM93_INTERVAL_FROM_REG(u8 reg)
 {
-	return lm93_interval_map[reg & 0x0f];
+	return lm93_interval_map[min_t(u8, reg & 0x0f,
+				       ARRAY_SIZE(lm93_interval_map) - 1)];
 }
 
 /* round up to nearest match */
diff --git a/drivers/hwmon/max6639.c b/drivers/hwmon/max6639.c
index dd5f4b3b128d..c2ca1231c6b5 100644
--- a/drivers/hwmon/max6639.c
+++ b/drivers/hwmon/max6639.c
@@ -710,6 +710,8 @@ static int max6639_probe(struct i2c_client *client)
 	if (!data)
 		return -ENOMEM;
 
+	i2c_set_clientdata(client, data);
+
 	data->regmap = devm_regmap_init_i2c(client, &max6639_regmap_config);
 	if (IS_ERR(data->regmap))
 		return dev_err_probe(dev,
diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index d24242eea95e..1f13655220d2 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -7,6 +7,7 @@
 #include <linux/interrupt.h>
 #include <linux/kernel.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/platform_device.h>
@@ -197,6 +198,8 @@ struct npcm7xx_pwm_fan_data {
 	int pwm_modules;
 	struct clk *pwm_clk;
 	struct clk *fan_clk;
+	/* serializes CMR/CR updates from hwmon and the cooling devices */
+	struct mutex pwm_lock[NPCM7XX_PWM_MAX_MODULES];
 	spinlock_t fan_lock[NPCM7XX_FAN_MAX_MODULE];
 	int fan_irq[NPCM7XX_FAN_MAX_MODULE];
 	bool pwm_present[NPCM7XX_PWM_MAX_CHN_NUM];
@@ -216,6 +219,8 @@ static int npcm7xx_pwm_config_set(struct npcm7xx_pwm_fan_data *data,
 	u32 module = (channel / NPCM7XX_PWM_MAX_CHN_NUM_IN_A_MODULE);
 	u32 tmp_buf, ctrl_en_bit, env_bit;
 
+	guard(mutex)(&data->pwm_lock[module]);
+
 	/*
 	 * Config PWM Comparator register for setting duty cycle
 	 */
@@ -932,7 +937,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	u32 output_freq;
 	int ret;
 	u32 i;
@@ -986,14 +990,25 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	output_freq = npcm7xx_pwm_init(data);
 	npcm7xx_fan_init(data);
 
+	for (i = 0; i < ARRAY_SIZE(data->pwm_lock); i++) {
+		ret = devm_mutex_init(dev, &data->pwm_lock[i]);
+		if (ret)
+			return ret;
+	}
+
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
 
 		data->fan_irq[i] = platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
 
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret)
diff --git a/drivers/i2c/busses/i2c-cadence.c b/drivers/i2c/busses/i2c-cadence.c
index da8770182a18..7f7927e16734 100644
--- a/drivers/i2c/busses/i2c-cadence.c
+++ b/drivers/i2c/busses/i2c-cadence.c
@@ -444,7 +444,8 @@ static irqreturn_t cdns_i2c_slave_isr(void *ptr)
 			  CDNS_I2C_IXR_RX_UNF | CDNS_I2C_IXR_TX_OVF)) {
 		id->slave_state = CDNS_I2C_SLAVE_STATE_IDLE;
 		i2c_slave_event(id->slave, I2C_SLAVE_STOP, NULL);
-		cdns_i2c_writereg(CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
+		cdns_i2c_writereg(cdns_i2c_readreg(CDNS_I2C_CR_OFFSET) |
+				  CDNS_I2C_CR_CLR_FIFO, CDNS_I2C_CR_OFFSET);
 	}
 
 	return IRQ_HANDLED;
diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index ff5a91158df9..ba31d3866abc 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -469,11 +469,26 @@ static void i2c_imx_dma_callback(void *arg)
 	struct imx_i2c_struct *i2c_imx = (struct imx_i2c_struct *)arg;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
 
-	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
-			dma->dma_len, dma->dma_data_dir);
 	complete(&dma->cmd_complete);
 }
 
+static int i2c_imx_dma_wait(struct imx_i2c_struct *i2c_imx)
+{
+	struct imx_i2c_dma *dma = i2c_imx->dma;
+	int result = 0;
+
+	if (!wait_for_completion_timeout(&dma->cmd_complete,
+					 msecs_to_jiffies(DMA_TIMEOUT)))
+		result = -ETIMEDOUT;
+
+	if (result)
+		dmaengine_terminate_sync(dma->chan_using);
+	dma_unmap_single(dma->chan_using->device->dev, dma->dma_buf,
+			 dma->dma_len, dma->dma_data_dir);
+
+	return result;
+}
+
 static int i2c_imx_dma_xfer(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
@@ -1176,7 +1191,6 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 					struct i2c_msg *msgs)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp = 0;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1201,13 +1215,9 @@ static int i2c_imx_dma_write(struct imx_i2c_struct *i2c_imx,
 	 * The first byte must be transmitted by the CPU.
 	 */
 	imx_i2c_write_reg(i2c_8bit_addr_from_msg(msgs), i2c_imx, IMX_I2C_I2DR);
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* Waiting for transfer complete. */
 	while (1) {
@@ -1276,7 +1286,6 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 			struct i2c_msg *msgs, bool is_lastmsg)
 {
 	int result;
-	unsigned long time_left;
 	unsigned int temp;
 	unsigned long orig_jiffies = jiffies;
 	struct imx_i2c_dma *dma = i2c_imx->dma;
@@ -1299,13 +1308,9 @@ static int i2c_imx_dma_read(struct imx_i2c_struct *i2c_imx,
 	if (result)
 		return result;
 
-	time_left = wait_for_completion_timeout(
-				&i2c_imx->dma->cmd_complete,
-				msecs_to_jiffies(DMA_TIMEOUT));
-	if (time_left == 0) {
-		dmaengine_terminate_sync(dma->chan_using);
-		return -ETIMEDOUT;
-	}
+	result = i2c_imx_dma_wait(i2c_imx);
+	if (result)
+		return result;
 
 	/* waiting for transfer complete. */
 	while (1) {
@@ -1583,6 +1588,8 @@ static int i2c_imx_xfer_common(struct i2c_adapter *adapter,
 	struct imx_i2c_struct *i2c_imx = i2c_get_adapdata(adapter);
 	int use_dma = 0;
 
+	i2c_imx->i2csr = 0;
+
 	/* Start I2C transfer */
 	result = i2c_imx_start(i2c_imx, atomic);
 	if (result) {
diff --git a/drivers/i2c/busses/i2c-mlxbf.c b/drivers/i2c/busses/i2c-mlxbf.c
index 24ccc4546ab8..544e933bbfdf 100644
--- a/drivers/i2c/busses/i2c-mlxbf.c
+++ b/drivers/i2c/busses/i2c-mlxbf.c
@@ -571,21 +571,20 @@ static void mlxbf_i2c_smbus_write_data(struct mlxbf_i2c_priv *priv,
 				       const u8 *data, u8 length, u32 addr,
 				       bool is_master)
 {
-	u8 offset, aligned_length;
+	unsigned int offset;
 	u32 data32;
 
-	aligned_length = round_up(length, 4);
-
 	/*
-	 * Copy data bytes from 4-byte aligned source buffer.
 	 * Data copied to the Master GW Data Descriptor MUST be shifted
 	 * left so the data starts at the MSB of the descriptor registers
 	 * as required by the underlying hardware. Enable byte swapping
 	 * when writing data bytes to the 32 * 32-bit HW Data registers
 	 * a.k.a Master GW Data Descriptor.
 	 */
-	for (offset = 0; offset < aligned_length; offset += sizeof(u32)) {
-		data32 = *((u32 *)(data + offset));
+	for (offset = 0; offset < length; offset += sizeof(u32)) {
+		data32 = 0;
+		memcpy(&data32, data + offset,
+		       min_t(size_t, sizeof(data32), length - offset));
 		if (is_master)
 			iowrite32be(data32, priv->mst->io + addr + offset);
 		else
diff --git a/drivers/i2c/busses/i2c-mt65xx.c b/drivers/i2c/busses/i2c-mt65xx.c
index 307925fb78e3..0964cae994d1 100644
--- a/drivers/i2c/busses/i2c-mt65xx.c
+++ b/drivers/i2c/busses/i2c-mt65xx.c
@@ -1201,40 +1201,40 @@ static int mtk_i2c_do_transfer(struct mtk_i2c *i2c, struct i2c_msg *msgs,
 	mtk_i2c_writew(i2c, ~(restart_flag | I2C_HS_NACKERR | I2C_ACKERR |
 			    I2C_ARB_LOST | I2C_TRANSAC_COMP), OFFSET_INTR_MASK);
 
+	if (ret == 0) {
+		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
+		i2c_dump_register(i2c);
+		mtk_i2c_init_hw(i2c);
+		ret = -ETIMEDOUT;
+	} else if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
+		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
+		mtk_i2c_init_hw(i2c);
+		ret = -ENXIO;
+	} else {
+		ret = 0;
+	}
+
 	if (i2c->op == I2C_MASTER_WR) {
 		dma_unmap_single(i2c->dev, wpaddr,
 				 msgs->len, DMA_TO_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
 	} else if (i2c->op == I2C_MASTER_RD) {
 		dma_unmap_single(i2c->dev, rpaddr,
 				 msgs->len, DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, true);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, msgs, !ret);
 	} else {
 		dma_unmap_single(i2c->dev, wpaddr, msgs->len,
 				 DMA_TO_DEVICE);
 		dma_unmap_single(i2c->dev, rpaddr, (msgs + 1)->len,
 				 DMA_FROM_DEVICE);
 
-		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, true);
-		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), true);
+		i2c_put_dma_safe_msg_buf(dma_wr_buf, msgs, !ret);
+		i2c_put_dma_safe_msg_buf(dma_rd_buf, (msgs + 1), !ret);
 	}
 
-	if (ret == 0) {
-		dev_dbg(i2c->dev, "addr: %x, transfer timeout\n", msgs->addr);
-		i2c_dump_register(i2c);
-		mtk_i2c_init_hw(i2c);
-		return -ETIMEDOUT;
-	}
-
-	if (i2c->irq_stat & (I2C_HS_NACKERR | I2C_ACKERR)) {
-		dev_dbg(i2c->dev, "addr: %x, transfer ACK error\n", msgs->addr);
-		mtk_i2c_init_hw(i2c);
-		return -ENXIO;
-	}
-
-	return 0;
+	return ret;
 }
 
 static int mtk_i2c_transfer(struct i2c_adapter *adap,
diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index eee4fdcd9df3..e29ad300a53c 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -174,7 +174,6 @@ static void mxs_i2c_dma_irq_callback(void *param)
 	struct mxs_i2c_dev *i2c = param;
 
 	complete(&i2c->cmd_complete);
-	mxs_i2c_dma_finish(i2c);
 }
 
 static int mxs_i2c_dma_setup_xfer(struct i2c_adapter *adap,
@@ -609,11 +608,14 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
 
 		time_left = wait_for_completion_timeout(&i2c->cmd_complete,
 						msecs_to_jiffies(1000));
-		i2c_put_dma_safe_msg_buf(dma_buf, msg, true);
 		if (!time_left)
-			goto timeout;
+			dmaengine_terminate_sync(i2c->dmach);
 
+		mxs_i2c_dma_finish(i2c);
 		ret = i2c->cmd_err;
+		i2c_put_dma_safe_msg_buf(dma_buf, msg, time_left && !ret);
+		if (!time_left)
+			goto timeout;
 	}
 
 	if (ret == -ENXIO) {
@@ -645,7 +647,6 @@ static int mxs_i2c_xfer_msg(struct i2c_adapter *adap, struct i2c_msg *msg,
 
 timeout:
 	dev_dbg(i2c->dev, "Timeout!\n");
-	mxs_i2c_dma_finish(i2c);
 	ret = mxs_i2c_reset(i2c);
 	if (ret)
 		return ret;
diff --git a/drivers/i2c/busses/i2c-rk3x.c b/drivers/i2c/busses/i2c-rk3x.c
index fcede9f6ed54..f1065d099127 100644
--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -1096,7 +1096,7 @@ static int rk3x_i2c_xfer_common(struct i2c_adapter *adap,
 			time_left = wait_event_timeout(i2c->wait, !i2c->busy,
 						       msecs_to_jiffies(WAIT_TIMEOUT));
 		} else {
-			disable_irq(i2c->irq);
+			disable_irq_nosync(i2c->irq);
 			rk3x_i2c_start(i2c);
 
 			time_left = rk3x_i2c_wait_xfer_poll(i2c);
diff --git a/drivers/i2c/busses/i2c-virtio.c b/drivers/i2c/busses/i2c-virtio.c
index 5da6fef92bec..581e55b5c65b 100644
--- a/drivers/i2c/busses/i2c-virtio.c
+++ b/drivers/i2c/busses/i2c-virtio.c
@@ -116,16 +116,15 @@ static int virtio_i2c_complete_reqs(struct virtqueue *vq,
 	for (i = 0; i < num; i++) {
 		struct virtio_i2c_req *req = &reqs[i];
 
-		if (!failed) {
-			if (wait_for_completion_interruptible(&req->completion))
-				failed = true;
-			else if (req->in_hdr.status != VIRTIO_I2C_MSG_OK)
-				failed = true;
-			else
-				j++;
-		}
+		wait_for_completion(&req->completion);
+
+		if (!failed && req->in_hdr.status != VIRTIO_I2C_MSG_OK)
+			failed = true;
 
 		i2c_put_dma_safe_msg_buf(reqs[i].buf, &msgs[i], !failed);
+
+		if (!failed)
+			j++;
 	}
 
 	return j;
diff --git a/drivers/i2c/muxes/i2c-mux-pca954x.c b/drivers/i2c/muxes/i2c-mux-pca954x.c
index 8fca709ed279..c698f6e8d80c 100644
--- a/drivers/i2c/muxes/i2c-mux-pca954x.c
+++ b/drivers/i2c/muxes/i2c-mux-pca954x.c
@@ -116,6 +116,7 @@ struct pca954x {
 	struct irq_domain *irq;
 	unsigned int irq_mask;
 	raw_spinlock_t lock;
+	bool irq_requested;
 	struct regulator *supply;
 
 	struct gpio_desc *reset_gpio;
@@ -466,7 +467,12 @@ static void pca954x_cleanup(struct i2c_mux_core *muxc)
 	struct pca954x *data = i2c_mux_priv(muxc);
 	int c, irq;
 
-	regulator_disable(data->supply);
+	i2c_mux_del_adapters(muxc);
+
+	if (data->irq_requested) {
+		devm_free_irq(&data->client->dev, data->client->irq, data);
+		data->irq_requested = false;
+	}
 
 	if (data->irq) {
 		for (c = 0; c < data->chip->nchans; c++) {
@@ -475,7 +481,8 @@ static void pca954x_cleanup(struct i2c_mux_core *muxc)
 		}
 		irq_domain_remove(data->irq);
 	}
-	i2c_mux_del_adapters(muxc);
+
+	regulator_disable(data->supply);
 }
 
 static int pca954x_init(struct i2c_client *client, struct pca954x *data)
@@ -655,6 +662,7 @@ static int pca954x_probe(struct i2c_client *client)
 						"pca954x", data);
 		if (ret)
 			goto fail_cleanup;
+		data->irq_requested = true;
 	}
 
 	/*
diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 439bd7e262d1..3802b134a045 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -265,6 +265,7 @@ struct fastrpc_invoke_ctx {
 	int pid;
 	int client_id;
 	u32 sc;
+	u32 handle;
 	u64 *fdlist;
 	u32 *crc;
 	/* Poll memory that DSP updates */
@@ -275,6 +276,8 @@ struct fastrpc_invoke_ctx {
 	bool is_work_done;
 	/* process updates poll memory instead of glink response */
 	bool is_polled;
+	/* set once put_work is queued; atomic as it's set from IRQ context */
+	atomic_t put_work_scheduled;
 	struct kref refcount;
 	struct list_head node; /* list of ctxs */
 	struct completion work;
@@ -324,7 +327,6 @@ struct fastrpc_channel_ctx {
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
-	struct list_head invoke_interrupted_mmaps;
 	bool secure;
 	bool unsigned_support;
 	bool poll_mode_supported;
@@ -344,6 +346,7 @@ struct fastrpc_user {
 	struct list_head user;
 	struct list_head maps;
 	struct list_head pending;
+	struct list_head interrupted;
 	struct list_head mmaps;
 
 	struct fastrpc_channel_ctx *cctx;
@@ -563,8 +566,15 @@ static void fastrpc_context_put(struct fastrpc_invoke_ctx *ctx);
 static void fastrpc_user_free(struct kref *ref)
 {
 	struct fastrpc_user *fl = container_of(ref, struct fastrpc_user, refcount);
+	struct fastrpc_channel_ctx *cctx = fl->cctx;
 	struct fastrpc_map *map, *m;
 	struct fastrpc_buf *buf, *b;
+	unsigned long flags;
+
+	/* fl stays on cctx->users until this point, so an SSR before fd close can still find it. */
+	spin_lock_irqsave(&cctx->lock, flags);
+	list_del(&fl->user);
+	spin_unlock_irqrestore(&cctx->lock, flags);
 
 	fastrpc_buf_free(fl->init_mem);
 
@@ -576,7 +586,7 @@ static void fastrpc_user_free(struct kref *ref)
 		fastrpc_buf_free(buf);
 	}
 
-	fastrpc_channel_ctx_put(fl->cctx);
+	fastrpc_channel_ctx_put(cctx);
 	mutex_destroy(&fl->mutex);
 	kfree(fl);
 }
@@ -603,6 +613,12 @@ static void fastrpc_context_free(struct kref *ref)
 	cctx = ctx->cctx;
 	fl = ctx->fl;
 
+	/* list_del_init(), not list_del(): a concurrent drain may still check list_empty(). */
+	spin_lock(&fl->lock);
+	if (!list_empty(&ctx->node))
+		list_del_init(&ctx->node);
+	spin_unlock(&fl->lock);
+
 	for (i = 0; i < ctx->nbufs; i++)
 		fastrpc_map_put(ctx->maps[i]);
 
@@ -614,6 +630,7 @@ static void fastrpc_context_free(struct kref *ref)
 
 	kfree(ctx->maps);
 	kfree(ctx->olaps);
+	kfree(ctx->args);
 	kfree(ctx);
 
 	/* Release the reference taken in fastrpc_context_alloc() */
@@ -639,6 +656,50 @@ static void fastrpc_context_put_wq(struct work_struct *work)
 	fastrpc_context_put(ctx);
 }
 
+/*
+ * Schedules put_work at most once per ctx. Must stay lock-free: it runs from
+ * the glink rx hard-IRQ and from fastrpc_notify_users() with fl->lock held.
+ */
+static void fastrpc_context_schedule_put_work(struct fastrpc_invoke_ctx *ctx)
+{
+	if (!atomic_xchg(&ctx->put_work_scheduled, 1))
+		schedule_work(&ctx->put_work);
+}
+
+/* References held by ctx are left intact; only list membership changes. */
+static void fastrpc_context_save_interrupted(struct fastrpc_invoke_ctx *ctx)
+{
+	spin_lock(&ctx->fl->lock);
+	list_move_tail(&ctx->node, &ctx->fl->interrupted);
+	spin_unlock(&ctx->fl->lock);
+}
+
+/* Matches on handle+sc, not sc alone, to avoid resuming an unrelated call. */
+static struct fastrpc_invoke_ctx *fastrpc_context_restore_interrupted(struct fastrpc_user *fl,
+								      u32 handle, u32 sc)
+{
+	struct fastrpc_invoke_ctx *ctx = NULL, *ictx;
+
+	spin_lock(&fl->lock);
+	list_for_each_entry(ictx, &fl->interrupted, node) {
+		if (ictx->pid == current->pid && ictx->handle == handle &&
+		    ictx->sc == sc) {
+			/* May already be mid-teardown; don't resurrect it. */
+			if (kref_get_unless_zero(&ictx->refcount)) {
+				ctx = ictx;
+				list_move_tail(&ctx->node, &fl->pending);
+			}
+			break;
+		}
+	}
+	spin_unlock(&fl->lock);
+
+	if (ctx)
+		fastrpc_context_put(ctx);
+
+	return ctx;
+}
+
 #define CMP(aa, bb) ((aa) == (bb) ? 0 : (aa) < (bb) ? -1 : 1)
 static int olaps_cmp(const void *a, const void *b)
 {
@@ -689,7 +750,7 @@ static void fastrpc_get_buff_overlaps(struct fastrpc_invoke_ctx *ctx)
 }
 
 static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
-			struct fastrpc_user *user, u32 kernel, u32 sc,
+			struct fastrpc_user *user, u32 kernel, u32 handle, u32 sc,
 			struct fastrpc_invoke_args *args)
 {
 	struct fastrpc_channel_ctx *cctx = user->cctx;
@@ -719,7 +780,15 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 			kfree(ctx);
 			return ERR_PTR(-ENOMEM);
 		}
-		ctx->args = args;
+		/* Own copy: ctx may outlive the caller's args if parked on fl->interrupted. */
+		ctx->args = kzalloc_objs(*ctx->args, ctx->nscalars);
+		if (!ctx->args) {
+			kfree(ctx->olaps);
+			kfree(ctx->maps);
+			kfree(ctx);
+			return ERR_PTR(-ENOMEM);
+		}
+		memcpy(ctx->args, args, ctx->nscalars * sizeof(*args));
 		fastrpc_get_buff_overlaps(ctx);
 	}
 
@@ -729,6 +798,7 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 	fastrpc_user_get(user);
 
 	ctx->sc = sc;
+	ctx->handle = handle;
 	ctx->retval = -1;
 	ctx->pid = current->pid;
 	ctx->client_id = user->client_id;
@@ -763,6 +833,7 @@ static struct fastrpc_invoke_ctx *fastrpc_context_alloc(
 	fastrpc_channel_ctx_put(cctx);
 	kfree(ctx->maps);
 	kfree(ctx->olaps);
+	kfree(ctx->args);
 	kfree(ctx);
 
 	return ERR_PTR(ret);
@@ -1375,8 +1446,6 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 				   struct fastrpc_invoke_args *args)
 {
 	struct fastrpc_invoke_ctx *ctx = NULL;
-	struct fastrpc_buf *buf, *b;
-
 	int err = 0;
 
 	if (!fl->sctx)
@@ -1390,7 +1459,13 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 		return -EPERM;
 	}
 
-	ctx = fastrpc_context_alloc(fl, kernel, sc, args);
+	/* Resume an interrupted invoke instead of resending to the DSP. */
+	if (!kernel)
+		ctx = fastrpc_context_restore_interrupted(fl, handle, sc);
+	if (ctx)
+		goto wait;
+
+	ctx = fastrpc_context_alloc(fl, kernel, handle, sc, args);
 	if (IS_ERR(ctx))
 		return PTR_ERR(ctx);
 
@@ -1402,8 +1477,15 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 	dma_wmb();
 	/* Send invoke buffer to remote dsp */
 	err = fastrpc_invoke_send(fl->sctx, ctx, kernel, handle);
-	if (err)
-		goto bail;
+	if (err) {
+		/* Never sent, so not safe to park and resume like bail: does. */
+		spin_lock(&fl->lock);
+		list_del_init(&ctx->node);
+		spin_unlock(&fl->lock);
+		fastrpc_context_put(ctx);
+		dev_dbg(fl->sctx->dev, "Error: Invoke Failed %d\n", err);
+		return err;
+	}
 
 	/*
 	 * Set message context as polled if the call is for a user PD
@@ -1412,7 +1494,16 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 	if (handle > FASTRPC_MAX_STATIC_HANDLE && fl->pd == USER_PD && fl->poll_mode)
 		ctx->is_polled = true;
 
+wait:
 	err = fastrpc_wait_for_completion(ctx, kernel);
+	if (err == -ETIMEDOUT)
+		dev_warn(fl->sctx->dev,
+			 "fastrpc_invoke: TIMEOUT ctxid=0x%llx handle=0x%x nscalars=%d\n",
+			 ctx->ctxid, handle, ctx->nscalars);
+	else if (err == -ERESTARTSYS)
+		dev_dbg(fl->sctx->dev,
+			"fastrpc_invoke: INTERRUPTED ctxid=0x%llx handle=0x%x nscalars=%d\n",
+			ctx->ctxid, handle, ctx->nscalars);
 	if (err)
 		goto bail;
 
@@ -1429,21 +1520,16 @@ static int fastrpc_internal_invoke(struct fastrpc_user *fl,  u32 kernel,
 		goto bail;
 
 bail:
-	if (err != -ERESTARTSYS && err != -ETIMEDOUT) {
-		/* We are done with this compute context */
-		spin_lock(&fl->lock);
-		list_del(&ctx->node);
-		spin_unlock(&fl->lock);
-		fastrpc_context_put(ctx);
-	}
-
 	if (err == -ERESTARTSYS) {
+		fastrpc_context_save_interrupted(ctx);
+	} else if (err == -ETIMEDOUT) {
+		/* Leave linked: a late DSP answer or notify_users() still needs to reach it. */
+		fastrpc_context_put(ctx);
+	} else {
 		spin_lock(&fl->lock);
-		list_for_each_entry_safe(buf, b, &fl->mmaps, node) {
-			list_del(&buf->node);
-			list_add_tail(&buf->node, &fl->cctx->invoke_interrupted_mmaps);
-		}
+		list_del_init(&ctx->node);
 		spin_unlock(&fl->lock);
+		fastrpc_context_put(ctx);
 	}
 
 	if (err)
@@ -1745,13 +1831,28 @@ static int fastrpc_device_release(struct inode *inode, struct file *file)
 {
 	struct fastrpc_user *fl = (struct fastrpc_user *)file->private_data;
 	struct fastrpc_channel_ctx *cctx = fl->cctx;
-	unsigned long flags;
+	struct fastrpc_invoke_ctx *ctx, *n;
+	int release_err;
 
-	fastrpc_release_current_dsp_process(fl);
+	release_err = fastrpc_release_current_dsp_process(fl);
 
-	spin_lock_irqsave(&cctx->lock, flags);
-	list_del(&fl->user);
-	spin_unlock_irqrestore(&cctx->lock, flags);
+	/*
+	 * Drop the invoker ref unconditionally: no retry can arrive once the
+	 * fd is closed. Drop the worker ref only if the DSP confirmed it is
+	 * done with the process; otherwise leave ctx linked so a real answer
+	 * or a later SSR can still release it.
+	 */
+	spin_lock(&fl->lock);
+	list_for_each_entry_safe(ctx, n, &fl->interrupted, node) {
+		ctx->retval = -EPIPE;
+		complete(&ctx->work);
+		spin_unlock(&fl->lock);
+		if (!release_err)
+			fastrpc_context_schedule_put_work(ctx);
+		fastrpc_context_put(ctx);
+		spin_lock(&fl->lock);
+	}
+	spin_unlock(&fl->lock);
 
 	fastrpc_session_free(cctx, fl->sctx);
 	file->private_data = NULL;
@@ -1782,6 +1883,7 @@ static int fastrpc_device_open(struct inode *inode, struct file *filp)
 	spin_lock_init(&fl->lock);
 	mutex_init(&fl->mutex);
 	INIT_LIST_HEAD(&fl->pending);
+	INIT_LIST_HEAD(&fl->interrupted);
 	INIT_LIST_HEAD(&fl->maps);
 	INIT_LIST_HEAD(&fl->mmaps);
 	INIT_LIST_HEAD(&fl->user);
@@ -2562,6 +2664,28 @@ static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				  cctx->vmperms, cctx->vmcount);
 }
 
+static void fastrpc_notify_users(struct fastrpc_user *user)
+{
+	struct fastrpc_invoke_ctx *ctx;
+
+	spin_lock(&user->lock);
+	list_for_each_entry(ctx, &user->pending, node) {
+		ctx->retval = -EPIPE;
+		complete(&ctx->work);
+		fastrpc_context_schedule_put_work(ctx);
+	}
+	/*
+	 * Invoker ref for a parked context is released by fastrpc_user_free()
+	 * or fastrpc_device_release(); this only drops the worker ref.
+	 */
+	list_for_each_entry(ctx, &user->interrupted, node) {
+		ctx->retval = -EPIPE;
+		complete(&ctx->work);
+		fastrpc_context_schedule_put_work(ctx);
+	}
+	spin_unlock(&user->lock);
+}
+
 static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 {
 	struct device *rdev = &rpdev->dev;
@@ -2571,6 +2695,8 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	bool secure_dsp;
 	unsigned int vmids[FASTRPC_MAX_VMIDS];
 	const struct fastrpc_soc_data *soc_data;
+	struct fastrpc_user *user;
+	unsigned long flags;
 
 	soc_data = device_get_match_data(rdev);
 
@@ -2619,6 +2745,22 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	data->poll_mode_supported = soc_data->poll_mode_supported ||
 		of_machine_get_match(fastrpc_poll_supported_machines);
 
+	kref_init(&data->refcount);
+	atomic_set(&data->ctx_seq, 0);
+
+	rdev->dma_mask = &data->dma_mask;
+	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
+	INIT_LIST_HEAD(&data->users);
+	spin_lock_init(&data->lock);
+	idr_init(&data->ctx_idr);
+	data->domain_id = domain_id;
+	data->rpdev = rpdev;
+	dev_set_drvdata(&rpdev->dev, data);
+
+	err = of_platform_populate(rdev->of_node, NULL, NULL, rdev);
+	if (err)
+		goto err_free_data;
+
 	switch (domain_id) {
 	case ADSP_DOMAIN_ID:
 	case MDSP_DOMAIN_ID:
@@ -2627,7 +2769,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		data->unsigned_support = false;
 		err = fastrpc_device_register(rdev, data, secure_dsp, domain);
 		if (err)
-			goto err_free_data;
+			goto err_depopulate;
 		break;
 	case CDSP_DOMAIN_ID:
 	case GDSP_DOMAIN_ID:
@@ -2635,7 +2777,7 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		/* Create both device nodes so that we can allow both Signed and Unsigned PD */
 		err = fastrpc_device_register(rdev, data, true, domain);
 		if (err)
-			goto err_free_data;
+			goto err_depopulate;
 
 		err = fastrpc_device_register(rdev, data, false, domain);
 		if (err)
@@ -2643,26 +2785,9 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 		break;
 	default:
 		err = -EINVAL;
-		goto err_free_data;
+		goto err_depopulate;
 	}
 
-	kref_init(&data->refcount);
-	atomic_set(&data->ctx_seq, 0);
-
-	rdev->dma_mask = &data->dma_mask;
-	dma_set_mask_and_coherent(rdev, DMA_BIT_MASK(32));
-	INIT_LIST_HEAD(&data->users);
-	INIT_LIST_HEAD(&data->invoke_interrupted_mmaps);
-	spin_lock_init(&data->lock);
-	idr_init(&data->ctx_idr);
-	data->domain_id = domain_id;
-	data->rpdev = rpdev;
-	dev_set_drvdata(&rpdev->dev, data);
-
-	err = of_platform_populate(rdev->of_node, NULL, NULL, rdev);
-	if (err)
-		goto err_deregister_fdev;
-
 	return 0;
 
 err_deregister_fdev:
@@ -2671,34 +2796,30 @@ static int fastrpc_rpmsg_probe(struct rpmsg_device *rpdev)
 	if (data->secure_fdevice)
 		misc_deregister(&data->secure_fdevice->miscdev);
 
+err_depopulate:
+	/*
+	 * A registered device node may already have been opened, so a user
+	 * can hold a cctx reference. Drop only our reference instead of
+	 * freeing the context directly.
+	 */
+	spin_lock_irqsave(&data->lock, flags);
+	data->rpdev = NULL;
+	list_for_each_entry(user, &data->users, user)
+		fastrpc_notify_users(user);
+	spin_unlock_irqrestore(&data->lock, flags);
+
+	of_platform_depopulate(rdev);
+	fastrpc_channel_ctx_put(data);
+	return err;
+
 err_free_data:
 	kfree(data);
 	return err;
 }
 
-static void fastrpc_notify_users(struct fastrpc_user *user)
-{
-	struct fastrpc_invoke_ctx *ctx;
-
-	spin_lock(&user->lock);
-	list_for_each_entry(ctx, &user->pending, node) {
-		ctx->retval = -EPIPE;
-		complete(&ctx->work);
-		/*
-		 * fastrpc_invoke_send() took a second reference for the
-		 * DSP response that will now never arrive since the
-		 * channel is gone; schedule the matching put the same
-		 * way a real response would via fastrpc_rpmsg_callback().
-		 */
-		schedule_work(&ctx->put_work);
-	}
-	spin_unlock(&user->lock);
-}
-
 static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 {
 	struct fastrpc_channel_ctx *cctx = dev_get_drvdata(&rpdev->dev);
-	struct fastrpc_buf *buf, *b;
 	struct fastrpc_user *user;
 	unsigned long flags;
 
@@ -2715,9 +2836,6 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
-		list_del(&buf->node);
-
 	if (cctx->remote_heap_size && cctx->vmcount) {
 		u64 src_perms = 0;
 		int err, i;
@@ -2799,11 +2917,11 @@ static int fastrpc_rpmsg_callback(struct rpmsg_device *rpdev, void *data,
 	complete(&ctx->work);
 
 	/*
-	 * The DMA buffer associated with the context cannot be freed in
-	 * interrupt context so schedule it through a worker thread to
-	 * avoid a kernel BUG.
+	 * Can't free the DMA buffer in interrupt context; defer to a
+	 * worker. Guarded: notify_users()/device_release() may also be
+	 * racing to schedule this for the same ctx.
 	 */
-	schedule_work(&ctx->put_work);
+	fastrpc_context_schedule_put_work(ctx);
 
 	return 0;
 }
diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 3eca2ef64aff..ffbc5f92bf9b 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -472,12 +472,14 @@ struct lkdtm_cb_fam {
 	int array[] __counted_by(count);
 };
 
-static volatile int element_count = 4;
+static int element_count = 4;
 
 static void lkdtm_FAM_BOUNDS(void)
 {
 	struct lkdtm_cb_fam *inst;
 
+	OPTIMIZER_HIDE_VAR(element_count);
+
 	inst = kzalloc_flex(*inst, array, element_count + 1);
 	if (!inst) {
 		pr_err("FAIL: could not allocate test struct!\n");
@@ -534,6 +536,8 @@ static void lkdtm_PTR_BOUNDS(void)
 {
 	struct lkdtm_cb_ptr *inst;
 
+	OPTIMIZER_HIDE_VAR(element_count);
+
 	inst = kzalloc_obj(*inst);
 	if (!inst) {
 		pr_err("FAIL: could not allocate struct lkdtm_cb_ptr!\n");
diff --git a/drivers/misc/lkdtm/usercopy.c b/drivers/misc/lkdtm/usercopy.c
index 67db57249a34..6c561dc1bcaa 100644
--- a/drivers/misc/lkdtm/usercopy.c
+++ b/drivers/misc/lkdtm/usercopy.c
@@ -19,10 +19,15 @@
  * hardened usercopy checks by added "unconst" to all the const copies,
  * and making sure "cache_size" isn't optimized into a const.
  */
+#define CACHE_SIZE 1024
 static volatile size_t unconst;
-static volatile size_t cache_size = 1024;
+static volatile size_t cache_size = CACHE_SIZE;
 static struct kmem_cache *whitelist_cache;
 
+/* Whitelisted window in buffer, from kmem_cache_create_usercopy. */
+static volatile size_t cache_whitelist_offset = CACHE_SIZE / 4;
+static volatile size_t cache_whitelist_size = CACHE_SIZE / 16;
+
 static const unsigned char test_text[] = "This is a test.\n";
 
 /*
@@ -204,7 +209,6 @@ static void do_usercopy_slab_whitelist(bool to_user)
 	unsigned long user_alloc;
 	unsigned char *buf = NULL;
 	unsigned char __user *user_addr;
-	size_t offset, size;
 
 	/* Make sure cache was prepared. */
 	if (!whitelist_cache) {
@@ -233,31 +237,31 @@ static void do_usercopy_slab_whitelist(bool to_user)
 
 	memset(buf, 'B', cache_size);
 
-	/* Whitelisted window in buffer, from kmem_cache_create_usercopy. */
-	offset = (cache_size / 4) + unconst;
-	size = (cache_size / 16) + unconst;
-
 	if (to_user) {
 		pr_info("attempting good copy_to_user inside whitelist\n");
-		if (copy_to_user(user_addr, buf + offset, size)) {
+		if (copy_to_user(user_addr, buf + cache_whitelist_offset,
+				 cache_whitelist_size)) {
 			pr_warn("copy_to_user failed unexpectedly?!\n");
 			goto free_user;
 		}
 
 		pr_info("attempting bad copy_to_user outside whitelist\n");
-		if (copy_to_user(user_addr, buf + offset - 1, size)) {
+		if (copy_to_user(user_addr, buf + cache_whitelist_offset - 1,
+				 cache_whitelist_size)) {
 			pr_warn("copy_to_user failed, but lacked Oops\n");
 			goto free_user;
 		}
 	} else {
 		pr_info("attempting good copy_from_user inside whitelist\n");
-		if (copy_from_user(buf + offset, user_addr, size)) {
+		if (copy_from_user(buf + cache_whitelist_offset, user_addr,
+				   cache_whitelist_size)) {
 			pr_warn("copy_from_user failed unexpectedly?!\n");
 			goto free_user;
 		}
 
 		pr_info("attempting bad copy_from_user outside whitelist\n");
-		if (copy_from_user(buf + offset - 1, user_addr, size)) {
+		if (copy_from_user(buf + cache_whitelist_offset - 1, user_addr,
+				   cache_whitelist_size)) {
 			pr_warn("copy_from_user failed, but lacked Oops\n");
 			goto free_user;
 		}
@@ -428,8 +432,8 @@ void __init lkdtm_usercopy_init(void)
 	whitelist_cache =
 		kmem_cache_create_usercopy("lkdtm-usercopy", cache_size,
 					   0, 0,
-					   cache_size / 4,
-					   cache_size / 16,
+					   cache_whitelist_offset,
+					   cache_whitelist_size,
 					   NULL);
 }
 
diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
index 409155fe8df0..613b331d2840 100644
--- a/drivers/net/ethernet/broadcom/bgmac.c
+++ b/drivers/net/ethernet/broadcom/bgmac.c
@@ -452,16 +452,19 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
 
 			/* Check for poison and drop or pass the packet */
 			if (len == 0xdead && flags == 0xbeef) {
-				netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
-					   ring->start);
+				if (net_ratelimit())
+					netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
+						   ring->start);
 				put_page(virt_to_head_page(buf));
 				bgmac->net_dev->stats.rx_errors++;
 				break;
 			}
 
-			if (len > BGMAC_RX_ALLOC_SIZE) {
-				netdev_err(bgmac->net_dev, "Found oversized packet at slot %d, DMA issue!\n",
-					   ring->start);
+			if (len < ETH_HLEN + ETH_FCS_LEN ||
+			    len > BGMAC_RX_MAX_FRAME_SIZE) {
+				if (net_ratelimit())
+					netdev_err(bgmac->net_dev, "Found packet with invalid length %u at slot %d, DMA issue!\n",
+						   len, ring->start);
 				put_page(virt_to_head_page(buf));
 				bgmac->net_dev->stats.rx_length_errors++;
 				bgmac->net_dev->stats.rx_errors++;
diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9426cb5df9d3..665d5f6951c4 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3511,6 +3511,26 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 			continue;
 		}
 
+		/* The head of an XDP_TX frame stays on the RX ring, but its
+		 * fragments go back to the page pool only on completion, see
+		 * bnxt_tx_int_xdp()
+		 */
+		if (idx < bp->tx_nr_rings_xdp && tx_buf->action == XDP_TX) {
+			struct page_pool *pool = txr->bnapi->rx_ring->page_pool;
+
+			last = tx_buf->nr_frags;
+			tx_buf->action = 0;
+			for (j = 1; j <= last; j++) {
+				tx_buf = &txr->tx_buf_ring[(i + j) &
+							   bp->tx_ring_mask];
+				page_pool_put_full_page(pool, tx_buf->page,
+							false);
+				tx_buf->page = NULL;
+			}
+			i += last + 1;
+			continue;
+		}
+
 		skb = tx_buf->skb;
 		if (!skb) {
 			i++;
@@ -3563,7 +3583,10 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 		if (skb)
 			dev_kfree_skb(skb);
 	}
-	netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev, idx));
+	/* XDP rings have no TX queue */
+	if (idx >= bp->tx_nr_rings_xdp)
+		netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev,
+							  txr->txq_index));
 }
 
 static void bnxt_free_tx_skbs(struct bnxt *bp)
@@ -11911,9 +11934,6 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 			continue;
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
-		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr->txq_index);
-		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
 
@@ -16752,9 +16772,11 @@ static int bnxt_queue_start(struct net_device *dev,
 				    rc);
 	}
 
-	rc = bnxt_hwrm_rx_agg_ring_alloc(bp, rxr);
-	if (rc)
-		goto err_reset;
+	if (bp->flags & BNXT_FLAG_AGG_RINGS) {
+		rc = bnxt_hwrm_rx_agg_ring_alloc(bp, rxr);
+		if (rc)
+			goto err_reset;
+	}
 
 	bnxt_db_write(bp, &rxr->rx_db, rxr->rx_prod);
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
@@ -16793,6 +16815,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 {
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
+	struct bnxt_tx_ring_info *txr;
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
@@ -16826,6 +16849,16 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	napi_disable_locked(&bnapi->napi);
 
 	if (bp->tph_mode) {
+		/* With the NAPI disabled, nothing else uses the TX rings
+		 * bnxt_tx_queue_stop() freed or their completion rings.
+		 */
+		if (bp->flags & BNXT_FLAG_SHARED_RINGS)
+			bnxt_for_each_napi_tx(i, bnapi, txr) {
+				bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
+				bnxt_free_one_tx_ring_skbs(bp, txr,
+							   txr - bp->tx_ring);
+				bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
+			}
 		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
 		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);
 	}
diff --git a/drivers/net/ethernet/intel/i40e/i40e_xsk.c b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
index e48fee2a4229..659b65f59dbe 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_xsk.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_xsk.c
@@ -306,8 +306,7 @@ static struct sk_buff *i40e_construct_skb_zc(struct i40e_ring *rx_ring,
 	if (unlikely(!skb))
 		goto out;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/intel/idpf/idpf.h b/drivers/net/ethernet/intel/idpf/idpf.h
index 470bc23c844c..97a191384b89 100644
--- a/drivers/net/ethernet/intel/idpf/idpf.h
+++ b/drivers/net/ethernet/intel/idpf/idpf.h
@@ -85,7 +85,7 @@ enum idpf_state {
  * @IDPF_HR_FUNC_RESET: Hard reset when TxRx timeout
  * @IDPF_HR_DRV_LOAD: Set on driver load for a clean HW
  * @IDPF_HR_RESET_IN_PROG: Reset in progress
- * @IDPF_REMOVE_IN_PROG: Driver remove in progress
+ * @IDPF_REMOVE_IN_PROG: Driver remove or shutdown in progress
  * @IDPF_MB_INTR_MODE: Mailbox in interrupt mode
  * @IDPF_VC_CORE_INIT: virtchnl core has been init
  * @IDPF_FLAGS_NBITS: Must be last
@@ -373,6 +373,8 @@ struct idpf_q_vec_rsrc {
  * @default_vport: Use this vport if one isn't specified
  * @crc_enable: Enable CRC insertion offload
  * @link_up: True if link is up
+ * @rxq_grps_lock: Serializes every transition of the @dflt_qv_rsrc.rxq_grps
+ *		   pointer of a vport against the PTP auxiliary worker
  * @tx_tstamp_caps: Capabilities negotiated for Tx timestamping
  * @tstamp_config: The Tx tstamp config
  * @tstamp_task: Tx timestamping task
@@ -406,6 +408,9 @@ struct idpf_vport {
 	bool crc_enable;
 	bool link_up;
 
+	/* Must be past the point idpf_initiate_soft_reset() memcpy()s */
+	spinlock_t rxq_grps_lock;
+
 	struct idpf_ptp_vport_tx_tstamp_caps *tx_tstamp_caps;
 	struct kernel_hwtstamp_config tstamp_config;
 	struct work_struct tstamp_task;
@@ -625,6 +630,8 @@ struct idpf_vport_config {
  * @asq: Send control queue info
  * @arq: Receive control queue info
  * @xnm: Xn transaction manager
+ * @vc_xn_timeout_ms: Upper bound for each Xn transaction timeout, shortened
+ *		      on shutdown and set to 0 once a shortened one timed out
  * @num_avail_msix: Available number of MSIX vectors
  * @num_msix_entries: Number of entries in MSIX table
  * @msix_entries: MSIX table
@@ -684,6 +691,7 @@ struct idpf_adapter {
 	struct libie_ctlq_info *asq;
 	struct libie_ctlq_info *arq;
 	struct libie_ctlq_xn_manager *xnm;
+	u32 vc_xn_timeout_ms;
 	u16 num_avail_msix;
 	u16 num_msix_entries;
 	struct msix_entry *msix_entries;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_lib.c b/drivers/net/ethernet/intel/idpf/idpf_lib.c
index 827c795afcb6..8bde48904502 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_lib.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_lib.c
@@ -1276,6 +1276,7 @@ static struct idpf_vport *idpf_vport_alloc(struct idpf_adapter *adapter,
 	vport->compln_clean_budget = IDPF_TX_COMPLQ_CLEAN_BUDGET;
 	vport->default_vport = adapter->num_alloc_vports <
 			       idpf_get_default_vports(adapter);
+	spin_lock_init(&vport->rxq_grps_lock);
 
 	rsrc = &vport->dflt_qv_rsrc;
 	rsrc->dev = &adapter->pdev->dev;
@@ -1358,6 +1359,9 @@ void idpf_statistics_task(struct work_struct *work)
 	for (i = 0; i < adapter->max_vports; i++) {
 		struct idpf_vport *vport = adapter->vports[i];
 
+		if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+			return;
+
 		if (vport && !test_bit(IDPF_HR_RESET_IN_PROG, adapter->flags))
 			idpf_send_get_stats_msg(netdev_priv(vport->netdev),
 						&vport->port_stats);
@@ -1746,6 +1750,8 @@ void idpf_init_task(struct work_struct *work)
 	return;
 
 unwind_vports:
+	idpf_ptp_release(adapter);
+
 	if (default_vport) {
 		for (index = 0; index < adapter->max_vports; index++) {
 			if (adapter->vports[index])
@@ -1759,7 +1765,6 @@ void idpf_init_task(struct work_struct *work)
 		cancel_delayed_work_sync(&adapter->serv_task);
 		cancel_delayed_work_sync(&adapter->mbx_task);
 	}
-	idpf_ptp_release(adapter);
 
 	clear_bit(IDPF_HR_RESET_IN_PROG, adapter->flags);
 }
@@ -2075,6 +2080,11 @@ int idpf_initiate_soft_reset(struct idpf_vport *vport,
 	} else {
 		set_bit(IDPF_VPORT_DEL_QUEUES, vport->flags);
 		idpf_vport_stop(vport, false);
+
+		/* Drop the stale pointer in the clone, as rxq_grps was freed
+		 * by idpf_vport_stop().
+		 */
+		new_rsrc->rxq_grps = NULL;
 	}
 
 	err = idpf_send_add_queues_msg(adapter, vport_config, new_rsrc,
diff --git a/drivers/net/ethernet/intel/idpf/idpf_main.c b/drivers/net/ethernet/intel/idpf/idpf_main.c
index 129bccaa6baa..21be83dc82b1 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_main.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_main.c
@@ -194,8 +194,18 @@ static void idpf_shutdown(struct pci_dev *pdev)
 {
 	struct idpf_adapter *adapter = pci_get_drvdata(pdev);
 
+	/* As in idpf_remove(): keep the event task from being requeued, and
+	 * destroy the vports while the mailbox is still up.
+	 */
+	set_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
 	cancel_delayed_work_sync(&adapter->serv_task);
 	cancel_delayed_work_sync(&adapter->vc_event_task);
+
+	/* Bound the teardown transactions started from here on, so that an
+	 * unresponsive control plane costs a single timeout. A reset or a
+	 * transaction that is already running keeps its own timeouts.
+	 */
+	WRITE_ONCE(adapter->vc_xn_timeout_ms, IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC);
 	idpf_vc_core_deinit(adapter);
 	idpf_deinit_dflt_mbx(adapter);
 
@@ -267,6 +277,7 @@ static int idpf_probe(struct pci_dev *pdev, const struct pci_device_id *ent)
 	adapter->req_rx_splitq = true;
 
 	adapter->pdev = pdev;
+	adapter->vc_xn_timeout_ms = IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC;
 
 	err = idpf_dev_init(adapter, ent);
 	if (err) {
diff --git a/drivers/net/ethernet/intel/idpf/idpf_ptp.c b/drivers/net/ethernet/intel/idpf/idpf_ptp.c
index 71fe8b2a8b4e..9b15973d2f7e 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_ptp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_ptp.c
@@ -348,9 +348,11 @@ idpf_ptp_update_phctime_rxq_grp(const struct idpf_rxq_group *grp, bool split,
 		}
 	} else {
 		for (i = 0; i < grp->splitq.num_rxq_sets; i++) {
+			if (!grp->splitq.rxq_sets[i])
+				continue;
+
 			rxq = &grp->splitq.rxq_sets[i]->rxq;
-			if (rxq)
-				WRITE_ONCE(rxq->cached_phc_time, systime);
+			WRITE_ONCE(rxq->cached_phc_time, systime);
 		}
 	}
 }
@@ -387,10 +389,17 @@ static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
 		struct idpf_q_vec_rsrc *rsrc;
 		bool split;
 
-		if (!vport || !vport->dflt_qv_rsrc.rxq_grps)
+		if (!vport)
 			continue;
 
 		rsrc = &vport->dflt_qv_rsrc;
+
+		spin_lock(&vport->rxq_grps_lock);
+		if (!rsrc->rxq_grps) {
+			spin_unlock(&vport->rxq_grps_lock);
+			continue;
+		}
+
 		split = idpf_is_queue_model_split(rsrc->rxq_model);
 
 		for (u16 i = 0; i < rsrc->num_rxq_grp; i++) {
@@ -398,6 +407,7 @@ static int idpf_ptp_update_cached_phctime(struct idpf_adapter *adapter)
 
 			idpf_ptp_update_phctime_rxq_grp(grp, split, systime);
 		}
+		spin_unlock(&vport->rxq_grps_lock);
 	}
 
 	return 0;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 4311ffa30bb1..6eee47d9c997 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -487,7 +487,6 @@ static void idpf_rx_desc_rel_bufq(struct idpf_buf_queue *bufq,
 
 /**
  * idpf_rx_desc_rel_all - Free Rx Resources for All Queues
- * @vport: virtual port structure
  * @rsrc: pointer to queue and vector resources
  *
  * Free all rx queues resources
@@ -1358,16 +1357,15 @@ static void idpf_rxq_sw_queue_rel(struct idpf_rxq_group *rx_qgrp)
 }
 
 /**
- * idpf_rxq_group_rel - Release all resources for rxq groups
+ * idpf_rxq_grps_free - Free an Rx queue group array and everything in it
  * @rsrc: pointer to queue and vector resources
+ * @rxq_grps: group array to free, not reachable through @rsrc any more
  */
-static void idpf_rxq_group_rel(struct idpf_q_vec_rsrc *rsrc)
+static void idpf_rxq_grps_free(struct idpf_q_vec_rsrc *rsrc,
+			       struct idpf_rxq_group *rxq_grps)
 {
-	if (!rsrc->rxq_grps)
-		return;
-
 	for (unsigned int i = 0; i < rsrc->num_rxq_grp; i++) {
-		struct idpf_rxq_group *rx_qgrp = &rsrc->rxq_grps[i];
+		struct idpf_rxq_group *rx_qgrp = &rxq_grps[i];
 		u16 num_rxq;
 
 		if (idpf_is_queue_model_split(rsrc->rxq_model)) {
@@ -1388,19 +1386,40 @@ static void idpf_rxq_group_rel(struct idpf_q_vec_rsrc *rsrc)
 			}
 		}
 	}
-	kfree(rsrc->rxq_grps);
+	kfree(rxq_grps);
+}
+
+/**
+ * idpf_rxq_group_rel - Release all resources for rxq groups
+ * @vport: vport the queue groups belong to
+ * @rsrc: pointer to queue and vector resources
+ */
+static void idpf_rxq_group_rel(struct idpf_vport *vport,
+			       struct idpf_q_vec_rsrc *rsrc)
+{
+	struct idpf_rxq_group *rxq_grps;
+
+	if (!rsrc->rxq_grps)
+		return;
+
+	spin_lock(&vport->rxq_grps_lock);
+	rxq_grps = rsrc->rxq_grps;
 	rsrc->rxq_grps = NULL;
+	spin_unlock(&vport->rxq_grps_lock);
+
+	idpf_rxq_grps_free(rsrc, rxq_grps);
 }
 
 /**
  * idpf_vport_queue_grp_rel_all - Release all queue groups
- * @vport: vport to release queue groups for
+ * @vport: vport the queue groups belong to
  * @rsrc: pointer to queue and vector resources
  */
-static void idpf_vport_queue_grp_rel_all(struct idpf_q_vec_rsrc *rsrc)
+static void idpf_vport_queue_grp_rel_all(struct idpf_vport *vport,
+					 struct idpf_q_vec_rsrc *rsrc)
 {
 	idpf_txq_group_rel(rsrc);
-	idpf_rxq_group_rel(rsrc);
+	idpf_rxq_group_rel(vport, rsrc);
 }
 
 /**
@@ -1419,7 +1438,7 @@ void idpf_vport_queues_rel(struct idpf_vport *vport,
 	idpf_rx_desc_rel_all(rsrc);
 
 	idpf_xdpsqs_put(vport);
-	idpf_vport_queue_grp_rel_all(rsrc);
+	idpf_vport_queue_grp_rel_all(vport, rsrc);
 
 	kfree(vport->txqs);
 	vport->txqs = NULL;
@@ -1803,18 +1822,19 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 				u16 num_rxq)
 {
 	struct idpf_adapter *adapter = vport->adapter;
+	struct idpf_rxq_group *rxq_grps;
 	bool hs, rsc;
-	int err = 0;
+	int err;
 
-	rsrc->rxq_grps = kzalloc_objs(struct idpf_rxq_group, rsrc->num_rxq_grp);
-	if (!rsrc->rxq_grps)
+	rxq_grps = kzalloc_objs(struct idpf_rxq_group, rsrc->num_rxq_grp);
+	if (!rxq_grps)
 		return -ENOMEM;
 
 	hs = idpf_vport_get_hsplit(vport) == ETHTOOL_TCP_DATA_SPLIT_ENABLED;
 	rsc = idpf_is_feature_ena(vport, NETIF_F_GRO_HW);
 
 	for (unsigned int i = 0; i < rsrc->num_rxq_grp; i++) {
-		struct idpf_rxq_group *rx_qgrp = &rsrc->rxq_grps[i];
+		struct idpf_rxq_group *rx_qgrp = &rxq_grps[i];
 
 		rx_qgrp->vport = vport;
 		if (!idpf_is_queue_model_split(rsrc->rxq_model)) {
@@ -1915,9 +1935,17 @@ static int idpf_rxq_group_alloc(struct idpf_vport *vport,
 		}
 	}
 
+	/* Publish only once every group is built, the PTP aux worker reads
+	 * the array as soon as it becomes visible.
+	 */
+	spin_lock(&vport->rxq_grps_lock);
+	rsrc->rxq_grps = rxq_grps;
+	spin_unlock(&vport->rxq_grps_lock);
+
+	return 0;
+
 err_alloc:
-	if (err)
-		idpf_rxq_group_rel(rsrc);
+	idpf_rxq_grps_free(rsrc, rxq_grps);
 
 	return err;
 }
@@ -1948,7 +1976,7 @@ static int idpf_vport_queue_grp_alloc_all(struct idpf_vport *vport,
 	return 0;
 
 err_out:
-	idpf_vport_queue_grp_rel_all(rsrc);
+	idpf_vport_queue_grp_rel_all(vport, rsrc);
 
 	return err;
 }
@@ -4067,12 +4095,17 @@ static int idpf_vport_intr_req_irq(struct idpf_vport *vport,
 
 		name = kasprintf(GFP_KERNEL, "%s-%s-%s-%d", drv_name, if_name,
 				 vec_name, vector);
+		if (!name) {
+			err = -ENOMEM;
+			goto free_q_irqs;
+		}
 
 		err = request_irq(irq_num, idpf_vport_intr_clean_queues, 0,
 				  name, q_vector);
 		if (err) {
 			netdev_err(vport->netdev,
 				   "Request_irq failed, error: %d\n", err);
+			kfree(name);
 			goto free_q_irqs;
 		}
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
index 1caf52706973..331d56faee25 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.c
@@ -40,6 +40,10 @@ static void idpf_handle_event_link(struct idpf_adapter *adapter,
 	struct idpf_netdev_priv *np;
 	struct idpf_vport *vport;
 
+	/* The vports are released on remove and shutdown */
+	if (test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
+		return;
+
 	vport = idpf_vid_to_vport(adapter, le32_to_cpu(v2e->vport_id));
 	if (!vport) {
 		dev_err_ratelimited(&adapter->pdev->dev, "Failed to find vport_id %d for link event\n",
@@ -190,20 +194,32 @@ static void idpf_prepare_ptp_mb_msg(struct idpf_adapter *adapter, u32 op,
  * Cleanup the mailbox queue entries of the previously sent message to
  * unmap and release the buffer.
  *
+ * The transaction timeout is capped at adapter->vc_xn_timeout_ms. Once a
+ * synchronous transaction with a shortened timeout times out, later ones
+ * fail at once instead of waiting again.
+ *
  * Return: 0 if the request was successful, -%EBUSY if reset is detected
- *	   or Tx control queue is full, other negative error code on failure.
+ *	   or Tx control queue is full, -%ETIMEDOUT if a shortened transaction
+ *	   already timed out, other negative error code on failure.
  */
 int idpf_send_mb_msg(struct idpf_adapter *adapter,
 		     struct libie_ctlq_xn_send_params *xn_params,
 		     void *send_buf, size_t send_buf_size)
 {
+	u32 timeout_ms = READ_ONCE(adapter->vc_xn_timeout_ms);
 	struct libie_ctlq_msg ctlq_msg = {};
+	int err = 0;
+
+	if (idpf_is_reset_detected(adapter))
+		err = -EBUSY;
+	else if (!timeout_ms)
+		err = -ETIMEDOUT;
 
-	if (idpf_is_reset_detected(adapter)) {
+	if (err) {
 		if (!libie_cp_can_send_onstack(send_buf_size))
 			kfree(send_buf);
 
-		return -EBUSY;
+		return err;
 	}
 
 	idpf_prepare_ptp_mb_msg(adapter, xn_params->chnl_opcode, &ctlq_msg);
@@ -214,10 +230,15 @@ int idpf_send_mb_msg(struct idpf_adapter *adapter,
 	xn_params->xnm = adapter->xnm;
 	xn_params->ctlq = xn_params->ctlq ? xn_params->ctlq : adapter->asq;
 	xn_params->rel_tx_buf = kfree;
+	xn_params->timeout_ms = min_t(u64, xn_params->timeout_ms, timeout_ms);
 
 	idpf_mb_clean(xn_params->ctlq, false);
 
-	return libie_ctlq_xn_send(xn_params);
+	err = libie_ctlq_xn_send(xn_params);
+	if (err == -ETIMEDOUT && timeout_ms < IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC)
+		WRITE_ONCE(adapter->vc_xn_timeout_ms, 0);
+
+	return err;
 }
 
 /**
@@ -367,6 +388,11 @@ static int idpf_wait_for_marker_event_set(const struct idpf_queue_set *qs)
 	struct net_device *netdev;
 	struct idpf_tx_queue *txq;
 	bool markers_rcvd = true;
+	bool wait_all;
+
+	/* On shutdown, once one marker is missing, don't wait for the rest */
+	wait_all = READ_ONCE(qs->adapter->vc_xn_timeout_ms) >=
+		   IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC;
 
 	for (u32 i = 0; i < qs->num; i++) {
 		switch (qs->qs[i].type) {
@@ -376,7 +402,8 @@ static int idpf_wait_for_marker_event_set(const struct idpf_queue_set *qs)
 			netdev = txq->netdev;
 
 			idpf_queue_set(SW_MARKER, txq);
-			idpf_wait_for_sw_marker_completion(txq);
+			if (markers_rcvd || wait_all)
+				idpf_wait_for_sw_marker_completion(txq);
 			markers_rcvd &= !idpf_queue_has(SW_MARKER, txq);
 			break;
 		default:
@@ -3204,8 +3231,18 @@ void idpf_vc_core_deinit(struct idpf_adapter *adapter)
 
 	/* Avoid transaction timeouts when called during reset */
 	remove_in_prog = test_bit(IDPF_REMOVE_IN_PROG, adapter->flags);
-	if (!remove_in_prog)
+	if (!remove_in_prog) {
 		libie_ctlq_xn_shutdown(adapter->xnm);
+	} else {
+		/* The transaction manager stays up for the teardown below, so
+		 * async replies can still arrive. Wait for a mailbox task that
+		 * may be running an async callback; callbacks that run later
+		 * see IDPF_REMOVE_IN_PROG and leave the state released below
+		 * alone.
+		 */
+		cancel_delayed_work_sync(&adapter->mbx_task);
+		queue_delayed_work(adapter->mbx_wq, &adapter->mbx_task, 0);
+	}
 
 	idpf_ptp_release(adapter);
 	idpf_deinit_task(adapter);
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.h
index 5d27805ff40f..911a25ad958b 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl.h
@@ -7,6 +7,7 @@
 #include <linux/net/intel/virtchnl2.h>
 
 #define IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC	(60 * 1000)
+#define IDPF_VC_XN_SHUTDOWN_TIMEOUT_MSEC	500
 
 struct idpf_adapter;
 struct idpf_netdev_priv;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
index 14dba40a993f..1422b30d09a3 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_virtchnl_ptp.c
@@ -550,7 +550,8 @@ idpf_ptp_get_tx_tstamp_async_handler(void *ctx, struct kvec *mem, int status)
 	u16 num_latches;
 	u32 vport_id;
 
-	if (status)
+	/* The Tx timestamp trackers are released on remove and shutdown */
+	if (status || test_bit(IDPF_REMOVE_IN_PROG, adapter->flags))
 		return;
 
 	recv_tx_tstamp_msg = mem->iov_base;
diff --git a/drivers/net/ethernet/intel/igb/igb_xsk.c b/drivers/net/ethernet/intel/igb/igb_xsk.c
index ce4a7b58cad2..aa00c36fe63f 100644
--- a/drivers/net/ethernet/intel/igb/igb_xsk.c
+++ b/drivers/net/ethernet/intel/igb/igb_xsk.c
@@ -280,8 +280,7 @@ static struct sk_buff *igb_construct_skb_zc(struct igb_ring *rx_ring,
 	if (timestamp)
 		skb_hwtstamps(skb)->hwtstamp = timestamp;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/intel/igc/igc_main.c b/drivers/net/ethernet/intel/igc/igc_main.c
index 1fb5f3cbe93c..a3b153bbb081 100644
--- a/drivers/net/ethernet/intel/igc/igc_main.c
+++ b/drivers/net/ethernet/intel/igc/igc_main.c
@@ -2749,8 +2749,7 @@ static struct sk_buff *igc_construct_skb_zc(struct igc_ring *ring,
 	if (unlikely(!skb))
 		return NULL;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
index 89f96c463f02..0d56466956c1 100644
--- a/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
+++ b/drivers/net/ethernet/intel/ixgbe/ixgbe_xsk.c
@@ -224,8 +224,7 @@ static struct sk_buff *ixgbe_construct_skb_zc(struct ixgbe_ring *rx_ring,
 	if (unlikely(!skb))
 		return NULL;
 
-	memcpy(__skb_put(skb, totalsize), xdp->data_meta,
-	       ALIGN(totalsize, sizeof(long)));
+	memcpy(__skb_put(skb, totalsize), xdp->data_meta, totalsize);
 
 	if (metasize) {
 		skb_metadata_set(skb, metasize);
diff --git a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
index 2b67671a2bd8..ff5a5f14c0bf 100644
--- a/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
+++ b/drivers/net/ethernet/marvell/octeontx2/af/cn20k/npc.c
@@ -1005,7 +1005,8 @@ static void npc_cn20k_config_kw_x2(struct rvu *rvu, struct npc_mcam *mcam,
 	 * req_kw_type will be x2, and kw_type will be x4.
 	 * So in the case ignore kw bits in mcam.
 	 */
-	if (kw_type == NPC_MCAM_KEY_X4 && req_kw_type == NPC_MCAM_KEY_X2) {
+	if (kw_type == NPC_MCAM_KEY_X4 && req_kw_type == NPC_MCAM_KEY_X2 &&
+	    bank == 0) {
 		kw_type = 0;
 		kw_type_mask = 0;
 	}
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index e447e6741f14..ae59f043b93f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6048,7 +6048,7 @@ void mlx5e_destroy_q_counters(struct mlx5e_priv *priv)
 static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 			  struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_flow_steering *fs;
 	int err;
@@ -6081,16 +6081,21 @@ static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 	mlx5e_health_create_reporters(priv);
 
 	/* If netdev is already registered (e.g. move from uplink to nic profile),
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
 
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
index 962c70b9b566..b1ee2634c0cb 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
@@ -847,7 +847,7 @@ static int mlx5e_rep_max_nch_limit(struct mlx5_core_dev *mdev)
 
 static void mlx5e_build_rep_params(struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_rep_priv *rpriv = priv->ppriv;
 	struct mlx5_eswitch_rep *rep = rpriv->rep;
@@ -872,14 +872,19 @@ static void mlx5e_build_rep_params(struct net_device *netdev)
 		params->log_rq_mtu_frames = MLX5E_REP_PARAMS_DEF_LOG_RQ_SIZE;
 
 	/* If netdev is already registered (e.g. move from nic profile to uplink,
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	/* CQ moderation params */
 	params->rx_dim_enabled = MLX5_CAP_GEN(mdev, cq_moderation);
diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 34eaea102d35..ca98236763cd 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -1089,6 +1089,7 @@ static enum rx_handler_result handle_not_macsec(struct sk_buff *skb)
 				if (!nskb)
 					break;
 
+				nf_reset_ct(nskb);
 				nskb->dev = ndev;
 				eth_skb_pkt_type(nskb, ndev);
 
@@ -1120,6 +1121,7 @@ static enum rx_handler_result handle_not_macsec(struct sk_buff *skb)
 		if (!nskb)
 			break;
 
+		nf_reset_ct(nskb);
 		nskb->dev = ndev;
 
 		if (__netif_rx(nskb) == NET_RX_SUCCESS) {
@@ -1363,6 +1365,7 @@ static rx_handler_result_t macsec_handle_frame(struct sk_buff **pskb)
 		if (!nskb)
 			break;
 
+		nf_reset_ct(nskb);
 		macsec_reset_skb(nskb, macsec->secy.netdev);
 
 		ret = __netif_rx(nskb);
diff --git a/drivers/net/macvlan.c b/drivers/net/macvlan.c
index a48c9e662fe9..c46b1b36c523 100644
--- a/drivers/net/macvlan.c
+++ b/drivers/net/macvlan.c
@@ -237,6 +237,7 @@ static int macvlan_broadcast_one(struct sk_buff *skb,
 	if (local)
 		return __dev_forward_skb(dev, skb);
 
+	nf_reset_ct(skb);
 	skb->dev = dev;
 	if (ether_addr_equal_64bits(eth->h_dest, dev->broadcast))
 		skb->pkt_type = PACKET_BROADCAST;
@@ -422,6 +423,7 @@ static void macvlan_forward_source_one(struct sk_buff *skb,
 		return;
 
 	len = nskb->len + ETH_HLEN;
+	nf_reset_ct(nskb);
 	nskb->dev = dev;
 
 	if (ether_addr_equal_64bits(eth_hdr(skb)->h_dest, dev->dev_addr))
diff --git a/drivers/net/ppp/pppoe.c b/drivers/net/ppp/pppoe.c
index 67c28ac763ef..3f02c66a409f 100644
--- a/drivers/net/ppp/pppoe.c
+++ b/drivers/net/ppp/pppoe.c
@@ -641,6 +641,8 @@ static int pppoe_connect(struct socket *sock, struct sockaddr_unsized *uservaddr
 
 	/* Re-bind in session stage only */
 	if (stage_session(sp->sa_addr.pppoe.sid)) {
+		pppox_wait_purge(po);
+
 		error = -ENODEV;
 		net = sock_net(sk);
 		dev = dev_get_by_name(net, sp->sa_addr.pppoe.dev);
diff --git a/drivers/net/ppp/pppox.c b/drivers/net/ppp/pppox.c
index a6f72c813bef..0d298f9f1904 100644
--- a/drivers/net/ppp/pppox.c
+++ b/drivers/net/ppp/pppox.c
@@ -64,6 +64,32 @@ EXPORT_SYMBOL(register_pppox_proto);
 EXPORT_SYMBOL(unregister_pppox_proto);
 EXPORT_SYMBOL(pppox_unbind_sock);
 
+static void pppox_purge_rcv_queue(struct rcu_head *head)
+{
+	struct pppox_sock *po = container_of(head, struct pppox_sock,
+					     purge_rcu);
+	struct sock *sk = &po->sk;
+
+	skb_queue_purge(&sk->sk_receive_queue);
+	/* Pairs with smp_load_acquire() in pppox_wait_purge(): the rcu_head
+	 * must be seen as released before it is queued again.
+	 */
+	smp_store_release(&po->purge_pending, false);
+	sock_put(sk);
+}
+
+/* Called with the socket lock held, before a socket that may have been bound
+ * is connected again, so that the purge of a previous binding does not drop
+ * the packets of the new session.
+ */
+void pppox_wait_purge(struct pppox_sock *po)
+{
+	/* Pairs with smp_store_release() in pppox_purge_rcv_queue(). */
+	if (smp_load_acquire(&po->purge_pending))
+		rcu_barrier();
+}
+EXPORT_SYMBOL(pppox_wait_purge);
+
 int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 {
 	struct sock *sk = sock->sk;
@@ -74,7 +100,6 @@ int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 
 	switch (cmd) {
 	case PPPIOCGCHAN: {
-		struct sk_buff *skb;
 		int index;
 
 		rc = -ENOTCONN;
@@ -91,18 +116,17 @@ int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg)
 		 * generic PPP; pppd then attaches the returned channel to
 		 * /dev/ppp.
 		 */
+		if (sk->sk_state & PPPOX_BOUND)
+			break;
 		sk->sk_state |= PPPOX_BOUND;
-		/* Let lockless receive paths finish queueing against the old
-		 * state.
-		 */
-		synchronize_net();
-		/* Drain packets queued before the handoff because a bound
-		 * socket is no longer readable.
+		/* A bound socket is no longer readable: drop the packets
+		 * queued before the handoff, once the receive paths that
+		 * observed the old state are done. Do not wait for them here:
+		 * this ioctl is issued for each session setup.
 		 */
-		while ((skb = skb_dequeue(&sk->sk_receive_queue))) {
-			skb_orphan(skb);
-			ppp_input(&po->chan, skb);
-		}
+		WRITE_ONCE(po->purge_pending, true);
+		sock_hold(sk);
+		call_rcu(&po->purge_rcu, pppox_purge_rcv_queue);
 		break;
 	}
 	default:
@@ -161,6 +185,8 @@ static int __init pppox_init(void)
 static void __exit pppox_exit(void)
 {
 	sock_unregister(PF_PPPOX);
+	/* Wait for pending pppox_purge_rcv_queue() calls. */
+	rcu_barrier();
 }
 
 module_init(pppox_init);
diff --git a/drivers/net/tap.c b/drivers/net/tap.c
index f22c45a76b80..de0d817657af 100644
--- a/drivers/net/tap.c
+++ b/drivers/net/tap.c
@@ -613,6 +613,8 @@ static ssize_t tap_get_user(struct tap_queue *q, void *msg_control,
 		struct iov_iter i;
 
 		copylen = clamp(hdr_len ?: GOODCOPY_LEN, ETH_HLEN, good_linear);
+		/* The remaining payload may be shorter than copylen. */
+		copylen = min_t(unsigned long, copylen, len);
 		linear = copylen;
 		i = *from;
 		iov_iter_advance(&i, copylen);
diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index 2f8118418224..b31cc2787560 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1505,9 +1505,16 @@ static struct sk_buff *tun_napi_alloc_frags(struct tun_file *tfile,
 	int err;
 	int i;
 
+	if (unlikely(!user_backed_iter(it))) {
+		err = -EINVAL;
+		goto free;
+	}
+
 	if (it->nr_segs > MAX_SKB_FRAGS + 1 ||
-	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN))
-		return ERR_PTR(-EMSGSIZE);
+	    len > (ETH_MAX_MTU - NET_SKB_PAD - NET_IP_ALIGN)) {
+		err = -EMSGSIZE;
+		goto free;
+	}
 
 	local_bh_disable();
 	skb = napi_get_frags(&tfile->napi);
@@ -1871,6 +1878,7 @@ static ssize_t tun_get_user(struct tun_struct *tun, struct tun_file *tfile,
 		 * The rest of the buffer is mapped from userspace.
 		 */
 		copylen = min(hdr_len ? hdr_len : GOODCOPY_LEN, good_linear);
+		copylen = min_t(size_t, copylen, len);
 		linear = copylen;
 		iov_iter_advance(&i, copylen);
 		if (iov_iter_npages(&i, INT_MAX) <= MAX_SKB_FRAGS)
@@ -3415,7 +3423,9 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 		} else if ((unsigned short)arg == ARPHRD_IEEE802154 ||
 			   (unsigned short)arg == ARPHRD_IEEE802154_MONITOR ||
 			   (unsigned short)arg == ARPHRD_6LOWPAN ||
-			   (unsigned short)arg == ARPHRD_MCTP) {
+			   (unsigned short)arg == ARPHRD_MCTP ||
+			   (unsigned short)arg == ARPHRD_CAIF ||
+			   (unsigned short)arg == ARPHRD_INFINIBAND) {
 			ret = -EINVAL;
 		} else {
 			unsigned char addr_len = tun_get_addr_len(arg);
diff --git a/drivers/net/tun_vnet.h b/drivers/net/tun_vnet.h
index 3364e08dd6e0..129be07b47f0 100644
--- a/drivers/net/tun_vnet.h
+++ b/drivers/net/tun_vnet.h
@@ -138,11 +138,10 @@ static inline int __tun_vnet_hdr_get(int sz, unsigned int flags,
 		hdr->hdr_len = cpu_to_tun_vnet16(flags, hdr_len);
 	}
 
+	iov_iter_advance(from, sz - parsed_size);
 	if (hdr_len > iov_iter_count(from))
 		return -EINVAL;
 
-	iov_iter_advance(from, sz - parsed_size);
-
 	return hdr_len;
 }
 
diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 2b28448cf9a4..279fb2889b85 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -299,15 +299,25 @@ static void veth_ptr_free(void *ptr)
 		kfree_skb(ptr);
 }
 
+static void veth_napi_schedule(struct veth_rq *rq)
+{
+	if (!napi_schedule_prep(&rq->xdp_napi))
+		return;
+
+	WRITE_ONCE(rq->rx_notify_masked, true);
+	/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
+	 * Pairs with try_cmpxchg() in napi_complete_done().
+	 */
+	smp_wmb();
+	__napi_schedule(&rq->xdp_napi);
+}
+
 static void __veth_xdp_flush(struct veth_rq *rq)
 {
 	/* Write ptr_ring before reading rx_notify_masked */
 	smp_mb();
-	if (!READ_ONCE(rq->rx_notify_masked) &&
-	    napi_schedule_prep(&rq->xdp_napi)) {
-		WRITE_ONCE(rq->rx_notify_masked, true);
-		__napi_schedule(&rq->xdp_napi);
-	}
+	if (!READ_ONCE(rq->rx_notify_masked))
+		veth_napi_schedule(rq);
 }
 
 static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
@@ -999,12 +1009,8 @@ static int veth_poll(struct napi_struct *napi, int budget)
 	if (done < budget && napi_complete_done(napi, done)) {
 		/* Write rx_notify_masked before reading ptr_ring */
 		smp_store_mb(rq->rx_notify_masked, false);
-		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring))) {
-			if (napi_schedule_prep(&rq->xdp_napi)) {
-				WRITE_ONCE(rq->rx_notify_masked, true);
-				__napi_schedule(&rq->xdp_napi);
-			}
-		}
+		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring)))
+			veth_napi_schedule(rq);
 	}
 
 	/* Release backpressure per NAPI poll */
@@ -1226,6 +1232,8 @@ static void veth_disable_xdp(struct net_device *dev)
 
 	if (!netif_running(dev) || !veth_gro_requested(dev))
 		veth_napi_del(dev);
+	else
+		synchronize_net();
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
 }
diff --git a/drivers/nvdimm/virtio_pmem.c b/drivers/nvdimm/virtio_pmem.c
index 7ee3fb1779f7..4a1c033e0540 100644
--- a/drivers/nvdimm/virtio_pmem.c
+++ b/drivers/nvdimm/virtio_pmem.c
@@ -117,6 +117,7 @@ static int virtio_pmem_probe(struct virtio_device *vdev)
 	if (!vpmem->nvdimm_bus) {
 		dev_err(&vdev->dev, "failed to register device with nvdimm_bus\n");
 		err = -ENXIO;
+		virtio_reset_device(vdev);
 		goto out_vq;
 	}
 
diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index c9592f6989e3..2d6cf10f3ee4 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -154,6 +154,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -163,6 +166,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 static int nvmem_reg_write(struct nvmem_device *nvmem, unsigned int offset,
 			   void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_write(nvmem, offset, val, bytes);
 
@@ -542,6 +548,7 @@ static void nvmem_release(struct device *dev)
 	ida_free(&nvmem_ida, nvmem->id);
 	gpiod_put(nvmem->wp_gpio);
 	kfree(nvmem->ops);
+	of_node_put(nvmem->dev.of_node);
 	kfree(nvmem);
 }
 
@@ -952,9 +959,9 @@ struct nvmem_device *nvmem_register(const struct nvmem_config *config)
 	nvmem->keepout = config->keepout;
 	nvmem->nkeepout = config->nkeepout;
 	if (config->of_node)
-		nvmem->dev.of_node = config->of_node;
+		nvmem->dev.of_node = of_node_get(config->of_node);
 	else
-		nvmem->dev.of_node = config->dev->of_node;
+		device_set_of_node_from_dev(&nvmem->dev, config->dev);
 
 	switch (config->id) {
 	case NVMEM_DEVID_NONE:
diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index 9297d0e607e3..d2372191d71f 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -265,7 +265,8 @@ EXPORT_SYMBOL_GPL(dw_pcie_remove_capability);
 
 void dw_pcie_remove_ext_capability(struct dw_pcie *pci, u8 cap)
 {
-	int cap_pos, next_pos, pre_pos;
+	u16 cap_pos, pre_pos;
+	int next_pos;
 	u32 pre_header, header;
 
 	cap_pos = PCI_FIND_NEXT_EXT_CAP(dw_pcie_read_cfg, 0, cap, &pre_pos, pci);
diff --git a/drivers/pci/controller/pci-hyperv.c b/drivers/pci/controller/pci-hyperv.c
index 85d826f8f68d..b6346c172ce5 100644
--- a/drivers/pci/controller/pci-hyperv.c
+++ b/drivers/pci/controller/pci-hyperv.c
@@ -1216,8 +1216,7 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
 		   PCI_CAPABILITY_LIST) {
 		/* ROM BARs are unimplemented */
 		*val = 0;
-	} else if ((where >= PCI_INTERRUPT_LINE && where + size <= PCI_INTERRUPT_PIN) ||
-		   (where >= PCI_INTERRUPT_PIN && where + size <= PCI_MIN_GNT)) {
+	} else if (where >= PCI_INTERRUPT_LINE && where + size <= PCI_MIN_GNT) {
 		/*
 		 * Interrupt Line and Interrupt PIN are hard-wired to zero
 		 * because this front-end only supports message-signaled
@@ -1259,6 +1258,14 @@ static void _hv_pcifront_read_config(struct hv_pci_dev *hpdev, int where,
 			mb();
 		}
 		spin_unlock_irqrestore(&hbus->config_lock, flags);
+
+		/*
+		 * Make sure PCI_INTERRUPT_LINE and PCI_INTERRUPT_PIN are
+		 * hard-wired to 0, since they may be included in a 32 bit
+		 * read, which is skipped by the above emulation.
+		 */
+		if (where == PCI_INTERRUPT_LINE)
+			*val &= ~0xffff;
 	} else {
 		dev_err(dev, "Attempt to read beyond a function's config space.\n");
 	}
diff --git a/drivers/pinctrl/pinctrl-ingenic.c b/drivers/pinctrl/pinctrl-ingenic.c
index 766dd20313dd..d9848b13a9d6 100644
--- a/drivers/pinctrl/pinctrl-ingenic.c
+++ b/drivers/pinctrl/pinctrl-ingenic.c
@@ -2886,7 +2886,7 @@ static int x2000_ssi1_ce_c_pins[] = { 0x49, };
 static int x2000_ssi1_ce_d_pins[] = { 0x76, };
 static int x2000_ssi1_ce_e_pins[] = { 0x95, };
 static int x2000_mmc0_1bit_pins[] = { 0x71, 0x72, 0x73, };
-static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x75, };
+static int x2000_mmc0_4bit_pins[] = { 0x74, 0x75, 0x76, };
 static int x2000_mmc0_8bit_pins[] = { 0x77, 0x78, 0x79, 0x7a, };
 static int x2000_mmc1_1bit_pins[] = { 0x68, 0x69, 0x6a, };
 static int x2000_mmc1_4bit_pins[] = { 0x6b, 0x6c, 0x6d, };
diff --git a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
index 5fd4a4eba654..32a7c91326db 100644
--- a/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
+++ b/drivers/pinctrl/qcom/pinctrl-lpass-lpi.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/seq_file.h>
 #include <linux/cleanup.h>
 
@@ -36,6 +37,8 @@ struct lpi_pinctrl {
 	/* Protects from concurrent register updates */
 	struct mutex lock;
 	DECLARE_BITMAP(ever_gpio, MAX_NR_GPIO);
+	/* Pins in gpio-reserved-ranges, possibly protected by the firmware */
+	DECLARE_BITMAP(reserved, MAX_NR_GPIO);
 	const struct lpi_pinctrl_variant_data *data;
 };
 
@@ -167,7 +170,15 @@ static int lpi_gpio_set_mux(struct pinctrl_dev *pctldev, unsigned int function,
 	return pm_runtime_put_autosuspend(pctrl->dev);
 }
 
+static int lpi_gpio_request(struct pinctrl_dev *pctldev, unsigned int offset)
+{
+	struct lpi_pinctrl *pctrl = pinctrl_dev_get_drvdata(pctldev);
+
+	return test_bit(offset, pctrl->reserved) ? -EINVAL : 0;
+}
+
 static const struct pinmux_ops lpi_gpio_pinmux_ops = {
+	.request		= lpi_gpio_request,
 	.get_functions_count	= lpi_gpio_get_functions_count,
 	.get_function_name	= lpi_gpio_get_function_name,
 	.get_function_groups	= lpi_gpio_get_function_groups,
@@ -185,6 +196,10 @@ static int lpi_config_get(struct pinctrl_dev *pctldev,
 	int pull;
 	int ret;
 
+	/* Reserved pins may be protected, reading them can hang the bus */
+	if (test_bit(pin, state->reserved))
+		return -EINVAL;
+
 	ret = lpi_gpio_read(state, pin, LPI_GPIO_CFG_REG, &ctl_reg);
 	if (ret)
 		return ret;
@@ -450,10 +465,14 @@ static void lpi_gpio_dbg_show_one(struct seq_file *s,
 
 static void lpi_gpio_dbg_show(struct seq_file *s, struct gpio_chip *chip)
 {
+	struct lpi_pinctrl *pctrl = gpiochip_get_data(chip);
 	unsigned int gpio = chip->base;
 	unsigned int i;
 
 	for (i = 0; i < chip->ngpio; i++, gpio++) {
+		if (test_bit(i, pctrl->reserved))
+			continue;
+
 		lpi_gpio_dbg_show_one(s, NULL, chip, i, gpio);
 		seq_puts(s, "\n");
 	}
@@ -474,6 +493,41 @@ static const struct gpio_chip lpi_gpio_template = {
 	.dbg_show		= lpi_gpio_dbg_show,
 };
 
+/*
+ * gpiolib applies gpio-reserved-ranges to the GPIO chip's valid mask, but
+ * the GPIO chip is added after the pin controller is registered and
+ * removed before it is unregistered, so keep a copy for the pin controller.
+ */
+static int lpi_init_reserved_pins(struct lpi_pinctrl *pctrl)
+{
+	unsigned int npins = pctrl->data->npins;
+	int count, i, ret;
+
+	count = device_property_count_u32(pctrl->dev, "gpio-reserved-ranges");
+	if (count <= 0 || count % 2)
+		return 0;
+
+	u32 *ranges __free(kfree) = kcalloc(count, sizeof(*ranges), GFP_KERNEL);
+	if (!ranges)
+		return -ENOMEM;
+
+	ret = device_property_read_u32_array(pctrl->dev, "gpio-reserved-ranges",
+					     ranges, count);
+	if (ret)
+		return ret;
+
+	for (i = 0; i < count; i += 2) {
+		u32 start = ranges[i], len = ranges[i + 1];
+
+		if (start >= npins || len > npins - start)
+			continue;
+
+		bitmap_set(pctrl->reserved, start, len);
+	}
+
+	return 0;
+}
+
 static int lpi_build_pin_desc_groups(struct lpi_pinctrl *pctrl)
 {
 	int i, ret;
@@ -519,6 +573,10 @@ int lpi_pinctrl_probe(struct platform_device *pdev)
 	pctrl->data = data;
 	pctrl->dev = &pdev->dev;
 
+	ret = lpi_init_reserved_pins(pctrl);
+	if (ret)
+		return ret;
+
 	pctrl->tlmm_base = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pctrl->tlmm_base))
 		return dev_err_probe(dev, PTR_ERR(pctrl->tlmm_base),
diff --git a/drivers/pinctrl/qcom/pinctrl-sm8750.c b/drivers/pinctrl/qcom/pinctrl-sm8750.c
index f27e55c088d5..129a32a408d8 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm8750.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm8750.c
@@ -38,6 +38,7 @@
 		.mux_bit = 2,                                         \
 		.pull_bit = 0,                                        \
 		.drv_bit = 6,                                         \
+		.i2c_pull_bit = 13,                                   \
 		.egpio_enable = 12,                                   \
 		.egpio_present = 11,                                  \
 		.oe_bit = 9,                                          \
diff --git a/drivers/platform/loongarch/loongson-laptop.c b/drivers/platform/loongarch/loongson-laptop.c
index 4ec56621db24..4ce6ca3c3134 100644
--- a/drivers/platform/loongarch/loongson-laptop.c
+++ b/drivers/platform/loongarch/loongson-laptop.c
@@ -56,6 +56,7 @@ static acpi_handle hotkey_handle;
 static struct key_entry hotkey_keycode_map[GENERIC_HOTKEY_MAP_MAX];
 
 static bool bl_powered;
+static struct backlight_device *backlight_dev;
 static int loongson_laptop_backlight_update(struct backlight_device *bd);
 
 /* 2. ACPI Helpers and device model */
@@ -194,13 +195,12 @@ static int loongson_hotkey_resume(struct device *dev)
 {
 	int status = 0;
 	struct key_entry ke;
-	struct backlight_device *bd;
 
-	bd = backlight_device_get_by_type(BACKLIGHT_PLATFORM);
-	if (bd) {
-		loongson_laptop_backlight_update(bd) ?
-		pr_warn("Loongson_backlight: resume brightness failed") :
-		pr_info("Loongson_backlight: resume brightness %d\n", bd->props.brightness);
+	if (backlight_dev) {
+		loongson_laptop_backlight_update(backlight_dev) ?
+			pr_warn("Loongson_backlight: resume brightness failed") :
+			pr_info("Loongson_backlight: resume brightness %d\n",
+				 backlight_dev->props.brightness);
 	}
 
 	/*
@@ -408,6 +408,7 @@ static const struct backlight_ops backlight_laptop_ops = {
 static int laptop_backlight_register(void)
 {
 	int status = 0, ret;
+	struct backlight_device *bd;
 	struct backlight_properties props;
 
 	memset(&props, 0, sizeof(props));
@@ -426,9 +427,12 @@ static int laptop_backlight_register(void)
 	props.power = BACKLIGHT_POWER_ON;
 	props.type = BACKLIGHT_PLATFORM;
 
-	backlight_device_register("loongson_laptop",
-				NULL, NULL, &backlight_laptop_ops, &props);
+	bd = backlight_device_register("loongson_laptop", NULL, NULL,
+				       &backlight_laptop_ops, &props);
+	if (IS_ERR(bd))
+		return PTR_ERR(bd);
 
+	backlight_dev = bd;
 
 	return 0;
 }
@@ -622,6 +626,11 @@ static void __exit generic_acpi_laptop_exit(void)
 				generic_subdriver_exit(&generic_sub_drivers[i]);
 		}
 	}
+
+	if (backlight_dev) {
+		backlight_device_unregister(backlight_dev);
+		backlight_dev = NULL;
+	}
 }
 
 module_init(generic_acpi_laptop_init);
diff --git a/drivers/pmdomain/actions/owl-sps.c b/drivers/pmdomain/actions/owl-sps.c
index bf5eb80cc3b4..74737b86e1f5 100644
--- a/drivers/pmdomain/actions/owl-sps.c
+++ b/drivers/pmdomain/actions/owl-sps.c
@@ -76,6 +76,7 @@ static int owl_sps_power_off(struct generic_pm_domain *domain)
 static int owl_sps_init_domain(struct owl_sps *sps, int index)
 {
 	struct owl_sps_domain *pd;
+	int ret;
 
 	pd = devm_kzalloc(sps->dev, sizeof(*pd), GFP_KERNEL);
 	if (!pd)
@@ -88,7 +89,9 @@ static int owl_sps_init_domain(struct owl_sps *sps, int index)
 	pd->genpd.power_on = owl_sps_power_on;
 	pd->genpd.power_off = owl_sps_power_off;
 	pd->genpd.flags = pd->info->genpd_flags;
-	pm_genpd_init(&pd->genpd, NULL, false);
+	ret = pm_genpd_init(&pd->genpd, NULL, false);
+	if (ret)
+		return ret;
 
 	sps->genpd_data.domains[index] = &pd->genpd;
 
@@ -127,16 +130,21 @@ static int owl_sps_probe(struct platform_device *pdev)
 	for (i = 0; i < sps_info->num_domains; i++) {
 		ret = owl_sps_init_domain(sps, i);
 		if (ret)
-			return ret;
+			goto remove_domains;
 	}
 
 	ret = of_genpd_add_provider_onecell(pdev->dev.of_node, &sps->genpd_data);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to add provider (%d)", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(sps->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct owl_sps_domain_info s500_sps_domains[] = {
diff --git a/drivers/pmdomain/arm/scpi_pm_domain.c b/drivers/pmdomain/arm/scpi_pm_domain.c
index 2231e6dd2070..348b0324ed8f 100644
--- a/drivers/pmdomain/arm/scpi_pm_domain.c
+++ b/drivers/pmdomain/arm/scpi_pm_domain.c
@@ -62,6 +62,21 @@ static int scpi_pd_power_off(struct generic_pm_domain *domain)
 	return scpi_pd_power(pd, false);
 }
 
+static void scpi_pm_remove_domains(struct genpd_onecell_data *data)
+{
+	int i;
+
+	for (i = data->num_domains - 1; i >= 0; i--)
+		if (data->domains[i])
+			pm_genpd_remove(data->domains[i]);
+}
+
+static void scpi_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+	scpi_pm_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int scpi_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -105,9 +120,10 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 	if (!domains)
 		return -ENOMEM;
 
-	for (i = 0; i < num_domains; i++, scpi_pd++) {
-		domains[i] = &scpi_pd->genpd;
+	scpi_pd_data->domains = domains;
+	scpi_pd_data->num_domains = num_domains;
 
+	for (i = 0; i < num_domains; i++, scpi_pd++) {
 		scpi_pd->domain = i;
 		scpi_pd->ops = scpi_ops;
 		scpi_pd->genpd.name = devm_kasprintf(dev, GFP_KERNEL,
@@ -115,7 +131,8 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 		if (!scpi_pd->genpd.name) {
 			dev_err(dev, "Failed to allocate genpd name:%pOFn.%d\n",
 				np, i);
-			continue;
+			ret = -ENOMEM;
+			goto err_remove_domains;
 		}
 		scpi_pd->genpd.power_off = scpi_pd_power_off;
 		scpi_pd->genpd.power_on = scpi_pd_power_on;
@@ -126,15 +143,22 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 		 * The SCP firmware itself may have switched on some domains,
 		 * but for reference counting purpose, keep it this way.
 		 */
-		pm_genpd_init(&scpi_pd->genpd, NULL, true);
+		ret = pm_genpd_init(&scpi_pd->genpd, NULL, true);
+		if (ret)
+			goto err_remove_domains;
+		domains[i] = &scpi_pd->genpd;
 	}
 
-	scpi_pd_data->domains = domains;
-	scpi_pd_data->num_domains = num_domains;
-
-	of_genpd_add_provider_onecell(np, scpi_pd_data);
+	ret = of_genpd_add_provider_onecell(np, scpi_pd_data);
+	if (ret)
+		goto err_remove_domains;
 
+	platform_set_drvdata(pdev, scpi_pd_data);
 	return 0;
+
+err_remove_domains:
+	scpi_pm_remove_domains(scpi_pd_data);
+	return ret;
 }
 
 static const struct of_device_id scpi_power_domain_ids[] = {
@@ -149,6 +173,7 @@ static struct platform_driver scpi_power_domain_driver = {
 		.of_match_table = scpi_power_domain_ids,
 	},
 	.probe = scpi_pm_domain_probe,
+	.remove = scpi_pm_domain_remove,
 };
 module_platform_driver(scpi_power_domain_driver);
 
diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index e0027459ad58..5e70997eb135 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -101,8 +101,11 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 	}
 
 	/* Enable reset clocks for all devices in the domain */
-	for (i = 0; i < pd->num_clks; i++)
-		clk_prepare_enable(pd->clk[i]);
+	for (i = 0; i < pd->num_clks; i++) {
+		ret = clk_prepare_enable(pd->clk[i]);
+		if (ret)
+			goto disable_clks;
+	}
 
 	/* Gate off domain when powered down */
 	regmap_update_bits(pd->regmap, pd->reg_offs + GPC_PGC_CTRL_OFFS,
@@ -126,6 +129,14 @@ static int imx6_pm_domain_power_on(struct generic_pm_domain *genpd)
 		clk_disable_unprepare(pd->clk[i]);
 
 	return 0;
+
+disable_clks:
+	while (i--)
+		clk_disable_unprepare(pd->clk[i]);
+	if (pd->supply)
+		regulator_disable(pd->supply);
+
+	return ret;
 }
 
 static int imx_pgc_get_clocks(struct device *dev, struct imx_pm_domain *domain)
@@ -191,8 +202,11 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 	}
 
 	/* initially power on the domain */
-	if (domain->base.power_on)
-		domain->base.power_on(&domain->base);
+	if (domain->base.power_on) {
+		ret = domain->base.power_on(&domain->base);
+		if (ret)
+			goto put_clocks;
+	}
 
 	if (IS_ENABLED(CONFIG_PM_GENERIC_DOMAINS)) {
 		pm_genpd_init(&domain->base, NULL, false);
@@ -207,6 +221,7 @@ static int imx_pgc_power_domain_probe(struct platform_device *pdev)
 
 genpd_err:
 	pm_genpd_remove(&domain->base);
+put_clocks:
 	imx_pgc_put_clocks(domain);
 
 	return ret;
@@ -375,7 +390,9 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 			if (ret)
 				goto clk_err;
 
-			domain->base.power_on(&domain->base);
+			ret = domain->base.power_on(&domain->base);
+			if (ret)
+				goto put_clocks;
 		}
 	}
 
@@ -394,6 +411,7 @@ static int imx_gpc_old_dt_init(struct device *dev, struct regmap *regmap,
 genpd_err:
 	for (i = 0; i < num_domains; i++)
 		pm_genpd_remove(&imx_gpc_domains[i].base);
+put_clocks:
 	imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 clk_err:
 	return ret;
diff --git a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
index d255c20f58e2..d02697f83ed4 100644
--- a/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
+++ b/drivers/pmdomain/imx/imx8mp-blk-ctrl.c
@@ -659,6 +659,17 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(bc->bus_power_dev),
 				     "failed to attach bus power domain\n");
 
+	/*
+	 * Make the genpd virtual devices suppliers of the blk-ctrl so that
+	 * they are suspended after and resumed before the blk-ctrl and all
+	 * its consumers.
+	 */
+	if (!device_link_add(dev, bc->bus_power_dev, DL_FLAG_STATELESS)) {
+		ret = dev_err_probe(dev, -EINVAL, "failed to link to bus\n");
+		dev_pm_domain_detach(bc->bus_power_dev, true);
+		return ret;
+	}
+
 	bc->power_off = bc_data->power_off;
 	bc->power_on = bc_data->power_on;
 
@@ -718,6 +729,15 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 			goto cleanup_pds;
 		}
 
+		if (!device_link_add(dev, domain->power_dev, DL_FLAG_STATELESS)) {
+			ret = -EINVAL;
+			dev_err_probe(dev, ret, "failed to link to %s\n",
+				      data->gpc_name);
+			dev_pm_genpd_remove_notifier(domain->power_dev);
+			dev_pm_domain_detach(domain->power_dev, true);
+			goto cleanup_pds;
+		}
+
 		domain->genpd.name = data->name;
 		domain->genpd.power_on = imx8mp_blk_ctrl_power_on;
 		domain->genpd.power_off = imx8mp_blk_ctrl_power_off;
@@ -728,6 +748,7 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 		ret = pm_genpd_init(&domain->genpd, NULL, true);
 		if (ret) {
 			dev_err_probe(dev, ret, "failed to init power domain\n");
+			device_link_remove(dev, domain->power_dev);
 			dev_pm_genpd_remove_notifier(domain->power_dev);
 			dev_pm_domain_detach(domain->power_dev, true);
 			goto cleanup_pds;
@@ -777,10 +798,12 @@ static int imx8mp_blk_ctrl_probe(struct platform_device *pdev)
 cleanup_pds:
 	for (i--; i >= 0; i--) {
 		pm_genpd_remove(&bc->domains[i].genpd);
+		device_link_remove(dev, bc->domains[i].power_dev);
 		dev_pm_genpd_remove_notifier(bc->domains[i].power_dev);
 		dev_pm_domain_detach(bc->domains[i].power_dev, true);
 	}
 
+	device_link_remove(dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 
 	return ret;
@@ -797,12 +820,14 @@ static void imx8mp_blk_ctrl_remove(struct platform_device *pdev)
 		struct imx8mp_blk_ctrl_domain *domain = &bc->domains[i];
 
 		pm_genpd_remove(&domain->genpd);
+		device_link_remove(&pdev->dev, domain->power_dev);
 		dev_pm_genpd_remove_notifier(domain->power_dev);
 		dev_pm_domain_detach(domain->power_dev, true);
 	}
 
 	dev_pm_genpd_remove_notifier(bc->bus_power_dev);
 
+	device_link_remove(&pdev->dev, bc->bus_power_dev);
 	dev_pm_domain_detach(bc->bus_power_dev, true);
 }
 
@@ -817,8 +842,8 @@ static int imx8mp_blk_ctrl_suspend(struct device *dev)
 	 * can power down our domains and more importantly power them up again
 	 * after resume, without tripping over our usage of runtime PM to
 	 * control the upstream GPC domains. Things happen in the right order
-	 * in the system suspend/resume paths due to the device parent/child
-	 * hierarchy.
+	 * in the system suspend/resume paths due to the device links to the
+	 * genpd virtual devices added in probe.
 	 */
 	ret = pm_runtime_get_sync(bc->bus_power_dev);
 	if (ret < 0) {
diff --git a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
index 1417ffc22b3e..6454c8b41056 100644
--- a/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
+++ b/drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c
@@ -597,13 +597,16 @@ static const char *const mtk_mfg_mt8196_regulators[] = {
 static int mtk_mfg_mt8196_init(struct mtk_mfg *mfg)
 {
 	void __iomem *e2_base;
+	int ret;
 
 	e2_base = devm_platform_ioremap_resource_byname(mfg->pdev, "hw-revision");
 	if (IS_ERR(e2_base))
 		return dev_err_probe(&mfg->pdev->dev, PTR_ERR(e2_base),
 				     "Couldn't get hw-revision register\n");
 
-	clk_prepare_enable(mfg->clk_eb);
+	ret = clk_prepare_enable(mfg->clk_eb);
+	if (ret)
+		return ret;
 
 	if (readl(e2_base) == MFG_MT8196_E2_ID)
 		mfg->ghpm_en_reg = RPC_DUMMY_REG_2;
diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index c8d4778426b0..33f37b72c58e 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -1087,6 +1087,16 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd, bool powered_on)
 			"failed to remove domain '%s' : %d - state may be inconsistent\n",
 			pd->genpd.name, ret);
 
+	/*
+	 * Domains with MTK_SCPD_KEEP_DEFAULT_OFF are registered as off and were
+	 * never powered on by this driver (nothing can use them before the
+	 * provider is added), so their clocks were never enabled. If the
+	 * bootloader left one on, running the power-off sequence here would
+	 * disable clocks that are not enabled.
+	 */
+	if (MTK_SCPD_CAPS(pd, MTK_SCPD_KEEP_DEFAULT_OFF))
+		goto put_clocks;
+
 	if (powered_on) {
 		if (scpsys->soc_data->type == SCPSYS_MTCMOS_TYPE_HW_VOTER)
 			scpsys_hwv_power_off_internal(pd);
@@ -1094,6 +1104,7 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd, bool powered_on)
 			scpsys_power_off_internal(pd);
 	}
 
+put_clocks:
 	clk_bulk_put(pd->num_clks, pd->clks);
 	clk_bulk_put(pd->num_subsys_clks, pd->subsys_clks);
 }
diff --git a/drivers/pmdomain/rockchip/pm-domains.c b/drivers/pmdomain/rockchip/pm-domains.c
index 37869810264b..a44f92183674 100644
--- a/drivers/pmdomain/rockchip/pm-domains.c
+++ b/drivers/pmdomain/rockchip/pm-domains.c
@@ -997,12 +997,45 @@ static void rockchip_pm_remove_one_domain(struct rockchip_pm_domain *pd)
 	/* devm will free our memory */
 }
 
+static struct generic_pm_domain *
+rockchip_pm_node_to_genpd(struct rockchip_pmu *pmu, struct device_node *node)
+{
+	u32 id;
+
+	if (of_property_read_u32(node, "reg", &id) ||
+	    id >= pmu->genpd_data.num_domains)
+		return NULL;
+
+	return pmu->genpd_data.domains[id];
+}
+
+/* Remove the links depth first, so each child has no subdomains left. */
+static void rockchip_pm_remove_subdomains(struct rockchip_pmu *pmu,
+					  struct device_node *parent)
+{
+	struct generic_pm_domain *parent_domain, *child_domain;
+
+	parent_domain = rockchip_pm_node_to_genpd(pmu, parent);
+
+	for_each_child_of_node_scoped(parent, np) {
+		rockchip_pm_remove_subdomains(pmu, np);
+
+		child_domain = rockchip_pm_node_to_genpd(pmu, np);
+		if (parent_domain && child_domain)
+			pm_genpd_remove_subdomain(parent_domain, child_domain);
+	}
+}
+
 static void rockchip_pm_domain_cleanup(struct rockchip_pmu *pmu)
 {
 	struct generic_pm_domain *genpd;
 	struct rockchip_pm_domain *pd;
 	int i;
 
+	/* pm_genpd_remove() refuses a domain that still has subdomains */
+	for_each_available_child_of_node_scoped(pmu->dev->of_node, np)
+		rockchip_pm_remove_subdomains(pmu, np);
+
 	for (i = 0; i < pmu->genpd_data.num_domains; i++) {
 		genpd = pmu->genpd_data.domains[i];
 		if (genpd) {
diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 954285410825..f5137f6167e5 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
 
-	pm_genpd_init(&pd->pd, NULL, !on);
+	ret = pm_genpd_init(&pd->pd, NULL, !on);
+	if (ret)
+		goto unmap;
+
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	if (ret) {
+		pm_genpd_remove(&pd->pd);
+		goto unmap;
+	}
 
-	if (ret == 0 && of_parse_phandle_with_args(np, "power-domains",
-				      "#power-domain-cells", 0, &parent) == 0) {
+	if (of_parse_phandle_with_args(np, "power-domains",
+				       "#power-domain-cells", 0, &parent) == 0) {
 		child.np = np;
 		child.args_count = 0;
 
@@ -157,6 +164,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	}
 
 	pm_runtime_enable(dev);
+	return 0;
+
+unmap:
+	iounmap(pd->base);
 	return ret;
 }
 
diff --git a/drivers/pmdomain/starfive/jh71xx-pmu.c b/drivers/pmdomain/starfive/jh71xx-pmu.c
index 74720c09a6e3..4fbb9efd6b5e 100644
--- a/drivers/pmdomain/starfive/jh71xx-pmu.c
+++ b/drivers/pmdomain/starfive/jh71xx-pmu.c
@@ -309,7 +309,9 @@ static int jh71xx_pmu_init_domain(struct jh71xx_pmu *pmu, int index)
 
 	pmd->genpd.power_on = jh71xx_pmu_on;
 	pmd->genpd.power_off = jh71xx_pmu_off;
-	pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	ret = pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	if (ret)
+		return ret;
 
 	pmu->genpd_data.domains[index] = &pmd->genpd;
 
@@ -362,19 +364,24 @@ static int jh71xx_pmu_probe(struct platform_device *pdev)
 		ret = jh71xx_pmu_init_domain(pmu, i);
 		if (ret) {
 			dev_err(dev, "failed to initialize power domain\n");
-			return ret;
+			goto remove_domains;
 		}
 	}
 
 	ret = of_genpd_add_provider_onecell(np, &pmu->genpd_data);
 	if (ret) {
 		dev_err(dev, "failed to register genpd driver: %d\n", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	dev_dbg(dev, "registered %u power domains\n", i);
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(pmu->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct jh71xx_domain_info jh7110_power_domains[] = {
diff --git a/drivers/pmdomain/sunxi/sun20i-ppu.c b/drivers/pmdomain/sunxi/sun20i-ppu.c
index b65876a68cc1..c71fc175d8b1 100644
--- a/drivers/pmdomain/sunxi/sun20i-ppu.c
+++ b/drivers/pmdomain/sunxi/sun20i-ppu.c
@@ -99,6 +99,19 @@ static int sun20i_ppu_pd_power_off(struct generic_pm_domain *genpd)
 	return sun20i_ppu_pd_set_power(pd, false);
 }
 
+static void sun20i_ppu_remove_domains(struct genpd_onecell_data *ppu)
+{
+	for (unsigned int i = 0; i < ppu->num_domains; i++)
+		if (ppu->domains[i])
+			pm_genpd_remove(ppu->domains[i]);
+}
+
+static void sun20i_ppu_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+	sun20i_ppu_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int sun20i_ppu_probe(struct platform_device *pdev)
 {
 	const struct sun20i_ppu_desc *desc;
@@ -165,10 +178,12 @@ static int sun20i_ppu_probe(struct platform_device *pdev)
 	}
 
 	ret = of_genpd_add_provider_onecell(dev->of_node, ppu);
-	if (ret)
+	if (ret) {
 		dev_warn(dev, "Failed to add provider: %d\n", ret);
+		sun20i_ppu_remove_domains(ppu);
+	}
 
-	return 0;
+	return ret;
 }
 
 static const char *const sun20i_d1_ppu_pd_names[] = {
@@ -225,6 +240,7 @@ MODULE_DEVICE_TABLE(of, sun20i_ppu_of_match);
 
 static struct platform_driver sun20i_ppu_driver = {
 	.probe	= sun20i_ppu_probe,
+	.remove	= sun20i_ppu_remove,
 	.driver	= {
 		.name			= "sun20i-ppu",
 		.of_match_table		= sun20i_ppu_of_match,
diff --git a/drivers/pmdomain/sunxi/sun55i-pck600.c b/drivers/pmdomain/sunxi/sun55i-pck600.c
index 8a37d11b65a2..253b89faad17 100644
--- a/drivers/pmdomain/sunxi/sun55i-pck600.c
+++ b/drivers/pmdomain/sunxi/sun55i-pck600.c
@@ -175,6 +175,7 @@ static int sunxi_pck600_probe(struct platform_device *pdev)
 		pd->genpd.power_off = sunxi_pck600_power_off;
 		pd->genpd.power_on = sunxi_pck600_power_on;
 		pd->genpd.flags = pd_desc->flags;
+		pd->pck = pck;
 		pd->base = base + PPU_REG_SIZE * i;
 
 		sunxi_pck600_pd_setup(pd, desc);
diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 949e4115f930..ff66eddb89c2 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
 	return is_on;
 }
 
+static void ti_sci_pm_remove_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
+static void ti_sci_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	u32 max_id = 0;
-	int index;
+	int index, ret;
 
 	pd_provider = devm_kzalloc(dev, sizeof(*pd_provider), GFP_KERNEL);
 	if (!pd_provider)
@@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret)
+					return ret;
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret)
+					return ret;
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -316,6 +333,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,
diff --git a/drivers/reset/core.c b/drivers/reset/core.c
index 4a582721782f..1ae7ca1e8552 100644
--- a/drivers/reset/core.c
+++ b/drivers/reset/core.c
@@ -1216,6 +1216,8 @@ __fwnode_reset_control_get(struct fwnode_handle *fwnode, const char *id, int ind
 		ret = __reset_add_reset_gpio_device(fwnode, &args);
 		if (ret) {
 			fwnode_handle_put(args.fwnode);
+			if (ret == -ENOENT && optional)
+				return NULL;
 			return ERR_PTR(ret);
 		}
 	}
diff --git a/drivers/s390/char/tape_core.c b/drivers/s390/char/tape_core.c
index bd8e3deb1199..cb5db2cabd21 100644
--- a/drivers/s390/char/tape_core.c
+++ b/drivers/s390/char/tape_core.c
@@ -662,6 +662,7 @@ tape_generic_remove(struct ccw_device *cdev)
 	if (device) {
 		sysfs_remove_group(&cdev->dev.kobj, &tape_attr_group);
 		dev_set_drvdata(&cdev->dev, NULL);
+		cancel_delayed_work_sync(&device->tape_dnr);
 		tape_put_device(device);
 	}
 }
diff --git a/drivers/s390/char/uvdevice.c b/drivers/s390/char/uvdevice.c
index 4d274a2ee84d..f1ff4d6c07f2 100644
--- a/drivers/s390/char/uvdevice.c
+++ b/drivers/s390/char/uvdevice.c
@@ -40,7 +40,7 @@ static const u32 ioctl_nr_to_uvc_bit[] __initconst = {
 	[UVIO_IOCTL_ADD_SECRET_NR] = BIT_UVC_CMD_ADD_SECRET,
 	[UVIO_IOCTL_LIST_SECRETS_NR] = BIT_UVC_CMD_LIST_SECRETS,
 	[UVIO_IOCTL_LOCK_SECRETS_NR] = BIT_UVC_CMD_LOCK_SECRETS,
-	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_ATTEST,
+	[UVIO_IOCTL_RETR_SECRET_NR] = BIT_UVC_CMD_RETR_SECRET,
 };
 
 static_assert(ARRAY_SIZE(ioctl_nr_to_uvc_bit) == UVIO_IOCTL_NUM_IOCTLS);
diff --git a/drivers/s390/cio/vfio_ccw_ops.c b/drivers/s390/cio/vfio_ccw_ops.c
index 5ce91285c7d5..8e0a2edbd34a 100644
--- a/drivers/s390/cio/vfio_ccw_ops.c
+++ b/drivers/s390/cio/vfio_ccw_ops.c
@@ -25,6 +25,14 @@ static int vfio_ccw_mdev_reset(struct vfio_ccw_private *private)
 	 * and re-opening the mdev, return an error.
 	 */
 	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_CLOSE);
+
+	/*
+	 * A failed CLOSE leaves the FSM Not Operational and defers cp_free()
+	 * to notoper_work. Wait for it, so the channel program pages are
+	 * unpinned before this returns.
+	 */
+	flush_work(&private->notoper_work);
+
 	vfio_ccw_fsm_event(private, VFIO_CCW_EVENT_OPEN);
 	if (private->state == VFIO_CCW_STATE_NOT_OPER)
 		return -EINVAL;
diff --git a/drivers/s390/crypto/zcrypt_api.c b/drivers/s390/crypto/zcrypt_api.c
index 80435fd8e6ad..ae3b4b4babec 100644
--- a/drivers/s390/crypto/zcrypt_api.c
+++ b/drivers/s390/crypto/zcrypt_api.c
@@ -528,17 +528,14 @@ static int zcrypt_open(struct inode *inode, struct file *filp)
  */
 static int zcrypt_release(struct inode *inode, struct file *filp)
 {
-	if (filp->f_inode->i_cdev == &zcrypt_cdev) {
-		struct zcdn_device *zcdndev;
+	struct ap_perms *perms = filp->private_data;
 
-		mutex_lock(&ap_attr_mutex);
-		zcdndev = find_zcdndev_by_devt(filp->f_inode->i_rdev);
-		mutex_unlock(&ap_attr_mutex);
-		if (zcdndev) {
-			/* 2 puts here: one for find, one for open */
-			put_device(&zcdndev->device);
-			put_device(&zcdndev->device);
-		}
+	/* put the reference zcrypt_open() took on this zcdn device */
+	if (perms != &ap_perms) {
+		struct zcdn_device *zcdndev =
+			container_of(perms, struct zcdn_device, perms);
+
+		put_device(&zcdndev->device);
 	}
 
 	atomic_dec(&zcrypt_open_count);
diff --git a/drivers/spi/spi-omap2-mcspi.c b/drivers/spi/spi-omap2-mcspi.c
index 44a86fc6d839..96da3a419d24 100644
--- a/drivers/spi/spi-omap2-mcspi.c
+++ b/drivers/spi/spi-omap2-mcspi.c
@@ -1555,7 +1555,8 @@ static struct omap2_mcspi_platform_config omap4_pdata = {
 
 static struct omap2_mcspi_platform_config am654_pdata = {
 	.regs_offset = OMAP4_MCSPI_REG_OFFSET,
-	.max_xfer_len = SZ_4K - 1,
+	/* AM65x PDMA RX takes at most 4K - 1 words; keep whole words of any size */
+	.max_xfer_len = SZ_4K - 4,
 };
 
 static const struct of_device_id omap_mcspi_of_match[] = {
diff --git a/drivers/usb/host/pci-quirks.c b/drivers/usb/host/pci-quirks.c
index b452846ab230..99edd0a99164 100644
--- a/drivers/usb/host/pci-quirks.c
+++ b/drivers/usb/host/pci-quirks.c
@@ -1201,11 +1201,10 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 			 && pdev->device == 0x0014)) {
 		val = (val | XHCI_HC_OS_OWNED) & ~XHCI_HC_BIOS_OWNED;
 		writel(val, base + ext_cap_offset);
-	} else {
-		/*
-		 * Perform the standard handoff and leave OS ownership set to
-		 * keep the BIOS at bay during subsequent suspends.
-		 */
+	}
+
+	/* If the BIOS owns the HC, signal that the OS wants it, and wait */
+	if (val & XHCI_HC_BIOS_OWNED) {
 		writel(val | XHCI_HC_OS_OWNED, base + ext_cap_offset);
 
 		/* Wait for 1 second with 10 microsecond polling interval */
@@ -1220,9 +1219,7 @@ static void quirk_usb_handoff_xhci(struct pci_dev *pdev)
 			dev_warn(&pdev->dev,
 				 "xHCI BIOS handoff failed (BIOS bug ?) %08x\n",
 				 val);
-			writel((val | XHCI_HC_OS_OWNED) &
-			       ~XHCI_HC_BIOS_OWNED,
-			       base + ext_cap_offset);
+			writel(val & ~XHCI_HC_BIOS_OWNED, base + ext_cap_offset);
 		}
 	}
 
diff --git a/drivers/vdpa/mlx5/core/mlx5_vdpa.h b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
index 42f2f44b383c..1d84824ca429 100644
--- a/drivers/vdpa/mlx5/core/mlx5_vdpa.h
+++ b/drivers/vdpa/mlx5/core/mlx5_vdpa.h
@@ -32,7 +32,7 @@ struct mlx5_vdpa_mr {
 	/* list of direct MRs descendants of this indirect mr */
 	struct list_head head;
 	unsigned long num_directs;
-	unsigned long num_klms;
+	u64 num_klms;
 
 	struct vhost_iotlb *iotlb;
 
diff --git a/drivers/vdpa/mlx5/core/mr.c b/drivers/vdpa/mlx5/core/mr.c
index b0c5ff23d022..d902f7ee9ab6 100644
--- a/drivers/vdpa/mlx5/core/mr.c
+++ b/drivers/vdpa/mlx5/core/mr.c
@@ -206,6 +206,15 @@ static int klm_byte_size(int nklms)
 	return 16 * ALIGN(nklms, 4);
 }
 
+#define MLX5_VDPA_MAX_KLMS_INLEN \
+	ALIGN_DOWN((INT_MAX - MLX5_ST_SZ_BYTES(create_mkey_in)) / 16, 4)
+
+static u64 max_klms(struct mlx5_vdpa_dev *mvdev)
+{
+	return min_t(u64, BIT_ULL(MLX5_CAP_GEN(mvdev->mdev, log_max_klm_list_size)),
+		     MLX5_VDPA_MAX_KLMS_INLEN);
+}
+
 #define MLX5_VDPA_MTT_ALIGN 16
 
 static int create_direct_keys(struct mlx5_vdpa_dev *mvdev, struct mlx5_vdpa_mr *mr)
@@ -501,6 +510,7 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 {
 	struct mlx5_vdpa_direct_mr *dmr;
 	struct mlx5_vdpa_direct_mr *n;
+	u64 klm_limit = max_klms(mvdev);
 	struct vhost_iotlb_map *map;
 	u32 pperm = U16_MAX;
 	u64 last = U64_MAX;
@@ -508,7 +518,7 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 	u64 pe = U64_MAX;
 	u64 start = 0;
 	int err = 0;
-	int nnuls;
+	u64 nnuls;
 
 	INIT_LIST_HEAD(&mr->head);
 	for (map = vhost_iotlb_itree_first(iotlb, start, last); map;
@@ -522,8 +532,8 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 					/* We have a hole in the map. Check how
 					 * many null keys are required to fill it.
 					 */
-					nnuls = MLX5_DIV_ROUND_UP_POW2(map->start - pe,
-								       LOG_MAX_KLM_SIZE);
+					nnuls = DIV_ROUND_UP_POW2(map->start - pe,
+								  MAX_KLM_SIZE);
 					mr->num_klms += nnuls;
 				}
 				err = add_direct_chain(mvdev, mr, ps, pe - ps, pperm, iotlb);
@@ -539,6 +549,13 @@ static int create_user_mr(struct mlx5_vdpa_dev *mvdev,
 	if (err)
 		goto err_chain;
 
+	if (mr->num_klms > klm_limit) {
+		mlx5_vdpa_warn(mvdev, "map needs %llu KLMs, limit is %llu\n",
+			       mr->num_klms, klm_limit);
+		err = -E2BIG;
+		goto err_chain;
+	}
+
 	err = create_direct_keys(mvdev, mr);
 	if (err)
 		goto err_chain;
diff --git a/drivers/vdpa/mlx5/net/mlx5_vnet.c b/drivers/vdpa/mlx5/net/mlx5_vnet.c
index 0fcb18b5f30a..a4c5c7226812 100644
--- a/drivers/vdpa/mlx5/net/mlx5_vnet.c
+++ b/drivers/vdpa/mlx5/net/mlx5_vnet.c
@@ -161,6 +161,8 @@ static void mvqs_set_defaults(struct mlx5_vdpa_net *ndev);
 static int setup_vq_resources(struct mlx5_vdpa_net *ndev, bool filled);
 static void teardown_vq_resources(struct mlx5_vdpa_net *ndev);
 static int resume_vq(struct mlx5_vdpa_net *ndev, struct mlx5_vdpa_virtqueue *mvq);
+static void mlx5_vdpa_dev_del(struct vdpa_mgmt_dev *v_mdev,
+			      struct vdpa_device *dev);
 
 static bool mlx5_vdpa_debug;
 
@@ -2900,6 +2902,8 @@ static void unregister_link_notifier(struct mlx5_vdpa_net *ndev)
 
 	ndev->nb_registered = false;
 	mlx5_notifier_unregister(ndev->mvdev.mdev, &ndev->nb);
+	/* mlx5_cvq_kick_handler() work needs the reslock. */
+	lockdep_assert_not_held(&ndev->reslock);
 	if (ndev->mvdev.wq)
 		flush_workqueue(ndev->mvdev.wq);
 }
@@ -2957,7 +2961,7 @@ static void mlx5_vdpa_set_config_cb(struct vdpa_device *vdev, struct vdpa_callba
 	ndev->config_cb = *cb;
 }
 
-#define MLX5_VDPA_MAX_VQ_ENTRIES 256
+#define MLX5_VDPA_MAX_VQ_ENTRIES 1024
 static u16 mlx5_vdpa_get_vq_num_max(struct vdpa_device *vdev)
 {
 	return MLX5_VDPA_MAX_VQ_ENTRIES;
@@ -3207,6 +3211,7 @@ static void mlx5_vdpa_set_status(struct vdpa_device *vdev, u8 status)
 {
 	struct mlx5_vdpa_dev *mvdev = to_mvdev(vdev);
 	struct mlx5_vdpa_net *ndev = to_mlx5_vdpa_ndev(mvdev);
+	bool unregister_nb = false;
 	int err;
 
 	print_status(mvdev, status, true);
@@ -3249,12 +3254,14 @@ static void mlx5_vdpa_set_status(struct vdpa_device *vdev, u8 status)
 	return;
 
 err_driver:
-	unregister_link_notifier(ndev);
+	unregister_nb = true;
 err_setup:
 	mlx5_vdpa_clean_mrs(&ndev->mvdev);
 	ndev->mvdev.status |= VIRTIO_CONFIG_S_FAILED;
 err_clear:
 	up_write(&ndev->reslock);
+	if (unregister_nb)
+		unregister_link_notifier(ndev);
 }
 
 static void init_group_to_asid_map(struct mlx5_vdpa_dev *mvdev)
@@ -3293,9 +3300,9 @@ static int mlx5_vdpa_compat_reset(struct vdpa_device *vdev, u32 flags)
 
 	print_status(mvdev, 0, true);
 	mlx5_vdpa_info(mvdev, "performing device reset\n");
+	unregister_link_notifier(ndev);
 
 	down_write(&ndev->reslock);
-	unregister_link_notifier(ndev);
 	vq_reset = needs_vqs_reset(mvdev);
 	if (vq_reset) {
 		teardown_vq_resources(ndev);
@@ -4037,7 +4044,10 @@ static int mlx5_vdpa_dev_add(struct vdpa_mgmt_dev *v_mdev, const char *name,
 	return 0;
 
 err_setup_vq_res:
-	_vdpa_unregister_device(&mvdev->vdev);
+	get_device(&mvdev->vdev.dev);
+	mlx5_vdpa_dev_del(&mgtdev->mgtdev, &mvdev->vdev);
+	put_device(&mvdev->vdev.dev);
+	return err;
 err_reg:
 	destroy_workqueue(mvdev->wq);
 err_alloc:
diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_user/iova_domain.c
index 28a977248a0d..3c6fa18703b4 100644
--- a/drivers/vdpa/vdpa_user/iova_domain.c
+++ b/drivers/vdpa/vdpa_user/iova_domain.c
@@ -588,7 +588,7 @@ static int vduse_domain_mmap(struct file *file, struct vm_area_struct *vma)
 {
 	struct vduse_iova_domain *domain = file->private_data;
 
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
 	vma->vm_private_data = domain;
 	vma->vm_ops = &vduse_domain_mmap_ops;
 
diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index ad5d1dfd104d..c641f23f000e 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -1120,6 +1120,9 @@ static int vhost_vdpa_unmap(struct vhost_vdpa *v,
 	u64 last = iova + size - 1;
 	int ret;
 
+	if (!size)
+		return 0;
+
 	if (ops->set_map && !ops->dma_map) {
 		vhost_iotlb_init(&new_iotlb, iotlb->limit, iotlb->flags);
 		list_for_each_entry(map, &iotlb->list, link) {
@@ -1156,7 +1159,7 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
 	mmap_read_lock(dev->mm);
 
 	while (size) {
-		vma = find_vma(dev->mm, uaddr);
+		vma = vma_lookup(dev->mm, uaddr);
 		if (!vma) {
 			ret = -EINVAL;
 			break;
diff --git a/drivers/virtio/virtio_balloon.c b/drivers/virtio/virtio_balloon.c
index b30a0ca26292..eb84ed9d93cb 100644
--- a/drivers/virtio/virtio_balloon.c
+++ b/drivers/virtio/virtio_balloon.c
@@ -205,25 +205,53 @@ static int virtballoon_free_page_report(struct page_reporting_dev_info *pr_dev_i
 	struct virtio_balloon *vb =
 		container_of(pr_dev_info, struct virtio_balloon, pr_dev_info);
 	struct virtqueue *vq = vb->reporting_vq;
-	unsigned int unused, err;
+	unsigned int i, err = 0;
 
 	/* We should always be able to add these buffers to an empty queue. */
-	err = virtqueue_add_inbuf(vq, sg, nents, vb, GFP_NOWAIT);
+	for (i = 0; i < nents; i++) {
+		struct scatterlist one;
 
-	/*
-	 * In the extremely unlikely case that something has occurred and we
-	 * are able to trigger an error we will simply display a warning
-	 * and exit without actually processing the pages.
-	 */
-	if (WARN_ON_ONCE(err))
-		return err;
+		sg_init_table(&one, 1);
+		sg_set_page(&one, sg_page(&sg[i]), sg[i].length,
+			    sg[i].offset);
+		err = virtqueue_add_inbuf(vq, &one, 1, &sg[i], GFP_NOWAIT);
 
-	virtqueue_kick(vq);
+		/*
+		 * In the extremely unlikely case that something has occurred
+		 * and we are able to trigger an error we will simply display
+		 * a warning and exit without actually processing the pages.
+		 */
+		if (WARN_ON_ONCE(err)) {
+			nents = i;
+			break;
+		}
+	}
 
-	/* When host has read buffer, this completes via balloon_ack */
-	wait_event(vb->acked, virtqueue_get_buf(vq, &unused));
+	if (nents) {
+		unsigned int unused;
 
-	return 0;
+		virtqueue_kick(vq);
+
+		/* When host has read buffer, this completes via balloon_ack. */
+		i = 0;
+		wait_event(vb->acked, ({
+			for (;;) {
+				virtqueue_disable_cb(vq);
+				while (virtqueue_get_buf(vq, &unused))
+					i++;
+
+				/* Stop waiting if device used all that we added. */
+				if (i >= nents)
+					break;
+
+				if (virtqueue_enable_cb_delayed_max(vq))
+					break;
+			}
+			i >= nents;
+		}));
+	}
+
+	return err;
 }
 
 static void set_page_pfns(struct virtio_balloon *vb,
@@ -655,8 +683,11 @@ static int init_vqs(struct virtio_balloon *vb)
 	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_FREE_PAGE_HINT))
 		vb->free_page_vq = vqs[VIRTIO_BALLOON_VQ_FREE_PAGE];
 
-	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING))
+	if (virtio_has_feature(vb->vdev, VIRTIO_BALLOON_F_REPORTING)) {
 		vb->reporting_vq = vqs[VIRTIO_BALLOON_VQ_REPORTING];
+		/* We re-enable callbacks after add, when we want them. */
+		virtqueue_disable_cb(vb->reporting_vq);
+	}
 
 	return 0;
 }
diff --git a/drivers/virtio/virtio_ring.c b/drivers/virtio/virtio_ring.c
index 122babb5b986..c9197650282b 100644
--- a/drivers/virtio/virtio_ring.c
+++ b/drivers/virtio/virtio_ring.c
@@ -180,6 +180,7 @@ struct virtqueue_ops {
 	bool (*kick_prepare)(struct vring_virtqueue *vq);
 	void (*disable_cb)(struct vring_virtqueue *vq);
 	bool (*enable_cb_delayed)(struct vring_virtqueue *vq);
+	bool (*enable_cb_delayed_max)(struct vring_virtqueue *vq);
 	unsigned int (*enable_cb_prepare)(struct vring_virtqueue *vq);
 	bool (*poll)(const struct vring_virtqueue *vq,
 		     unsigned int last_used_idx);
@@ -1169,6 +1170,43 @@ static bool virtqueue_enable_cb_delayed_split(struct vring_virtqueue *vq)
 	return true;
 }
 
+static bool virtqueue_enable_cb_delayed_max_split(struct vring_virtqueue *vq)
+{
+	u16 bufs;
+
+	START_USE(vq);
+
+	/* We optimistically turn back on interrupts, then check if there was
+	 * more to do. */
+	/* Depending on the VIRTIO_RING_F_USED_EVENT_IDX feature, we need to
+	 * either clear the flags bit or point the event index at the next
+	 * entry. Always update the event index to keep code simple. */
+	if (vq->split.avail_flags_shadow & VRING_AVAIL_F_NO_INTERRUPT) {
+		vq->split.avail_flags_shadow &= ~VRING_AVAIL_F_NO_INTERRUPT;
+		if (!vq->event)
+			vq->split.vring.avail->flags =
+				cpu_to_virtio16(vq->vq.vdev,
+						vq->split.avail_flags_shadow);
+	}
+	/* Point the used event one entry before the last queued buffer:
+	 * the device signals when it passes the event, so this makes it
+	 * notify us exactly once it has used everything. */
+	bufs = (u16)(vq->split.avail_idx_shadow - vq->last_used_idx) - 1;
+
+	virtio_store_mb(vq->weak_barriers,
+			&vring_used_event(&vq->split.vring),
+			cpu_to_virtio16(vq->vq.vdev, vq->last_used_idx + bufs));
+
+	if (unlikely((u16)(virtio16_to_cpu(vq->vq.vdev, vq->split.vring.used->idx)
+						- vq->last_used_idx) > bufs)) {
+		END_USE(vq);
+		return false;
+	}
+
+	END_USE(vq);
+	return true;
+}
+
 static void *virtqueue_detach_unused_buf_split(struct vring_virtqueue *vq)
 {
 	unsigned int i;
@@ -2395,6 +2433,68 @@ static bool virtqueue_enable_cb_delayed_packed(struct vring_virtqueue *vq)
 	return true;
 }
 
+static bool virtqueue_enable_cb_delayed_max_packed(struct vring_virtqueue *vq)
+{
+	u16 used_idx, wrap_counter, last_used_idx;
+	u16 bufs;
+
+	START_USE(vq);
+
+	/*
+	 * We optimistically turn back on interrupts, then check if there was
+	 * more to do.
+	 */
+
+	if (vq->event) {
+		/* Point the event one entry before the last queued buffer:
+		 * the device signals when it passes the event, so this
+		 * makes it notify us exactly once it has used everything. */
+		bufs = vq->packed.vring.num - vq->vq.num_free - 1;
+		last_used_idx = READ_ONCE(vq->last_used_idx);
+		wrap_counter = packed_used_wrap_counter(last_used_idx);
+
+		used_idx = packed_last_used(last_used_idx) + bufs;
+		if (used_idx >= vq->packed.vring.num) {
+			used_idx -= vq->packed.vring.num;
+			wrap_counter ^= 1;
+		}
+
+		vq->packed.vring.driver->off_wrap = cpu_to_le16(used_idx |
+			(wrap_counter << VRING_PACKED_EVENT_F_WRAP_CTR));
+
+		/*
+		 * We need to update event offset and event wrap
+		 * counter first before updating event flags.
+		 */
+		virtio_wmb(vq->weak_barriers);
+	}
+
+	if (vq->packed.event_flags_shadow == VRING_PACKED_EVENT_FLAG_DISABLE) {
+		vq->packed.event_flags_shadow = vq->event ?
+				VRING_PACKED_EVENT_FLAG_DESC :
+				VRING_PACKED_EVENT_FLAG_ENABLE;
+		vq->packed.vring.driver->flags =
+				cpu_to_le16(vq->packed.event_flags_shadow);
+	}
+
+	/*
+	 * We need to update event suppression structure first
+	 * before re-checking for more used buffers.
+	 */
+	virtio_mb(vq->weak_barriers);
+
+	last_used_idx = READ_ONCE(vq->last_used_idx);
+	wrap_counter = packed_used_wrap_counter(last_used_idx);
+	used_idx = packed_last_used(last_used_idx);
+	if (is_used_desc_packed(vq, used_idx, wrap_counter)) {
+		END_USE(vq);
+		return false;
+	}
+
+	END_USE(vq);
+	return true;
+}
+
 static void *virtqueue_detach_unused_buf_packed(struct vring_virtqueue *vq)
 {
 	unsigned int i;
@@ -2717,6 +2817,7 @@ static const struct virtqueue_ops split_ops = {
 	.kick_prepare = virtqueue_kick_prepare_split,
 	.disable_cb = virtqueue_disable_cb_split,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_split,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_split,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_split,
 	.poll = virtqueue_poll_split,
 	.detach_unused_buf = virtqueue_detach_unused_buf_split,
@@ -2731,6 +2832,7 @@ static const struct virtqueue_ops packed_ops = {
 	.kick_prepare = virtqueue_kick_prepare_packed,
 	.disable_cb = virtqueue_disable_cb_packed,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_packed,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_packed,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_packed,
 	.poll = virtqueue_poll_packed,
 	.detach_unused_buf = virtqueue_detach_unused_buf_packed,
@@ -2745,6 +2847,7 @@ static const struct virtqueue_ops split_in_order_ops = {
 	.kick_prepare = virtqueue_kick_prepare_split,
 	.disable_cb = virtqueue_disable_cb_split,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_split,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_split,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_split,
 	.poll = virtqueue_poll_split,
 	.detach_unused_buf = virtqueue_detach_unused_buf_split,
@@ -2759,6 +2862,7 @@ static const struct virtqueue_ops packed_in_order_ops = {
 	.kick_prepare = virtqueue_kick_prepare_packed,
 	.disable_cb = virtqueue_disable_cb_packed,
 	.enable_cb_delayed = virtqueue_enable_cb_delayed_packed,
+	.enable_cb_delayed_max = virtqueue_enable_cb_delayed_max_packed,
 	.enable_cb_prepare = virtqueue_enable_cb_prepare_packed,
 	.poll = virtqueue_poll_packed,
 	.detach_unused_buf = virtqueue_detach_unused_buf_packed,
@@ -3282,6 +3386,29 @@ bool virtqueue_enable_cb_delayed(struct virtqueue *_vq)
 }
 EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed);
 
+/**
+ * virtqueue_enable_cb_delayed_max - callback for all queued buffers
+ * @_vq: the struct virtqueue we're talking about.
+ *
+ * Like virtqueue_enable_cb_delayed, but with VIRTIO_RING_F_EVENT_IDX
+ * the used event is placed at the last currently queued buffer, so the
+ * device only notifies us once it has used everything we queued.
+ *
+ * Returns "true" if the callback is armed and we can sleep waiting
+ * for the notification, or "false" if some buffers were already used
+ * and we should poll instead.
+ */
+bool virtqueue_enable_cb_delayed_max(struct virtqueue *_vq)
+{
+	struct vring_virtqueue *vq = to_vvq(_vq);
+
+	if (vq->event_triggered)
+		data_race(vq->event_triggered = false);
+
+	return VIRTQUEUE_CALL(vq, enable_cb_delayed_max);
+}
+EXPORT_SYMBOL_GPL(virtqueue_enable_cb_delayed_max);
+
 /**
  * virtqueue_detach_unused_buf - detach first unused buffer
  * @_vq: the struct virtqueue we're talking about.
diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1b1fb389b89b..92b22c3a24b4 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -27,12 +27,21 @@
  */
 
 
+/*
+ * The driver builds for e500 and for 44x/47x only. TCR[WRC] cannot be
+ * cleared once it is set, so the watchdog can only be stopped by setting a
+ * period that practically never expires. e500 has one: period 0 selects the
+ * most significant time base bit. On 44x/47x period 0 is the shortest
+ * period, 2^21 time base clocks, and the longest is 2^33.
+ */
 #ifdef	CONFIG_PPC_E500
 #define WDTP(x)		((((x)&0x3)<<30)|(((x)&0x3c)<<15))
 #define WDTP_MASK	(WDTP(0x3f))
+#define WDT_CAN_STOP	true
 #else
 #define WDTP(x)		(TCR_WP(x))
 #define WDTP_MASK	(TCR_WP_MASK)
+#define WDT_CAN_STOP	false
 #endif
 
 static bool booke_wdt_enabled;
@@ -118,7 +127,7 @@ static void __booke_wdt_set(void *data)
 
 static void booke_wdt_set(void *data)
 {
-	on_each_cpu(__booke_wdt_set, data, 0);
+	on_each_cpu(__booke_wdt_set, data, 1);
 }
 
 static void __booke_wdt_ping(void *data)
@@ -128,7 +137,7 @@ static void __booke_wdt_ping(void *data)
 
 static int booke_wdt_ping(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_ping, NULL, 0);
+	on_each_cpu(__booke_wdt_ping, NULL, 1);
 
 	return 0;
 }
@@ -153,8 +162,8 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * Only used when WDT_CAN_STOP: setting period 0 effectively disables the
+ * watchdog, as TCR[WRC] cannot be cleared.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -171,7 +180,7 @@ static void __booke_wdt_disable(void *data)
 
 static int booke_wdt_start(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_enable, wdog, 0);
+	on_each_cpu(__booke_wdt_enable, wdog, 1);
 	pr_debug("watchdog enabled (timeout = %u sec)\n", wdog->timeout);
 
 	return 0;
@@ -179,7 +188,19 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
-	on_each_cpu(__booke_wdt_disable, NULL, 0);
+	/*
+	 * Without a period that practically never expires, the disable
+	 * sequence would reset the board: keep the watchdog running and let
+	 * the watchdog core ping it. Ping it now, as the core's first ping
+	 * only comes half a heartbeat later.
+	 */
+	if (!WDT_CAN_STOP) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
+	on_each_cpu(__booke_wdt_disable, NULL, 1);
 	pr_debug("watchdog disabled\n");
 
 	return 0;
diff --git a/drivers/watchdog/dw_wdt.c b/drivers/watchdog/dw_wdt.c
index 869cff2000e6..b0b8f8c8f8f9 100644
--- a/drivers/watchdog/dw_wdt.c
+++ b/drivers/watchdog/dw_wdt.c
@@ -88,6 +88,8 @@ struct dw_wdt {
 	struct dw_wdt_timeout	timeouts[DW_WDT_NUM_TOPS];
 	struct watchdog_device	wdd;
 	struct reset_control	*rst;
+	int			irq;
+	bool			suspended;
 	/* Save/restore */
 	u32			control;
 	u32			timeout;
@@ -362,6 +364,12 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 	struct dw_wdt *dw_wdt = devid;
 	u32 val;
 
+	if (READ_ONCE(dw_wdt->suspended))
+		return IRQ_NONE;
+
+	/* Pairs with mb() in dw_wdt_resume() before accessing MMIO registers. */
+	rmb();
+
 	/*
 	 * We don't clear the IRQ status. It's supposed to be done by the
 	 * following ping operations.
@@ -378,10 +386,23 @@ static irqreturn_t dw_wdt_irq(int irq, void *devid)
 static int dw_wdt_suspend(struct device *dev)
 {
 	struct dw_wdt *dw_wdt = dev_get_drvdata(dev);
+	int err;
 
 	dw_wdt->control = readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 	dw_wdt->timeout = readl(dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 
+	WRITE_ONCE(dw_wdt->suspended, true);
+	if (dw_wdt->irq > 0)
+		synchronize_irq(dw_wdt->irq);
+
+	err = reset_control_assert(dw_wdt->rst);
+	if (err) {
+		/* Pairs with rmb() in dw_wdt_irq(). */
+		mb();
+		WRITE_ONCE(dw_wdt->suspended, false);
+		return err;
+	}
+
 	clk_disable_unprepare(dw_wdt->pclk);
 	clk_disable_unprepare(dw_wdt->clk);
 
@@ -391,23 +412,39 @@ static int dw_wdt_suspend(struct device *dev)
 static int dw_wdt_resume(struct device *dev)
 {
 	struct dw_wdt *dw_wdt = dev_get_drvdata(dev);
-	int err = clk_prepare_enable(dw_wdt->clk);
+	int err;
 
+	err = clk_prepare_enable(dw_wdt->clk);
 	if (err)
 		return err;
 
 	err = clk_prepare_enable(dw_wdt->pclk);
-	if (err) {
-		clk_disable_unprepare(dw_wdt->clk);
-		return err;
-	}
+	if (err)
+		goto unprepare_clk;
+
+	err = reset_control_deassert(dw_wdt->rst);
+	if (err)
+		goto unprepare_pclk;
 
 	writel(dw_wdt->timeout, dw_wdt->regs + WDOG_TIMEOUT_RANGE_REG_OFFSET);
 	writel(dw_wdt->control, dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
 
 	dw_wdt_ping(&dw_wdt->wdd);
 
+	/* Flush posted MMIO writes before unmasking the shared IRQ handler. */
+	readl(dw_wdt->regs + WDOG_CONTROL_REG_OFFSET);
+	/* Pairs with rmb() in dw_wdt_irq() to order MMIO before suspended. */
+	mb();
+	WRITE_ONCE(dw_wdt->suspended, false);
+
 	return 0;
+
+unprepare_pclk:
+	clk_disable_unprepare(dw_wdt->pclk);
+unprepare_clk:
+	clk_disable_unprepare(dw_wdt->clk);
+
+	return err;
 }
 
 static DEFINE_SIMPLE_DEV_PM_OPS(dw_wdt_pm_ops, dw_wdt_suspend, dw_wdt_resume);
@@ -603,7 +640,8 @@ static int dw_wdt_drv_probe(struct platform_device *pdev)
 	 */
 	ret = platform_get_irq_optional(pdev, 0);
 	if (ret > 0) {
-		ret = devm_request_irq(dev, ret, dw_wdt_irq,
+		dw_wdt->irq = ret;
+		ret = devm_request_irq(dev, dw_wdt->irq, dw_wdt_irq,
 				       IRQF_SHARED | IRQF_TRIGGER_RISING,
 				       pdev->name, dw_wdt);
 		if (ret)
diff --git a/drivers/watchdog/imx2_wdt.c b/drivers/watchdog/imx2_wdt.c
index f5c6b95385ec..2cd34810ea48 100644
--- a/drivers/watchdog/imx2_wdt.c
+++ b/drivers/watchdog/imx2_wdt.c
@@ -264,7 +264,7 @@ static void imx2_wdt_action(void *data)
 	clk_disable_unprepare(data);
 }
 
-static int __init imx2_wdt_probe(struct platform_device *pdev)
+static int imx2_wdt_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct imx2_wdt_device *wdev;
@@ -289,10 +289,9 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	}
 
 	wdev->clk = devm_clk_get(dev, NULL);
-	if (IS_ERR(wdev->clk)) {
-		dev_err(dev, "can't get Watchdog clock\n");
-		return PTR_ERR(wdev->clk);
-	}
+	if (IS_ERR(wdev->clk))
+		return dev_err_probe(dev, PTR_ERR(wdev->clk),
+				     "can't get Watchdog clock\n");
 
 	wdog			= &wdev->wdog;
 	wdog->info		= &imx2_wdt_info;
@@ -335,13 +334,6 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	wdev->no_ping = !of_device_is_compatible(dev->of_node, "fsl,imx7d-wdt");
 	platform_set_drvdata(pdev, wdog);
 	watchdog_set_drvdata(wdog, wdev);
-
-	ret = platform_get_irq(pdev, 0);
-	if (ret > 0)
-		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
-				      dev_name(dev), wdog))
-			wdog->info = &imx2_wdt_pretimeout_info;
-
 	watchdog_set_nowayout(wdog, nowayout);
 	watchdog_set_restart_priority(wdog, 128);
 	watchdog_init_timeout(wdog, timeout, dev);
@@ -360,6 +352,16 @@ static int __init imx2_wdt_probe(struct platform_device *pdev)
 	 */
 	regmap_write(wdev->regmap, IMX2_WDT_WMCR, 0);
 
+	/*
+	 * Request the pretimeout interrupt only after the clock is enabled and
+	 * the driver data is set, as the interrupt may already be pending.
+	 */
+	ret = platform_get_irq(pdev, 0);
+	if (ret > 0)
+		if (!devm_request_irq(dev, ret, imx2_wdt_isr, 0,
+				      dev_name(dev), wdog))
+			wdog->info = &imx2_wdt_pretimeout_info;
+
 	return devm_watchdog_register_device(dev, wdog);
 }
 
@@ -474,15 +476,17 @@ static const struct of_device_id imx2_wdt_dt_ids[] = {
 MODULE_DEVICE_TABLE(of, imx2_wdt_dt_ids);
 
 static struct platform_driver imx2_wdt_driver = {
+	.probe		= imx2_wdt_probe,
 	.shutdown	= imx2_wdt_shutdown,
 	.driver		= {
 		.name	= DRIVER_NAME,
 		.pm     = pm_sleep_ptr(&imx2_wdt_pm_ops),
 		.of_match_table = imx2_wdt_dt_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-module_platform_driver_probe(imx2_wdt_driver, imx2_wdt_probe);
+module_platform_driver(imx2_wdt_driver);
 
 MODULE_AUTHOR("Wolfram Sang");
 MODULE_DESCRIPTION("Watchdog driver for IMX2 and later");
diff --git a/drivers/watchdog/octeon-wdt-main.c b/drivers/watchdog/octeon-wdt-main.c
index 0615bb816082..b695fad0ed15 100644
--- a/drivers/watchdog/octeon-wdt-main.c
+++ b/drivers/watchdog/octeon-wdt-main.c
@@ -55,6 +55,8 @@
 #include <linux/cpu.h>
 #include <linux/irq.h>
 #include <linux/irqdomain.h>
+#include <linux/percpu.h>
+#include <linux/spinlock.h>
 
 #include <asm/mipsregs.h>
 #include <asm/uasm.h>
@@ -84,6 +86,7 @@ static unsigned int countdown_reset;
 static unsigned int per_cpu_countdown[NR_CPUS];
 
 static cpumask_t irq_enabled_cpus;
+static DEFINE_PER_CPU(raw_spinlock_t, octeon_wdt_lock);
 
 #define WD_TIMO 60			/* Default heartbeat = 60 seconds */
 
@@ -132,8 +135,11 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 	int cpu = raw_smp_processor_id();
 	unsigned int core = cpu2core(cpu);
 	int node = cpu_to_node(cpu);
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
-	if (do_countdown) {
+	raw_spin_lock_irqsave(lock, flags);
+	if (READ_ONCE(do_countdown)) {
 		if (per_cpu_countdown[cpu] > 0) {
 			/* We're alive, poke the watchdog */
 			cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
@@ -147,6 +153,8 @@ static irqreturn_t octeon_wdt_poke_irq(int cpl, void *dev_id)
 		/* Not open, just ping away... */
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 	}
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return IRQ_HANDLED;
 }
 
@@ -327,6 +335,8 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	unsigned int core;
 	int node;
 	union cvmx_ciu_wdogx ciu_wdog;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 
@@ -340,6 +350,11 @@ static int octeon_wdt_cpu_pre_down(unsigned int cpu)
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
 	free_irq(octeon_wdt_cpu_to_irq(cpu), octeon_wdt_poke_irq);
+
+	raw_spin_lock_irqsave(lock, flags);
+	cpumask_clear_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
+
 	return 0;
 }
 
@@ -351,6 +366,8 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	int node;
 	struct irq_domain *domain;
 	int hwirq;
+	raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+	unsigned long flags;
 
 	core = cpu2core(cpu);
 	node = cpu_to_node(cpu);
@@ -361,7 +378,10 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 	ciu_wdog.u64 = 0;
 	cvmx_write_csr_node(node, CVMX_CIU_WDOGX(core), ciu_wdog.u64);
 
-	per_cpu_countdown[cpu] = countdown_reset;
+	raw_spin_lock_irqsave(lock, flags);
+	per_cpu_countdown[cpu] = READ_ONCE(countdown_reset);
+	cpumask_set_cpu(cpu, &irq_enabled_cpus);
+	raw_spin_unlock_irqrestore(lock, flags);
 
 	if (octeon_has_feature(OCTEON_FEATURE_CIU3)) {
 		/* Must get the domain for the watchdog block */
@@ -384,8 +404,6 @@ static int octeon_wdt_cpu_online(unsigned int cpu)
 		irq_set_affinity(irq, cpumask_of(cpu));
 	}
 
-	cpumask_set_cpu(cpu, &irq_enabled_cpus);
-
 	/* Poke the watchdog to clear out its state */
 	cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(core), 1);
 
@@ -407,18 +425,30 @@ static int octeon_wdt_ping(struct watchdog_device __always_unused *wdog)
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
+		raw_spinlock_t *lock = per_cpu_ptr(&octeon_wdt_lock, cpu);
+		unsigned int reset = READ_ONCE(countdown_reset);
+		unsigned long flags;
+		bool reenable = false;
+
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
-		per_cpu_countdown[cpu] = countdown_reset;
-		if ((countdown_reset || !do_countdown) &&
+
+		raw_spin_lock_irqsave(lock, flags);
+		per_cpu_countdown[cpu] = reset;
+		if ((reset || !READ_ONCE(do_countdown)) &&
 		    !cpumask_test_cpu(cpu, &irq_enabled_cpus)) {
-			/* We have to enable the irq */
-			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 			cpumask_set_cpu(cpu, &irq_enabled_cpus);
+			reenable = true;
 		}
+		raw_spin_unlock_irqrestore(lock, flags);
+
+		if (reenable)
+			enable_irq(octeon_wdt_cpu_to_irq(cpu));
 	}
+	cpus_read_unlock();
 	return 0;
 }
 
@@ -443,7 +473,7 @@ static void octeon_wdt_calc_parameters(int t)
 	 * then to the nmi, so we subtract them off.
 	 */
 
-	countdown_reset = periods > 2 ? periods - 2 : 0;
+	WRITE_ONCE(countdown_reset, periods > 2 ? periods - 2 : 0);
 	heartbeat = t;
 	timeout_cnt = ((octeon_get_io_clock_rate() / divisor) * timeout_sec) >> 8;
 }
@@ -464,6 +494,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 	if (disable)
 		return 0;
 
+	cpus_read_lock();
 	for_each_online_cpu(cpu) {
 		coreid = cpu2core(cpu);
 		node = cpu_to_node(cpu);
@@ -474,6 +505,7 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 		cvmx_write_csr_node(node, CVMX_CIU_WDOGX(coreid), ciu_wdog.u64);
 		cvmx_write_csr_node(node, CVMX_CIU_PP_POKEX(coreid), 1);
 	}
+	cpus_read_unlock();
 	octeon_wdt_ping(wdog); /* Get the irqs back on. */
 	return 0;
 }
@@ -481,13 +513,13 @@ static int octeon_wdt_set_timeout(struct watchdog_device *wdog,
 static int octeon_wdt_start(struct watchdog_device *wdog)
 {
 	octeon_wdt_ping(wdog);
-	do_countdown = 1;
+	WRITE_ONCE(do_countdown, 1);
 	return 0;
 }
 
 static int octeon_wdt_stop(struct watchdog_device *wdog)
 {
-	do_countdown = 0;
+	WRITE_ONCE(do_countdown, 0);
 	octeon_wdt_ping(wdog);
 	return 0;
 }
@@ -518,7 +550,10 @@ static enum cpuhp_state octeon_wdt_online;
  */
 static int __init octeon_wdt_init(void)
 {
-	int ret;
+	int cpu, ret;
+
+	for_each_possible_cpu(cpu)
+		raw_spin_lock_init(per_cpu_ptr(&octeon_wdt_lock, cpu));
 
 	octeon_wdt_bootvector = cvmx_boot_vector_get();
 	if (!octeon_wdt_bootvector) {
diff --git a/drivers/watchdog/orion_wdt.c b/drivers/watchdog/orion_wdt.c
index 0ea946823b0a..7e43f73d30eb 100644
--- a/drivers/watchdog/orion_wdt.c
+++ b/drivers/watchdog/orion_wdt.c
@@ -22,6 +22,8 @@
 #include <linux/err.h>
 #include <linux/of.h>
 #include <linux/of_device.h>
+#include <linux/spinlock.h>
+#include <linux/stringify.h>
 
 /* RSTOUT mask register physical address for Orion5x, Kirkwood and Dove */
 #define ORION_RSTOUT_MASK_OFFSET	0x20108
@@ -74,6 +76,8 @@ struct orion_watchdog {
 	unsigned long clk_rate;
 	struct clk *clk;
 	const struct orion_watchdog_data *data;
+	/* Serializes TIMER1 enable updates in ping against stop */
+	spinlock_t lock;
 };
 
 static int orion_wdt_clock_init(struct platform_device *pdev,
@@ -180,15 +184,59 @@ static int armadaxp_wdt_clock_init(struct platform_device *pdev,
 	return 0;
 }
 
+/*
+ * TIMER1 provides the pretimeout. Only run it while a pretimeout is set,
+ * otherwise it expires together with the watchdog and reports a
+ * pretimeout that was never asked for. Load its counter if needed and
+ * return the TIMER1_ENABLE_BIT value for TIMER_CTRL.
+ */
+static u32 orion_wdt_load_pretimeout(struct watchdog_device *wdt_dev)
+{
+	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
+
+	if (!wdt_dev->pretimeout)
+		return 0;
+
+	writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
+	       dev->reg + TIMER1_VAL_OFF);
+	return TIMER1_ENABLE_BIT;
+}
+
 static int orion_wdt_ping(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
 	/* Reload watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
+		/*
+		 * The shutdown callback stops the watchdog without the
+		 * watchdog core's lock, so a ping can race with it. Only
+		 * update TIMER1 while the watchdog is still enabled, so that
+		 * a late ping cannot restart TIMER1 after the stop.
+		 */
+		spin_lock(&dev->lock);
+		if (readl(dev->reg + TIMER_CTRL) & dev->data->wdt_enable_bit)
+			atomic_io_modify(dev->reg + TIMER_CTRL,
+					 TIMER1_ENABLE_BIT,
+					 orion_wdt_load_pretimeout(wdt_dev));
+		spin_unlock(&dev->lock);
+	}
+
+	return 0;
+}
+
+static int orion_wdt_set_pretimeout(struct watchdog_device *wdt_dev,
+				    unsigned int pretimeout)
+{
+	wdt_dev->pretimeout = pretimeout;
+
+	/*
+	 * The pretimeout counts from the last ping, so restart both
+	 * counters to apply it now rather than at the next ping.
+	 */
+	if (watchdog_active(wdt_dev))
+		return orion_wdt_ping(wdt_dev);
 
 	return 0;
 }
@@ -201,17 +249,14 @@ static int armada375_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		writel(dev->clk_rate * (wdt_dev->timeout - wdt_dev->pretimeout),
-		       dev->reg + TIMER1_VAL_OFF);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -231,14 +276,14 @@ static int armada370_start(struct watchdog_device *wdt_dev)
 	/* Set watchdog duration */
 	writel(dev->clk_rate * wdt_dev->timeout,
 	       dev->reg + dev->data->wdt_counter_offset);
+	reg = dev->data->wdt_enable_bit;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+		reg |= orion_wdt_load_pretimeout(wdt_dev);
 
 	/* Clear the watchdog expiration bit */
 	atomic_io_modify(dev->reg + TIMER_A370_STATUS, WDT_A370_EXPIRED, 0);
 
-	/* Enable watchdog timer */
-	reg = dev->data->wdt_enable_bit;
-	if (dev->wdt.info->options & WDIOF_PRETIMEOUT)
-		reg |= TIMER1_ENABLE_BIT;
+	/* Enable watchdog timer, and TIMER1 with it for a pretimeout */
 	atomic_io_modify(dev->reg + TIMER_CTRL, reg, reg);
 
 	/* Enable reset on watchdog */
@@ -291,7 +336,7 @@ static int orion_stop(struct watchdog_device *wdt_dev)
 static int armada375_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	atomic_io_modify(dev->rstout_mask, dev->data->rstout_mask_bit,
@@ -302,9 +347,17 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
+
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
 
 	return 0;
 }
@@ -312,7 +365,7 @@ static int armada375_stop(struct watchdog_device *wdt_dev)
 static int armada370_stop(struct watchdog_device *wdt_dev)
 {
 	struct orion_watchdog *dev = watchdog_get_drvdata(wdt_dev);
-	u32 reg, mask;
+	u32 reg, mask, status;
 
 	/* Disable reset on watchdog */
 	reg = readl(dev->rstout);
@@ -321,9 +374,17 @@ static int armada370_stop(struct watchdog_device *wdt_dev)
 
 	/* Disable watchdog timer */
 	mask = dev->data->wdt_enable_bit;
-	if (wdt_dev->info->options & WDIOF_PRETIMEOUT)
+	status = WDT_A370_EXPIRED;
+	if (wdt_dev->info->options & WDIOF_PRETIMEOUT) {
 		mask |= TIMER1_ENABLE_BIT;
+		status |= TIMER1_STATUS_BIT;
+	}
+	spin_lock(&dev->lock);
 	atomic_io_modify(dev->reg + TIMER_CTRL, mask, 0);
+	spin_unlock(&dev->lock);
+
+	/* Don't leave an expiry or pretimeout event pending */
+	atomic_io_modify(dev->reg + TIMER_A370_STATUS, status, 0);
 
 	return 0;
 }
@@ -379,6 +440,7 @@ static const struct watchdog_ops orion_wdt_ops = {
 	.start = orion_wdt_start,
 	.stop = orion_wdt_stop,
 	.ping = orion_wdt_ping,
+	.set_pretimeout = orion_wdt_set_pretimeout,
 	.get_timeleft = orion_wdt_get_timeleft,
 };
 
@@ -556,13 +618,15 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	struct orion_watchdog *dev;
 	const struct of_device_id *match;
 	unsigned int wdt_max_duration;	/* (seconds) */
-	int ret, irq;
+	int ret, irq, pre_irq;
 
 	dev = devm_kzalloc(&pdev->dev, sizeof(struct orion_watchdog),
 			   GFP_KERNEL);
 	if (!dev)
 		return -ENOMEM;
 
+	spin_lock_init(&dev->lock);
+
 	match = of_match_device(orion_wdt_of_match_table, &pdev->dev);
 	if (!match)
 		/* Default legacy match */
@@ -593,6 +657,18 @@ static int orion_wdt_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, &dev->wdt);
 	watchdog_set_drvdata(&dev->wdt, dev);
 
+	/*
+	 * Optional 2nd interrupt for pretimeout. Look it up before stopping
+	 * the watchdog, so that the stop also stops TIMER1.
+	 */
+	pre_irq = platform_get_irq_optional(pdev, 1);
+	if (pre_irq < 0 && pre_irq != -ENXIO) {
+		ret = pre_irq;
+		goto disable_clk;
+	}
+	if (pre_irq > 0)
+		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
+
 	/*
 	 * Let's make sure the watchdog is fully stopped, unless it's
 	 * explicitly enabled. This may be the case if the module was
@@ -621,15 +697,8 @@ static int orion_wdt_probe(struct platform_device *pdev)
 			goto disable_clk;
 	}
 
-	/* Optional 2nd interrupt for pretimeout */
-	irq = platform_get_irq_optional(pdev, 1);
-	if (irq < 0 && irq != -ENXIO) {
-		ret = irq;
-		goto disable_clk;
-	}
-	if (irq > 0) {
-		orion_wdt_info.options |= WDIOF_PRETIMEOUT;
-		ret = devm_request_irq(&pdev->dev, irq, orion_wdt_pre_irq,
+	if (pre_irq > 0) {
+		ret = devm_request_irq(&pdev->dev, pre_irq, orion_wdt_pre_irq,
 				       0, pdev->name, dev);
 		if (ret < 0)
 			goto disable_clk;
@@ -687,7 +756,7 @@ MODULE_PARM_DESC(heartbeat, "Initial watchdog heartbeat in seconds");
 
 module_param(nowayout, bool, 0);
 MODULE_PARM_DESC(nowayout, "Watchdog cannot be stopped once started (default="
-				__MODULE_STRING(WATCHDOG_NOWAYOUT) ")");
+				__stringify(WATCHDOG_NOWAYOUT) ")");
 
 MODULE_LICENSE("GPL v2");
 MODULE_ALIAS("platform:orion_wdt");
diff --git a/drivers/watchdog/qcom-wdt.c b/drivers/watchdog/qcom-wdt.c
index 4eb1bf979012..9bf796dbd445 100644
--- a/drivers/watchdog/qcom-wdt.c
+++ b/drivers/watchdog/qcom-wdt.c
@@ -251,6 +251,7 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	struct device *dev = &pdev->dev;
 	struct qcom_wdt *wdt;
 	struct resource *res;
+	struct resource cpu_res;
 	struct device_node *np = dev->of_node;
 	const struct qcom_wdt_match_data *data;
 	u32 percpu_offset;
@@ -275,10 +276,12 @@ static int qcom_wdt_probe(struct platform_device *pdev)
 	if (of_property_read_u32(np, "cpu-offset", &percpu_offset))
 		percpu_offset = 0;
 
-	res->start += percpu_offset;
-	res->end += percpu_offset;
+	/* Do not modify the platform resource: probe can run again */
+	cpu_res = *res;
+	cpu_res.start += percpu_offset;
+	cpu_res.end += percpu_offset;
 
-	wdt->base = devm_ioremap_resource(dev, res);
+	wdt->base = devm_ioremap_resource(dev, &cpu_res);
 	if (IS_ERR(wdt->base))
 		return PTR_ERR(wdt->base);
 
diff --git a/drivers/watchdog/realtek_otto_wdt.c b/drivers/watchdog/realtek_otto_wdt.c
index 35d34834ce04..0073eb8a2b7d 100644
--- a/drivers/watchdog/realtek_otto_wdt.c
+++ b/drivers/watchdog/realtek_otto_wdt.c
@@ -166,7 +166,7 @@ static int otto_wdt_restart(struct watchdog_device *wdev, unsigned long reboot_m
 	u32 reset_mode;
 	u32 v;
 
-	disable_irq(ctrl->irq_phase1);
+	disable_irq_nosync(ctrl->irq_phase1);
 
 	switch (reboot_mode) {
 	case REBOOT_SOFT:
diff --git a/fs/autofs/autofs_i.h b/fs/autofs/autofs_i.h
index 4fd555528c5d..7729a876545d 100644
--- a/fs/autofs/autofs_i.h
+++ b/fs/autofs/autofs_i.h
@@ -23,7 +23,6 @@
 #include <linux/mutex.h>
 #include <linux/spinlock.h>
 #include <linux/list.h>
-#include <linux/completion.h>
 #include <linux/file.h>
 #include <linux/magic.h>
 #include <linux/fs_context.h>
@@ -59,7 +58,8 @@ struct autofs_info {
 	struct dentry	*dentry;
 	int		flags;
 
-	struct completion expire_complete;
+	wait_queue_head_t expire_wait;
+	unsigned long expire_seq;
 
 	struct list_head active;
 
diff --git a/fs/autofs/expire.c b/fs/autofs/expire.c
index 5c2d459e1e48..de7d3dc7c137 100644
--- a/fs/autofs/expire.c
+++ b/fs/autofs/expire.c
@@ -296,7 +296,6 @@ static struct dentry *autofs_expire_direct(struct super_block *sb,
 		if (!autofs_direct_busy(mnt, root, timeout, how)) {
 			spin_lock(&sbi->fs_lock);
 			ino->flags |= AUTOFS_INF_EXPIRING;
-			init_completion(&ino->expire_complete);
 			spin_unlock(&sbi->fs_lock);
 			return root;
 		}
@@ -481,7 +480,6 @@ static struct dentry *autofs_expire_indirect(struct super_block *sb,
 found:
 	pr_debug("returning %p %pd\n", expired, expired);
 	ino->flags |= AUTOFS_INF_EXPIRING;
-	init_completion(&ino->expire_complete);
 	spin_unlock(&sbi->fs_lock);
 	return expired;
 }
@@ -491,6 +489,7 @@ int autofs_expire_wait(const struct path *path, int rcu_walk)
 	struct dentry *dentry = path->dentry;
 	struct autofs_sb_info *sbi = autofs_sbi(dentry->d_sb);
 	struct autofs_info *ino = autofs_dentry_ino(dentry);
+	unsigned long expire_seq;
 	int status;
 	int state;
 
@@ -513,12 +512,14 @@ int autofs_expire_wait(const struct path *path, int rcu_walk)
 		goto retry;
 	}
 	if (state & AUTOFS_INF_EXPIRING) {
+		expire_seq = ino->expire_seq;
 		spin_unlock(&sbi->fs_lock);
 
 		pr_debug("waiting for expire %p name=%pd\n", dentry, dentry);
 
 		status = autofs_wait(sbi, path, NFY_NONE);
-		wait_for_completion(&ino->expire_complete);
+		wait_event(ino->expire_wait,
+			   READ_ONCE(ino->expire_seq) != expire_seq);
 
 		pr_debug("expire done status=%d\n", status);
 
@@ -564,7 +565,8 @@ int autofs_expire_run(struct super_block *sb,
 	/* avoid rapid-fire expire attempts if expiry fails */
 	ino->last_used = jiffies;
 	ino->flags &= ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
-	complete_all(&ino->expire_complete);
+	ino->expire_seq++;
+	wake_up_all(&ino->expire_wait);
 	spin_unlock(&sbi->fs_lock);
 
 	dput(dentry);
@@ -596,7 +598,8 @@ int autofs_do_expire_multi(struct super_block *sb, struct vfsmount *mnt,
 		/* avoid rapid-fire expire attempts if expiry fails */
 		ino->last_used = jiffies;
 		ino->flags &= ~(AUTOFS_INF_EXPIRING|AUTOFS_INF_WANT_EXPIRE);
-		complete_all(&ino->expire_complete);
+		ino->expire_seq++;
+		wake_up_all(&ino->expire_wait);
 		spin_unlock(&sbi->fs_lock);
 		dput(dentry);
 	}
diff --git a/fs/autofs/inode.c b/fs/autofs/inode.c
index 066c16f2ea56..c7b574153aaf 100644
--- a/fs/autofs/inode.c
+++ b/fs/autofs/inode.c
@@ -17,6 +17,7 @@ struct autofs_info *autofs_new_ino(struct autofs_sb_info *sbi)
 	if (ino) {
 		INIT_LIST_HEAD(&ino->active);
 		INIT_LIST_HEAD(&ino->expiring);
+		init_waitqueue_head(&ino->expire_wait);
 		ino->last_used = jiffies;
 		ino->sbi = sbi;
 		ino->exp_timeout = -1;
diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
index c75c6d8b6714..e3bf5494885a 100644
--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -593,6 +593,7 @@ void inode_switch_wbs_work_fn(struct work_struct *work)
 	struct bdi_writeback *new_wb = container_of(work, struct bdi_writeback,
 						    switch_work);
 	struct inode_switch_wbs_context *isw, *next_isw;
+	struct backing_dev_info *bdi = new_wb->bdi;
 	struct llist_node *list;
 
 	list = llist_del_all(&new_wb->switch_wbs_ctxs);
@@ -605,9 +606,12 @@ void inode_switch_wbs_work_fn(struct work_struct *work)
 
 	/*
 	 * Grab our reference to wb so that it cannot get freed under us
-	 * after we process all the isw items.
+	 * after we process all the isw items. wb_get() is a no-op for the
+	 * root wb, so also grab a reference to the bdi. That keeps the root
+	 * wb alive as well.
 	 */
 	wb_get(new_wb);
+	bdi_get(bdi);
 	/*
 	 * In addition to synchronizing among switchers, I_WB_SWITCH
 	 * tells the RCU protected stat update paths to grab the i_page
@@ -620,6 +624,7 @@ void inode_switch_wbs_work_fn(struct work_struct *work)
 	llist_for_each_entry_safe(isw, next_isw, list, list)
 		process_inode_switch_wbs(new_wb, isw);
 	wb_put(new_wb);
+	bdi_put(bdi);
 }
 
 static bool inode_prepare_wbs_switch(struct inode *inode,
diff --git a/fs/fuse/dax.c b/fs/fuse/dax.c
index b7912362b435..34e145db7aa0 100644
--- a/fs/fuse/dax.c
+++ b/fs/fuse/dax.c
@@ -384,7 +384,7 @@ static void inode_reclaim_dmap_range(struct fuse_conn_dax *fcd,
  * that fuse inode interval tree. If that lock is taken then lock validator
  * complains of deadlock situation w.r.t fs_reclaim lock.
  */
-void fuse_dax_inode_cleanup(struct inode *inode)
+void fuse_vdax_inode_cleanup(struct inode *inode)
 {
 	struct fuse_conn *fc = get_fuse_conn(inode);
 	struct fuse_inode *fi = get_fuse_inode(inode);
diff --git a/fs/fuse/dir.c b/fs/fuse/dir.c
index 8cb09aa8edc8..e3ad2cac7f3f 100644
--- a/fs/fuse/dir.c
+++ b/fs/fuse/dir.c
@@ -2178,7 +2178,7 @@ int fuse_do_setattr(struct mnt_idmap *idmap, struct dentry *dentry,
 		is_truncate = true;
 	}
 
-	if (FUSE_IS_DAX(inode) && is_truncate) {
+	if (FUSE_IS_VDAX(inode) && is_truncate) {
 		filemap_invalidate_lock(mapping);
 		fault_blocked = true;
 		err = fuse_dax_break_layouts(inode, 0, -1);
diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 0e8858ceafbf..77abe2c56202 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -119,7 +119,7 @@ static void fuse_file_put(struct fuse_file *ff, bool sync)
 			 * DAX inodes may need to issue a number of synchronous
 			 * request for clearing the mappings.
 			 */
-			if (ra && ra->inode && FUSE_IS_DAX(ra->inode))
+			if (ra && ra->inode && FUSE_IS_VDAX(ra->inode))
 				args->may_block = true;
 			args->end = fuse_release_end;
 			if (fuse_simple_background(ff->fm, args,
@@ -256,7 +256,7 @@ static int fuse_open(struct inode *inode, struct file *file)
 	int err;
 	bool is_truncate = (file->f_flags & O_TRUNC) && fc->atomic_o_trunc;
 	bool is_wb_truncate = is_truncate && fc->writeback_cache;
-	bool dax_truncate = is_truncate && FUSE_IS_DAX(inode);
+	bool dax_truncate = is_truncate && FUSE_IS_VDAX(inode);
 
 	if (fuse_is_bad(inode))
 		return -EIO;
@@ -1861,7 +1861,7 @@ static ssize_t fuse_file_read_iter(struct kiocb *iocb, struct iov_iter *to)
 	if (fuse_is_bad(inode))
 		return -EIO;
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_read_iter(iocb, to);
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
@@ -1882,7 +1882,7 @@ static ssize_t fuse_file_write_iter(struct kiocb *iocb, struct iov_iter *from)
 	if (fuse_is_bad(inode))
 		return -EIO;
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_write_iter(iocb, from);
 
 	/* FOPEN_DIRECT_IO overrides FOPEN_PASSTHROUGH */
@@ -2425,7 +2425,7 @@ static int fuse_file_mmap(struct file *file, struct vm_area_struct *vma)
 	struct inode *inode = file_inode(file);
 
 	/* DAX mmap is superior to direct_io mmap */
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		return fuse_dax_mmap(file, vma);
 
 	/*
@@ -2896,7 +2896,7 @@ static long fuse_file_fallocate(struct file *file, int mode, loff_t offset,
 		.mode = mode
 	};
 	int err;
-	bool block_faults = FUSE_IS_DAX(inode) &&
+	bool block_faults = FUSE_IS_VDAX(inode) &&
 		(!(mode & FALLOC_FL_KEEP_SIZE) ||
 		 (mode & (FALLOC_FL_PUNCH_HOLE | FALLOC_FL_ZERO_RANGE)));
 
diff --git a/fs/fuse/fuse_i.h b/fs/fuse/fuse_i.h
index 5f8616c9ecee..e3519e554b87 100644
--- a/fs/fuse/fuse_i.h
+++ b/fs/fuse/fuse_i.h
@@ -1219,7 +1219,7 @@ void fuse_free_conn(struct fuse_conn *fc);
 
 /* dax.c */
 
-#define FUSE_IS_DAX(inode) (IS_ENABLED(CONFIG_FUSE_DAX) && IS_DAX(inode))
+#define FUSE_IS_VDAX(inode) (IS_ENABLED(CONFIG_FUSE_DAX) && IS_DAX(inode))
 
 ssize_t fuse_dax_read_iter(struct kiocb *iocb, struct iov_iter *to);
 ssize_t fuse_dax_write_iter(struct kiocb *iocb, struct iov_iter *from);
@@ -1230,7 +1230,7 @@ int fuse_dax_conn_alloc(struct fuse_conn *fc, enum fuse_dax_mode mode,
 void fuse_dax_conn_free(struct fuse_conn *fc);
 bool fuse_dax_inode_alloc(struct super_block *sb, struct fuse_inode *fi);
 void fuse_dax_inode_init(struct inode *inode, unsigned int flags);
-void fuse_dax_inode_cleanup(struct inode *inode);
+void fuse_vdax_inode_cleanup(struct inode *inode);
 void fuse_dax_dontcache(struct inode *inode, unsigned int flags);
 bool fuse_dax_check_alignment(struct fuse_conn *fc, unsigned int map_alignment);
 void fuse_dax_cancel_work(struct fuse_conn *fc);
diff --git a/fs/fuse/inode.c b/fs/fuse/inode.c
index e9552be3637b..59d06d78bb11 100644
--- a/fs/fuse/inode.c
+++ b/fs/fuse/inode.c
@@ -144,30 +144,47 @@ static void fuse_cleanup_submount_lookup(struct fuse_conn *fc,
 static void fuse_evict_inode(struct inode *inode)
 {
 	struct fuse_inode *fi = get_fuse_inode(inode);
+	struct fuse_conn *fc = get_fuse_conn(inode);
 
 	/* Will write inode on close/munmap and in all other dirtiers */
 	WARN_ON(inode_state_read_once(inode) & I_DIRTY_INODE);
 
-	if (FUSE_IS_DAX(inode))
+	if (FUSE_IS_VDAX(inode))
 		dax_break_layout_final(inode);
 
 	truncate_inode_pages_final(&inode->i_data);
 	clear_inode(inode);
-	if (inode->i_sb->s_flags & SB_ACTIVE) {
-		struct fuse_conn *fc = get_fuse_conn(inode);
-
-		if (FUSE_IS_DAX(inode))
-			fuse_dax_inode_cleanup(inode);
-		if (fi->nlookup) {
-			fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
-					       fi->nlookup);
-			fi->forget = NULL;
-		}
+	/*
+	 * Must be done unconditionally: the DAX ranges owned by this inode
+	 * are freed nowhere else, so skipping this on an inactive
+	 * superblock would leak them.
+	 */
+	if (FUSE_IS_VDAX(inode))
+		fuse_vdax_inode_cleanup(inode);
+	/*
+	 * Must be done unconditionally as well: on a submount unmount the
+	 * connection stays alive and no FUSE_DESTROY is sent, so without
+	 * this the server keeps the lookup counts of every inode in the
+	 * submount for the lifetime of the connection.  The
+	 * fuse_submount_lookup object is freed nowhere else, so skipping it
+	 * leaks that too.  On a full unmount or an aborted connection the
+	 * input queue is already disconnected, so fuse_chan_queue_forget()
+	 * just frees the forget.  A failed mount does not disconnect the
+	 * queue, but the only inode it evicts is the root, which carries
+	 * neither a lookup count nor a submount lookup.
+	 */
+	if (fi->nlookup) {
+		fuse_chan_queue_forget(fc->chan, fi->forget, fi->nodeid,
+				       fi->nlookup);
+		fi->forget = NULL;
+	}
 
-		if (fi->submount_lookup) {
-			fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
-			fi->submount_lookup = NULL;
-		}
+	if (fi->submount_lookup) {
+		fuse_cleanup_submount_lookup(fc, fi->submount_lookup);
+		fi->submount_lookup = NULL;
+	}
+
+	if (inode->i_sb->s_flags & SB_ACTIVE) {
 		/*
 		 * Evict of non-deleted inode may race with outstanding
 		 * LOOKUP/READDIRPLUS requests and result in inconsistency when
@@ -1038,12 +1055,23 @@ dev_t fuse_conn_get_id(struct fuse_conn *fc)
 static struct inode *fuse_get_root_inode(struct super_block *sb, unsigned int mode)
 {
 	struct fuse_attr attr;
+	struct inode *inode;
+
 	memset(&attr, 0, sizeof(attr));
 
 	attr.mode = mode;
 	attr.ino = FUSE_ROOT_ID;
 	attr.nlink = 1;
-	return fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	inode = fuse_iget(sb, FUSE_ROOT_ID, 0, &attr, 0, 0, 0);
+	/*
+	 * The root is not looked up, so the server holds no lookup count for
+	 * it and must never be sent a FUSE_FORGET for FUSE_ROOT_ID.
+	 * fuse_iget() incremented nlookup, though, so undo it here.
+	 */
+	if (inode)
+		get_fuse_inode(inode)->nlookup--;
+
+	return inode;
 }
 
 struct fuse_inode_handle {
diff --git a/fs/fuse/iomode.c b/fs/fuse/iomode.c
index b31da3b021a5..f2a01b288f60 100644
--- a/fs/fuse/iomode.c
+++ b/fs/fuse/iomode.c
@@ -200,7 +200,7 @@ int fuse_file_io_open(struct file *file, struct inode *inode)
 	 * io modes are not relevant with DAX and with server that does not
 	 * implement open.
 	 */
-	if (FUSE_IS_DAX(inode) || !ff->args)
+	if (FUSE_IS_VDAX(inode) || !ff->args)
 		return 0;
 
 	/*
diff --git a/fs/internal.h b/fs/internal.h
index 67aa0444351b..5367479d4aba 100644
--- a/fs/internal.h
+++ b/fs/internal.h
@@ -264,6 +264,7 @@ int do_statx_fd(int fd, unsigned int flags, unsigned int mask,
 /*
  * fs/splice.c:
  */
+void pipe_clear_nowait(struct file *file);
 ssize_t splice_file_to_pipe(struct file *in,
 			    struct pipe_inode_info *opipe,
 			    loff_t *offset,
diff --git a/fs/iomap/direct-io.c b/fs/iomap/direct-io.c
index b0feb3bb8266..36a23dfacde2 100644
--- a/fs/iomap/direct-io.c
+++ b/fs/iomap/direct-io.c
@@ -64,16 +64,8 @@ static struct bio *iomap_dio_alloc_bio(const struct iomap_iter *iter,
 static void iomap_dio_submit_bio(const struct iomap_iter *iter,
 		struct iomap_dio *dio, struct bio *bio, loff_t pos)
 {
-	struct kiocb *iocb = dio->iocb;
-
 	atomic_inc(&dio->ref);
 
-	/* Sync dio can't be polled reliably */
-	if ((iocb->ki_flags & IOCB_HIPRI) && !is_sync_kiocb(iocb)) {
-		bio->bi_opf |= REQ_POLLED;
-		WRITE_ONCE(iocb->private, bio);
-	}
-
 	if (dio->dops && dio->dops->submit_io) {
 		dio->dops->submit_io(iter, bio, pos);
 	} else {
@@ -94,8 +86,9 @@ static inline bool should_report_dio_fserror(int error)
 	switch (error) {
 	case 0:
 	case -EAGAIN:
+	case -EINTR:
 	case -ENOTBLK:
-		/* don't send fsnotify for success or magic retry codes */
+		/* don't send fsnotify for success, signals or retry codes */
 		return false;
 	default:
 		return true;
@@ -334,6 +327,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 		struct iomap_dio *dio, loff_t pos, unsigned int alignment,
 		blk_opf_t op)
 {
+	struct kiocb *iocb = dio->iocb;
 	unsigned int nr_vecs;
 	struct bio *bio;
 	ssize_t ret;
@@ -347,7 +341,7 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 	fscrypt_set_bio_crypt_ctx(bio, iter->inode, pos, GFP_KERNEL);
 	bio->bi_iter.bi_sector = iomap_sector(&iter->iomap, pos);
 	bio->bi_write_hint = iter->inode->i_write_hint;
-	bio->bi_ioprio = dio->iocb->ki_ioprio;
+	bio->bi_ioprio = iocb->ki_ioprio;
 	bio->bi_private = dio;
 	bio->bi_end_io = iomap_dio_bio_end_io;
 
@@ -386,10 +380,16 @@ static ssize_t iomap_dio_bio_iter_one(struct iomap_iter *iter,
 		bio_set_pages_dirty(bio);
 
 	/*
-	 * We can only poll for single bio I/Os.
+	 * Only async bios can be polled, and polling is only supported
+	 * for a single bio covering the entire request.  Once that bio
+	 * is submitted the iteration is done, so a short I/O can't make
+	 * __iomap_dio_rw() wait for it later.
 	 */
-	if (iov_iter_count(dio->submit.iter))
-		dio->iocb->ki_flags &= ~IOCB_HIPRI;
+	if ((iocb->ki_flags & IOCB_HIPRI) && !dio->wait_for_completion &&
+	    pos == iocb->ki_pos && bio->bi_iter.bi_size == iter->len) {
+		bio->bi_opf |= REQ_POLLED;
+		WRITE_ONCE(iocb->private, bio);
+	}
 	iomap_dio_submit_bio(iter, dio, bio, pos);
 	return ret;
 
@@ -531,9 +531,14 @@ static int iomap_dio_bio_iter(struct iomap_iter *iter, struct iomap_dio *dio)
 	/*
 	 * The rules for polled IO completions follow the guidelines as the
 	 * ones we set for inline and deferred completions. If none of those
-	 * are available for this IO, clear the polled flag.
+	 * are available for this IO, or if a sub-block write at or beyond EOF
+	 * will submit a tail-zeroing bio (matching the check below), clear the
+	 * polled flag.
 	 */
-	if (dio->flags & IOMAP_DIO_COMP_WORK)
+	if ((dio->flags & IOMAP_DIO_COMP_WORK) ||
+	    ((dio->flags & IOMAP_DIO_WRITE) &&
+	     ((pos + length) & (fs_block_size - 1)) &&
+	     pos + length >= i_size_read(inode)))
 		dio->iocb->ki_flags &= ~IOCB_HIPRI;
 
 	if (need_zeroout) {
@@ -729,6 +734,7 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	dio->error = 0;
 	dio->flags = dio_flags & (IOMAP_DIO_FSBLOCK_ALIGNED | IOMAP_DIO_BOUNCE);
 	dio->done_before = done_before;
+	dio->wait_for_completion = wait_for_completion;
 
 	dio->submit.iter = iter;
 	dio->submit.waiter = current;
@@ -822,15 +828,9 @@ __iomap_dio_rw(struct kiocb *iocb, struct iov_iter *iter,
 	inode_dio_begin(inode);
 
 	blk_start_plug(&plug);
-	while ((ret = iomap_iter(&iomi, ops)) > 0) {
+	while ((ret = iomap_iter(&iomi, ops)) > 0)
 		iomi.status = iomap_dio_iter(&iomi, dio);
 
-		/*
-		 * We can only poll for single bio I/Os.
-		 */
-		iocb->ki_flags &= ~IOCB_HIPRI;
-	}
-
 	blk_finish_plug(&plug);
 
 	/*
@@ -1076,7 +1076,7 @@ ssize_t __iomap_dio_read_simple(struct kiocb *iocb, struct iov_iter *iter,
 	}
 	bio->bi_end_io = iomap_dio_simple_end_io;
 	submit_bio(bio);
-	trace_iomap_dio_rw_queued(iomi->inode, iocb->ki_pos, iomi->len);
+	trace_iomap_dio_rw_queued(iomi->inode, iomi->pos, iomi->len);
 	return -EIOCBQUEUED;
 
 out_bio_release_pages:
diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index f97bcfce2212..c4ee80717cca 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -666,13 +666,18 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	if (!kn)
 		goto err_out1;
 
+	/* must be set before the idr publishes @kn to lookups by id */
+	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
+
 	idr_preload(GFP_KERNEL);
 	spin_lock(&root->kernfs_idr_lock);
 	ret = idr_alloc_cyclic(&root->ino_idr, kn, 1, 0, GFP_ATOMIC);
-	if (ret >= 0 && ret < root->last_id_lowbits)
-		root->id_highbits++;
+	if (ret >= 0) {
+		if (ret <= root->last_id_lowbits)
+			root->id_highbits++;
+		root->last_id_lowbits = ret;
+	}
 	id_highbits = root->id_highbits;
-	root->last_id_lowbits = ret;
 	spin_unlock(&root->kernfs_idr_lock);
 	idr_preload_end();
 	if (ret < 0)
@@ -681,7 +686,6 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
 	kn->id = (u64)id_highbits << 32 | ret;
 
 	atomic_set(&kn->count, 1);
-	atomic_set(&kn->active, KN_DEACTIVATED_BIAS);
 	RB_CLEAR_NODE(&kn->rb);
 
 	rcu_assign_pointer(kn->name, name);
@@ -714,14 +718,16 @@ static struct kernfs_node *__kernfs_new_node(struct kernfs_root *root,
  err_out4:
 	RCU_INIT_POINTER(kn->__parent, NULL);
 	kernfs_put(parent);
-	if (kn->iattr) {
+	if (kn->iattr)
 		simple_xattrs_free(&root->xa_cache, &kn->iattr->xattrs, NULL);
-		kmem_cache_free(kernfs_iattrs_cache, kn->iattr);
-	}
  err_out3:
 	spin_lock(&root->kernfs_idr_lock);
 	idr_remove(&root->ino_idr, (u32)kernfs_ino(kn));
 	spin_unlock(&root->kernfs_idr_lock);
+	/* a lookup by id may still see @kn, this also frees @name and iattr */
+	call_rcu(&kn->rcu, kernfs_free_rcu);
+	return NULL;
+
  err_out2:
 	kmem_cache_free(kernfs_node_cache, kn);
  err_out1:
@@ -1436,13 +1442,20 @@ static void kernfs_activate_one(struct kernfs_node *kn)
 {
 	lockdep_assert_held_write(&kernfs_root(kn)->kernfs_rwsem);
 
-	kn->flags |= KERNFS_ACTIVATED;
+	/*
+	 * Before the first activation nothing can hold an active reference,
+	 * even on a hidden node.  A node that kernfs_show() shows again can
+	 * still hold one, taken back by kernfs_unbreak_active_protection().
+	 */
+	if (!(kn->flags & KERNFS_ACTIVATED)) {
+		WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
+		kn->flags |= KERNFS_ACTIVATED;
+	}
 
 	if (kernfs_active(kn) || (kn->flags & (KERNFS_HIDDEN | KERNFS_REMOVING)))
 		return;
 
 	WARN_ON_ONCE(rcu_access_pointer(kn->__parent) && RB_EMPTY_NODE(&kn->rb));
-	WARN_ON_ONCE(atomic_read(&kn->active) != KN_DEACTIVATED_BIAS);
 
 	atomic_sub(KN_DEACTIVATED_BIAS, &kn->active);
 }
@@ -1679,8 +1692,10 @@ void kernfs_unbreak_active_protection(struct kernfs_node *kn)
 	 * finishes and this temporary bump can't break anything.  If @kn
 	 * is alive, nothing changes.  If @kn is being deactivated, the
 	 * soon-to-follow put will either finish deactivation or restore
-	 * deactivated state.  If @kn is already removed, the temporary
-	 * bump is guaranteed to be gone before @kn is released.
+	 * deactivated state.  If kernfs_show() hides and shows @kn again
+	 * before the put, the put still drops the bump.  If @kn is already
+	 * removed, the temporary bump is guaranteed to be gone before @kn
+	 * is released.
 	 */
 	atomic_inc(&kn->active);
 	if (kernfs_lockdep(kn))
diff --git a/fs/kernfs/file.c b/fs/kernfs/file.c
index f2c59b7e703f..5f764190e8f2 100644
--- a/fs/kernfs/file.c
+++ b/fs/kernfs/file.c
@@ -23,7 +23,8 @@ struct kernfs_open_node {
 	atomic_t		event;
 	wait_queue_head_t	poll;
 	struct list_head	files; /* goes through kernfs_open_file.list */
-	unsigned int		nr_mmapped;
+	/* incremented by mmap, which does not hold the open file mutex */
+	atomic_t		nr_mmapped;
 	unsigned int		nr_to_release;
 };
 
@@ -502,7 +503,7 @@ static int kernfs_fop_mmap(struct file *file, struct vm_area_struct *vma)
 	rc = 0;
 	if (!of->mmapped) {
 		of->mmapped = true;
-		of_on(of)->nr_mmapped++;
+		atomic_inc(&of_on(of)->nr_mmapped);
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;
@@ -594,7 +595,7 @@ static void kernfs_unlink_open_file(struct kernfs_node *kn,
 				on->nr_to_release--;
 		}
 		if (of->mmapped)
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		list_del(&of->list);
 	}
 
@@ -801,7 +802,7 @@ bool kernfs_should_drain_open_files(struct kernfs_node *kn)
 
 	rcu_read_lock();
 	on = rcu_dereference(kn->attr.open);
-	ret = on && (on->nr_mmapped || on->nr_to_release);
+	ret = on && (atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	rcu_read_unlock();
 
 	return ret;
@@ -826,14 +827,14 @@ void kernfs_drain_open_files(struct kernfs_node *kn)
 		if (of->mmapped) {
 			unmap_mapping_range(inode->i_mapping, 0, 0, 1);
 			of->mmapped = false;
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		}
 
 		if (kn->flags & KERNFS_HAS_RELEASE)
 			kernfs_release_file(kn, of);
 	}
 
-	WARN_ON_ONCE(on->nr_mmapped || on->nr_to_release);
+	WARN_ON_ONCE(atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	mutex_unlock(mutex);
 }
 
diff --git a/fs/locks.c b/fs/locks.c
index 6e4ff7fcec05..9a32eecb5da5 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1977,6 +1977,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	 *
 	 * We also add a barrier here to ensure that the insertion of the lock
 	 * precedes these checks.
+	 * Pairs with smp_mb__after_atomic() in do_dentry_open() for readers.
+	 * Writers need no barrier there: atomic_inc_unless_negative() in
+	 * get_write_access() is fully ordered on success.
 	 */
 	smp_mb();
 	error = lease->fl_lmops->lm_open_conflict(filp, arg);
diff --git a/fs/mnt_idmapping.c b/fs/mnt_idmapping.c
index cb61fbdb52e9..63f4a5dd7c77 100644
--- a/fs/mnt_idmapping.c
+++ b/fs/mnt_idmapping.c
@@ -336,6 +336,43 @@ void mnt_idmap_put(struct mnt_idmap *idmap)
 }
 EXPORT_SYMBOL_GPL(mnt_idmap_put);
 
+static bool uid_gid_map_equal(const struct uid_gid_map *a,
+			      const struct uid_gid_map *b)
+{
+	u32 nr_extents = a->nr_extents;
+
+	if (nr_extents != b->nr_extents)
+		return false;
+	if (nr_extents <= UID_GID_MAP_MAX_BASE_EXTENTS)
+		return !memcmp(a->extent, b->extent,
+			       nr_extents * sizeof(a->extent[0]));
+	return !memcmp(a->forward, b->forward,
+		       nr_extents * sizeof(a->forward[0]));
+}
+
+/**
+ * mnt_idmap_equal - check whether two idmappings map the same ids
+ * @a: the first idmapping
+ * @b: the second idmapping
+ *
+ * Each idmapped mount created by mount_setattr() gets its own copy of the
+ * idmapping, so two mounts idmapped with the same user namespace have
+ * different idmapping objects.  Compare the mappings themselves.
+ *
+ * Return: true if @a and @b map the same ids, false otherwise.
+ */
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b)
+{
+	if (a == b)
+		return true;
+	/* The nop and invalid idmappings have empty maps */
+	if (!is_valid_mnt_idmap(a) || !is_valid_mnt_idmap(b))
+		return false;
+	return uid_gid_map_equal(&a->uid_map, &b->uid_map) &&
+	       uid_gid_map_equal(&a->gid_map, &b->gid_map);
+}
+EXPORT_SYMBOL_GPL(mnt_idmap_equal);
+
 int statmount_mnt_idmap(struct mnt_idmap *idmap, struct seq_file *seq, bool uid_map)
 {
 	struct uid_gid_map *map, *map_up;
diff --git a/fs/namei.c b/fs/namei.c
index 2f877ed843db..884fe92040df 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -770,6 +770,11 @@ static void __set_nameidata(struct nameidata *p, int dfd, struct filename *name)
 	p->pathname = likely(name) ? name->name : "";
 	p->path.mnt = NULL;
 	p->path.dentry = NULL;
+	/*
+	 * path_init() resets this for every attempt but restore_nameidata()
+	 * copies it back to the outer lookup even if path_init() never ran,
+	 * e.g., when alloc_empty_file() fails in do_file_open().
+	 */
 	p->total_link_count = old ? old->total_link_count : 0;
 	p->saved = old;
 	current->nameidata = p;
@@ -2699,6 +2704,12 @@ static const char *path_init(struct nameidata *nd, unsigned flags)
 	nd->flags = flags;
 	nd->state |= ND_JUMPED;
 
+	/*
+	 * Restart the count for every attempt so that a retry after -ECHILD
+	 * or -ESTALE doesn't count the same links twice.
+	 */
+	nd->total_link_count = nd->saved ? nd->saved->total_link_count : 0;
+
 	nd->m_seq = __read_seqcount_begin(&mount_lock.seqcount);
 	nd->r_seq = __read_seqcount_begin(&rename_lock.seqcount);
 	smp_rmb();
diff --git a/fs/ntfs3/dir.c b/fs/ntfs3/dir.c
index c82f3222bf35..5600d31c0f54 100644
--- a/fs/ntfs3/dir.c
+++ b/fs/ntfs3/dir.c
@@ -566,7 +566,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 		 */
 		err = ntfs_read_hdr(sbi, ni, &root->ihdr, 0, pos, name, ctx);
 		if (err)
-			goto out;
+			goto out_free;
 
 		ni_lock(ni);
 		bit = 0;
@@ -610,7 +610,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 				    ((u64)bit << index_bits) + sbi->record_size,
 				    pos, name, ctx);
 		if (err)
-			goto out;
+			goto out_free;
 
 		ni_lock(ni);
 	}
@@ -618,6 +618,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *ctx)
 out:
 	ni_unlock(ni);
 
+out_free:
 	kfree(name);
 	put_indx_node(node);
 
diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 95dfe6878860..66c5087448d8 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -1557,7 +1557,9 @@ static loff_t ntfs_llseek(struct file *file, loff_t offset, int whence)
 	loff_t maxbytes = ntfs_get_maxbytes(ni);
 	loff_t ret;
 
-	if (whence != SEEK_DATA && whence != SEEK_HOLE) {
+	if ((whence != SEEK_DATA && whence != SEEK_HOLE) ||
+	    /* Data of WOF and dedup files is not in the unnamed stream. */
+	    (ni->ni_flags & (NI_FLAG_COMPRESSED_MASK | NI_FLAG_DEDUPLICATED))) {
 		ret = generic_file_llseek_size(file, offset, whence, maxbytes,
 					       i_size_read(inode));
 	} else if ((unsigned long long)offset >= i_size_read(inode)) {
diff --git a/fs/open.c b/fs/open.c
index d7d9fcc666ab..b9358f25ca6c 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -953,6 +953,12 @@ static int do_dentry_open(struct file *f,
 
 	if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) == FMODE_READ) {
 		i_readcount_inc(inode);
+		/*
+		 * Order before break_lease(), pairs with generic_add_lease().
+		 * Only regular files can get a write lease.
+		 */
+		if (IS_ENABLED(CONFIG_FILE_LOCKING) && S_ISREG(inode->i_mode))
+			smp_mb__after_atomic();
 	} else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode)) {
 		error = file_get_write_access(f);
 		if (unlikely(error))
diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index e3aa0931bea9..6295e2fb8c3a 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -193,6 +193,18 @@ int ovl_getattr(struct mnt_idmap *idmap, const struct path *path,
 	/* Report the effective immutable/append-only STATX flags */
 	generic_fill_statx_attr(inode, stat);
 
+	/*
+	 * Overlayfs files do not support RWF_ATOMIC, so do not report the
+	 * atomic write limits of the real file.
+	 */
+	if (stat->result_mask & STATX_WRITE_ATOMIC) {
+		stat->attributes &= ~STATX_ATTR_WRITE_ATOMIC;
+		stat->atomic_write_unit_min = 0;
+		stat->atomic_write_unit_max = 0;
+		stat->atomic_write_unit_max_opt = 0;
+		stat->atomic_write_segments_max = 0;
+	}
+
 	/*
 	 * For non-dir or same fs, we use st_ino of the copy up origin.
 	 * This guaranties constant st_dev/st_ino across copy up.
diff --git a/fs/overlayfs/namei.c b/fs/overlayfs/namei.c
index ddf60254888a..ea406a47eafd 100644
--- a/fs/overlayfs/namei.c
+++ b/fs/overlayfs/namei.c
@@ -96,7 +96,8 @@ static int ovl_acceptable(void *ctx, struct dentry *dentry)
  */
 int ovl_check_fb_len(struct ovl_fb *fb, int fb_len)
 {
-	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len)
+	if (fb_len < sizeof(struct ovl_fb) || fb_len < fb->len ||
+	    fb->len < sizeof(struct ovl_fb))
 		return -EINVAL;
 
 	if (fb->magic != OVL_FH_MAGIC)
diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
index 5cbf11bfedb0..bb641fcac2ec 100644
--- a/fs/overlayfs/super.c
+++ b/fs/overlayfs/super.c
@@ -95,6 +95,10 @@ static int ovl_revalidate_real(struct dentry *d, unsigned int flags, bool weak)
 		struct inode *dir;
 		struct name_snapshot n;
 
+		/* Like the VFS, do not revalidate a root or disconnected dentry */
+		if (IS_ROOT(d))
+			return 1;
+
 		if (flags & LOOKUP_RCU) {
 			parent = READ_ONCE(d->d_parent);
 			dir = d_inode_rcu(parent);
@@ -1136,7 +1140,7 @@ static int ovl_get_layers(struct super_block *sb, struct ovl_fs *ofs,
 
 			if (!fs->lower_idmap) {
 				fs->lower_idmap = idmap;
-			} else if (fs->lower_idmap != idmap) {
+			} else if (!mnt_idmap_equal(fs->lower_idmap, idmap)) {
 				pr_err("lower layer '%pd2' conflicts with idmap of another lower layer on the same fs, mount with '-o index=off,nfs_export=off' to override.\n",
 				       l->path.dentry);
 				iput(trap);
diff --git a/fs/overlayfs/xattrs.c b/fs/overlayfs/xattrs.c
index 5ae44b9c8790..43e8e2781027 100644
--- a/fs/overlayfs/xattrs.c
+++ b/fs/overlayfs/xattrs.c
@@ -222,6 +222,14 @@ static int ovl_other_xattr_set(const struct xattr_handler *handler,
 			       const char *name, const void *value,
 			       size_t size, int flags)
 {
+	/*
+	 * The VFS leaves system.* to the filesystem, and the real filesystem
+	 * only gets to check the mounter's creds.
+	 */
+	if (strncmp(name, XATTR_SYSTEM_PREFIX, XATTR_SYSTEM_PREFIX_LEN) == 0 &&
+	    !inode_owner_or_capable(idmap, inode))
+		return -EPERM;
+
 	return ovl_xattr_set(dentry, inode, name, value, size, flags);
 }
 
diff --git a/fs/pidfs.c b/fs/pidfs.c
index c3e12616cb6b..7e9589783ef8 100644
--- a/fs/pidfs.c
+++ b/fs/pidfs.c
@@ -497,8 +497,12 @@ static long pidfd_info(struct file *file, unsigned int cmd, unsigned long arg)
 	 * while we were looking at it. Start over: there is exit information
 	 * now, or a new task. Don't go by ->thread_pid, exchange_tids()
 	 * updates it only after it has moved @pid.
+	 *
+	 * A NULL ->thread_pid is the exception: the task was reaped. It makes
+	 * the ppid read as 0, and can be visible before the task has left @pid.
 	 */
-	if (!pidfs_task_owns_pid(task, pid) || kinfo.tgid == 0) {
+	if (!pidfs_task_owns_pid(task, pid) || !pid_alive(task) ||
+	    kinfo.tgid == 0) {
 		put_task_struct(task);
 		task = NULL;
 		memset(&kinfo, 0, sizeof(kinfo));
diff --git a/fs/read_write.c b/fs/read_write.c
index 97a11b67f625..97ef58065bcf 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -1373,6 +1373,7 @@ static ssize_t do_sendfile(int out_fd, int in_fd, loff_t *ppos,
 		retval = do_splice_direct(fd_file(in), &pos, fd_file(out), &out_pos,
 					  count, fl);
 	} else {
+		pipe_clear_nowait(fd_file(out));
 		if (fd_file(out)->f_flags & O_NONBLOCK)
 			fl |= SPLICE_F_NONBLOCK;
 
diff --git a/fs/splice.c b/fs/splice.c
index facf72ca9c5e..a1fb42518c5c 100644
--- a/fs/splice.c
+++ b/fs/splice.c
@@ -45,7 +45,7 @@
  * here if set to avoid blocking other users of this pipe if splice is
  * being done on it.
  */
-static noinline void pipe_clear_nowait(struct file *file)
+noinline void pipe_clear_nowait(struct file *file)
 {
 	fmode_t fmode = READ_ONCE(file->f_mode);
 
@@ -887,6 +887,7 @@ ssize_t splice_to_socket(struct pipe_inode_info *pipe, struct file *out,
 		ret = sock_sendmsg(sock, &msg);
 		if (ret <= 0)
 			break;
+		ret = min_t(ssize_t, ret, len - remain);
 
 		spliced += ret;
 		len -= ret;
@@ -1315,6 +1316,11 @@ ssize_t do_splice(struct file *in, loff_t *off_in, struct file *out,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
+	if (ipipe)
+		pipe_clear_nowait(in);
+	if (opipe)
+		pipe_clear_nowait(out);
+
 	if (ipipe && opipe) {
 		if (off_in || off_out)
 			return -ESPIPE;
@@ -1409,16 +1415,10 @@ static ssize_t __do_splice(struct file *in, loff_t __user *off_in,
 	ipipe = get_pipe_info(in, true);
 	opipe = get_pipe_info(out, true);
 
-	if (ipipe) {
-		if (off_in)
-			return -ESPIPE;
-		pipe_clear_nowait(in);
-	}
-	if (opipe) {
-		if (off_out)
-			return -ESPIPE;
-		pipe_clear_nowait(out);
-	}
+	if (ipipe && off_in)
+		return -ESPIPE;
+	if (opipe && off_out)
+		return -ESPIPE;
 
 	if (off_out) {
 		if (copy_from_user(&offset, off_out, sizeof(loff_t)))
diff --git a/fs/verity/enable.c b/fs/verity/enable.c
index 82032c87e5a3..aa94fe101d8d 100644
--- a/fs/verity/enable.c
+++ b/fs/verity/enable.c
@@ -11,6 +11,7 @@
 #include <linux/mount.h>
 #include <linux/sched/signal.h>
 #include <linux/uaccess.h>
+#include <linux/uio.h>
 
 struct block_buffer {
 	u32 filled;
@@ -26,8 +27,8 @@ static int hash_one_block(const struct merkle_tree_params *params,
 
 	/*
 	 * Safety check to prevent a buffer overflow in case of a filesystem bug
-	 * that allows the file size to change despite deny_write_access(), or a
-	 * bug in the Merkle tree logic itself
+	 * that allows the file size to change despite deny_write_access() and
+	 * i_rwsem being held, or a bug in the Merkle tree logic itself
 	 */
 	if (WARN_ON_ONCE(next->is_root_hash && next->filled != 0))
 		return -EINVAL;
@@ -57,6 +58,30 @@ static int write_merkle_tree_block(struct file *file, const u8 *buf,
 	return err;
 }
 
+/*
+ * Read file data directly from the pagecache.  ->read_iter() can't be used,
+ * since i_rwsem is already held for write and some ->read_iter()
+ * implementations (e.g. O_DIRECT on ext4 and btrfs) take it for read.  Clear
+ * ki_flags so that IOCB_DIRECT etc. aren't inherited from @filp; this is always
+ * a pagecache read.
+ */
+static ssize_t read_data_block(struct file *filp, void *buf, size_t count,
+			       loff_t pos)
+{
+	struct kvec iov = {
+		.iov_base = buf,
+		.iov_len = count,
+	};
+	struct kiocb kiocb;
+	struct iov_iter iter;
+
+	init_sync_kiocb(&kiocb, filp);
+	kiocb.ki_flags = 0;
+	kiocb.ki_pos = pos;
+	iov_iter_kvec(&iter, ITER_DEST, &iov, 1, count);
+	return filemap_read(&kiocb, &iter, 0);
+}
+
 /*
  * Build the Merkle tree for the given file using the given parameters, and
  * return the root hash in @root_hash.
@@ -106,12 +131,11 @@ static int build_merkle_tree(struct file *filp,
 	/* Hash each data block, also hashing the tree blocks as they fill up */
 	for (offset = 0; offset < data_size; offset += params->block_size) {
 		ssize_t bytes_read;
-		loff_t pos = offset;
 
 		buffers[-1].filled = min_t(u64, params->block_size,
 					   data_size - offset);
-		bytes_read = __kernel_read(filp, buffers[-1].data,
-					   buffers[-1].filled, &pos);
+		bytes_read = read_data_block(filp, buffers[-1].data,
+					     buffers[-1].filled, offset);
 		if (bytes_read < 0) {
 			err = bytes_read;
 			fsverity_err(inode, "Error %d reading file data", err);
@@ -226,27 +250,25 @@ static int enable_verity(struct file *filp,
 	trace_fsverity_enable(inode, &params);
 
 	/*
-	 * Start enabling verity on this file, serialized by the inode lock.
-	 * Fail if verity is already enabled or is already being enabled.
+	 * Hold the inode lock continuously from ->begin_enable_verity() through
+	 * ->end_enable_verity().  This serializes concurrent enables, and it
+	 * excludes operations that deny_write_access() doesn't, i.e. ones that
+	 * take i_rwsem but don't need a writable fd, such as FS_IOC_SETFLAGS.
+	 * It's also required because ->write_merkle_tree_block() may do
+	 * buffered writes to the pagecache.
 	 */
-	inode_lock(inode);
-	if (IS_VERITY(inode))
-		err = -EEXIST;
-	else
-		err = vops->begin_enable_verity(filp);
-	inode_unlock(inode);
+	err = inode_lock_killable(inode);
 	if (err)
 		goto out;
+	if (IS_VERITY(inode)) {
+		err = -EEXIST;
+		goto out_unlock;
+	}
+	err = vops->begin_enable_verity(filp);
+	if (err)
+		goto out_unlock;
 
-	/*
-	 * Build the Merkle tree.  Don't hold the inode lock during this, since
-	 * on huge files this may take a very long time and we don't want to
-	 * force unrelated syscalls like chown() to block forever.  We don't
-	 * need the inode lock here because deny_write_access() already prevents
-	 * the file from being written to or truncated, and we still serialize
-	 * ->begin_enable_verity() and ->end_enable_verity() using the inode
-	 * lock and only allow one process to be here at a time on a given file.
-	 */
+	/* Build the Merkle tree. */
 	BUILD_BUG_ON(sizeof(desc->root_hash) < FS_VERITY_MAX_DIGEST_SIZE);
 	err = build_merkle_tree(filp, &params, desc->root_hash);
 	if (err) {
@@ -283,13 +305,8 @@ static int enable_verity(struct file *filp,
 		goto rollback;
 	}
 
-	/*
-	 * Tell the filesystem to finish enabling verity on the file.
-	 * Serialized with ->begin_enable_verity() by the inode lock.
-	 */
-	inode_lock(inode);
+	/* Tell the filesystem to finish enabling verity on the file. */
 	err = vops->end_enable_verity(filp, desc, desc_size, params.tree_size);
-	inode_unlock(inode);
 	if (err) {
 		fsverity_err(inode, "%ps() failed with err %d",
 			     vops->end_enable_verity, err);
@@ -298,7 +315,9 @@ static int enable_verity(struct file *filp,
 	} else if (WARN_ON_ONCE(!IS_VERITY(inode))) {
 		fsverity_remove_info(vi);
 		err = -EINVAL;
-	} else {
+	}
+	inode_unlock(inode);
+	if (!err) {
 		/*
 		 * Now that verity is enabled, report the signature (if any) to
 		 * LSMs.  We tolerate that a process racing with this ioctl can
@@ -313,8 +332,8 @@ static int enable_verity(struct file *filp,
 	return err;
 
 rollback:
-	inode_lock(inode);
 	(void)vops->end_enable_verity(filp, NULL, 0, params.tree_size);
+out_unlock:
 	inode_unlock(inode);
 	goto out;
 }
@@ -365,8 +384,8 @@ int fsverity_ioctl_enable(struct file *filp, const void __user *uarg)
 	if (err)
 		return err;
 	/*
-	 * __kernel_read() is used while building the Merkle tree.  So, we can't
-	 * allow file descriptors that were opened for ioctl access only, using
+	 * We need to read the file data while building the Merkle tree, so
+	 * reject file descriptors that were opened for ioctl access only using
 	 * the special nonstandard access mode 3.  O_RDONLY only, please!
 	 */
 	if (!(filp->f_mode & FMODE_READ))
diff --git a/include/linux/fsverity.h b/include/linux/fsverity.h
index a9a45f3f85dc..6c883518d13d 100644
--- a/include/linux/fsverity.h
+++ b/include/linux/fsverity.h
@@ -36,8 +36,7 @@ struct fsverity_operations {
 	 * @filp: a readonly file descriptor for the file
 	 *
 	 * The filesystem must do any needed filesystem-specific preparations
-	 * for enabling verity, e.g. evicting inline data.  It also must return
-	 * -EBUSY if verity is already being enabled on the given file.
+	 * for enabling verity, e.g. evicting inline data.
 	 *
 	 * i_rwsem is held for write.
 	 *
@@ -62,8 +61,8 @@ struct fsverity_operations {
 	 * the on-disk inode.  Finally, on success (only when rollback is no
 	 * longer possible!) it must set S_VERITY in the VFS inode.
 	 *
-	 * i_rwsem is held for write, but it may have been dropped between
-	 * ->begin_enable_verity() and ->end_enable_verity().
+	 * i_rwsem is held for write continuously from ->begin_enable_verity()
+	 * through ->end_enable_verity().
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
@@ -128,7 +127,7 @@ struct fsverity_operations {
 	 * @size: the Merkle tree block size (in bytes)
 	 *
 	 * This is only called between ->begin_enable_verity() and
-	 * ->end_enable_verity().
+	 * ->end_enable_verity(), with i_rwsem held for write.
 	 *
 	 * Return: 0 on success, -errno on failure
 	 */
diff --git a/include/linux/hyperv.h b/include/linux/hyperv.h
index 9e109d91aa14..0f0423e8a184 100644
--- a/include/linux/hyperv.h
+++ b/include/linux/hyperv.h
@@ -1264,6 +1264,7 @@ struct hv_driver {
 		struct list_head list;
 	} dynids;
 
+	/* The device ID pointer is only valid during the probe callback. */
 	int (*probe)(struct hv_device *, const struct hv_vmbus_device_id *);
 	void (*remove)(struct hv_device *dev);
 	void (*shutdown)(struct hv_device *);
diff --git a/include/linux/if_pppox.h b/include/linux/if_pppox.h
index 594d6dc3f4c9..5fc295bd8a67 100644
--- a/include/linux/if_pppox.h
+++ b/include/linux/if_pppox.h
@@ -47,6 +47,9 @@ struct pppox_sock {
 		struct pptp_opt  pptp;
 	} proto;
 	__be16			num;
+	/* Purge of the receive queue after the PPPOX_BOUND transition */
+	struct rcu_head		purge_rcu;
+	bool			purge_pending;
 };
 #define pppoe_dev	proto.pppoe.dev
 #define pppoe_ifindex	proto.pppoe.ifindex
@@ -69,6 +72,7 @@ struct pppox_proto {
 extern int register_pppox_proto(int proto_num, const struct pppox_proto *pp);
 extern void unregister_pppox_proto(int proto_num);
 extern void pppox_unbind_sock(struct sock *sk);/* delete ppp-channel binding */
+void pppox_wait_purge(struct pppox_sock *po);
 extern int pppox_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg);
 extern int pppox_compat_ioctl(struct socket *sock, unsigned int cmd, unsigned long arg);
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 8f55e9abc91e..64b2c5c40fc3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -961,6 +961,11 @@ static inline bool mm_flags_test(int flag, const struct mm_struct *mm)
 	return test_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
 }
 
+static inline bool mm_flags_test_acquire(int flag, const struct mm_struct *mm)
+{
+	return test_bit_acquire(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
+}
+
 static inline bool mm_flags_test_and_set(int flag, struct mm_struct *mm)
 {
 	return test_and_set_bit(flag, ACCESS_PRIVATE(&mm->flags, __mm_flags));
diff --git a/include/linux/mnt_idmapping.h b/include/linux/mnt_idmapping.h
index e71a6070a8f8..47c18f9ace20 100644
--- a/include/linux/mnt_idmapping.h
+++ b/include/linux/mnt_idmapping.h
@@ -123,6 +123,7 @@ int vfsgid_in_group_p(vfsgid_t vfsgid);
 
 struct mnt_idmap *mnt_idmap_get(struct mnt_idmap *idmap);
 void mnt_idmap_put(struct mnt_idmap *idmap);
+bool mnt_idmap_equal(const struct mnt_idmap *a, const struct mnt_idmap *b);
 
 vfsuid_t make_vfsuid(struct mnt_idmap *idmap,
 		     struct user_namespace *fs_userns, kuid_t kuid);
diff --git a/include/linux/nospec.h b/include/linux/nospec.h
index 9f0af4f116d9..995ff3cd6467 100644
--- a/include/linux/nospec.h
+++ b/include/linux/nospec.h
@@ -28,13 +28,19 @@ struct task_struct;
 static inline unsigned long array_index_mask_nospec(unsigned long index,
 						    unsigned long size)
 {
+	unsigned long mask;
+
 	/*
 	 * Always calculate and emit the mask even if the compiler
 	 * thinks the mask is not needed. The compiler does not take
 	 * into account the value of @index under speculation.
 	 */
 	OPTIMIZER_HIDE_VAR(index);
-	return ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+	mask = ~(long)(index | (size - 1UL - index)) >> (BITS_PER_LONG - 1);
+
+	/* Knowing it's 0 or ~0, the compiler could turn uses into branches */
+	OPTIMIZER_HIDE_VAR(mask);
+	return mask;
 }
 #endif
 
diff --git a/include/linux/virtio.h b/include/linux/virtio.h
index f923e42cfd01..0e209190c391 100644
--- a/include/linux/virtio.h
+++ b/include/linux/virtio.h
@@ -114,6 +114,8 @@ bool virtqueue_poll(struct virtqueue *vq, unsigned);
 
 bool virtqueue_enable_cb_delayed(struct virtqueue *vq);
 
+bool virtqueue_enable_cb_delayed_max(struct virtqueue *vq);
+
 void *virtqueue_detach_unused_buf(struct virtqueue *vq);
 
 unsigned int virtqueue_get_vring_size(const struct virtqueue *vq);
diff --git a/include/net/libeth/tx.h b/include/net/libeth/tx.h
index c3db5c6f1641..a8cf03c8be71 100644
--- a/include/net/libeth/tx.h
+++ b/include/net/libeth/tx.h
@@ -22,7 +22,8 @@
  * @LIBETH_SQE_XDP_XMIT: &xdp_frame, unmap and xdp_return_frame_bulk(), stats
  * @LIBETH_SQE_XDP_XMIT_FRAG: &xdp_frame frag, only unmap DMA
  * @LIBETH_SQE_XSK_TX: &libeth_xdp_buff on XSk queue, xsk_buff_free(), stats
- * @LIBETH_SQE_XSK_TX_FRAG: &libeth_xdp_buff frag on XSk queue, xsk_buff_free()
+ * @LIBETH_SQE_XSK_TX_FRAG: &libeth_xdp_buff frag on XSk queue, xsk_buff_free(),
+ *			    stats
  */
 enum libeth_sqe_type {
 	LIBETH_SQE_EMPTY		= 0U,
@@ -50,9 +51,10 @@ enum libeth_sqe_type {
  * @xsk: XSk Rx frame from XDP_TX action
  * @dma: DMA address to unmap
  * @len: length of the mapped region to unmap
- * @nr_frags: number of frags in the frame this buffer belongs to
+ * @nr_frags: number of frags in the frame this buffer belongs to, not for XSk
  * @packets: number of physical packets sent for this frame
- * @bytes: number of physical bytes sent for this frame
+ * @bytes: number of physical bytes sent for this frame, or for this buffer
+ *	   on XSk
  * @priv: driver-private scratchpad
  */
 struct libeth_sqe {
diff --git a/include/net/libeth/xdp.h b/include/net/libeth/xdp.h
index 898723ab62e8..66a3c4ec9967 100644
--- a/include/net/libeth/xdp.h
+++ b/include/net/libeth/xdp.h
@@ -1794,12 +1794,19 @@ __libeth_xdp_complete_tx(struct libeth_sqe *sqe, struct libeth_cq_pp *cp,
 	switch (type) {
 	case LIBETH_SQE_XDP_TX:
 	case LIBETH_SQE_XDP_XMIT:
-	case LIBETH_SQE_XSK_TX:
 		cp->xdp_tx -= sqe->nr_frags;
 
 		cp->xss->packets++;
 		cp->xss->bytes += sqe->bytes;
 		break;
+	case LIBETH_SQE_XSK_TX:
+		cp->xss->packets++;
+		fallthrough;
+	case LIBETH_SQE_XSK_TX_FRAG:
+		/* One buffer per SQE, see libeth_xsk_tx_fill_buf() */
+		cp->xdp_tx--;
+		cp->xss->bytes += sqe->bytes;
+		break;
 	default:
 		break;
 	}
diff --git a/include/net/libeth/xsk.h b/include/net/libeth/xsk.h
index 249b1c740788..2cd4252a3445 100644
--- a/include/net/libeth/xsk.h
+++ b/include/net/libeth/xsk.h
@@ -129,6 +129,10 @@ libeth_xsk_tx_fill_buf(struct libeth_xdp_tx_frame frm, u32 i,
 
 	sqe = &sq->sqes[i];
 	sqe->xsk = xdp;
+	/* Count each buffer on its own SQE. The shared info of the frame
+	 * may change before the bulk is flushed.
+	 */
+	sqe->bytes = desc.len;
 
 	if (!(desc.flags & LIBETH_XDP_TX_FIRST)) {
 		sqe->type = LIBETH_SQE_XSK_TX_FRAG;
@@ -136,8 +140,6 @@ libeth_xsk_tx_fill_buf(struct libeth_xdp_tx_frame frm, u32 i,
 	}
 
 	sqe->type = LIBETH_SQE_XSK_TX;
-	libeth_xdp_tx_fill_stats(sqe, &desc,
-				 xdp_get_shared_info_from_buff(&xdp->base));
 
 	return desc;
 }
diff --git a/include/net/pkt_cls.h b/include/net/pkt_cls.h
index 5f5cb36439fe..28535a7e6fd8 100644
--- a/include/net/pkt_cls.h
+++ b/include/net/pkt_cls.h
@@ -570,19 +570,23 @@ tcf_change_indev(struct net *net, struct nlattr *indev_tlv,
 {
 	char indev[IFNAMSIZ];
 	struct net_device *dev;
+	int ifindex;
 
 	if (nla_strscpy(indev, indev_tlv, IFNAMSIZ) < 0) {
 		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
 				    "Interface name too long");
 		return -EINVAL;
 	}
-	dev = __dev_get_by_name(net, indev);
-	if (!dev) {
+	rcu_read_lock();
+	dev = dev_get_by_name_rcu(net, indev);
+	ifindex = dev ? dev->ifindex : -ENODEV;
+	rcu_read_unlock();
+	if (ifindex < 0) {
 		NL_SET_ERR_MSG_ATTR(extack, indev_tlv,
 				    "Network device not found");
 		return -ENODEV;
 	}
-	return dev->ifindex;
+	return ifindex;
 }
 
 static inline bool
diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 02e89350faf9..cc2bb8aaff45 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -85,7 +85,8 @@ struct xsk_buff_pool {
 	u32 tx_zc_pending_descs;
 	u32 xdp_zc_max_segs;
 	u8 tx_metadata_len; /* inherited from umem */
-	u8 cached_need_wakeup;
+	u8 cached_rx_need_wakeup;
+	u8 cached_tx_need_wakeup;
 	bool uses_need_wakeup;
 	bool unaligned;
 	bool tx_sw_csum;
diff --git a/include/uapi/linux/vduse.h b/include/uapi/linux/vduse.h
index b7f8c04a0a44..2fb458ea7ef9 100644
--- a/include/uapi/linux/vduse.h
+++ b/include/uapi/linux/vduse.h
@@ -298,7 +298,11 @@ struct vduse_iova_info {
 /**
  * struct vduse_iotlb_entry_v2 - entry of IOTLB to describe one IOVA region
  *
- * @v1: the original vduse_iotlb_entry
+ * @offset: the mmap offset on the returned file descriptor
+ * @start: start of the IOVA region
+ * @last: last of the IOVA region
+ * @perm: access permission of the IOVA region
+ * @padding: padding to align @asid
  * @asid: address space ID of the IOVA region
  * @reserved: for future use, needs to be initialized to zero
  *
diff --git a/init/do_mounts_initrd.c b/init/do_mounts_initrd.c
index 892e69ab41c4..8493ef7e13ff 100644
--- a/init/do_mounts_initrd.c
+++ b/init/do_mounts_initrd.c
@@ -28,6 +28,9 @@ static int __init early_initrdmem(char *p)
 	unsigned long size;
 	char *endp;
 
+	if (!p)
+		return -EINVAL;
+
 	start = memparse(p, &endp);
 	if (*endp == ',') {
 		size = memparse(endp + 1, NULL);
diff --git a/io_uring/futex.c b/io_uring/futex.c
index 8a85ae20964b..615eaa9104b1 100644
--- a/io_uring/futex.c
+++ b/io_uring/futex.c
@@ -354,12 +354,16 @@ int io_futex_wait(struct io_kiocb *req, unsigned int issue_flags)
 	}
 
 done_unlock:
+	if (ifd) {
+		/* As in io_futex_complete(), or failed arms would drain it. */
+		io_cache_free(&ctx->futex_cache, ifd);
+		io_req_async_data_clear(req, 0);
+	}
 	io_ring_submit_unlock(ctx, issue_flags);
 done:
 	if (ret < 0)
 		req_set_fail(req);
 	io_req_set_res(req, ret, 0);
-	io_req_async_data_free(req);
 	return IOU_COMPLETE;
 }
 
diff --git a/io_uring/io_uring.c b/io_uring/io_uring.c
index 67afa59a1d40..5c9bcacb2f2c 100644
--- a/io_uring/io_uring.c
+++ b/io_uring/io_uring.c
@@ -804,6 +804,9 @@ bool io_cqe_cache_refill(struct io_ring_ctx *ctx, bool overflow, bool cqe32)
 	 */
 	if (cqe32 && (ctx->flags & IORING_SETUP_CQE_MIXED) &&
 	    off + 1 == ctx->cq_entries) {
+		/* one for the dummy CQE, two for the 32b CQE itself */
+		if (ctx->cq_entries - io_cqring_queued(ctx) < 3)
+			return false;
 		if (!io_fill_nop_cqe(ctx, off))
 			return false;
 		off = 0;
diff --git a/io_uring/rsrc.c b/io_uring/rsrc.c
index 082482df5ace..d7307a6120d1 100644
--- a/io_uring/rsrc.c
+++ b/io_uring/rsrc.c
@@ -175,8 +175,8 @@ static void io_free_imu(struct io_ring_ctx *ctx, struct io_mapped_ubuf *imu)
 		kvfree(imu);
 }
 
-static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
-					       struct io_mapped_ubuf *imu)
+static unsigned long io_imu_unaccount_hpages(struct io_ring_ctx *ctx,
+					     struct io_mapped_ubuf *imu)
 {
 	struct page *seen = NULL;
 	unsigned long acct = 0;
@@ -189,17 +189,14 @@ static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
 		struct page *page = imu->bvec[i].bv_page;
 		struct page *hpage;
 
-		if (!PageCompound(page)) {
-			acct++;
+		if (!PageCompound(page))
 			continue;
-		}
 
 		hpage = compound_head(page);
 		if (hpage == seen)
 			continue;
 		seen = hpage;
 
-		/* Unaccount on last reference */
 		if (hpage_acct_unref(ctx, hpage))
 			acct += page_size(hpage) >> PAGE_SHIFT;
 		cond_resched();
@@ -208,18 +205,38 @@ static unsigned long io_buffer_unaccount_pages(struct io_ring_ctx *ctx,
 	return acct;
 }
 
+static unsigned long io_imu_unaccount_reg_pages(struct io_ring_ctx *ctx,
+						struct io_mapped_ubuf *imu)
+{
+	unsigned long acct = 0;
+	int i;
+
+	if (imu->flags & IO_REGBUF_F_KBUF || !ctx->user)
+		return 0;
+
+	for (i = 0; i < imu->nr_bvecs; i++) {
+		if (!PageCompound(imu->bvec[i].bv_page))
+			acct++;
+	}
+	return acct;
+}
+
 static void io_buffer_unmap(struct io_ring_ctx *ctx, struct io_mapped_ubuf *imu)
 {
-	unsigned long acct_pages = 0;
+	unsigned long acct_pages;
 
-	/* Always decrement, so it works for cloned buffers too */
-	acct_pages = io_buffer_unaccount_pages(ctx, imu);
+	/* Compound hpages are accounted per-ring in ctx->hpage_acct */
+	acct_pages = io_imu_unaccount_hpages(ctx, imu);
 
 	if (unlikely(refcount_read(&imu->refs) > 1)) {
-		if (!refcount_dec_and_test(&imu->refs))
+		if (!refcount_dec_and_test(&imu->refs)) {
+			if (acct_pages)
+				io_unaccount_mem(ctx->user, ctx->mm_account, acct_pages);
 			return;
+		}
 	}
 
+	acct_pages += io_imu_unaccount_reg_pages(ctx, imu);
 	if (acct_pages)
 		io_unaccount_mem(ctx->user, ctx->mm_account, acct_pages);
 	imu->release(imu->priv);
@@ -1300,6 +1317,7 @@ static int io_buffer_acct_cloned_hpages(struct io_ring_ctx *ctx,
 					struct io_mapped_ubuf *imu)
 {
 	struct page *seen = NULL;
+	unsigned long acct = 0;
 	int i, ret = 0;
 
 	if (imu->flags & IO_REGBUF_F_KBUF || !ctx->user)
@@ -1322,10 +1340,14 @@ static int io_buffer_acct_cloned_hpages(struct io_ring_ctx *ctx,
 		ret = hpage_acct_ref(ctx, hpage, &acct_new);
 		if (ret)
 			break;
+		if (acct_new)
+			acct += page_size(hpage) >> PAGE_SHIFT;
 
 		cond_resched();
 	}
 
+	if (!ret && acct)
+		ret = io_account_mem(ctx->user, ctx->mm_account, acct);
 	if (!ret)
 		return 0;
 
diff --git a/io_uring/waitid.c b/io_uring/waitid.c
index 172cf770b29b..986fb46639e8 100644
--- a/io_uring/waitid.c
+++ b/io_uring/waitid.c
@@ -10,6 +10,7 @@
 #include <linux/io_uring.h>
 
 #include <uapi/linux/io_uring.h>
+#include <uapi/linux/wait.h>
 
 #include "io_uring.h"
 #include "cancel.h"
@@ -368,6 +369,9 @@ int io_waitid(struct io_kiocb *req, unsigned int issue_flags)
 
 	hlist_del_init(&req->hash_node);
 	io_waitid_remove_wq(req);
+	/* a non-blocking pidfd implies WNOHANG, report it as waitid(2) does */
+	if (!ret && !(iw->options & WNOHANG) && (iwa->wo.wo_flags & WNOHANG))
+		ret = -EAGAIN;
 	ret = io_waitid_finish(req, ret);
 
 	io_ring_submit_unlock(ctx, issue_flags);
diff --git a/kernel/events/core.c b/kernel/events/core.c
index 6f83fe43085a..33d3b8f8bacd 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -5397,7 +5397,8 @@ static bool is_sb_event(struct perf_event *event)
 	    attr->comm || attr->comm_exec ||
 	    attr->task || attr->ksymbol ||
 	    attr->context_switch || attr->text_poke ||
-	    attr->bpf_event || attr->defer_output)
+	    attr->bpf_event || attr->defer_output ||
+	    attr->namespaces || attr->cgroup)
 		return true;
 
 	return false;
@@ -8536,11 +8537,16 @@ void perf_output_sample(struct perf_output_handle *handle,
 				perf_output_copy(handle, data->br_stack_cntr, size);
 			}
 		} else {
+			u64 nr = 0;
+			u64 hw_idx = -1ULL;
+
 			/*
 			 * we always store at least the value of nr
 			 */
-			u64 nr = 0;
 			perf_output_put(handle, nr);
+
+			if (branch_sample_hw_index(event))
+				perf_output_put(handle, hw_idx);
 		}
 	}
 
@@ -8874,6 +8880,8 @@ void perf_prepare_sample(struct perf_sample_data *data,
 	if (filtered_sample_type & PERF_SAMPLE_BRANCH_STACK) {
 		data->br_stack = NULL;
 		data->dyn_size += sizeof(u64);
+		if (branch_sample_hw_index(event))
+			data->dyn_size += sizeof(u64);
 		data->sample_flags |= PERF_SAMPLE_BRANCH_STACK;
 	}
 
@@ -15298,7 +15306,7 @@ static int perf_event_init_context(struct task_struct *child, u64 clone_flags)
 		ret = inherit_task_group(event, parent, parent_ctx,
 					 child, clone_flags, &inherited_all);
 		if (ret)
-			goto out_unlock;
+			break;
 	}
 
 	raw_spin_lock_irqsave(&parent_ctx->lock, flags);
diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 0e5663e79d7f..b80ae70653f4 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,21 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
+	u64 ref_pgoff, pgoff;
 
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	if (uprobe->ref_ctr_offset <= 0 || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	/*
+	 * Compare page offsets instead of shifting vm_pgoff into a loff_t:
+	 * on 64-bit vm_pgoff can be large enough to overflow the shift.
+	 */
+	ref_pgoff = (u64)uprobe->ref_ctr_offset >> PAGE_SHIFT;
+	pgoff = vma_start_pgoff(vma);
+	return ref_pgoff >= pgoff &&
+	       ref_pgoff - pgoff < vma_pages(vma);
 }
 
 static struct vm_area_struct *
@@ -2484,8 +2491,7 @@ static struct uprobe *find_active_uprobe_speculative(unsigned long bp_vaddr)
 	if (!vm_file)
 		return NULL;
 
-	offset = (loff_t)(vma_start_pgoff(vma) << PAGE_SHIFT) +
-		(bp_vaddr - vma->vm_start);
+	offset = vaddr_to_offset(vma, bp_vaddr);
 	uprobe = find_uprobe_rcu(vm_file->f_inode, offset);
 	if (!uprobe)
 		return NULL;
diff --git a/kernel/fork.c b/kernel/fork.c
index 74131c171d65..d19fa2aa0d31 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -2712,6 +2712,8 @@ struct task_struct * __init fork_idle(int cpu)
 	task = copy_process(&init_struct_pid, 0, cpu_to_node(cpu), &args);
 	if (!IS_ERR(task)) {
 		init_idle_pids(task);
+		/* Idle tasks never get a new parent, so use one that stays. */
+		RCU_INIT_POINTER(task->real_parent, &init_task);
 		init_idle(task, cpu);
 	}
 
diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index f613c148015e..e5867faeac6f 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -633,11 +633,13 @@ static void do_unoptimize_kprobes(struct list_head *unopt_list,
 		/* Switching from detour code to origin */
 		op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 		/*
-		 * Disarm probes if marked disabled and not gone. Unhashed probes
+		 * Disarm probes if marked disabled (or globally disarmed,
+		 * excluding trampoline kprobes) and not gone. Unhashed probes
 		 * were disarmed before they were unhashed.
 		 */
-		if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp) &&
-		    !hlist_unhashed(&op->kp.hlist))
+		if ((kprobe_disabled(&op->kp) ||
+		     (kprobes_all_disarmed && !arch_trampoline_kprobe(&op->kp))) &&
+		    !kprobe_gone(&op->kp) && !hlist_unhashed(&op->kp.hlist))
 			arch_disarm_kprobe(&op->kp);
 		if (kprobe_unused(&op->kp)) {
 			/*
@@ -871,6 +873,24 @@ static void kick_kprobe_optimizer(void)
 		wake_up(&kprobe_optimizer_wait);
 }
 
+static inline void flush_unoptimizing_kprobes(void)
+{
+	struct optprobe_generation *cur = &optprobe_gens[optprobe_cur_gen];
+
+	lockdep_assert_held(&kprobe_mutex);
+
+	if (list_empty(&cur->unoptimizing_list))
+		return;
+
+	scoped_guard(cpus_read_lock) {
+		guard(mutex)(&text_mutex);
+		do_unoptimize_kprobes(&cur->unoptimizing_list,
+				      &cur->freeing_list,
+				      &cur->cooling_list);
+	}
+	kick_kprobe_optimizer();
+}
+
 static void wait_for_kprobe_optimizer_locked(void)
 {
 	lockdep_assert_held(&kprobe_mutex);
@@ -1006,14 +1026,18 @@ static void force_unoptimize_kprobe(struct optimized_kprobe *op)
 	op->kp.flags &= ~KPROBE_FLAG_OPTIMIZED;
 }
 
-/* Unoptimize a kprobe if p is optimized */
-static void unoptimize_kprobe(struct kprobe *p, bool force)
+/*
+ * Unoptimize a kprobe if p is optimized.
+ * Returns true if this function already disarmed the breakpoint.
+ */
+static bool unoptimize_kprobe(struct kprobe *p, bool force)
 {
 	struct optprobe_generation *cur;
 	struct optimized_kprobe *op;
+	bool disarmed = false;
 
 	if (!kprobe_aggrprobe(p) || kprobe_disarmed(p))
-		return; /* This is not an optprobe nor optimized */
+		return false; /* This is not an optprobe nor optimized */
 
 	op = container_of(p, struct optimized_kprobe, kp);
 	cur = &optprobe_gens[optprobe_cur_gen];
@@ -1027,9 +1051,18 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * for cooling down (or freeing if unused).
 				 */
 				force_unoptimize_kprobe(op);
-				/* Disarm probes if marked disabled and not gone */
-				if (kprobe_disabled(&op->kp) && !kprobe_gone(&op->kp))
+				/*
+				 * Disarm probes if marked disabled (or globally
+				 * disarmed, excluding trampoline kprobes) and
+				 * not gone.
+				 */
+				if ((kprobe_disabled(&op->kp) ||
+				     (kprobes_all_disarmed &&
+				      !arch_trampoline_kprobe(&op->kp))) &&
+				    !kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				if (kprobe_unused(&op->kp)) {
 					hlist_del_init_rcu(&op->kp.hlist);
 					list_move(&op->list, &cur->freeing_list);
@@ -1044,8 +1077,10 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 				 * Already unoptimized, move to freeing list for
 				 * release afterwards.
 				 */
-				if (!kprobe_gone(&op->kp))
+				if (!kprobe_gone(&op->kp)) {
 					arch_disarm_kprobe(&op->kp);
+					disarmed = true;
+				}
 				hlist_del_init_rcu(&op->kp.hlist);
 				list_move(&op->list, &cur->freeing_list);
 				kick_kprobe_optimizer();
@@ -1063,11 +1098,11 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 			list_move(&op->list, &cur->cooling_list);
 			kick_kprobe_optimizer();
 		}
-		return;
+		return disarmed;
 	}
 
 	if (!kprobe_optimized(p))
-		return;
+		return false;
 
 	/* Optimized kprobe case */
 	if (force) {
@@ -1078,16 +1113,17 @@ static void unoptimize_kprobe(struct kprobe *p, bool force)
 		list_add(&op->list, &cur->unoptimizing_list);
 	}
 	kick_kprobe_optimizer();
+	return false;
 }
 
 /* Cancel unoptimizing for reusing */
-static int reuse_unused_kprobe(struct kprobe *ap)
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	struct optimized_kprobe *op;
 
 	/*
 	 * Unused kprobe MUST be on the way of delayed unoptimizing (means
-	 * there is still a relative jump) and disabled.
+	 * there is still a relative jump) or cooling down, and disabled.
 	 */
 	op = container_of(ap, struct optimized_kprobe, kp);
 	WARN_ON_ONCE(list_empty(&op->list));
@@ -1095,13 +1131,52 @@ static int reuse_unused_kprobe(struct kprobe *ap)
 	if (optprobe_queued_cooling(op))
 		return 0;
 
-	/* Enable the probe again */
-	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	/*
+	 * If all kprobes are disarmed, or the new disabled probe has a
+	 * post_handler (which cannot reuse the jump on enable_kprobe()),
+	 * forcibly unoptimize and disarm it now so it does not stay on
+	 * unoptimizing_list with a live jump or leave a dangling breakpoint.
+	 */
+	if (kprobes_all_disarmed || (kprobe_disabled(p) && p->post_handler)) {
+		force_unoptimize_kprobe(op);
+		if (!kprobe_gone(ap))
+			arch_disarm_kprobe(ap);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+		return 0;
+	}
+
+	/*
+	 * If only the new probe is disabled (and has no post_handler), leave
+	 * ap disabled on unoptimizing_list so a subsequent enable_kprobe() can
+	 * reuse the jump without synchronous IPIs, while
+	 * do_unoptimize_kprobes() will disarm it if it remains disabled.
+	 */
+	if (kprobe_disabled(p))
+		return 0;
+
 	/* Optimize it again. (remove from 'op->list') */
 	if (!kprobe_optready(ap))
 		return -EINVAL;
 
-	optimize_kprobe(ap);
+	/* Enable the probe again */
+	ap->flags &= ~KPROBE_FLAG_DISABLED;
+	if (!p->post_handler)
+		optimize_kprobe(ap);
+
+	/*
+	 * If optimization could not be resumed (e.g. post_handler is set,
+	 * kprobes_allow_optimization is false, or arch_check_optimized_kprobe()
+	 * rejected it), forcibly fall back to an armed normal breakpoint and
+	 * cool down the detour buffer.
+	 */
+	if (!list_empty(&op->list) && optprobe_queued_unopt(op)) {
+		force_unoptimize_kprobe(op);
+		list_move(&op->list,
+			  &optprobe_gens[optprobe_cur_gen].cooling_list);
+		kick_kprobe_optimizer();
+	}
 	return 0;
 }
 
@@ -1333,7 +1408,8 @@ static void __disarm_kprobe(struct kprobe *p, bool reopt)
 	lockdep_assert_held(&text_mutex);
 
 	/* Try to unoptimize */
-	unoptimize_kprobe(p, kprobes_all_disarmed);
+	if (unoptimize_kprobe(p, kprobes_all_disarmed))
+		return;
 
 	if (!kprobe_queued_unopt(p)) {
 		arch_disarm_kprobe(p);
@@ -1372,7 +1448,6 @@ static void __init init_optprobe(void)
 
 #define init_optprobe()				do {} while (0)
 #define optimize_kprobe(p)			do {} while (0)
-#define unoptimize_kprobe(p, f)			do {} while (0)
 #define kill_optimized_kprobe(p)		do {} while (0)
 #define prepare_optimized_kprobe(p)		do {} while (0)
 #define try_to_optimize_kprobe(p)		do {} while (0)
@@ -1382,7 +1457,17 @@ static void __init init_optprobe(void)
 #define wait_for_kprobe_optimizer_locked()			\
 	lockdep_assert_held(&kprobe_mutex)
 
-static int reuse_unused_kprobe(struct kprobe *ap)
+static inline void flush_unoptimizing_kprobes(void)
+{
+	lockdep_assert_held(&kprobe_mutex);
+}
+
+static inline bool unoptimize_kprobe(struct kprobe *p, bool force)
+{
+	return false;
+}
+
+static int reuse_unused_kprobe(struct kprobe *ap, struct kprobe *p)
 {
 	/*
 	 * If the optimized kprobe is NOT supported, the aggr kprobe is
@@ -1668,7 +1753,7 @@ static int register_aggr_kprobe(struct kprobe *orig_p, struct kprobe *p)
 			init_aggr_kprobe(ap, orig_p);
 		} else if (kprobe_unused(ap)) {
 			/* This probe is going to die. Rescue it */
-			ret = reuse_unused_kprobe(ap);
+			ret = reuse_unused_kprobe(ap, p);
 			if (ret)
 				return ret;
 		}
@@ -2011,6 +2096,13 @@ static int __register_kprobe(struct kprobe *p)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before looking up or enabling any probe.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	old_p = get_kprobe(p->addr);
 	if (old_p)
 		/* Since this may unoptimize 'old_p', locking 'text_mutex'. */
@@ -2802,6 +2894,13 @@ int enable_kprobe(struct kprobe *kp)
 
 	guard(mutex)(&kprobe_mutex);
 
+	/*
+	 * When globally disarmed, wait for pending optprobe cooling/freeing
+	 * Tasks RCU grace periods before clearing KPROBE_FLAG_DISABLED.
+	 */
+	if (unlikely(kprobes_all_disarmed))
+		wait_for_kprobe_optimizer_locked();
+
 	/* Check whether specified probe is valid. */
 	p = __get_valid_kprobe(kp);
 	if (unlikely(p == NULL))
@@ -2814,13 +2913,15 @@ int enable_kprobe(struct kprobe *kp)
 	if (p != kp)
 		kp->flags &= ~KPROBE_FLAG_DISABLED;
 
-	if (!kprobes_all_disarmed && kprobe_disabled(p)) {
+	if (kprobe_disabled(p)) {
 		p->flags &= ~KPROBE_FLAG_DISABLED;
-		ret = arm_kprobe(p);
-		if (ret) {
-			p->flags |= KPROBE_FLAG_DISABLED;
-			if (p != kp)
-				kp->flags |= KPROBE_FLAG_DISABLED;
+		if (!kprobes_all_disarmed) {
+			ret = arm_kprobe(p);
+			if (ret) {
+				p->flags |= KPROBE_FLAG_DISABLED;
+				if (p != kp)
+					kp->flags |= KPROBE_FLAG_DISABLED;
+			}
 		}
 	}
 	return ret;
@@ -3343,6 +3444,17 @@ static int disarm_all_kprobes(void)
 		}
 	}
 
+	/*
+	 * Synchronously unoptimize and disarm any disabled or unused probes
+	 * still queued on unoptimizing_list, then drain in-flight non-optprobe
+	 * handlers with synchronize_rcu(). Optprobe Tasks RCU grace periods
+	 * are drained asynchronously via wait_for_kprobe_optimizer_locked()
+	 * without holding kprobe_mutex, while enable_kprobe() and
+	 * __register_kprobe() wait for it before clearing KPROBE_FLAG_DISABLED.
+	 */
+	flush_unoptimizing_kprobes();
+	synchronize_rcu();
+
 	if (errors)
 		pr_warn("Kprobes globally disabled, but failed to disable %d out of %d probes. Please check which kprobes are kept enabled via debugfs.\n",
 			errors, total);
@@ -3354,47 +3466,26 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
-/*
- * XXX: The debugfs bool file interface doesn't allow for callbacks
- * when the bool state is switched. We can reuse that facility when
- * available
- */
-static ssize_t read_enabled_file_bool(struct file *file,
-	       char __user *user_buf, size_t count, loff_t *ppos)
-{
-	char buf[3];
-
-	if (!kprobes_all_disarmed)
-		buf[0] = '1';
-	else
-		buf[0] = '0';
-	buf[1] = '\n';
-	buf[2] = 0x00;
-	return simple_read_from_buffer(user_buf, count, ppos, buf, 2);
-}
+static DEFINE_MUTEX(kprobes_enabled_mutex);
 
-static ssize_t write_enabled_file_bool(struct file *file,
-	       const char __user *user_buf, size_t count, loff_t *ppos)
+static int kprobes_enabled_set(void *data, u64 val)
 {
-	bool enable;
-	int ret;
+	guard(mutex)(&kprobes_enabled_mutex);
 
-	ret = kstrtobool_from_user(user_buf, count, &enable);
-	if (ret)
-		return ret;
+	if (val)
+		return arm_all_kprobes();
 
-	ret = enable ? arm_all_kprobes() : disarm_all_kprobes();
-	if (ret)
-		return ret;
+	return disarm_all_kprobes();
+}
 
-	return count;
+static int kprobes_enabled_get(void *data, u64 *val)
+{
+	*val = !kprobes_all_disarmed;
+	return 0;
 }
 
-static const struct file_operations fops_kp = {
-	.read =         read_enabled_file_bool,
-	.write =        write_enabled_file_bool,
-	.llseek =	default_llseek,
-};
+DEFINE_DEBUGFS_ATTRIBUTE(fops_kp, kprobes_enabled_get,
+			 kprobes_enabled_set, "%llu\n");
 
 static int __init debugfs_kprobe_init(void)
 {
diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index b1114d6403fa..4b2452c677d6 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -2261,7 +2261,8 @@ static void ops_dequeue(struct rq *rq, struct task_struct *p, u64 deq_flags)
 	/*
 	 * Don't reset runnable_at. If @p is waiting, the wait continues across
 	 * temporary dequeues, e.g. for a migration or an attribute change.
-	 * scx_disable_task() ends it if @p leaves its scheduler.
+	 * scx_disable_task() ends it if @p leaves its scheduler. scx_bypass()
+	 * restarts it when its requeue can change the sched running @p.
 	 */
 	clr_task_runnable(p, false);
 
@@ -3142,10 +3143,26 @@ static void scx_start_task_running(struct rq *rq, struct task_struct *p)
 	p->scx.flags |= SCX_TASK_RUN_TRACKED;
 }
 
+static void kick_sync_wait_bal_cb(struct rq *rq);
+
 static void set_next_task_scx(struct rq *rq, struct task_struct *p, enum snt_e type)
 {
 	bool first = type == SNT_PICK;
 
+	/*
+	 * Defer the kick_sync wait to a balance callback which can drop rq lock
+	 * and enable IRQs. Waiting directly in the pick path would deadlock
+	 * against CPUs sending us IPIs (e.g., TLB flushes) while we wait for
+	 * them.
+	 *
+	 * Queue it only once the pick is final, so that the rq lock can't be
+	 * released with the callback queued (e.g., by another dispatch during
+	 * a core-wide selection). If no SCX task gets picked, there's nothing
+	 * to wait for and kick_sync_pending stays set for the next SCX pick.
+	 */
+	if (unlikely(rq->scx.kick_sync_pending) && (type == SNT_PICK || type == SNT_REPICK))
+		queue_balance_callback(rq, &rq->scx.kick_sync_bal_cb, kick_sync_wait_bal_cb);
+
 	if (type == SNT_REPICK)
 		return;
 
@@ -3398,17 +3415,22 @@ static void kick_sync_wait_bal_cb(struct rq *rq)
 	s32 cpu;
 
 	/*
-	 * This callback is queued and normally flushed within @rq's own
-	 * scheduling pass. However, dispatch can drop the rq lock while it sits
-	 * queued, and lock takers in that window (the sched class change paths,
-	 * the scx task iterator) flush pending balance callbacks on release,
-	 * running this one on a foreign CPU whose snapshots are unrelated. The
-	 * kicked CPUs are already on their way to advance the kick_syncs being
-	 * waited on. Don't get in the way.
+	 * This callback is queued once the pick is final and flushed within
+	 * @rq's own scheduling pass. If a lock taker on a foreign CPU ever
+	 * flushes it, the snapshots are unrelated to that CPU. Don't get in the
+	 * way and leave the wait pending for @rq's next pick.
 	 */
 	if (unlikely(cpu_of(rq) != smp_processor_id()))
 		return;
 
+	/*
+	 * Clear only when the wait actually runs. The callback can be dropped
+	 * without running (e.g., proxy exec zaps the balance callbacks and
+	 * picks again when find_proxy_task() fails), in which case the next
+	 * pick must queue it again.
+	 */
+	rq->scx.kick_sync_pending = false;
+
 	ks = __this_cpu_read(scx_kick_syncs);
 	ksyncs = rcu_dereference_sched(ks)->syncs;
 
@@ -3604,25 +3626,12 @@ do_pick_task_scx(struct rq *rq, struct rq_flags *rf, bool force_scx)
 	 * NULL pick from the dl_server, the core continues picking and can
 	 * release the rq lock (e.g., prev_balance() or another dispatch). In
 	 * that case, run the deferred work from irq_work, which doesn't depend
-	 * on the current rq lock section, and leave the kick sync wait pending
-	 * for the next pick.
+	 * on the current rq lock section.
 	 */
 	if (p != RETRY_TASK && (p || !force_scx)) {
 		/* under core scheduling, see dispatch_core_pick() */
 		if (!core_sched)
 			maybe_queue_balance_callback(rq);
-
-		/*
-		 * Defer to a balance callback which can drop rq lock and enable
-		 * IRQs. Waiting directly in the pick path would deadlock against
-		 * CPUs sending us IPIs (e.g., TLB flushes) while we wait for
-		 * them.
-		 */
-		if (unlikely(rq->scx.kick_sync_pending)) {
-			rq->scx.kick_sync_pending = false;
-			queue_balance_callback(rq, &rq->scx.kick_sync_bal_cb,
-					       kick_sync_wait_bal_cb);
-		}
 	} else if (!core_sched && (rq->scx.flags & SCX_RQ_BAL_CB_PENDING)) {
 		rq->scx.flags &= ~SCX_RQ_BAL_CB_PENDING;
 		schedule_deferred(rq);
@@ -3984,24 +3993,17 @@ static bool check_rq_for_timeouts(struct rq *rq)
 		goto out_unlock;
 
 	list_for_each_entry(p, &rq->scx.runnable_list, scx.runnable_node) {
-		struct scx_sched *sch = scx_task_sched(p);
+		/*
+		 * @p's owner schedules @p, or its host while the owner is
+		 * bypassing. Test @p against that sched's timeout and blame it.
+		 */
+		struct scx_sched *sch = scx_exec_sched(scx_task_sched(p), cpu_of(rq));
 		unsigned long last_runnable = p->scx.runnable_at;
 
 		if (unlikely(time_after(jiffies,
 					last_runnable + READ_ONCE(sch->watchdog_timeout)))) {
-			struct scx_dispatch_q *dsq = READ_ONCE(p->scx.dsq);
 			u32 dur_ms = jiffies_to_msecs(jiffies - last_runnable);
 
-			/*
-			 * A task can be stuck on a DSQ that a sched other than
-			 * its owner is responsible for draining, e.g. an
-			 * ancestor's bypass DSQ while the owner is bypassing.
-			 * Blame the drainer. The local DSQ is consumed by the
-			 * cpu itself and keeps blame on the owner.
-			 */
-			if (dsq && dsq->sched && dsq->id != SCX_DSQ_LOCAL)
-				sch = dsq->sched;
-
 			__scx_exit(sch, SCX_EXIT_ERROR_STALL, 0, cpu_of(rq),
 				   "%s[%d] failed to run for %u.%03us",
 				   p->comm, p->pid, dur_ms / 1000,
@@ -4431,10 +4433,10 @@ void scx_post_fork(struct task_struct *p)
 		 * Enable @p now if it is on the ext class. Otherwise,
 		 * switching_to_scx() enables it if it ever switches over.
 		 *
-		 * A class switch before this point leaves enabling @p to us.
-		 * Set %READY and test the class under the rq lock it holds, so
-		 * that it can't run between the two and enable @p twice or not
-		 * at all.
+		 * Only we move @p from %INIT to %READY. Until then, a class
+		 * switch or a re-home leaves enabling @p to us. Set %READY and
+		 * test the class under the rq lock they hold, so that neither
+		 * can run between the two and enable @p twice or not at all.
 		 */
 		rq = task_rq_lock(p, &rf);
 		scx_set_task_state(p, SCX_TASK_READY);
@@ -6722,12 +6724,26 @@ void scx_bypass(struct scx_sched *sch, bool bypass)
 		 */
 		list_for_each_entry_safe_reverse(p, n, &rq->scx.runnable_list,
 						 scx.runnable_node) {
-			if (!scx_is_descendant(scx_task_sched(p), sch))
+			struct scx_sched *owner = scx_task_sched(p);
+
+			if (!scx_is_descendant(owner, sch))
 				continue;
 
 			/* cycling deq/enq is enough, see the function comment */
 			scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
-				/* nothing */ ;
+				/*
+				 * The requeue can change the sched running @p,
+				 * and the watchdog counts @p's wait against
+				 * that sched. Restart the wait unless @owner is
+				 * the root, which runs its own tasks bypassing
+				 * or not.
+				 *
+				 * A dispatch in flight writes p->scx.flags
+				 * without @p's rq lock. The dequeue waits it
+				 * out, so set the flag after it.
+				 */
+				if (scx_parent(owner))
+					p->scx.flags |= SCX_TASK_RESET_RUNNABLE_AT;
 			}
 		}
 
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8321a79d7d00..43cd69bd2f83 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -1467,24 +1467,37 @@ void drain_descendants(struct scx_sched *sch)
  * @to: sched taking over @p, @p's init on it already complete
  * @p: task to re-home
  *
- * Exit @p from its current sched and switch it over to @to, overriding the
- * state to %SCX_TASK_READY to account for the already completed init. A task
- * on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root, stays
- * %READY and is enabled by switching_to_scx() if it switches over.
+ * Exit @p from its current sched and switch it over to @to, normally overriding
+ * the state to %SCX_TASK_READY to account for the already completed init. A
+ * task on a non-ext class, possible under an %SCX_OPS_SWITCH_PARTIAL root,
+ * stays %READY and is enabled by switching_to_scx() if it switches over.
+ *
+ * The exception is a task still being forked, which a cgroup migration can
+ * reach between cgroup_post_fork() and scx_post_fork(), at %SCX_TASK_INIT.
+ * scx_post_fork() makes @p %READY on @to and enables it if it is on the ext
+ * class, so leave @p at %INIT. Making @p %READY here too would enable it twice
+ * or trigger a READY -> READY validation failure.
  */
 static void scx_rehome_task(struct scx_sched *to, struct task_struct *p)
 {
+	u32 state;
+
 	lockdep_assert_held(&p->pi_lock);
 	lockdep_assert_rq_held(task_rq(p));
 
+	/* the exit and re-init below overwrite it, read it first */
+	state = scx_get_task_state(p);
+
 	scoped_guard (sched_change, p, DEQUEUE_SAVE | DEQUEUE_MOVE) {
 		scx_disable_and_exit_task(scx_task_sched(p), p);
 		scx_set_task_state(p, SCX_TASK_INIT_BEGIN);
 		scx_set_task_state(p, SCX_TASK_INIT);
 		scx_set_task_sched(p, to);
-		scx_set_task_state(p, SCX_TASK_READY);
-		if (p->sched_class == &ext_sched_class)
-			scx_enable_task(to, p);
+		if (state != SCX_TASK_INIT) {
+			scx_set_task_state(p, SCX_TASK_READY);
+			if (p->sched_class == &ext_sched_class)
+				scx_enable_task(to, p);
+		}
 	}
 }
 
diff --git a/kernel/sched/sched.h b/kernel/sched/sched.h
index b86d734705ff..4bce1872472d 100644
--- a/kernel/sched/sched.h
+++ b/kernel/sched/sched.h
@@ -2201,7 +2201,8 @@ queue_balance_callback(struct rq *rq,
 	 * balance_push() is active, see the comment with
 	 * balance_push_callback.
 	 */
-	if (unlikely(head->next || rq->balance_callback == &balance_push_callback))
+	if (unlikely(head->next || rq->balance_callback == head ||
+		     rq->balance_callback == &balance_push_callback))
 		return;
 
 	head->func = func;
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index ba8b96c2a510..918700f3fe03 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4520,6 +4520,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	data->enable = enable;
 	data->count = count;
 	data->file = file;
+	data->ref = 1;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
 	/*
@@ -4529,8 +4530,10 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 	 */
 
 	/* Just return zero, not the number of enabled functions */
-	if (ret > 0)
+	if (ret > 0) {
+		data->ref--;
 		return 0;
+	}
 
 	kfree(data);
 
diff --git a/kernel/trace/trace_syscalls.c b/kernel/trace/trace_syscalls.c
index d9190fdc030d..94ac05c8929f 100644
--- a/kernel/trace/trace_syscalls.c
+++ b/kernel/trace/trace_syscalls.c
@@ -1087,10 +1087,10 @@ static void check_faultable_syscall(struct trace_event_call *call, int nr)
 		sys_data->user_arg_is_str = 1;
 		break;
 #ifdef __NR_kexec_file_load
-	/* user arg 4 with size arg at 3 as string */
+	/* user arg 3 with size arg at 2 as string */
 	case __NR_kexec_file_load:
-		sys_data->user_mask = BIT(4);
-		sys_data->user_arg_size = 3;
+		sys_data->user_mask = BIT(3);
+		sys_data->user_arg_size = 2;
 		sys_data->user_arg_is_str = 1;
 		break;
 #endif
diff --git a/kernel/tsacct.c b/kernel/tsacct.c
index 48320684c7c0..d8e941674fb1 100644
--- a/kernel/tsacct.c
+++ b/kernel/tsacct.c
@@ -30,8 +30,10 @@ void bacct_add_tsk(struct user_namespace *user_ns,
 
 	/* calculate task elapsed time in nsec */
 	now_ns = ktime_get_ns();
-	/* store whole group time first */
-	delta = now_ns - tsk->group_leader->start_time;
+	/* store whole group time first, or tsk's own if it's been released */
+	rcu_read_lock();
+	delta = now_ns - (pid_alive(tsk) ? tsk->group_leader : tsk)->start_time;
+	rcu_read_unlock();
 	/* Convert to micro seconds */
 	do_div(delta, NSEC_PER_USEC);
 	stats->ac_tgetime = delta;
diff --git a/lib/bootconfig.c b/lib/bootconfig.c
index 047d620b24d7..740683d4f371 100644
--- a/lib/bootconfig.c
+++ b/lib/bootconfig.c
@@ -1121,6 +1121,13 @@ static int __init xbc_parse_tree(void)
 		}
 	} while (!ret);
 
+	if (!ret) {
+		while (p < xbc_data + xbc_data_size - 1 && *p == '\0')
+			p++;
+		if (p < xbc_data + xbc_data_size - 1)
+			ret = xbc_parse_error("Unexpected data after null character", p);
+	}
+
 	return ret;
 }
 
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 15946bc5b142..9869f2550916 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -401,7 +401,11 @@ static void __init huge_zero_shrinker_exit(void)
 
 struct folio *mm_get_huge_zero_folio(struct mm_struct *mm)
 {
-	if (mm_flags_test(MMF_HUGE_ZERO_FOLIO, mm))
+	/*
+	 * Paired with the full barrier of mm_flags_test_and_set().
+	 * The flag implies huge_zero_folio is visible.
+	 */
+	if (mm_flags_test_acquire(MMF_HUGE_ZERO_FOLIO, mm))
 		return READ_ONCE(huge_zero_folio);
 
 	if (!get_huge_zero_folio())
diff --git a/net/8021q/vlan_dev.c b/net/8021q/vlan_dev.c
index 979c2d4d19c2..b49fc1e67430 100644
--- a/net/8021q/vlan_dev.c
+++ b/net/8021q/vlan_dev.c
@@ -545,6 +545,9 @@ static const struct device_type vlan_type = {
 };
 
 static const struct net_device_ops vlan_netdev_ops;
+#if IS_ENABLED(CONFIG_MACSEC)
+static const struct macsec_ops macsec_offload_md_dst_ops;
+#endif
 
 static int vlan_dev_init(struct net_device *dev)
 {
@@ -572,6 +575,11 @@ static int vlan_dev_init(struct net_device *dev)
 	if (real_dev->vlan_features & NETIF_F_HW_MACSEC)
 		dev->hw_features |= NETIF_F_HW_MACSEC;
 
+#if IS_ENABLED(CONFIG_MACSEC)
+	if (real_dev->macsec_ops && real_dev->macsec_ops->rx_uses_md_dst)
+		dev->macsec_ops = &macsec_offload_md_dst_ops;
+#endif
+
 	dev->features |= dev->hw_features;
 	dev->lltx = true;
 	dev->fcoe_mtu = true;
@@ -1035,6 +1043,34 @@ static const struct macsec_ops macsec_offload_ops = {
 	.mdo_get_rx_sa_stats = vlan_macsec_get_rx_sa_stats,
 };
 
+static const struct macsec_ops macsec_offload_md_dst_ops = {
+	/* Device wide */
+	.mdo_dev_open = vlan_macsec_dev_open,
+	.mdo_dev_stop = vlan_macsec_dev_stop,
+	/* SecY */
+	.mdo_add_secy = vlan_macsec_add_secy,
+	.mdo_upd_secy = vlan_macsec_upd_secy,
+	.mdo_del_secy = vlan_macsec_del_secy,
+	/* Security channels */
+	.mdo_add_rxsc = vlan_macsec_add_rxsc,
+	.mdo_upd_rxsc = vlan_macsec_upd_rxsc,
+	.mdo_del_rxsc = vlan_macsec_del_rxsc,
+	/* Security associations */
+	.mdo_add_rxsa = vlan_macsec_add_rxsa,
+	.mdo_upd_rxsa = vlan_macsec_upd_rxsa,
+	.mdo_del_rxsa = vlan_macsec_del_rxsa,
+	.mdo_add_txsa = vlan_macsec_add_txsa,
+	.mdo_upd_txsa = vlan_macsec_upd_txsa,
+	.mdo_del_txsa = vlan_macsec_del_txsa,
+	/* Statistics */
+	.mdo_get_dev_stats = vlan_macsec_get_dev_stats,
+	.mdo_get_tx_sc_stats = vlan_macsec_get_tx_sc_stats,
+	.mdo_get_tx_sa_stats = vlan_macsec_get_tx_sa_stats,
+	.mdo_get_rx_sc_stats = vlan_macsec_get_rx_sc_stats,
+	.mdo_get_rx_sa_stats = vlan_macsec_get_rx_sa_stats,
+	.rx_uses_md_dst = true,
+};
+
 #endif
 
 static const struct ethtool_ops vlan_ethtool_ops = {
diff --git a/net/bluetooth/hci_conn.c b/net/bluetooth/hci_conn.c
index 54ef17b0764a..e86b7a310ad6 100644
--- a/net/bluetooth/hci_conn.c
+++ b/net/bluetooth/hci_conn.c
@@ -1043,6 +1043,15 @@ static struct hci_conn *__hci_conn_add(struct hci_dev *hdev, int type,
 	struct hci_conn *conn;
 	struct smp_irk *irk = NULL;
 
+	lockdep_assert_held(&hdev->lock);
+
+	/* hci_dev_close_sync() clears HCI_UP before hci_conn_hash_flush().
+	 * A connection added after that would never be flushed, so refuse
+	 * it. The caller holds hdev->lock, which the flush also takes.
+	 */
+	if (!test_bit(HCI_UP, &hdev->flags))
+		return ERR_PTR(-ENETDOWN);
+
 	switch (type) {
 	case ACL_LINK:
 		if (!hdev->acl_mtu)
diff --git a/net/bridge/br_netfilter_hooks.c b/net/bridge/br_netfilter_hooks.c
index 0a394e5f4391..e15355ff215a 100644
--- a/net/bridge/br_netfilter_hooks.c
+++ b/net/bridge/br_netfilter_hooks.c
@@ -54,6 +54,7 @@ static unsigned int brnf_net_id __read_mostly;
 
 struct brnf_net {
 	bool enabled;
+	bool in_userns;
 
 #ifdef CONFIG_SYSCTL
 	struct ctl_table_header *ctl_hdr;
@@ -1100,7 +1101,7 @@ static int brnf_device_event(struct notifier_block *unused, unsigned long event,
 
 	net = dev_net(dev);
 	brnet = net_generic(net, brnf_net_id);
-	if (brnet->enabled)
+	if (brnet->enabled || brnet->in_userns)
 		return NOTIFY_OK;
 
 	ret = nf_register_net_hooks(net, br_nf_ops, ARRAY_SIZE(br_nf_ops));
@@ -1229,9 +1230,11 @@ static inline void br_netfilter_sysctl_default(struct brnf_net *brnf)
 	brnf->filter_pppoe_tagged = 0;
 	brnf->pass_vlan_indev = 0;
 }
+#endif
 
 static int br_netfilter_sysctl_init_net(struct net *net)
 {
+#ifdef CONFIG_SYSCTL
 	struct ctl_table *table = brnf_table;
 	struct brnf_net *brnet;
 
@@ -1259,25 +1262,39 @@ static int br_netfilter_sysctl_init_net(struct net *net)
 
 		return -ENOMEM;
 	}
-
+#endif
 	return 0;
 }
 
 static void br_netfilter_sysctl_exit_net(struct net *net,
 					 struct brnf_net *brnet)
 {
-	const struct ctl_table *table = brnet->ctl_hdr->ctl_table_arg;
+#ifdef CONFIG_SYSCTL
+	struct ctl_table_header *header = brnet->ctl_hdr;
+	const struct ctl_table *table;
 
-	unregister_net_sysctl_table(brnet->ctl_hdr);
+	if (!header)
+		return;
+
+	table = header->ctl_table_arg;
+	unregister_net_sysctl_table(header);
 	if (!net_eq(net, &init_net))
 		kfree(table);
+#endif
 }
 
 static int __net_init brnf_init_net(struct net *net)
 {
+	if (net->user_ns != &init_user_ns) {
+		struct brnf_net *brnet = net_generic(net, brnf_net_id);
+
+		brnet->in_userns = true;
+		pr_warn_once("br_netfilter no longer supported in user namespaces\n");
+		return 0;
+	}
+
 	return br_netfilter_sysctl_init_net(net);
 }
-#endif
 
 static void __net_exit brnf_exit_net(struct net *net)
 {
@@ -1289,15 +1306,11 @@ static void __net_exit brnf_exit_net(struct net *net)
 		brnet->enabled = false;
 	}
 
-#ifdef CONFIG_SYSCTL
 	br_netfilter_sysctl_exit_net(net, brnet);
-#endif
 }
 
 static struct pernet_operations brnf_net_ops __read_mostly = {
-#ifdef CONFIG_SYSCTL
 	.init = brnf_init_net,
-#endif
 	.exit = brnf_exit_net,
 	.id   = &brnf_net_id,
 	.size = sizeof(struct brnf_net),
@@ -1318,7 +1331,7 @@ static int __init br_netfilter_init(void)
 	}
 
 	RCU_INIT_POINTER(nf_br_ops, &br_ops);
-	printk(KERN_NOTICE "Bridge firewalling registered\n");
+	pr_warn("br_netfilter is slated for removal in 2027.\n");
 	return 0;
 }
 
diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e..a46f781aa67f 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
index eb9a3fd847f4..b045d5c177e3 100644
--- a/net/can/j1939/bus.c
+++ b/net/can/j1939/bus.c
@@ -61,6 +61,8 @@ static void j1939_ecu_map_locked(struct j1939_ecu *ecu)
 	struct j1939_addr_ent *ent;
 
 	lockdep_assert_held(&priv->lock);
+	if (!kref_read(&priv->rx_kref))
+		return;
 
 	if (!j1939_address_is_unicast(ecu->addr))
 		return;
@@ -167,11 +169,13 @@ static enum hrtimer_restart j1939_ecu_timer_handler(struct hrtimer *hrtimer)
 	 */
 	j1939_ecu_map_locked(ecu);
 
+	j1939_priv_get(priv);
 	/* The corresponding j1939_ecu_get() is in
 	 * j1939_ecu_timer_start().
 	 */
 	j1939_ecu_put(ecu);
 	write_unlock(&priv->lock);
+	j1939_priv_put(priv);
 
 	return HRTIMER_NORESTART;
 }
diff --git a/net/core/dev.c b/net/core/dev.c
index e47aa25354bb..7760c6e8d0ac 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1208,6 +1208,7 @@ void netdev_copy_name(struct net_device *dev, char *name)
 		strscpy(name, dev->name, IFNAMSIZ);
 	} while (read_seqretry(&netdev_rename_lock, seq));
 }
+EXPORT_SYMBOL_GPL(netdev_copy_name);
 
 /**
  *	netdev_get_name - get a netdevice name, knowing its ifindex.
diff --git a/net/core/gso.c b/net/core/gso.c
index e96ef6350064..13c525f4b3b2 100644
--- a/net/core/gso.c
+++ b/net/core/gso.c
@@ -152,6 +152,10 @@ static unsigned int skb_gso_transport_seglen(const struct sk_buff *skb)
 
 		if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6)))
 			thlen += inner_tcp_hdrlen(skb);
+		else if (shinfo->gso_type & SKB_GSO_UDP_L4)
+			thlen += sizeof(struct udphdr);
+		else if (unlikely(skb_is_gso_sctp(skb)))
+			thlen += sizeof(struct sctphdr);
 	} else if (likely(shinfo->gso_type & (SKB_GSO_TCPV4 | SKB_GSO_TCPV6))) {
 		thlen = tcp_hdrlen(skb);
 	} else if (unlikely(skb_is_gso_sctp(skb))) {
diff --git a/net/core/rtnetlink.c b/net/core/rtnetlink.c
index 9ce9f5c71a15..35a5398bbdb8 100644
--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4369,24 +4369,32 @@ static int rtnl_getlink(struct sk_buff *skb, struct nlmsghdr *nlh,
 				       0, NULL, 0, netnsid, GFP_KERNEL);
 	if (!need_rtnl)
 		netdev_put(dev, &dev_tracker);
+	if (!err) {
+		/* rtmsg_ifinfo() builds and queues link notifications in one
+		 * RTNL hold. A reply built under RTNL is queued before the
+		 * lock is released, so that it cannot reach a socket listening
+		 * to RTNLGRP_LINK after such a notification that was built
+		 * later.
+		 */
+		err = rtnl_unicast(nskb, net, NETLINK_CB(skb).portid);
+		if (need_rtnl)
+			rtnl_unlock();
+		goto out;
+	}
 
 unlock:
 	if (need_rtnl)
 		rtnl_unlock();
 
-	if (err < 0) {
-		kfree_skb(nskb);
-		if (err == -EMSGSIZE) {
-			if (!need_rtnl) {
-				/* Some altnames were added, retry with RTNL. */
-				need_rtnl = true;
-				goto retry;
-			}
-			/* -EMSGSIZE implies BUG in if_nlmsg_size */
-			WARN_ON_ONCE(1);
+	kfree_skb(nskb);
+	if (err == -EMSGSIZE) {
+		if (!need_rtnl) {
+			/* Some altnames were added, retry with RTNL. */
+			need_rtnl = true;
+			goto retry;
 		}
-	} else {
-		err = rtnl_unicast(nskb, net, NETLINK_CB(skb).portid);
+		/* -EMSGSIZE implies BUG in if_nlmsg_size */
+		WARN_ON_ONCE(1);
 	}
 out:
 	if (netnsid >= 0)
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index cd3e24a05d8b..af1e5697f952 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -4321,7 +4321,8 @@ static int skb_prepare_for_shift(struct sk_buff *skb)
  * the length of the skb, from skb to tgt. Returns number bytes shifted.
  * It's up to caller to free skb if everything was shifted.
  *
- * If @tgt runs out of frags, the whole operation is aborted.
+ * If @tgt runs out of frags, or we cannot take an additional frag reference,
+ * the whole operation is aborted.
  *
  * Skb cannot include anything else but paged data while tgt is allowed
  * to have non-paged data as well.
@@ -4400,7 +4401,9 @@ int skb_shift(struct sk_buff *tgt, struct sk_buff *skb, int shiftlen)
 			to++;
 
 		} else {
-			__skb_frag_ref(fragfrom);
+			/* Nothing has been committed yet. */
+			if (!skb_frag_try_ref(skb, from))
+				return 0;
 			skb_frag_page_copy(fragto, fragfrom);
 			skb_frag_off_copy(fragto, fragfrom);
 			skb_frag_size_set(fragto, todo);
@@ -5109,7 +5112,10 @@ struct sk_buff *skb_segment(struct sk_buff *head_skb,
 			}
 
 			*nskb_frag = (i < 0) ? skb_head_frag_to_page_desc(frag_skb) : *frag;
-			__skb_frag_ref(nskb_frag);
+			if (!skb_frag_try_ref(nskb, skb_shinfo(nskb)->nr_frags)) {
+				err = -ENOMEM;
+				goto err;
+			}
 			size = skb_frag_size(nskb_frag);
 
 			if (pos < offset) {
@@ -6248,6 +6254,7 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 {
 	struct skb_shared_info *to_shinfo, *from_shinfo;
 	int i, delta, len = from->len;
+	bool cloned;
 
 	*fragstolen = false;
 
@@ -6309,6 +6316,25 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 
 	WARN_ON_ONCE(delta < len);
 
+	/*
+	 * A clone keeps referencing its frags, so we need our own references.
+	 * Nothing was added to @to yet: we only steal the head of @from above
+	 * if it is not locked, and the head of a clone is always locked.
+	 */
+	cloned = skb_cloned(from);
+	if (cloned) {
+		if (skb_pp_frag_ref(from)) {
+			for (i = 0; i < from_shinfo->nr_frags; i++) {
+				if (!skb_frag_try_ref(from, i)) {
+					/* Drop the references acquired so far. */
+					while (i--)
+						skb_frag_unref(from, i);
+					return false;
+				}
+			}
+		}
+	}
+
 	memcpy(to_shinfo->frags + to_shinfo->nr_frags,
 	       from_shinfo->frags,
 	       from_shinfo->nr_frags * sizeof(skb_frag_t));
@@ -6316,17 +6342,9 @@ bool skb_try_coalesce(struct sk_buff *to, struct sk_buff *from,
 	if (from_shinfo->nr_frags)
 		to_shinfo->flags |= from_shinfo->flags & SKBFL_SHARED_FRAG;
 
-	if (!skb_cloned(from))
+	if (!cloned)
 		from_shinfo->nr_frags = 0;
 
-	/* if the skb is not cloned this does nothing
-	 * since we set nr_frags to 0.
-	 */
-	if (skb_pp_frag_ref(from)) {
-		for (i = 0; i < from_shinfo->nr_frags; i++)
-			__skb_frag_ref(&from_shinfo->frags[i]);
-	}
-
 	to->truesize += delta;
 	to->len += len;
 	to->data_len += len;
diff --git a/net/core/xdp.c b/net/core/xdp.c
index 1d679e8fd649..33a6740b411f 100644
--- a/net/core/xdp.c
+++ b/net/core/xdp.c
@@ -709,7 +709,7 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
 		}
 
 		memcpy(page_address(page) + offset, skb_frag_address(frag),
-		       LARGEST_ALIGN(len));
+		       len);
 		__skb_fill_page_desc_noacc(sinfo, i, page, offset, len);
 
 		tsize += truesize;
@@ -723,6 +723,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
 	return true;
 }
 
+static struct sk_buff *xdp_zc_alloc_head(struct page_pool *pp,
+					 struct net_device *dev, u32 size)
+{
+	u32 truesize = SKB_HEAD_ALIGN(size);
+	struct sk_buff *skb;
+	void *data;
+
+	if (truesize > PAGE_SIZE)
+		return __netdev_alloc_skb(dev, size, GFP_ATOMIC | __GFP_NOWARN);
+
+	data = page_pool_dev_alloc_va(pp, &truesize);
+	if (unlikely(!data))
+		return NULL;
+
+	skb = napi_build_skb(data, truesize);
+	if (unlikely(!skb))
+		page_pool_free_va(pp, data, true);
+
+	return skb;
+}
+
 /**
  * xdp_build_skb_from_zc - create an skb from XSk &xdp_buff
  * @xdp: source XSk buff
@@ -730,7 +751,8 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
  * Similar to xdp_build_skb_from_buff(), but for XSk frames. Allocate an skb
  * head, new buffer for the head, copy the data and initialize the skb fields.
  * If there are frags, allocate new buffers for them and copy.
- * Buffers are allocated from the system percpu pools to try recycling them.
+ * Buffers are allocated from the system percpu pools to try recycling them,
+ * except a head that does not fit into a page.
  * If new skb was built successfully, @xdp is returned to XSk pool's freelist.
  * On error, it remains untouched and the caller must take care of this.
  *
@@ -738,33 +760,27 @@ static noinline bool xdp_copy_frags_from_zc(struct sk_buff *skb,
  */
 struct sk_buff *xdp_build_skb_from_zc(struct xdp_buff *xdp)
 {
+	u32 size = xdp->data_end - xdp->data_hard_start;
 	const struct xdp_rxq_info *rxq = xdp->rxq;
 	u32 len = xdp->data_end - xdp->data_meta;
-	u32 truesize = xdp->frame_sz;
 	struct sk_buff *skb = NULL;
 	struct page_pool *pp;
 	int metalen;
-	void *data;
 
 	if (!IS_ENABLED(CONFIG_PAGE_POOL))
 		return NULL;
 
 	local_lock_nested_bh(&system_page_pool.bh_lock);
 	pp = this_cpu_read(system_page_pool.pool);
-	data = page_pool_dev_alloc_va(pp, &truesize);
-	if (unlikely(!data))
-		goto out;
 
-	skb = napi_build_skb(data, truesize);
-	if (unlikely(!skb)) {
-		page_pool_free_va(pp, data, true);
+	skb = xdp_zc_alloc_head(pp, rxq->dev, size);
+	if (unlikely(!skb))
 		goto out;
-	}
 
 	skb_mark_for_recycle(skb);
 	skb_reserve(skb, xdp->data_meta - xdp->data_hard_start);
 
-	memcpy(__skb_put(skb, len), xdp->data_meta, LARGEST_ALIGN(len));
+	memcpy(__skb_put(skb, len), xdp->data_meta, len);
 
 	metalen = xdp->data - xdp->data_meta;
 	if (metalen > 0) {
diff --git a/net/ipv4/igmp.c b/net/ipv4/igmp.c
index 4221f2b9c658..18c103dae854 100644
--- a/net/ipv4/igmp.c
+++ b/net/ipv4/igmp.c
@@ -622,7 +622,8 @@ static struct sk_buff *add_grec(struct sk_buff *skb, struct ip_mc_list *pmc,
 		if (type == IGMPV3_ALLOW_NEW_SOURCES ||
 		    type == IGMPV3_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->crcount || isquery) {
+		if (type != IGMPV3_MODE_IS_INCLUDE &&
+		    (pmc->crcount || isquery)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct igmpv3_grec)) {
 				igmpv3_sendpack(skb);
diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 1b4cd5a968a7..1404f2132e84 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -522,6 +522,9 @@ int inet_csk_get_port(struct sock *sk, unsigned short snum)
 	struct net *net = sock_net(sk);
 
 	l3mdev = inet_sk_bound_l3mdev(sk);
+	if (inet_csk(sk)->icsk_bind_hash &&
+	    inet_csk(sk)->icsk_bind_hash->l3mdev != l3mdev)
+		return -EINVAL;
 
 	if (!port) {
 		head = inet_csk_find_open_port(sk, &tb, &tb2, &head2, &port);
diff --git a/net/ipv4/inet_hashtables.c b/net/ipv4/inet_hashtables.c
index 59507d78b42f..95b8cb300284 100644
--- a/net/ipv4/inet_hashtables.c
+++ b/net/ipv4/inet_hashtables.c
@@ -263,7 +263,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 	bool update_fastreuse = false;
 	struct inet_bind2_bucket *tb2;
 	struct inet_bind_bucket *tb;
-	int bhash, l3mdev;
+	int bhash;
 
 	bhash = inet_bhashfn(net, port, table->bhash_size);
 	head = &table->bhash[bhash];
@@ -279,7 +279,7 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 		return -ENOENT;
 	}
 	if (tb->port != port) {
-		l3mdev = inet_sk_bound_l3mdev(sk);
+		int l3mdev = tb->l3mdev;
 
 		/* NOTE: using tproxy and redirecting skbs to a proxy
 		 * on a different listener port breaks the assumption
@@ -304,10 +304,8 @@ int __inet_inherit_port(const struct sock *sk, struct sock *child)
 
 		goto bhash2_find;
 	} else if (!inet_bind2_bucket_addr_match(tb2, child)) {
-		l3mdev = inet_sk_bound_l3mdev(sk);
-
 bhash2_find:
-		tb2 = inet_bind2_bucket_find(head2, net, port, l3mdev, child);
+		tb2 = inet_bind2_bucket_find(head2, net, port, tb->l3mdev, child);
 		if (!tb2) {
 			tb2 = inet_bind2_bucket_create(table->bind2_bucket_cachep,
 						       net, head2, tb, child);
@@ -945,7 +943,6 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
 	struct inet_hashinfo *hinfo = tcp_get_hashinfo(sk);
 	struct inet_bind_hashbucket *head, *head2;
 	struct inet_bind2_bucket *tb2, *new_tb2;
-	int l3mdev = inet_sk_bound_l3mdev(sk);
 	int port = inet_sk(sk)->inet_num;
 	struct net *net = sock_net(sk);
 	int bhash;
@@ -1001,7 +998,8 @@ static int __inet_bhash2_update_saddr(struct sock *sk, void *saddr, int family,
 	head2 = inet_bhashfn_portaddr(hinfo, sk, net, port);
 
 	spin_lock(&head2->lock);
-	tb2 = inet_bind2_bucket_find(head2, net, port, l3mdev, sk);
+	tb2 = inet_bind2_bucket_find(head2, net, port,
+				     inet_csk(sk)->icsk_bind_hash->l3mdev, sk);
 	if (!tb2) {
 		tb2 = new_tb2;
 		inet_bind2_bucket_init(tb2, net, head2, inet_csk(sk)->icsk_bind_hash, sk);
diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index c74886b1f445..ab92dcfe4a30 100644
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -354,8 +354,13 @@ static int tcp_v4_early_demux(struct sk_buff *skb)
 		if (sk_fullsock(sk)) {
 			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
 
-			if (dst)
+			/* IPv6 sockets carry LOOPBACK4_IPV6 as their IPv4
+			 * addresses, so one can be found here with an IPv6 dst.
+			 */
+			if (dst && dst->ops->family == AF_INET)
 				dst = dst_check(dst, 0);
+			else
+				dst = NULL;
 			if (dst &&
 			    sk->sk_rx_dst_ifindex == skb->skb_iif)
 				skb_dst_set_noref(skb, dst);
diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 365cf1cf39f3..16b0f1e0c6d5 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1167,6 +1167,11 @@ static int ipmr_cache_unresolved(struct mr_table *mrt, vifi_t vifi,
 	bool found = false;
 	int err;
 
+	if (!skb_dst_force(skb)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	spin_lock_bh(&mfc_unres_lock);
 
 	if (!check_net(net)) {
diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index e8bd10b28eb8..7c43ca0074fb 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -1175,7 +1175,8 @@ void ipv4_sk_update_pmtu(struct sk_buff *skb, struct sock *sk, u32 mtu)
 
 	odst = sk_dst_get(sk);
 
-	if (sock_owned_by_user(sk) || !odst) {
+	if (sock_owned_by_user(sk) || !odst ||
+	    odst->ops->family != AF_INET) {
 		__ipv4_sk_update_pmtu(skb, sk, mtu);
 		goto out;
 	}
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 42132bcc5da1..1770878803d4 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -1372,6 +1372,14 @@ int tcp_sendmsg_locked(struct sock *sk, struct msghdr *msg, size_t size)
 					tcp_mark_push(tp, skb);
 					goto new_segment;
 				}
+				/* TLS offload needs the error to limit its own
+				 * page references.
+				 */
+				if (err == -EFAULT &&
+				    !(flags & MSG_SENDPAGE_DECRYPTED)) {
+					zc = 0;
+					continue;
+				}
 				goto do_error;
 			}
 			copy = err;
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 9cbdbabbdf0f..92d3dd126639 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -940,9 +940,12 @@ void tcp_rcvbuf_grow(struct sock *sk, u32 newval)
 		 * but will avoid sk_rcvbuf inflation and poor cache use.
 		 */
 		grow = div_u64((u64)rcvwin * rtt_us, rtt_threshold);
-	} else {
+	} else if (likely(oldval)) {
 		/* slow start: allow the sender to double its rate. */
 		grow = div_u64(((u64)rcvwin << 1) * (newval - oldval), oldval);
+	} else {
+		/* No prior sample (zero initial window): assume doubling. */
+		grow = (u64)rcvwin << 1;
 	}
 	rcvwin += grow;
 
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 12626baed0a3..f58073e310ed 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -490,6 +490,23 @@ void tcp_ld_RTO_revert(struct sock *sk, u32 seq)
  *
  */
 
+/* Checks the ops, not sk_family, because v4-mapped sockets and requests
+ * made from an IPv4 SYN are AF_INET6 too but send IPv4.
+ */
+static bool tcp_sk_sends_ipv6(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	if (sk->sk_family != AF_INET6)
+		return false;
+	if (sk->sk_state == TCP_NEW_SYN_RECV)
+		return inet_reqsk(sk)->rsk_ops->family == AF_INET6;
+	return READ_ONCE(inet_csk(sk)->icsk_af_ops)->net_header_len ==
+	       sizeof(struct ipv6hdr);
+#else
+	return false;
+#endif
+}
+
 int tcp_v4_err(struct sk_buff *skb, u32 info)
 {
 	const struct iphdr *iph = (const struct iphdr *)skb->data;
@@ -529,6 +546,11 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 
 	seq = ntohl(th->seq);
 	if (sk->sk_state == TCP_NEW_SYN_RECV) {
+		if (unlikely(tcp_sk_sends_ipv6(sk))) {
+			sock_gen_put(sk);
+			__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+			return -ENOENT;
+		}
 		tcp_req_err(sk, seq, type == ICMP_PARAMETERPROB ||
 				     type == ICMP_TIME_EXCEEDED ||
 				     (type == ICMP_DEST_UNREACH &&
@@ -542,6 +564,12 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 	}
 
 	bh_lock_sock(sk);
+	if (unlikely(tcp_sk_sends_ipv6(sk))) {
+		bh_unlock_sock(sk);
+		sock_put(sk);
+		__ICMP_INC_STATS(net, ICMP_MIB_INERRORS);
+		return -ENOENT;
+	}
 	/* If too many ICMPs get dropped on busy
 	 * servers this needs to be solved differently.
 	 * We do take care of PMTU discovery (RFC1191) special case :
diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index fe29fd433eb6..d38eb2bd3ba2 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -8,6 +8,7 @@
 #include <linux/init.h>
 #include <linux/tcp.h>
 #include <linux/hash.h>
+#include <linux/siphash.h>
 #include <linux/tcp_metrics.h>
 #include <linux/vmalloc.h>
 
@@ -95,6 +96,25 @@ static unsigned int		tcp_metrics_hash_log __read_mostly;
 static DEFINE_SPINLOCK(tcp_metrics_lock);
 static DEFINE_SEQLOCK(fastopen_seqlock);
 
+static siphash_aligned_key_t tcpm_hash_key __read_mostly;
+
+static u32 tcpm_addr_hash(const struct inetpeer_addr *a, const struct net *net)
+{
+	u32 mix = net_hash_mix(net);
+
+	net_get_random_once(&tcpm_hash_key, sizeof(tcpm_hash_key));
+
+	if (a->family == AF_INET)
+		return siphash_2u32((__force u32)a->a4.addr, mix,
+				    &tcpm_hash_key);
+
+	return siphash_3u64(((u64)(__force u32)a->a6.s6_addr32[1] << 32) |
+			    (__force u32)a->a6.s6_addr32[0],
+			    ((u64)(__force u32)a->a6.s6_addr32[3] << 32) |
+			    (__force u32)a->a6.s6_addr32[2],
+			    mix, &tcpm_hash_key);
+}
+
 static void tcpm_suck_dst(struct tcp_metrics_block *tm,
 			  const struct dst_entry *dst,
 			  bool fastopen_clear)
@@ -270,13 +290,11 @@ static struct tcp_metrics_block *__tcp_get_metrics_req(struct request_sock *req,
 	case AF_INET:
 		inetpeer_set_addr_v4(&saddr, inet_rsk(req)->ir_loc_addr);
 		inetpeer_set_addr_v4(&daddr, inet_rsk(req)->ir_rmt_addr);
-		hash = ipv4_addr_hash(inet_rsk(req)->ir_rmt_addr);
 		break;
 #if IS_ENABLED(CONFIG_IPV6)
 	case AF_INET6:
 		inetpeer_set_addr_v6(&saddr, &inet_rsk(req)->ir_v6_loc_addr);
 		inetpeer_set_addr_v6(&daddr, &inet_rsk(req)->ir_v6_rmt_addr);
-		hash = ipv6_addr_hash(&inet_rsk(req)->ir_v6_rmt_addr);
 		break;
 #endif
 	default:
@@ -284,7 +302,7 @@ static struct tcp_metrics_block *__tcp_get_metrics_req(struct request_sock *req,
 	}
 
 	net = sock_net(req_to_sk(req));
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 
 	for (tm = rcu_dereference(tcp_metrics_hash[hash].chain); tm;
@@ -310,18 +328,15 @@ static struct tcp_metrics_block *tcp_get_metrics(struct sock *sk,
 	if (sk->sk_family == AF_INET) {
 		inetpeer_set_addr_v4(&saddr, inet_sk(sk)->inet_saddr);
 		inetpeer_set_addr_v4(&daddr, inet_sk(sk)->inet_daddr);
-		hash = ipv4_addr_hash(inet_sk(sk)->inet_daddr);
 	}
 #if IS_ENABLED(CONFIG_IPV6)
 	else if (sk->sk_family == AF_INET6) {
 		if (ipv6_addr_v4mapped(&sk->sk_v6_daddr)) {
 			inetpeer_set_addr_v4(&saddr, inet_sk(sk)->inet_saddr);
 			inetpeer_set_addr_v4(&daddr, inet_sk(sk)->inet_daddr);
-			hash = ipv4_addr_hash(inet_sk(sk)->inet_daddr);
 		} else {
 			inetpeer_set_addr_v6(&saddr, &sk->sk_v6_rcv_saddr);
 			inetpeer_set_addr_v6(&daddr, &sk->sk_v6_daddr);
-			hash = ipv6_addr_hash(&sk->sk_v6_daddr);
 		}
 	}
 #endif
@@ -329,7 +344,7 @@ static struct tcp_metrics_block *tcp_get_metrics(struct sock *sk,
 		return NULL;
 
 	net = sock_net(sk);
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 
 	tm = __tcp_get_metrics(&saddr, &daddr, net, hash);
@@ -813,15 +828,13 @@ static int tcp_metrics_nl_dump(struct sk_buff *skb,
 }
 
 static int __parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
-			   unsigned int *hash, int optional, int v4, int v6)
+			   int optional, int v4, int v6)
 {
 	struct nlattr *a;
 
 	a = info->attrs[v4];
 	if (a) {
 		inetpeer_set_addr_v4(addr, nla_get_in_addr(a));
-		if (hash)
-			*hash = ipv4_addr_hash(inetpeer_get_addr_v4(addr));
 		return 0;
 	}
 	a = info->attrs[v6];
@@ -830,24 +843,22 @@ static int __parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
 
 		in6 = nla_get_in6_addr(a);
 		inetpeer_set_addr_v6(addr, &in6);
-		if (hash)
-			*hash = ipv6_addr_hash(inetpeer_get_addr_v6(addr));
 		return 0;
 	}
 	return optional ? 1 : -EAFNOSUPPORT;
 }
 
 static int parse_nl_addr(struct genl_info *info, struct inetpeer_addr *addr,
-			 unsigned int *hash, int optional)
+			 int optional)
 {
-	return __parse_nl_addr(info, addr, hash, optional,
+	return __parse_nl_addr(info, addr, optional,
 			       TCP_METRICS_ATTR_ADDR_IPV4,
 			       TCP_METRICS_ATTR_ADDR_IPV6);
 }
 
 static int parse_nl_saddr(struct genl_info *info, struct inetpeer_addr *addr)
 {
-	return __parse_nl_addr(info, addr, NULL, 0,
+	return __parse_nl_addr(info, addr, 0,
 			       TCP_METRICS_ATTR_SADDR_IPV4,
 			       TCP_METRICS_ATTR_SADDR_IPV6);
 }
@@ -863,7 +874,7 @@ static int tcp_metrics_nl_cmd_get(struct sk_buff *skb, struct genl_info *info)
 	int ret;
 	bool src = true;
 
-	ret = parse_nl_addr(info, &daddr, &hash, 0);
+	ret = parse_nl_addr(info, &daddr, 0);
 	if (ret < 0)
 		return ret;
 
@@ -880,7 +891,7 @@ static int tcp_metrics_nl_cmd_get(struct sk_buff *skb, struct genl_info *info)
 	if (!reply)
 		goto nla_put_failure;
 
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 	ret = -ESRCH;
 	rcu_read_lock();
@@ -949,7 +960,7 @@ static int tcp_metrics_nl_cmd_del(struct sk_buff *skb, struct genl_info *info)
 	int ret;
 	bool src = true, found = false;
 
-	ret = parse_nl_addr(info, &daddr, &hash, 1);
+	ret = parse_nl_addr(info, &daddr, 1);
 	if (ret < 0)
 		return ret;
 	if (ret > 0) {
@@ -960,7 +971,7 @@ static int tcp_metrics_nl_cmd_del(struct sk_buff *skb, struct genl_info *info)
 	if (ret < 0)
 		src = false;
 
-	hash ^= net_hash_mix(net);
+	hash = tcpm_addr_hash(&daddr, net);
 	hash = hash_32(hash, tcp_metrics_hash_log);
 	hb = tcp_metrics_hash + hash;
 	pp = &hb->chain;
diff --git a/net/ipv4/tcp_minisocks.c b/net/ipv4/tcp_minisocks.c
index 934012cdac27..04abd57f345d 100644
--- a/net/ipv4/tcp_minisocks.c
+++ b/net/ipv4/tcp_minisocks.c
@@ -500,6 +500,8 @@ void tcp_ca_openreq_child(struct sock *sk, const struct dst_entry *dst)
 	u32 ca_key = dst_metric(dst, RTAX_CC_ALGO);
 	bool ca_got_dst = false;
 
+	icsk->icsk_ca_initialized = 0;
+
 	if (ca_key != TCP_CA_UNSPEC) {
 		const struct tcp_congestion_ops *ca;
 
@@ -518,6 +520,8 @@ void tcp_ca_openreq_child(struct sock *sk, const struct dst_entry *dst)
 	    (!icsk->icsk_ca_setsockopt ||
 	     !bpf_try_module_get(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner)))
 		tcp_assign_congestion_control(sk);
+	else
+		memset(icsk->icsk_ca_priv, 0, sizeof(icsk->icsk_ca_priv));
 
 	tcp_set_ca_state(sk, TCP_CA_Open);
 }
diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 7691be01da4d..527313547091 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -469,6 +469,9 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV4;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index fffae85f8b38..b4c98ffb8e03 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -2596,7 +2596,8 @@ static bool tcp_can_coalesce_send_queue_head(struct sock *sk, int len)
 		if (len <= skb->len)
 			break;
 
-		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next))
+		if (tcp_has_tx_tstamp(skb) || !tcp_skb_can_collapse(skb, next) ||
+		    skb_zcopy(skb) != skb_zcopy(next))
 			return false;
 
 		len -= skb->len;
@@ -2629,7 +2630,7 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 			len += todo;
 			skb_shinfo(to)->flags |= skb_shinfo(skb)->flags & SKBFL_SHARED_FRAG;
 			if (lastfrag &&
-			    skb_frag_page(fragfrom) == skb_frag_page(lastfrag) &&
+			    skb_frag_netmem(fragfrom) == skb_frag_netmem(lastfrag) &&
 			    skb_frag_off(fragfrom) == skb_frag_off(lastfrag) +
 						      skb_frag_size(lastfrag)) {
 				skb_frag_size_add(lastfrag, todo);
@@ -2646,10 +2647,12 @@ static int tcp_clone_payload(struct sock *sk, struct sk_buff *to,
 	}
 commit:
 	WARN_ON_ONCE(len != probe_size);
-	for (i = 0; i < nr_frags; i++)
-		skb_frag_ref(to, i);
-
 	skb_shinfo(to)->nr_frags = nr_frags;
+	if (!skb_frags_try_ref(to)) {
+		skb_shinfo(to)->nr_frags = 0;
+		return -ENOMEM;
+	}
+
 	to->truesize += probe_size;
 	to->len += probe_size;
 	to->data_len += probe_size;
@@ -2762,6 +2765,8 @@ static int tcp_mtu_probe(struct sock *sk)
 	sk_mem_charge(sk, nskb->truesize);
 
 	skb = tcp_send_head(sk);
+	nskb->unreadable = skb->unreadable;
+	skb_zcopy_set(nskb, skb_zcopy(skb), NULL);
 	skb_copy_decrypted(nskb, skb);
 	mptcp_skb_ext_copy(nskb, skb);
 
@@ -4093,9 +4098,15 @@ static void tcp_ca_dst_init(struct sock *sk, const struct dst_entry *dst)
 	rcu_read_lock();
 	ca = tcp_ca_find_key(ca_key);
 	if (likely(ca && bpf_try_module_get(ca, ca->owner))) {
-		bpf_module_put(icsk->icsk_ca_ops, icsk->icsk_ca_ops->owner);
+		if (ca == icsk->icsk_ca_ops) {
+			bpf_module_put(ca, ca->owner);
+		} else {
+			tcp_cleanup_congestion_control(sk);
+			memset(icsk->icsk_ca_priv, 0,
+			       sizeof(icsk->icsk_ca_priv));
+			WRITE_ONCE(icsk->icsk_ca_ops, ca);
+		}
 		icsk->icsk_ca_dst_locked = tcp_ca_dst_locked(dst);
-		WRITE_ONCE(icsk->icsk_ca_ops, ca);
 	}
 	rcu_read_unlock();
 }
diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index 5ddab3cf763e..77679a8f41a6 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -859,6 +859,17 @@ static int __udp4_lib_err_encap_no_sk(struct sk_buff *skb, u32 info)
 	return -ENOENT;
 }
 
+static bool inet6_sk_no_ipv4_addr(const struct sock *sk)
+{
+#if IS_ENABLED(CONFIG_IPV6)
+	return sk->sk_family == AF_INET6 &&
+	       !ipv6_addr_any(&sk->sk_v6_rcv_saddr) &&
+	       !ipv6_addr_v4mapped(&sk->sk_v6_rcv_saddr);
+#else
+	return false;
+#endif
+}
+
 /* Try to match ICMP errors to UDP tunnels by looking up a socket without
  * reversing source and destination port: this will match tunnels that force the
  * same destination port on both endpoints (e.g. VXLAN, GENEVE). Note that
@@ -911,7 +922,7 @@ static struct sock *__udp4_lib_err_encap(struct net *net,
 		up = udp_sk(sk);
 
 		lookup = READ_ONCE(up->encap_err_lookup);
-		if (!lookup || lookup(sk, skb))
+		if (!lookup || inet6_sk_no_ipv4_addr(sk) || lookup(sk, skb))
 			sk = NULL;
 	}
 
@@ -964,6 +975,8 @@ int udp_err(struct sk_buff *skb, u32 info)
 			       iph->saddr, uh->source, skb->dev->ifindex,
 			       inet_sdif(skb), NULL);
 
+	if (sk && unlikely(inet6_sk_no_ipv4_addr(sk)))
+		sk = NULL;
 	if (!sk || READ_ONCE(udp_sk(sk)->encap_type)) {
 		/* No socket for error: try tunnels before discarding */
 		if (static_branch_unlikely(&udp_encap_needed_key)) {
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 243bd75302d8..8c77f6f95fb1 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -972,6 +972,9 @@ INDIRECT_CALLABLE_SCOPE int udp4_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/ioam6_iptunnel.c b/net/ipv6/ioam6_iptunnel.c
index e8be0d922f74..9363c3e86cb0 100644
--- a/net/ipv6/ioam6_iptunnel.c
+++ b/net/ipv6/ioam6_iptunnel.c
@@ -375,8 +375,12 @@ static int ioam6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 	switch (ilwt->mode) {
 	case IOAM6_IPTUNNEL_MODE_INLINE:
 do_inline:
-		/* Direct insertion - if there is no Hop-by-Hop yet */
-		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP)
+		/* Direct insertion - if there is no Hop-by-Hop yet and the
+		 * payload length still fits in the IPv6 header
+		 */
+		if (ipv6_hdr(skb)->nexthdr == NEXTHDR_HOP ||
+		    skb->len - sizeof(struct ipv6hdr) +
+		    ipv6_optlen(&ilwt->tuninfo.eh) > IPV6_MAXPLEN)
 			goto out;
 
 		err = ioam6_do_inline(net, skb, &ilwt->tuninfo, dst);
diff --git a/net/ipv6/ip6_input.c b/net/ipv6/ip6_input.c
index 6dc1211eade6..1a448234685e 100644
--- a/net/ipv6/ip6_input.c
+++ b/net/ipv6/ip6_input.c
@@ -76,8 +76,11 @@ static void tcp_v6_early_demux(struct sk_buff *skb)
 		if (sk_fullsock(sk)) {
 			struct dst_entry *dst = rcu_dereference(sk->sk_rx_dst);
 
-			if (dst)
+			/* An IPv6 socket can cache an IPv4 dst. */
+			if (dst && dst->ops->family == AF_INET6)
 				dst = dst_check(dst, sk->sk_rx_dst_cookie);
+			else
+				dst = NULL;
 			if (dst &&
 			    sk->sk_rx_dst_ifindex == skb->skb_iif)
 				skb_dst_set_noref(skb, dst);
diff --git a/net/ipv6/mcast.c b/net/ipv6/mcast.c
index bce7287ae709..4e86bfb51202 100644
--- a/net/ipv6/mcast.c
+++ b/net/ipv6/mcast.c
@@ -2057,7 +2057,8 @@ static struct sk_buff *add_grec(struct sk_buff *skb, struct ifmcaddr6 *pmc,
 		if (type == MLD2_ALLOW_NEW_SOURCES ||
 		    type == MLD2_BLOCK_OLD_SOURCES)
 			return skb;
-		if (pmc->mca_crcount || isquery || crsend) {
+		if (type != MLD2_MODE_IS_INCLUDE &&
+		    (pmc->mca_crcount || isquery || crsend)) {
 			/* make sure we have room for group header */
 			if (skb && AVAILABLE(skb) < sizeof(struct mld2_grec)) {
 				mld_sendpack(skb);
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index 79a7825b3240..e1a1c1aaa7e5 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1777,6 +1777,12 @@ INDIRECT_CALLABLE_SCOPE int tcp_v6_rcv(struct sk_buff *skb)
 	th = (const struct tcphdr *)skb->data;
 	hdr = ipv6_hdr(skb);
 
+	if (unlikely(ipv6_addr_v4mapped(&hdr->saddr))) {
+		__IP6_INC_STATS(net, NULL, IPSTATS_MIB_INHDRERRORS);
+		drop_reason = SKB_DROP_REASON_IP_INHDR;
+		goto discard_it;
+	}
+
 lookup:
 	sk = __inet6_lookup_skb(skb, __tcp_hdrlen(th),
 				th->source, th->dest, inet6_iif(skb), sdif,
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index 71feb92aeac2..d1c0b1889d8b 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -89,6 +89,9 @@ static __always_inline int tcp6_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV6;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/udp_offload.c b/net/ipv6/udp_offload.c
index 7370bcb80332..79346fc17df5 100644
--- a/net/ipv6/udp_offload.c
+++ b/net/ipv6/udp_offload.c
@@ -176,6 +176,9 @@ int udp6_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
index 1ebdb55e9534..34a065b9e8dd 100644
--- a/net/mptcp/mib.h
+++ b/net/mptcp/mib.h
@@ -93,7 +93,7 @@ enum linux_mptcp_mib_field {
 	MPTCP_MIB_DSSFALLBACK,		/* Bad or missing DSS */
 	MPTCP_MIB_DSSRESET,		/* MP_RST: bad data mapping */
 	MPTCP_MIB_SIMULTCONNFALLBACK,	/* Simultaneous connect */
-	MPTCP_MIB_FALLBACKFAILED,	/* Can't fallback due to msk status */
+	MPTCP_MIB_FALLBACKFAILED,	/* Can't fallback: msk/subflow status */
 	MPTCP_MIB_WINPROBE,		/* MPTCP-level zero window probe */
 	MPTCP_MIB_BACKLOGDROP,		/* Backlog over memory limit */
 	MPTCP_MIB_RCVPRUNED,		/* Dropped due to memory constraints */
diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 29db059a0c0d..97ae8cfd1e12 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1046,6 +1046,10 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		pr_warn_once("bogus mpc option on established client sk");
 
 set_fully_established:
+	/* the peer can no longer fall back to TCP */
+	if (subflow->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
+
 	if (mp_opt->deny_join_id0)
 		WRITE_ONCE(msk->pm.remote_deny_join_id0, true);
 
@@ -1278,6 +1282,17 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 	if (!check_fully_established(msk, sk, subflow, skb, &mp_opt))
 		return sk->sk_state != TCP_CLOSE;
 
+	/* MPTCP opts, not an infinite map: the peer did not fall back */
+	if (mp_opt.suboptions && !(mp_opt.use_map && !mp_opt.data_len)) {
+		u32 ack_seq = TCP_SKB_CB(skb)->ack_seq;
+
+		if (after(ack_seq, subflow->opt_ack_seq))
+			subflow->opt_ack_seq = ack_seq;
+		if (unlikely(subflow->old_data_pending) &&
+		    !before(ack_seq, subflow->old_data_end))
+			subflow->old_data_pending = 0;
+	}
+
 	if (unlikely(mp_opt.suboptions != OPTION_MPTCP_DSS)) {
 		if ((mp_opt.suboptions & OPTION_MPTCP_FASTCLOSE) &&
 		    READ_ONCE(msk->local_key) == mp_opt.rcvr_key) {
@@ -1344,6 +1359,10 @@ bool mptcp_incoming_options(struct sock *sk, struct sk_buff *skb)
 		return true;
 	}
 
+	/* the push from ack_update_msk() can reset the subflow */
+	if (unlikely(sk->sk_state == TCP_CLOSE))
+		return false;
+
 	mpext = skb_ext_add(skb, SKB_EXT_MPTCP);
 	if (!mpext)
 		return false;
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 30baa52036a1..10bc1480f026 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -713,6 +713,10 @@ static void mptcp_check_data_fin(struct sock *sk)
 		WRITE_ONCE(msk->rcv_data_fin, 0);
 
 		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
+		/* on fallback, also emulated after a reset: check for a FIN */
+		if (!__mptcp_check_fallback(msk) ||
+		    (msk->first && sock_flag(msk->first, SOCK_DONE)))
+			sock_set_flag(sk, SOCK_DONE);
 		smp_mb__before_atomic(); /* SHUTDOWN must be visible first */
 
 		switch (sk->sk_state) {
@@ -934,6 +938,9 @@ static bool __mptcp_subflow_error_report(struct sock *sk, struct sock *ssk)
 	 * destroy the msk as needed.
 	 */
 	ssk_state = inet_sk_state_load(ssk);
+	/* a FIN received before still leads to EOF, as with TCP */
+	if (sock_flag(ssk, SOCK_DONE) && mptcp_pending_data_fin(sk, NULL))
+		sock_set_flag(sk, SOCK_DONE);
 	if (ssk_state == TCP_CLOSE && !sock_flag(sk, SOCK_DEAD))
 		mptcp_set_state(sk, ssk_state);
 	WRITE_ONCE(sk->sk_err, -err);
@@ -964,7 +971,7 @@ static bool move_skbs_to_msk(struct mptcp_sock *msk, struct sock *ssk)
 
 	moved = __mptcp_move_skbs_from_subflow(msk, ssk, true);
 	__mptcp_ofo_queue(msk);
-	if (unlikely(ssk->sk_err))
+	if (unlikely(READ_ONCE(ssk->sk_err)))
 		__mptcp_subflow_error_report(sk, ssk);
 
 	/* If the moves have caught up with the DATA_FIN sequence number
@@ -1031,6 +1038,9 @@ static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
 	mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
 	msk->allow_infinite_fallback = false;
+	/* an active join is added once fully established, see options.c */
+	if (!mptcp_subflow_ctx(ssk)->request_join)
+		set_bit(MPTCP_JOINED, &msk->flags);
 	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
 }
 
@@ -1392,6 +1402,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 			      struct mptcp_data_frag *dfrag,
 			      struct mptcp_sendmsg_info *info)
 {
+	struct mptcp_subflow_context *subflow = mptcp_subflow_ctx(ssk);
 	u64 data_seq = dfrag->data_seq + info->sent;
 	int offset = dfrag->offset + info->sent;
 	struct mptcp_sock *msk = mptcp_sk(sk);
@@ -1419,6 +1430,19 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	info->mss_now = tcp_send_mss(ssk, &info->size_goal, info->flags);
 	copy = info->size_goal;
 
+	/* After the fallback, the MSS no longer includes the DSS option of the
+	 * infinite mapping: send it in a single segment.
+	 */
+	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map &&
+		     !mptcp_subflow_ctx(ssk)->old_data_pending))
+		copy = info->mss_now;
+
+	/* after a fallback, the subflow got all data below snd_nxt already */
+	if (unlikely(__mptcp_check_fallback(msk) &&
+		     before64(data_seq, msk->snd_nxt)))
+		return min_t(u64, msk->snd_nxt - data_seq,
+			     info->limit - info->sent);
+
 	skb = tcp_write_queue_tail(ssk);
 	if (skb && copy > skb->len) {
 		/* Limit the write to the size available in the
@@ -1468,11 +1492,31 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 			return 0;
 		}
 
+		/* a new probe would move old_data_end: one at a time */
+		if (!tcp_rtx_queue_empty(ssk)) {
+			tcp_remove_empty_skb(ssk);
+			return 0;
+		}
+
 		zero_window_probe = true;
 		data_seq = snd_una - 1;
 		copy = 1;
 	}
 
+	/* data acked without MPTCP opts: the peer may have fallen back, only
+	 * possible before a join, see RFC 8684
+	 */
+	if (unlikely(before64(data_seq, msk->snd_nxt) &&
+		     !test_bit(MPTCP_JOINED, &msk->flags) &&
+		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
+		tcp_remove_empty_skb(ssk);
+		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
+		subflow->reset_transient = 0;
+		subflow->reset_reason = MPTCP_RST_EMIDDLEBOX;
+		mptcp_subflow_reset(ssk);
+		return -EAGAIN;
+	}
+
 	copy = min_t(size_t, copy, info->limit - info->sent);
 	if (!sk_wmem_schedule(ssk, copy)) {
 		tcp_remove_empty_skb(ssk);
@@ -1495,6 +1539,12 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
 
+	/* old data mapped again: no fallback until acked with MPTCP opts */
+	if (unlikely(before64(data_seq, msk->snd_nxt))) {
+		mptcp_subflow_ctx(ssk)->old_data_end = tcp_sk(ssk)->write_seq;
+		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
+	}
+
 	/* on skb reuse we just need to update the DSS len */
 	if (reuse_skb) {
 		TCP_SKB_CB(skb)->tcp_flags &= ~TCPHDR_PSH;
@@ -1525,7 +1575,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 out:
 	if (READ_ONCE(msk->csum_enabled))
 		mptcp_update_data_checksum(skb, copy);
-	if (mptcp_subflow_ctx(ssk)->send_infinite_map)
+
+	/* the infinite map implies a fallback: wait for old data acks */
+	if (mptcp_subflow_ctx(ssk)->send_infinite_map &&
+	    !mptcp_subflow_ctx(ssk)->old_data_pending)
 		mptcp_update_infinite_map(msk, ssk, mpext);
 	trace_mptcp_sendmsg_frag(mpext);
 	mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
@@ -1802,14 +1855,11 @@ void __mptcp_push_pending(struct sock *sk, unsigned int flags)
 	if (ssk)
 		mptcp_push_release(ssk, &info);
 
-	/* Avoid scheduling the rtx timer if no data has been pushed; the timer
-	 * will be updated on positive acks by __mptcp_cleanup_una().
-	 */
-	if (copied) {
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
+	/* also retry later if unsent data is left: no ack may trigger it */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
+	if (copied)
 		mptcp_check_send_data_fin(sk);
-	}
 }
 
 static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool first)
@@ -1871,13 +1921,15 @@ static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool
 	if (copied) {
 		tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 			 info.size_goal);
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
 
 		if (msk->snd_data_fin_enable &&
 		    msk->snd_nxt + 1 == msk->write_seq)
 			mptcp_schedule_work(sk);
 	}
+
+	/* see __mptcp_push_pending() */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
 }
 
 static int mptcp_disconnect(struct sock *sk, int flags);
@@ -2028,7 +2080,7 @@ static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
 	}
 
 	ret = -EPIPE;
-	if (unlikely(sk->sk_err || (sk->sk_shutdown & SEND_SHUTDOWN)))
+	if (unlikely(READ_ONCE(sk->sk_err) || (sk->sk_shutdown & SEND_SHUTDOWN)))
 		goto do_error;
 
 	pfrag = sk_page_frag(sk);
@@ -2431,10 +2483,12 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 			    !timeo)
 				break;
 		} else {
-			if (sk->sk_err) {
-				copied = sock_error(sk);
+			if (sock_flag(sk, SOCK_DONE))
+				break;
+
+			copied = sock_error(sk);
+			if (copied)
 				break;
-			}
 
 			if (sk->sk_shutdown & RCV_SHUTDOWN)
 				break;
@@ -2666,6 +2720,10 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		subflow->lent_mem_frag = 0;
 	}
 
+	/* also before accept(), not to reset again in inet_child_forget() */
+	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
+		tcp_set_state(ssk, TCP_CLOSE);
+
 	/* If the first subflow moved to a close state before accept, e.g. due
 	 * to an incoming reset or listener shutdown, the subflow socket is
 	 * already deleted by inet_child_forget() and the mptcp socket can't
@@ -2684,9 +2742,6 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 	if (dispose_it)
 		list_del(&subflow->node);
 
-	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
-		tcp_set_state(ssk, TCP_CLOSE);
-
 	need_push = (flags & MPTCP_CF_PUSH) && __mptcp_retransmit_pending_data(sk);
 	if (!dispose_it) {
 		__mptcp_subflow_disconnect(ssk, subflow, msk->fastclosing);
@@ -2747,12 +2802,22 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		} else {
 			mptcp_start_tout_timer(sk);
 		}
+	} else if (list_is_singular(&msk->conn_list) && msk->first &&
+		   mptcp_subflow_ctx(msk->first)->closing &&
+		   !inet_csk(sk)->icsk_mtup.probe_timestamp &&
+		   sk->sk_state != TCP_CLOSE) {
+		/* The initial subflow has only been shut down, and its later
+		 * close will be ignored: start the close timeout now.
+		 */
+		mptcp_start_tout_timer(sk);
 	}
 }
 
 void mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 		     struct mptcp_subflow_context *subflow)
 {
+	struct mptcp_sock *msk = mptcp_sk(sk);
+
 	/* The first subflow can already be closed or disconnected */
 	if (subflow->close_event_done || READ_ONCE(subflow->local_id) < 0)
 		return;
@@ -2760,12 +2825,21 @@ void mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 	subflow->close_event_done = true;
 
 	if (sk->sk_state == TCP_ESTABLISHED)
-		mptcp_event(MPTCP_EVENT_SUB_CLOSED, mptcp_sk(sk), ssk, GFP_KERNEL);
+		mptcp_event(MPTCP_EVENT_SUB_CLOSED, msk, ssk, GFP_KERNEL);
 
 	/* subflow aborted before reaching the fully_established status
 	 * attempt the creation of the next subflow
 	 */
-	mptcp_pm_subflow_check_next(mptcp_sk(sk), subflow);
+	mptcp_pm_subflow_check_next(msk, subflow);
+
+	/* On fallback, the FIN of the first subflow is cleared when it is
+	 * disconnected: process the DATA_FIN emulated from it before.
+	 */
+	if (ssk == msk->first && __mptcp_check_fallback(msk) &&
+	    READ_ONCE(msk->rcv_data_fin) && !sock_flag(sk, SOCK_DEAD)) {
+		mptcp_move_skbs(sk);
+		mptcp_check_data_fin(sk);
+	}
 
 	__mptcp_close_ssk(sk, ssk, subflow, MPTCP_CF_PUSH);
 }
@@ -2878,6 +2952,11 @@ static void mptcp_check_fastclose(struct mptcp_sock *msk)
 	if (likely(!READ_ONCE(msk->rcv_fastclose)))
 		return;
 
+	/* a DATA_FIN received before still leads to EOF, as with TCP */
+	if (READ_ONCE(msk->rcv_data_fin))
+		mptcp_move_skbs(sk);
+	mptcp_check_data_fin(sk);
+
 	mptcp_token_destroy(msk);
 
 	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
@@ -3158,10 +3237,7 @@ static void mptcp_do_fastclose(struct sock *sk)
 	mptcp_backlog_purge(sk);
 	msk->fastclosing = 1;
 
-	/* Explicitly send the fastclose reset as need */
-	if (__mptcp_check_fallback(msk))
-		return;
-
+	/* Explicitly send the fastclose reset, a plain one after a fallback */
 	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
 
@@ -3738,6 +3814,7 @@ static int mptcp_disconnect(struct sock *sk, int flags)
 	atomic64_set(&msk->rcv_wnd_sent, 0);
 
 	WRITE_ONCE(sk->sk_shutdown, 0);
+	sock_reset_flag(sk, SOCK_DONE);
 	sk_error_report(sk);
 	return 0;
 }
@@ -4789,10 +4866,9 @@ static ssize_t mptcp_splice_read(struct socket *sock, loff_t *ppos,
 				break;
 			if (sock_flag(sk, SOCK_DONE))
 				break;
-			if (sk->sk_err) {
-				ret = sock_error(sk);
+			ret = sock_error(sk);
+			if (ret)
 				break;
-			}
 			if (sk->sk_shutdown & RCV_SHUTDOWN)
 				break;
 			if (sk->sk_state == TCP_CLOSE) {
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 7aa7d2a9d65b..096366bb007c 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -118,6 +118,7 @@
 #define MPTCP_WORK_CLOSE_SUBFLOW 3
 #define MPTCP_RTX_ENABLED	4
 #define MPTCP_ORPHAN_COUNTED	5
+#define MPTCP_JOINED		6
 
 /* MPTCP socket release cb flags */
 #define MPTCP_PUSH_PENDING	1
@@ -587,7 +588,8 @@ struct mptcp_subflow_context {
 		is_mptfo : 1,	    /* subflow is doing TFO */
 		mpc_drop : 1,	    /* the MPC option has been dropped in a rtx */
 		resetting : 1,	    /* subflow is resetting */
-		__unused : 9;
+		old_data_pending : 1, /* old data not acked with MPTCP opts */
+		__unused : 8;
 	bool	data_avail;
 	bool	scheduled;
 	bool	pm_listener;	    /* a listener managed by the kernel PM? */
@@ -616,6 +618,7 @@ struct mptcp_subflow_context {
 				     */
 
 	u32	subflow_id;
+	u32	old_data_end;	    /* TCP write_seq after the last old data */
 
 	unsigned long	fail_tout;
 
@@ -629,6 +632,7 @@ struct mptcp_subflow_context {
 	int     cached_sndbuf;	    /* sndbuf size when last synced with the msk sndbuf,
 				     * protected by the msk socket lock
 				     */
+	u32	opt_ack_seq;	    /* highest TCP ack_seq with MPTCP opts */
 
 	struct	sock *tcp_sock;	    /* tcp sk backpointer */
 	struct	sock *conn;	    /* parent mptcp_sock */
@@ -929,7 +933,7 @@ static inline void mptcp_subflow_tcp_fallback(struct sock *sk,
 	sk->sk_write_space = sk_stream_write_space;
 	sk->sk_error_report = ctx->tcp_error_report;
 
-	inet_csk(sk)->icsk_af_ops = ctx->icsk_af_ops;
+	WRITE_ONCE(inet_csk(sk)->icsk_af_ops, ctx->icsk_af_ops);
 }
 
 void __init mptcp_proto_init(void);
@@ -1332,6 +1336,11 @@ static inline bool mptcp_try_fallback(struct sock *ssk, int fb_mib)
 	struct mptcp_sock *msk;
 
 	msk = mptcp_sk(sk);
+
+	/* queued old data would be sent without mapping after a fallback */
+	if (subflow->old_data_pending && !__mptcp_check_fallback(msk))
+		return false;
+
 	if (!__mptcp_try_fallback(msk, fb_mib))
 		return false;
 
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 3085eb0902e6..61717066994d 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -315,6 +315,11 @@ int mptcp_subflow_init_cookie_req(struct request_sock *req,
 
 	opt_mp_capable = !!(mp_opt.suboptions & OPTION_MPTCP_MPC_ACK);
 	opt_mp_join = !!(mp_opt.suboptions & OPTION_MPTCP_MPJ_ACK);
+
+	/* PM listeners only take MP_JOIN, like in subflow_check_req() */
+	if (unlikely(listener->pm_listener) && !opt_mp_join)
+		return subflow_reset_req_endp(req, skb);
+
 	if (opt_mp_capable && listener->request_mptcp) {
 		if (mp_opt.sndr_key == 0)
 			return -EINVAL;
@@ -581,6 +586,7 @@ static void subflow_finish_connect(struct sock *sk, const struct sk_buff *skb)
 
 	msk = mptcp_sk(parent);
 	subflow->rel_write_seq = 1;
+	subflow->opt_ack_seq = tcp_sk(sk)->snd_una;
 	subflow->conn_finished = 1;
 	subflow->ssn_offset = TCP_SKB_CB(skb)->seq;
 	pr_debug("subflow=%p synack seq=%x\n", subflow, subflow->ssn_offset);
@@ -1379,9 +1385,6 @@ static void subflow_sched_work_if_closed(struct mptcp_sock *msk, struct sock *ss
 	if (!skb_queue_empty(&ssk->sk_receive_queue))
 		return;
 
-	if (!test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
-		mptcp_schedule_work(sk);
-
 	/* when the fallback subflow closes the rx side, trigger a 'dummy'
 	 * ingress data fin, so that the msk state will follow along
 	 */
@@ -1390,6 +1393,10 @@ static void subflow_sched_work_if_closed(struct mptcp_sock *msk, struct sock *ss
 	    mptcp_update_rcv_data_fin(msk, subflow->map_seq +
 				      subflow->map_data_len, true))
 		mptcp_schedule_work(sk);
+
+	/* after the 'dummy' data fin: mptcp_close_ssk() checks it */
+	if (!test_and_set_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
+		mptcp_schedule_work(sk);
 }
 
 static bool mptcp_subflow_fail(struct mptcp_sock *msk, struct sock *ssk)
@@ -1497,8 +1504,8 @@ static bool subflow_check_data_avail(struct sock *ssk)
 		}
 
 		if (!mptcp_try_fallback(ssk, MPTCP_MIB_DSSFALLBACK)) {
-			/* fatal protocol error, close the socket.
-			 * subflow_error_report() will introduce the appropriate barriers
+			/* fatal protocol error, reset the subflow and let the
+			 * worker close it
 			 */
 			subflow->reset_transient = 0;
 			MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_DSSRESET);
@@ -1513,6 +1520,7 @@ static bool subflow_check_data_avail(struct sock *ssk)
 				sk_eat_skb(ssk, skb);
 			mptcp_send_active_reset_reason(ssk);
 			WRITE_ONCE(subflow->data_avail, false);
+			subflow_sched_work_if_closed(msk, ssk);
 			return false;
 		}
 	}
@@ -1617,7 +1625,7 @@ static void subflow_data_ready(struct sock *sk)
 		if (mptcp_data_avail(msk) < parent->sk_rcvlowat &&
 		    (tcp_sk(sk)->rcv_nxt - tcp_sk(sk)->rcv_wup) > inet_csk(sk)->icsk_ack.rcv_mss)
 			inet_csk(sk)->icsk_ack.pending |= ICSK_ACK_NOW;
-	} else if (unlikely(sk->sk_err)) {
+	} else if (unlikely(READ_ONCE(sk->sk_err))) {
 		subflow_error_report(sk);
 	}
 }
@@ -1656,7 +1664,7 @@ void mptcpv6_handle_mapped(struct sock *sk, bool mapped)
 		return;
 
 	subflow->icsk_af_ops = icsk->icsk_af_ops;
-	icsk->icsk_af_ops = target;
+	WRITE_ONCE(icsk->icsk_af_ops, target);
 }
 #endif
 
@@ -1974,7 +1982,7 @@ static void subflow_state_change(struct sock *sk)
 	 */
 	if (mptcp_subflow_data_available(sk))
 		mptcp_data_ready(parent, sk);
-	else if (unlikely(sk->sk_err))
+	else if (unlikely(READ_ONCE(sk->sk_err)))
 		subflow_error_report(sk);
 
 	subflow_sched_work_if_closed(mptcp_sk(parent), sk);
@@ -2147,6 +2155,7 @@ static void subflow_ulp_clone(const struct request_sock *req,
 	new_ctx->tcp_state_change = old_ctx->tcp_state_change;
 	new_ctx->tcp_error_report = old_ctx->tcp_error_report;
 	new_ctx->rel_write_seq = 1;
+	new_ctx->opt_ack_seq = tcp_rsk(req)->snt_isn + 1;
 
 	if (subflow_req->mp_capable) {
 		/* see comments in subflow_syn_recv_sock(), MPTCP connection
diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 710e65c02ed2..da1080dd8356 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2791,6 +2791,9 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 	int hard_header_len, hlen, tlen, copylen = 0;
 	long timeo;
 
+	if (msg->msg_flags & MSG_SPLICE_PAGES)
+		return -EOPNOTSUPP;
+
 	mutex_lock(&po->pg_vec_lock);
 
 	/* packet_sendmsg() check on tx_ring.pg_vec was lockless,
diff --git a/net/sched/cls_flower.c b/net/sched/cls_flower.c
index 92a7f2d6efc0..f8173538e5de 100644
--- a/net/sched/cls_flower.c
+++ b/net/sched/cls_flower.c
@@ -3448,9 +3448,17 @@ static int fl_dump_key(struct sk_buff *skb, struct net *net,
 {
 	if (mask->meta.ingress_ifindex) {
 		struct net_device *dev;
+		char name[IFNAMSIZ];
+		int err = 0;
 
-		dev = __dev_get_by_index(net, key->meta.ingress_ifindex);
-		if (dev && nla_put_string(skb, TCA_FLOWER_INDEV, dev->name))
+		rcu_read_lock();
+		dev = dev_get_by_index_rcu(net, key->meta.ingress_ifindex);
+		if (dev) {
+			netdev_copy_name(dev, name);
+			err = nla_put_string(skb, TCA_FLOWER_INDEV, name);
+		}
+		rcu_read_unlock();
+		if (err)
 			goto nla_put_failure;
 	}
 
diff --git a/net/sched/sch_api.c b/net/sched/sch_api.c
index 463ededcdcfe..b7753b06ae34 100644
--- a/net/sched/sch_api.c
+++ b/net/sched/sch_api.c
@@ -1273,7 +1273,7 @@ static int qdisc_block_indexes_set(struct Qdisc *sch, struct nlattr **tca,
 
 static struct Qdisc *qdisc_create(struct net_device *dev,
 				  struct netdev_queue *dev_queue,
-				  u32 parent, u32 handle,
+				  struct Qdisc *p, u32 parent, u32 handle,
 				  struct nlattr **tca, int *errp,
 				  struct netlink_ext_ack *extack)
 {
@@ -1297,6 +1297,8 @@ static struct Qdisc *qdisc_create(struct net_device *dev,
 	}
 
 	sch->parent = parent;
+	if (p && (sch->flags & TCQ_F_NOLOCK) && !(p->flags & TCQ_F_NOLOCK))
+		qdisc_clear_nolock(sch);
 
 	if (handle == TC_H_INGRESS) {
 		if (!(sch->flags & TCQ_F_INGRESS)) {
@@ -1763,7 +1765,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 create_n_graft2:
 	if (clid == TC_H_INGRESS) {
 		if (dev_ingress_queue(dev)) {
-			q = qdisc_create(dev, dev_ingress_queue(dev),
+			q = qdisc_create(dev, dev_ingress_queue(dev), NULL,
 					 tcm->tcm_parent, tcm->tcm_parent,
 					 tca, &err, extack);
 		} else {
@@ -1780,7 +1782,7 @@ static int __tc_modify_qdisc(struct sk_buff *skb, struct nlmsghdr *n,
 		else
 			dev_queue = netdev_get_tx_queue(dev, 0);
 
-		q = qdisc_create(dev, dev_queue,
+		q = qdisc_create(dev, dev_queue, p,
 				 tcm->tcm_parent, tcm->tcm_handle,
 				 tca, &err, extack);
 	}
diff --git a/net/sched/sch_taprio.c b/net/sched/sch_taprio.c
index 324c02fa2345..120d7bfbe463 100644
--- a/net/sched/sch_taprio.c
+++ b/net/sched/sch_taprio.c
@@ -1984,6 +1984,14 @@ static int taprio_change(struct Qdisc *sch, struct nlattr *opt,
 		if (admin)
 			call_rcu(&admin->rcu, taprio_free_sched_cb);
 	} else {
+		/* advance_sched() sets the next expiry after it drops
+		 * current_entry_lock. Stop the timer and wait for a running
+		 * callback, so that taprio_start_sched() reads the latest
+		 * expiry and no callback rewrites the expiry of a queued
+		 * timer.
+		 */
+		hrtimer_cancel(&q->advance_timer);
+
 		setup_first_end_time(q, new_admin, start);
 
 		/* Protects against advance_sched() */
diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c
index ba4f4906e13b..1dfe8475a75d 100644
--- a/net/tipc/name_distr.c
+++ b/net/tipc/name_distr.c
@@ -415,6 +415,5 @@ void tipc_named_reinit(struct net *net)
 		p->sk.node = self;
 	list_for_each_entry_rcu(p, &nt->cluster_scope, binding_node)
 		p->sk.node = self;
-	nt->rc_dests = 0;
 	spin_unlock_bh(&tn->nametbl_lock);
 }
diff --git a/net/tipc/node.c b/net/tipc/node.c
index 53b0993c2c23..d84b0274fefc 100644
--- a/net/tipc/node.c
+++ b/net/tipc/node.c
@@ -1747,10 +1747,13 @@ int tipc_node_xmit(struct net *net, struct sk_buff_head *list,
 	spin_unlock_bh(&le->lock);
 	tipc_node_read_unlock(n);
 
-	if (unlikely(rc == -ENOBUFS))
+	if (unlikely(rc == -ENOBUFS)) {
+		if (!skb_queue_empty(&xmitq))
+			__skb_queue_purge(&xmitq);
 		tipc_node_link_down(n, bearer_id, false);
-	else
+	} else {
 		tipc_bearer_xmit(net, bearer_id, &xmitq, &le->maddr, n);
+	}
 
 	tipc_node_put(n);
 
diff --git a/net/tls/tls_device_fallback.c b/net/tls/tls_device_fallback.c
index 3b7d0ab2bcf1..e6e1a6d144e3 100644
--- a/net/tls/tls_device_fallback.c
+++ b/net/tls/tls_device_fallback.c
@@ -66,6 +66,8 @@ static int tls_enc_record(struct aead_request *aead_req,
 		return 0;
 
 	len = buf[4] | (buf[3] << 8);
+	if (len < cipher_desc->iv + cipher_desc->tag)
+		return -EINVAL;
 	len -= cipher_desc->iv;
 
 	tls_make_aad(aad, len - cipher_desc->tag, (char *)&rcd_sn, buf[0], prot);
diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index 879cac95e913..fe08574a8e5e 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -228,6 +228,7 @@ static int x25_device_event(struct notifier_block *this, unsigned long event,
 			break;
 		case NETDEV_PRE_TYPE_CHANGE:
 		case NETDEV_UNREGISTER:
+			x25_route_device_down(dev);
 			x25_link_device_down(dev);
 			break;
 		case NETDEV_CHANGE:
diff --git a/net/x25/x25_route.c b/net/x25/x25_route.c
index b28055f852df..78772669ea41 100644
--- a/net/x25/x25_route.c
+++ b/net/x25/x25_route.c
@@ -14,6 +14,7 @@
 
 #include <linux/if_arp.h>
 #include <linux/init.h>
+#include <linux/rtnetlink.h>
 #include <linux/slab.h>
 #include <net/x25.h>
 
@@ -174,15 +175,18 @@ int x25_route_ioctl(unsigned int cmd, void __user *arg)
 	if (rt.sigdigits > 15)
 		goto out;
 
+	rtnl_lock();
 	dev = x25_dev_get(rt.device);
 	if (!dev)
-		goto out;
+		goto out_unlock;
 
 	if (cmd == SIOCADDRT)
 		rc = x25_add_route(&rt.address, rt.sigdigits, dev);
 	else
 		rc = x25_del_route(&rt.address, rt.sigdigits, dev);
 	dev_put(dev);
+out_unlock:
+	rtnl_unlock();
 out:
 	return rc;
 }
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index aba113cbbdbf..e534276792ce 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -56,11 +56,11 @@ static struct kmem_cache *xsk_tx_generic_cache;
 
 void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
 {
-	if (pool->cached_need_wakeup & XDP_WAKEUP_RX)
+	if (READ_ONCE(pool->cached_rx_need_wakeup))
 		return;
 
 	pool->fq->ring->flags |= XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup |= XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_rx_need_wakeup, XDP_WAKEUP_RX);
 }
 EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
 
@@ -68,7 +68,7 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX)
+	if (READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -77,17 +77,17 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup |= XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, XDP_WAKEUP_TX);
 }
 EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
 
 void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
 {
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_RX))
+	if (!READ_ONCE(pool->cached_rx_need_wakeup))
 		return;
 
 	pool->fq->ring->flags &= ~XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_rx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
 
@@ -95,7 +95,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_TX))
+	if (!READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -104,7 +104,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
 
@@ -1448,7 +1448,7 @@ static int __xsk_sendmsg(struct socket *sock, struct msghdr *m, size_t total_len
 		return 0;
 
 	pool = xs->pool;
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
+	if (READ_ONCE(pool->cached_tx_need_wakeup)) {
 		if (xs->zc)
 			return xsk_wakeup(xs, XDP_WAKEUP_TX);
 		return xsk_generic_xmit(sk);
@@ -1488,7 +1488,7 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
 	if (xsk_no_wakeup(sk))
 		return 0;
 
-	if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
+	if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
 		return xsk_wakeup(xs, XDP_WAKEUP_RX);
 	return 0;
 }
@@ -1511,6 +1511,7 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 	struct sock *sk = sock->sk;
 	struct xdp_sock *xs = xdp_sk(sk);
 	struct xsk_buff_pool *pool;
+	u8 need_wakeup;
 
 	sock_poll_wait(file, sock, wait);
 
@@ -1519,10 +1520,12 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 		goto out;
 
 	pool = xs->pool;
+	need_wakeup = READ_ONCE(pool->cached_rx_need_wakeup) |
+		      READ_ONCE(pool->cached_tx_need_wakeup);
 
-	if (pool->cached_need_wakeup) {
+	if (need_wakeup) {
 		if (xs->zc)
-			xsk_wakeup(xs, pool->cached_need_wakeup);
+			xsk_wakeup(xs, need_wakeup);
 		else if (xs->tx)
 			/* Poll needs to drive Tx also in copy mode */
 			xsk_generic_xmit(sk);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 5b012019936a..0a2542eb00f0 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -202,7 +202,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	 * for supporting drivers that do not implement this
 	 * feature. They will always have to call sendto() or poll().
 	 */
-	pool->cached_need_wakeup = XDP_WAKEUP_TX;
+	pool->cached_tx_need_wakeup = XDP_WAKEUP_TX;
 
 	dev_hold(netdev);
 	/*
diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
index 5216a0ffd41c..329d0c30c7f5 100644
--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -163,6 +163,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_GCC
diff --git a/scripts/bash-completion/make b/scripts/bash-completion/make
index 42e8dcead25a..0dcc6991a7ac 100644
--- a/scripts/bash-completion/make
+++ b/scripts/bash-completion/make
@@ -10,6 +10,7 @@ __kbuild_load_default_make_completion()
 
 	for dir in ${XDG_DATA_DIRS:-/usr/local/share:/usr/share}; do
 	        dirs+=("$dir"/bash-completion/completions)
+	        dirs+=("$dir"/bash-completion/completions-core)
 	done
 	IFS=$ifs
 
diff --git a/scripts/kconfig/merge_config.sh b/scripts/kconfig/merge_config.sh
index ec242e03f509..71c85cd5f19e 100755
--- a/scripts/kconfig/merge_config.sh
+++ b/scripts/kconfig/merge_config.sh
@@ -295,9 +295,7 @@ make KCONFIG_ALLCONFIG=$TMP_FILE $OUTPUT_ARG $ALLTARGET
 
 # Check all specified config values took effect (might have missed-dependency issues)
 if ! "$AWK" -v prefix="$CONFIG_PREFIX" \
-	-v warnoverride="$WARNOVERRIDE" \
-	-v strict="$STRICT" \
-	-v warnredun="$WARNREDUN" '
+	-v strict="$STRICT" '
 BEGIN {
 	strict_violated = 0
 	cfg_regex = "^" prefix "[a-zA-Z0-9_]+"
@@ -318,7 +316,6 @@ function get_cfg(line) {
 }
 
 function warn_mismatch(cfg, merged, final) {
-	if (warnredun == "true") return
 	if (final == "" && !(merged ~ / is not set$/ || merged ~ /=n$/)) {
 		print "WARNING: Value requested for " cfg " not in final .config"
 		print "Requested value: " merged
diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 6cf053bd9938..da982cd188f2 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7610,6 +7610,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87d1, "HP Laptop 15s-gr0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87df, "HP ProBook 430 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87e5, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
@@ -7930,6 +7931,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8f07, "HP Agusta G7KX", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f0c, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f0e, "HP ZBook X G2i 16W", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x8f14, "HP EliteBook 6 G2a 14", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x8f19, "HP EliteBook 6 G2a 16", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8f2d, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f2e, "HP Auster 14", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8f37, "HP EliteBook 6 G2i", ALC236_FIXUP_HP_GPIO_LED),
@@ -7946,6 +7949,8 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8f7e, "HP Messi", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8f94, "HP ZBook 8 G2a 14", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
 	SND_PCI_QUIRK(0x103c, 0x8f95, "HP ZBook 8 G2a 16", ALC245_FIXUP_HP_TAS2781_I2C_MUTE_LED_INVERTED),
+	SND_PCI_QUIRK(0x103c, 0x8f9a, "HP EliteBook 6 G2a 14", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
+	SND_PCI_QUIRK(0x103c, 0x8f9b, "HP EliteBook 6 G2a 16", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x1043, 0x1024, "ASUS Zephyrus G14 2025", ALC285_FIXUP_ASUS_GA403U_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1032, "ASUS VivoBook X513EA", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1034, "ASUS GU605C", ALC285_FIXUP_ASUS_GU605_SPI_SPEAKER2_TO_DAC1),
diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index 80985d044896..0ca461411ef3 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -30,6 +30,7 @@
 
 #define ES83XX_ENABLE_DMIC	BIT(4)
 #define ES83XX_48_MHZ_MCLK	BIT(5)
+#define ES83XX_HP_ACTIVE_LOW	BIT(6)
 
 struct acp3x_es83xx_private {
 	bool speaker_on;
@@ -237,7 +238,7 @@ static int acp3x_es83xx_configure_gpios(struct acp3x_es83xx_private *priv)
 	priv->enable_hp_gpio.crs_entry_index = 1;
 
 	priv->enable_spk_gpio.active_low = false;
-	priv->enable_hp_gpio.active_low = false;
+	priv->enable_hp_gpio.active_low = !!(priv->quirk & ES83XX_HP_ACTIVE_LOW);
 
 	priv->gpio_mapping[0].name = "speakers-enable-gpios";
 	priv->gpio_mapping[0].data = &priv->enable_spk_gpio;
@@ -364,7 +365,8 @@ static const struct dmi_system_id acp3x_es83xx_dmi_table[] = {
 			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "BOM-WXX9"),
 			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1010"),
 		},
-		.driver_data = (void *)(ES83XX_ENABLE_DMIC|ES83XX_48_MHZ_MCLK),
+		.driver_data = (void *)(ES83XX_ENABLE_DMIC | ES83XX_48_MHZ_MCLK |
+					ES83XX_HP_ACTIVE_LOW),
 	},
 	{
 		.matches = {
diff --git a/sound/soc/fsl/fsl_sai.c b/sound/soc/fsl/fsl_sai.c
index d232c8f53061..566719c28ece 100644
--- a/sound/soc/fsl/fsl_sai.c
+++ b/sound/soc/fsl/fsl_sai.c
@@ -1928,6 +1928,9 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 {
 	struct fsl_sai *sai = dev_get_drvdata(dev);
 
+	/* Block register access before disabling the clocks. */
+	regcache_cache_only(sai->regmap, true);
+
 	if (sai->mclk_streams & BIT(SNDRV_PCM_STREAM_CAPTURE))
 		clk_disable_unprepare(sai->mclk_clk[sai->mclk_id[0]]);
 
@@ -1939,8 +1942,6 @@ static int fsl_sai_runtime_suspend(struct device *dev)
 	if (sai->soc_data->flags & PMQOS_CPU_LATENCY)
 		cpu_latency_qos_remove_request(&sai->pm_qos_req);
 
-	regcache_cache_only(sai->regmap, true);
-
 	return 0;
 }
 
diff --git a/sound/soc/soc-ops.c b/sound/soc/soc-ops.c
index 59ab521f99a8..6c32fbbe94fc 100644
--- a/sound/soc/soc-ops.c
+++ b/sound/soc/soc-ops.c
@@ -456,8 +456,15 @@ int snd_soc_limit_volume(struct snd_soc_card *card, const char *name, int max)
 	if (kctl) {
 		struct soc_mixer_control *mc =
 			(struct soc_mixer_control *)kctl->private_value;
+		int ctl_max;
 
-		if (max <= mc->max - mc->min) {
+		if (kctl->info == snd_soc_info_volsw_sx)
+		/* For SX controls max is the number of steps from min. */
+			ctl_max = mc->max;
+		else
+			ctl_max = mc->max - mc->min;
+
+		if (max <= ctl_max) {
 			mc->platform_max = max;
 			ret = snd_soc_clip_to_platform_max(kctl);
 		}
diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index d6bc41c587d7..ca29743e501e 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -378,7 +378,10 @@ static int show_xbc(const char *path, bool list, bool render_cmdline)
 			pr_err("Failed to load a boot config: %d\n", ret);
 			goto out;
 		}
-		if (init_xbc_with_error(buf, ret) < 0)
+		if (!ret)
+			goto out;
+		ret = init_xbc_with_error(buf, ret);
+		if (ret < 0)
 			goto out;
 	}
 	if (render_cmdline)
@@ -446,7 +449,9 @@ static int apply_xbc(const char *path, const char *xbc_path)
 		pr_err("Failed to load %s : %d\n", xbc_path, ret);
 		return ret;
 	}
-	size = strlen(buf) + 1;
+	size = ret;
+	if (size == 0 || buf[size - 1] != '\0')
+		size++;
 	csum = xbc_calc_checksum(buf, size);
 
 	/* Verify the data format */
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 2b6d3a36087f..401ad9087992 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -241,6 +241,58 @@ EOF
 $BOOTCONF -a $TEMPCONF $INITRD 2> $OUTFILE
 xpass grep -q "1:1" $OUTFILE
 
+echo "Intermediate null character test"
+printf "key = value\n\0extra = data\n" > $TEMPCONF
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF -a $TEMPCONF $INITRD 2> $OUTFILE
+xpass grep -q "Unexpected" $OUTFILE
+
+echo "Trailing null character test"
+printf "key = value\n\0" > $TEMPCONF
+xpass $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF $INITRD > $OUTFILE
+xpass grep -q "value" $OUTFILE
+
+echo "Unclosed brace error position"
+cat > $TEMPCONF << EOF
+a {
+  b = 1
+}
+c {
+  d = 2
+EOF
+echo > $INITRD
+
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+$BOOTCONF -a $TEMPCONF $INITRD > $OUTFILE 2>&1
+xpass grep -q "Brace.is.not.closed.at.4:1" $OUTFILE
+$BOOTCONF -a samples/bad-tree.bconf $INITRD > $OUTFILE 2>&1
+xpass grep -q "Brace.is.not.closed.at.2:1" $OUTFILE
+
+echo "Display commands must fail on invalid bootconfig files"
+# A 256-byte file size would be truncated to a zero exit status.
+printf '%-256s' 'kernel { loglevel = 4;' > "$TEMPCONF"
+xfail "$BOOTCONF" "$TEMPCONF"
+xfail "$BOOTCONF" -l "$TEMPCONF"
+xfail "$BOOTCONF" -C "$TEMPCONF"
+
+echo "Mixed value and subkey depth/length limits"
+cat > $TEMPCONF << EOF
+k1 = v1
+k1.k2.k3.k4.k5.k6.k7.k8.k9.k10.k11.k12.k13.k14.k15.k16.k17 = v2
+EOF
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+
+awk '
+BEGIN {
+  printf("root = v\nroot.")
+  for (i = 0; i < 255; i += 1)
+      printf("a")
+  printf(" = v2\n")
+}
+' > $TEMPCONF
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+
 echo "=== expected failure cases ==="
 for i in samples/bad-* ; do
   xfail $BOOTCONF -a $i $INITRD
diff --git a/tools/hv/hv_kvp_daemon.c b/tools/hv/hv_kvp_daemon.c
index 1f64c680be13..d57729f60de3 100644
--- a/tools/hv/hv_kvp_daemon.c
+++ b/tools/hv/hv_kvp_daemon.c
@@ -203,6 +203,7 @@ static void kvp_update_mem_state(int pool)
 {
 	FILE *filep;
 	size_t records_read = 0;
+	size_t i, len;
 	struct kvp_record *record = kvp_file_info[pool].records;
 	struct kvp_record *readp;
 	int num_blocks = kvp_file_info[pool].num_blocks;
@@ -248,6 +249,15 @@ static void kvp_update_mem_state(int pool)
 		break;
 	}
 
+	/* Discard stale bytes after strings in existing pool records. */
+	for (i = 0; i < records_read; i++) {
+		len = strnlen(record[i].key, sizeof(record[i].key));
+		memset(record[i].key + len, 0, sizeof(record[i].key) - len);
+		len = strnlen(record[i].value, sizeof(record[i].value));
+		memset(record[i].value + len, 0,
+		       sizeof(record[i].value) - len);
+	}
+
 	kvp_file_info[pool].num_blocks = num_blocks;
 	kvp_file_info[pool].records = record;
 	kvp_file_info[pool].num_records = records_read;
@@ -327,8 +337,7 @@ static int kvp_key_delete(int pool, const __u8 *key, int key_size)
 		j = i;
 		k = j + 1;
 		for (; k < num_records; k++) {
-			strcpy(record[j].key, record[k].key);
-			strcpy(record[j].value, record[k].value);
+			memcpy(&record[j], &record[k], sizeof(record[j]));
 			j++;
 		}
 
@@ -383,6 +392,7 @@ static int kvp_key_add_or_modify(int pool, const __u8 *key, int key_size,
 		 * Found a match; just update the value -
 		 * this is the modify case.
 		 */
+		memset(record[i].value, 0, sizeof(record[i].value));
 		memcpy(record[i].value, value, value_size);
 		kvp_update_file(pool);
 		if (debug)
@@ -406,6 +416,7 @@ static int kvp_key_add_or_modify(int pool, const __u8 *key, int key_size,
 		kvp_file_info[pool].num_blocks++;
 
 	}
+	memset(&record[i], 0, sizeof(record[i]));
 	memcpy(record[i].value, value, value_size);
 	memcpy(record[i].key, key, key_size);
 	kvp_file_info[pool].records = record;
