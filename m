Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796169599;
	b=dj4OIhImaG+zuE9MhxzMQA5OBZe3t1xmGU9ELnEchBPdGXKJmEPlbnvuy3b+RMUTvm0b
	 c5PtSVt6U3zhPZmaL3jo/HS/db+dlQJEc6X58p1PIpOSgS27WYzcPaPwX2f4xWrCeZ4lH
	 dVvLU725/lV6vfKE4zc1VAZlCkyDCUaK8BQkBZssJ5KPE0F6J35by9P8uXid+0gsAWOtl
	 MyXe80xA1xEqiizPWbXo+U5Bc0EvSmN+04bqwiD3j92+ET8NGpl62byy9A6wOB16tUbll
	 ZYul79rCJ7rZFuqyGPrJ9XYZm6chWei5Kb04EATm1vX+580lEiGKDDHV6wSHGEMPvGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796169599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
	b=Idd6fVRluek6Vkt0prK3Uk0Q3mFNQ7VqhhdhfacpfEsj5/U1Au+5B0ZNRiFffj/F9bLs
	 MoqarMuPmMlgXRcJBYxzSJumWszd8erYMFSKp/59GdclacJODWZaviVS82J6koEj/KASr
	 PRifBdL/3rnlzAghqGkMmXKupuoZD8hcGQUqKSSBUxxKK08az8GKWATjNkCySK8tMVFIE
	 RQA5VnRLiy97E4BtA0S+aOVdODKyZIFh9v2mcJfxFYJ+7n8AzXUPzs2SKtICxOe9Ojo24
	 y5+YS/GJajb1vP92u5rizuB7jzjDURdFldai9sxIh7sHHPlM8Z0jU6m9TCsWiEO+x9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gOHVLd52;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B417B606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 23:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B417B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--weihsu.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gOHVLd52
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-33713e5e6daso18212394eec.0
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 15:59:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796169598; x=1796774398; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
        b=gOHVLd52tHmolF6snQTsPCEMIuipyk44wo1/eedNyfjODh6KFxhwx8/w0VD2Gw8sho
         8fRqGDfgUj6sgzyx0lVAFxGujxtNv3ghChrp5VnACdLxYv8i7foVj8635fAKdD1yMq1k
         pIpMtqNdmHAeu0mwfrDJcrd0yuEsKRzFfJ9Yyf2IUIS+bVCrTXME6B1g+oUxu4MRbADm
         RNORIE4CvULzHx5cvRMJNwzxVNJIt71mq/J+peXE04VkA+8J1HtOMCCX5edQylsRYDFM
         DdQNV/Yc4bQYoqk4NSftb4vsQ3hnaYVkhO+8I1Gn1djG4BPChPEfON0k6TBVN4Xm/Y2y
         /O0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796169598; x=1796774398;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4eJnqq98KK1YPhQtBbt6Smja362upxaeQfC3lsv+doY=;
        b=zNNYGoWzPB5MyNDpw2MCi38ScsZLNxFN8NJY6/gK/Fg4PKeOGhUHbRLbZBWGTgsEs4
         v/mneusXuD6tgcVHQnUkgN96m+CchMq4nzW5vub+pIbeztZcUWEUrCUanDqrg2Yf86vv
         wFF+OoaMhl/t7mt+CKkVdcCt9xJGxArH9wbt7c8O9ld/F7b02RFeyIUAkjFzTMEqGkRi
         e942NuqaPtNf5I6G9Y9e5Rc/ME/SPoRAZEgTlxN/NgsnV0RpunnN9REehDn7gh1QhPkx
         bzL8EEcZBNwB9XjNV53XRi7lZ57/L/dD7MXyI643sCRCeD9swIyBkgREG2K7DRk4r8FP
         pn7A==
X-Forwarded-Encrypted: i=1; AL+hErHXdhxVy8NZjxEe9kR5bPTh106cEb0/06Va4kCwb8DoVaP/mnpdetM51Q88XcDPG0+LSTclvC4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/qGflyagz+vmcLzXXOJx9mlp6shC/tGnWH21wpZDppd53PLi+E
	JnwdrfKr/XDsaVIZKmCvx1qkk7ENQs7eb6fH2R8qdZAwVYIynX/w12FbkcbTdwRnlzG43LIv+EG
	kH4lGnQ==
X-Received: from dlar19-n2.prod.google.com ([2002:a05:701b:21d3:20b0:1b5:4a31:d69a])
 (user=weihsu job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:3a89:b0:1b2:558a:d777
 with SMTP id a92af1059eb24-1b5567b459emr37932786c88.2.1796169597244; Tue, 01
 Dec 2026 15:59:57 -0800 (PST)
Date: Tue,  1 Dec 2026 23:59:54 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261201235954.1732864-1-weihsu@google.com>
Subject: [PATCH] ARM: mm: handle VM_FAULT_HWPOISON and VM_FAULT_HWPOISON_LARGE
From: Wei-chung Hsu <weihsu@google.com>
To: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Wei-chung Hsu <weihsu@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 32-bit ARM, do_page_fault() only handles VM_FAULT_OOM and
VM_FAULT_SIGBUS, falling through to SIGSEGV (SEGV_MAPERR) for any other
VM_FAULT_ERROR bit.

Although ARM does not select ARCH_SUPPORTS_MEMORY_FAILURE, core mm returns
VM_FAULT_HWPOISON (and VM_FAULT_HWPOISON_LARGE for hugetlb with ARM_LPAE)
when userspace accesses a page poisoned via userfaultfd UFFDIO_POISON. As
a result, faulting on a UFFDIO_POISON page delivers SIGSEGV instead of
SIGBUS, breaking both the mm kselftest uffd-unit-tests ("poison" /
uffd_poison_test) and LTP userfaultfd06.

Factor out the common setup in __do_user_fault() and add a
__do_user_fault_mceerr() helper mirroring arm64's handling to deliver
SIGBUS (BUS_MCEERR_AR) via force_sig_mceerr() with the appropriate page
shift (PAGE_SHIFT or hstate_index_to_shift(VM_FAULT_GET_HINDEX(fault))).

Fixes: fc71884a5f59 ("mm: userfaultfd: add new UFFDIO_POISON ioctl")
Cc: stable@vger.kernel.org
Signed-off-by: Wei-chung Hsu <weihsu@google.com>
---
 arch/arm/mm/fault.c | 28 ++++++++++++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mm/fault.c b/arch/arm/mm/fault.c
index 0a09d4ff7..a31c40eec 100644
--- a/arch/arm/mm/fault.c
+++ b/arch/arm/mm/fault.c
@@ -16,6 +16,7 @@
 #include <linux/sched/signal.h>
 #include <linux/sched/debug.h>
 #include <linux/highmem.h>
+#include <linux/hugetlb.h>
 #include <linux/perf_event.h>
 #include <linux/kfence.h>
 
@@ -168,8 +169,8 @@ __do_kernel_fault(struct mm_struct *mm, unsigned long addr, unsigned int fsr,
  * for preempt RT.
  */
 static void
-__do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
-		int code, struct pt_regs *regs)
+__do_user_fault_prepare(unsigned long addr, unsigned int fsr, unsigned int sig,
+			struct pt_regs *regs)
 {
 	struct task_struct *tsk = current;
 
@@ -199,9 +200,24 @@ __do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
 	tsk->thread.address = addr;
 	tsk->thread.error_code = fsr;
 	tsk->thread.trap_no = 14;
+}
+
+static void
+__do_user_fault(unsigned long addr, unsigned int fsr, unsigned int sig,
+		int code, struct pt_regs *regs)
+{
+	__do_user_fault_prepare(addr, fsr, sig, regs);
 	force_sig_fault(sig, code, (void __user *)addr);
 }
 
+static void
+__do_user_fault_mceerr(unsigned long addr, unsigned int fsr, int code,
+		       short lsb, struct pt_regs *regs)
+{
+	__do_user_fault_prepare(addr, fsr, SIGBUS, regs);
+	force_sig_mceerr(code, (void __user *)addr, lsb);
+}
+
 void do_bad_area(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 {
 	struct task_struct *tsk = current;
@@ -501,6 +517,14 @@ do_page_fault(unsigned long addr, unsigned int fsr, struct pt_regs *regs)
 		 */
 		sig = SIGBUS;
 		code = BUS_ADRERR;
+	} else if (fault & (VM_FAULT_HWPOISON_LARGE | VM_FAULT_HWPOISON)) {
+		unsigned int lsb = PAGE_SHIFT;
+
+		if (fault & VM_FAULT_HWPOISON_LARGE)
+			lsb = hstate_index_to_shift(VM_FAULT_GET_HINDEX(fault));
+
+		__do_user_fault_mceerr(addr, fsr, BUS_MCEERR_AR, lsb, regs);
+		return 0;
 	} else {
 		/*
 		 * Something tried to access memory that
-- 
2.56.1.911.g883d8bcb20-goog

