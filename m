Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796421;
	b=ovf2PQioc5aSzFT4tQNL85SVAosoJ9xPUXeUrqPukwF6BGJI89GlC9g7tHKWtQGN6Qf7
	 CgdHc0DWIv6Gc25JrHh9BbLf6uFB14MLdLhDycatdM6wnnvMrIlAPyZM8hTT1RXOz3gRs
	 uQdrTpVLoeTH16b9ybUIb/0XSsl/JLbNynXxxHgynu4X/B3Orot5kTn4Beekz2Xiu0zDC
	 mDtdFBDbY9RqXtdIfREwAbfLp9Y6MXZYnaV3bvemxwRz5/11HVaaRA2eD8E2cRq5FqbgZ
	 jy8rJUyIOZPo63HMfW3+XaCZbqCRTfN1NOKiB3HjG5pneq8tYJulV02JHcMwcackCOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796421;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=q7aV/tesz+kh6+mBi9/gUJNHuk/9qus1c9ZkCFOn7ww=;
	b=e6aHBfZ1IRjB1jzxN3wS5eyyHhbpdSRObsH6vg+A8CG297H2ynv8l11TITtQ4LKhyeXZ
	 Dc+UCJ+wwP5G51cufgzqZLUCv+0uGNhFHAp1AL4sjHCpscYxO/8LhN9axaz4hHxJxhtUv
	 4oLOx161NEijmUNfE+Oq957RgKSrm4A/kJb2vkRJ7y5rnZodtaJ5J99OBb3kcwQe/YkDR
	 uumgulHLT2Vhjul5wwMHlbvSfRPXN/mxeEKdx1N16Gfci9Cn9/JDcdUjQGJ8u/xOZgZSS
	 5+YwrEBhagU3Q0JMXm6kNLSJKQgIxF8mmQ6KLEakq3xnFeSYOKM5+flr5QLIH1dhD9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bmzD0EVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80D3B606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 19:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bmzD0EVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B2A1F000DA;
	Sun, 20 Dec 2026 19:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797796421;
	bh=q7aV/tesz+kh6+mBi9/gUJNHuk/9qus1c9ZkCFOn7ww=;
	h=Subject:To:Cc:From:Date;
	b=bmzD0EVnFjTWHbH03PYPVEk/e+783CJwcGiCeXQwFPGuxO4OSYtwBqOfeSOiGCFCj
	 fQDBxqeNjY8rnN9heMWbQrC83mH/lQXcdrYKy0Ie0WIEuxO+GnNDulAmo6f/dms3CI
	 QljqQbIa+/7kqnMtYYD2Tk0EJTzgtiPv/axzy63w=
Subject: FAILED: patch "[PATCH] KVM: x86/mmu: Allocate shadow paging metadata under" failed to apply to 6.6-stable tree
To: seanjc@google.com,fane@google.com,hareh4ru@gmail.com,mason@kernel.org,pbonzini@redhat.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 20:50:22 +0100
Message-ID: <2026122022-saturate-lustrous-d91a@gregkh>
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
git cherry-pick -x b8d5fa9aed0d2d1f497331b827e0ce9f33436401
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122022-saturate-lustrous-d91a@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b8d5fa9aed0d2d1f497331b827e0ce9f33436401 Mon Sep 17 00:00:00 2001
From: Sean Christopherson <seanjc@google.com>
Date: Mon, 7 Dec 2026 16:05:37 -0800
Subject: [PATCH] KVM: x86/mmu: Allocate shadow paging metadata under
 slots_lock, not slots_arch_lock

Protect on-demand shadow paging metadata allocations, e.g. for rmaps and
write tracking, with slots_lock, not slots_arch_lock.  Guarding the overall
slots and individual slot metadata with separate locks is fundamentally
flawed, as it allows for a race where KVM can allocate metadata for the
inactive slots.  KVM has papered over that flaw since the very beginning
(of support for on-demand metadata allocation), by copying the metadata
from the inactive slot to the new, active slot.

However, eventual consistency doesn't suffice, as readers can see and use
the active slots in the window between setting shadow_root_allocated (or
external_write_tracking_enabled) and copying the metadata to the active
slot.  If that happens, KVM will hit a NULL pointer dereference due to the
metadata being invalid.  E.g. if the race is hit by a page fault handler:

  BUG: unable to handle page fault for address: 0000000000007000
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  PGD 11ecfe067 P4D 12118c067 PUD 12118d067 PMD 0
  Oops: Oops: 0000 [#1] SMP
  CPU: 2 UID: 1000 PID: 1069 Comm: null_rmap Not tainted 7.3.0-rc7-5a9bd5177c75d-x86_pre_alloc_meta-lock #5 PREEMPTLAZY
  Hardware name: QEMU Standard PC (Q35 + ICH9, 2009), BIOS 0.0.0 02/06/2015
  RIP: 0010:kvm_gfn_is_write_tracked+0x37/0x230 [kvm]
  Call Trace:
   <TASK>
   mmu_try_to_unsync_pages+0x2b/0x3f0 [kvm]
   make_spte+0x377/0x570 [kvm]
   kvm_tdp_mmu_map+0x65a/0xa60 [kvm]
   kvm_tdp_page_fault+0x12f/0x170 [kvm]
   kvm_mmu_do_page_fault+0x102/0x200 [kvm]
   kvm_mmu_page_fault+0x84/0x910 [kvm]
   vt_handle_exit+0x1e/0x50 [kvm_intel]
   kvm_arch_vcpu_ioctl_run+0x1891/0x23a0 [kvm]
   kvm_vcpu_ioctl+0x2d4/0xa30 [kvm]
   __x64_sys_ioctl+0x90/0xd0
   do_syscall_64+0xc8/0x600
   entry_SYSCALL_64_after_hwframe+0x4b/0x53
   </TASK>

Or in the case of external write tracking, as spelled out by Chris:

        KVMGT                   memslot update        vCPU
        =====                   ==============        ====
        srcu_read_lock()
        old = gfn_to_memslot()
                                activate new
                                drop slots_arch_lock
                                synchronize_srcu()
                                                      take slots_arch_lock
                                                      allocate new's rmaps
                                                      set the flag
        write_lock(&kvm->mmu_lock)
        kvm_mmu_slot_gfn_write_protect(old)
          the flag is set
          rmap_write_protect(&old->arch.rmap[0][idx])

Simply ignoring the missing pointers is not an option, as that would lead
to all manner of impossible-to-predict behavior.

Forcing page faults to retry, e.g. by bumping the MMU invalidation sequence
counter, would address the most obvious problem, but wouldn't be a complete
fix as there multiple paths that query write-tracking without any guards
beyond holding kvm->srcu (because that is supposed to be _the_ guard).

The only remotely viable alternatively would be copy metadata from the
inactive slot to the active slot, but that would pile on more complexity
and hacks, and would require bleeding information across the core memslot
routines and x86 shadow paging logic.

Lastly, using slots_lock will allow KVM to drops slots_arch_lock entirely.

Fixes: d501f747ef5c ("KVM: x86/mmu: Lazily allocate memslot rmaps")
Fixes: deae4a10f166 ("KVM: x86: only allocate gfn_track when necessary")
Reported-by: Stefan Teodorescu <fane@google.com>
Reported-by: Kyeongmin Kim <hareh4ru@gmail.com>
Reported-by: Chris Mason <mason@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261208000541.76134-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index 901b93b8a618..549cfea32681 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -2491,7 +2491,7 @@ static struct kvm_mmu_page *__kvm_mmu_get_shadow_page(struct kvm *kvm,
 	/*
 	 * No need for memory barriers, unlike in kvm_get_mmu_page_hash(), as
 	 * mmu_page_hash must be set prior to creating the first shadow root,
-	 * i.e. reaching this point is fully serialized by slots_arch_lock.
+	 * i.e. reaching this point is fully serialized by slots_lock.
 	 */
 	BUG_ON(!kvm->arch.mmu_page_hash);
 	sp_list = &kvm->arch.mmu_page_hash[kvm_page_table_hashfn(gfn)];
@@ -4146,13 +4146,19 @@ static int kvm_mmu_alloc_page_hash(struct kvm *kvm)
 	return 0;
 }
 
-static int mmu_first_shadow_root_alloc(struct kvm *kvm)
+static int mmu_first_shadow_root_alloc(struct kvm_vcpu *vcpu)
 {
+	struct kvm *kvm = vcpu->kvm;
 	struct kvm_memslots *slots;
 	struct kvm_memory_slot *slot;
 	int r = 0, i, bkt;
 
-	mutex_lock(&kvm->slots_arch_lock);
+	kvm_vcpu_srcu_read_unlock(vcpu);
+
+	lockdep_assert_once(!debug_lockdep_rcu_enabled() ||
+			    !srcu_read_lock_held(&kvm->srcu));
+
+	mutex_lock(&kvm->slots_lock);
 
 	/* Recheck, under the lock, whether this is the first shadow root. */
 	if (kvm_shadow_root_allocated(kvm))
@@ -4200,7 +4206,8 @@ out_success:
 	smp_store_release(&kvm->arch.shadow_root_allocated, true);
 
 out_unlock:
-	mutex_unlock(&kvm->slots_arch_lock);
+	mutex_unlock(&kvm->slots_lock);
+	kvm_vcpu_srcu_read_lock(vcpu);
 	return r;
 }
 
@@ -4397,7 +4404,7 @@ err_pml4:
 
 int __kvm_mmu_prepare_shadow_root(struct kvm_vcpu *vcpu)
 {
-	return mmu_first_shadow_root_alloc(vcpu->kvm);
+	return mmu_first_shadow_root_alloc(vcpu);
 }
 
 static bool is_unsync_root(hpa_t root)
diff --git a/arch/x86/kvm/mmu/page_track.c b/arch/x86/kvm/mmu/page_track.c
index f12558dfcd81..29182fd3e69e 100644
--- a/arch/x86/kvm/mmu/page_track.c
+++ b/arch/x86/kvm/mmu/page_track.c
@@ -197,7 +197,7 @@ static int kvm_enable_external_write_tracking(struct kvm *kvm)
 	if (kvm->arch.vm_type == KVM_X86_TDX_VM)
 		return -EOPNOTSUPP;
 
-	mutex_lock(&kvm->slots_arch_lock);
+	mutex_lock(&kvm->slots_lock);
 
 	/*
 	 * Check for *any* write tracking user (not just external users) under
@@ -231,7 +231,7 @@ out_success:
 	 */
 	smp_store_release(&kvm->arch.external_write_tracking_enabled, true);
 out_unlock:
-	mutex_unlock(&kvm->slots_arch_lock);
+	mutex_unlock(&kvm->slots_lock);
 	return r;
 }
 

