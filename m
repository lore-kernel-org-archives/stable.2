Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797272555;
	b=rhMuGcTanII8CPFfQ3uV8MTRSjzVr4j9RNzWBvp0dNRRU+iT/uV9W02XdJ2I64ygbURr
	 MB+Ux2N0GfPrlTRlysczZa+z5txOxe97oTqHh2D0MY4JtzINXDITumWSeCU/wPmOWnac1
	 dMCeqlVcrEvITqWccAZGYHpQzT+kbNtdF6kcMJvWQfRhyyqVTUstU2IwefdAhxzu+GW6O
	 N2Sf+WmXUmr4VZFRwUmrMKKLZMgf2eSXElTixpg4zRAsW661OhKyQY+J5F+mP3UemPB7G
	 +2Z5VOB1UWvtT+D/WsybeULo6a+yWXHE02y9hTxiOFW7OhSGVIXC4GWXTW1DNwuYdIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272555;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sJfwxU519b3ssfDTL4V9TizH9nq0Te2MRnPxhU8KY/Y=;
	b=WbctfIRYfia3BroJeyh7zuaKjX9AajkTwj0PDNaFCDJihHLcKcfOt9KWFK76ufKVifF/
	 0qjEre8jTeqdal1tur3Qwii6lyWexdfDflfimOm0uWhY1J/r93d0CpLWHs5oj0yIM1sag
	 55UttbqbEDEHMFHNGkjpjL0l8TEFkMAXD0uko2sIPWdf5pRKEgLFof2mKABlSgPZHpjvH
	 QR2sXhGs/YA555aqGhVEUK/hROwY9zAm17lPx6xA1pCesXeVEL8+XS1x75Peqvp05eNLN
	 hBayGZ7Tx+eZUP9ZtwqWtWLrPKqToy2HyH63CeGRHSTOjeuKY5X4fF33/ROiCp+rVXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbTTnNbH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072A1606A31D;
	Mon, 14 Dec 2026 18:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kbTTnNbH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797272554;
	b=YRQFV73oR9Z3gRHY0dboFK2MyAuLzFfeYE1gzRuAQJsST/AHWsZgtSvHAJS5z3BlvvL4
	 5hh+SKMEZk38P9vONj55QU9tn8hew0s/xFIEBYW6JDM7cVmRdBnWyXPA/HCvf2svb5w9E
	 Ib6yHSMbM7mt+YEXza+B6dusEVlY3yskZBxuyaZhVb+9vHik9QY61k8hf1Poc+p05a5qT
	 vPl0MvsDVaJ8zsccY9rwtNU5rihy8p6ZnNuApIRj9OW8WCV41SqfixH5HI+97iNkJWmWE
	 +3pwG9Izu87w/g9/867bCWkfxDuTBIvmr7wkaHsWn5OEzBdiGGNQheuSQb+s0L28LxA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272554;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sJfwxU519b3ssfDTL4V9TizH9nq0Te2MRnPxhU8KY/Y=;
	b=2jho3ZDYqOjsHDMWCSdIUyL4pJR7rpzSOf0Nfwi3vlebxBOBSYJQudvZqxPqTEn4ZrtS
	 cT0QpwxTsU49WMkQQHY1azA5dlYZ0Tw2Hv0fB5NYYaqzgAQp1C+4QC9St46RqImn+9jS2
	 mylmT9t7beKFCESYGyWrmftJr+WX8piB6Jogu4EVFxyFbsOxz/BLs+BrFVrN5qfUjPVIo
	 hrsxnDEp/XT6DnGs/XA3rAqT8VLhLigrk04fituNZp1z3iud2c+CUQz+X67MAVqwQcrjD
	 i3komH1k8/dozPFtEqbCOs4V9OXyhR8Xbc+LJk0tSxlSi/94HW+dRtEQZfGjg2+TxkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E10B81F01564;
	Mon, 14 Dec 2026 18:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272554;
	bh=sJfwxU519b3ssfDTL4V9TizH9nq0Te2MRnPxhU8KY/Y=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=kbTTnNbH6Xdql1Dl8aNtI0cAukXyaF3eNFSDQgbGwod3/ui05/+g7fhb8h7dvar3k
	 4eZjmkk1GqS3PMD3nylM46TF4QBNO9MElGlO03EKUus0gPOK86S2ln1MidiZhkPEnV
	 CqnbDw1fGM1Q8b6+T3AmsP9UDUUZcOUWVOdhgt40SeElHb1Fkpf0YTbIVuN2XGBv+g
	 Yasyv9DDGiRRc4kBDi3NO3lWa6sGhkP9liLzg3t8QlHhA0aDx1bu6vCG6GATVdDmS3
	 u7evraCnvRQWXNQQ7YrC4ctf/7xjMtnoz0YKUwln3mnFtQQ23QspCnx6G5K8k1T9Je
	 zNK45SUdBEtjA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 725DD53CB5;
	Mon, 14 Dec 2026 18:22:33 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 20:22:32 +0200
Subject: [PATCH] riscv: vector: Preserve VXRM and VXSAT across XTheadVector
 switches
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261214-riscv-xtheadvector-vcsr-v1-1-cdf8431d8c52@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQ7CIBBFr9LMWqIg7cKrGBcwjIILMDMtIWl6d
 0GX7+W/v4MQJxK4TTsw1SSp5A76NAFGl1+kUugM5mIWbbRVnASramskFyrhWlhVFFbWXmdtbJj
 RL9DrD9Mztd/z/fFn2fy7F+NuLLwTUp5dxjgUlkDtPCQcxxdc4lS7mAAAAA==
X-Change-ID: 20261214-riscv-xtheadvector-vcsr-4435124d5cb6
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Andy Chiu <tchiu@tenstorrent.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, stable@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272553; l=6897;
 i=dormancygrace@gmail.com; s=20261006; h=from:subject:message-id;
 bh=Z1paUxEzQoqqK98RPZ9nd2/w1g/e0hc+ytFgjE3iz5U=;
 b=gIThXmFXUH0QrcVQnCHADwnH5vTCt6qqaFjRzWu6G4/0xLkWV6QuAC/evSC5mK1yX0Rafqvdb
 ujUPFuUMO+8CWzjIHEEHFUyeimzgZlAZlBf8a0EnFBhyvtDtvaqz1KS
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=Ha8pk6XE0bhPh/mNtu1MKWgYqiX+CxZdhLyDR1rgD/M=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/20261006 with
 auth_id=1121
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

On the T-Head C906 in the SG2002, VXRM and VXSAT alias bits 10:9
and 8 of FCSR. Writing these CSRs can leave the vector state clean.
This breaks two assumptions in the context switch code.

First, switching the FPU restores the incoming FCSR before saving
the outgoing vector state. A vector save can therefore sample the
incoming task's rounding mode and saturation flag. Switch the vector
state first on XTheadVector systems.

Second, a task can change just these fields after a vector restore.
If VS stays clean, the save skips the vector state entirely. The
deferred vector restore then overwrites the correct FCSR fields with
the old values in thread.vstate.vcsr.

For example, prime the vector state with vsetvli, set VXRM to 1 and
VXSAT to 0, and let another task run on the same CPU. On resuming,
set VXRM to 2 and VXSAT to 1 and spin until preempted again. A
stopped task can have 5 in FCSR[10:8] but still have 2 in the vector
regset's vcsr. On return to userspace it reads back 2. A system call
in the spin loop can hide the problem by dirtying the vector state.

Refresh only the two shared fields for a clean XTheadVector context.
Enable FS and the T-Head vector unit for the reads and restore the
previous status afterwards. Leave VS=Initial alone as it can mean
that a deferred restore is pending and the hardware state does not
belong to this task.

Tested on a single-core SG2002 running Linux 7.3.8 with downstream
patches. Both kernels already switched the vector state first. With
only that ordering fix, all 128 CSR-only handoffs lost the new value.
Refreshing the shared fields reduced the failures to zero. A separate
test of vnclipu after preemption went from 176 incorrect results out
of 512 elements to none.

OpenAI Codex helped diagnose the failure, write the fix and this
changelog, and run the tests on the board.

Fixes: d863910eabaf ("riscv: vector: Support xtheadvector save/restore")
Cc: stable@vger.kernel.org
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
Additional test details for the Sipeed NanoKVM PCIe (SG2002, C906,
VLEN 128). Two tasks on one CPU passed control through shared memory.
The task under test issued no system calls between writing the CSRs
and being preempted. The same GCC-built binaries ran on both kernels.

Failures on downstream Linux 7.3.8:

                                      Ordering only    Both fixes
CSR-only handoffs                         128/128          0/128
Stopped child, vector regset stale          64/64           0/64
Handoffs with vsetvli before CSR writes      0/128          0/128
Incorrect vnclipu output elements          176/512          0/512
Busy-loop runs with a CSR mismatch          50/50           0/50

Both kernels included the switch ordering change. This comparison
isolates the clean-state fix. The stopped-child test read the FP and
vector regsets without modifying either one.

I also built the affected objects on v7.4-rc7 with XTheadVector,
with standard V only, and with vector support disabled. Hardware
testing used the downstream kernels only.
---
 arch/riscv/include/asm/switch_to.h |  5 ++++-
 arch/riscv/include/asm/vector.h    | 46 +++++++++++++++++++++-----------------
 2 files changed, 29 insertions(+), 22 deletions(-)

diff --git a/arch/riscv/include/asm/switch_to.h b/arch/riscv/include/asm/switch_to.h
index 970f899..822dd19 100644
--- a/arch/riscv/include/asm/switch_to.h
+++ b/arch/riscv/include/asm/switch_to.h
@@ -134,9 +134,12 @@ do {							\
 	struct task_struct *__prev = (prev);		\
 	struct task_struct *__next = (next);		\
 	__set_prev_cpu(__prev->thread);			\
+	/* C906 FCSR aliases VXRM/VXSAT: save V before restoring next FCSR. */ \
+	if (has_xtheadvector())				\
+		__switch_to_vector(__prev, __next);	\
 	if (has_fpu())					\
 		__switch_to_fpu(__prev, __next);	\
-	if (has_vector() || has_xtheadvector())		\
+	if (has_vector() && !has_xtheadvector())		\
 		__switch_to_vector(__prev, __next);	\
 	if (has_srmcfg())				\
 		__switch_to_srmcfg(__next);		\
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a53..08268f8 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -131,6 +131,20 @@ static __always_inline bool riscv_v_is_on(void)
 	return !!(csr_read(CSR_SSTATUS) & SR_VS);
 }
 
+/*
+ * XTheadVector uses separate CSRs. The C906 requires FS for both.
+ * A clean vector context can also reach here with the vector unit off.
+ */
+static __always_inline unsigned long __xthead_vcsr_read(void)
+{
+	unsigned long status, vcsr;
+
+	status = csr_read_set(CSR_STATUS, SR_FS_DIRTY | SR_VS_THEAD);
+	vcsr = csr_read(CSR_VXSAT) | (csr_read(CSR_VXRM) << CSR_VXRM_SHIFT);
+	csr_write(CSR_STATUS, status);
+	return vcsr;
+}
+
 static __always_inline void __vstate_csr_save(struct __riscv_v_ext_state *dest)
 {
 	asm volatile (
@@ -141,28 +155,8 @@ static __always_inline void __vstate_csr_save(struct __riscv_v_ext_state *dest)
 		: :);
 
 	if (has_xtheadvector()) {
-		unsigned long status;
-
-		/*
-		 * CSR_VCSR is defined as
-		 * [2:1] - vxrm[1:0]
-		 * [0] - vxsat
-		 * The earlier vector spec implemented by T-Head uses separate
-		 * registers for the same bit-elements, so just combine those
-		 * into the existing output field.
-		 *
-		 * Additionally T-Head cores need FS to be enabled when accessing
-		 * the VXRM and VXSAT CSRs, otherwise ending in illegal instructions.
-		 * Though the cores do not implement the VXRM and VXSAT fields in the
-		 * FCSR CSR that vector-0.7.1 specifies.
-		 */
-		status = csr_read_set(CSR_STATUS, SR_FS_DIRTY);
-		dest->vcsr = csr_read(CSR_VXSAT) | csr_read(CSR_VXRM) << CSR_VXRM_SHIFT;
-
+		dest->vcsr = __xthead_vcsr_read();
 		dest->vlenb = riscv_v_vsize / 32;
-
-		if ((status & SR_FS) != SR_FS_DIRTY)
-			csr_write(CSR_STATUS, status);
 	} else {
 		dest->vcsr = csr_read(CSR_VCSR);
 		dest->vlenb = csr_read(CSR_VLENB);
@@ -314,6 +308,16 @@ static inline void riscv_v_vstate_save(struct __riscv_v_ext_state *vstate,
 	if (__riscv_v_vstate_check(regs->status, DIRTY)) {
 		__riscv_v_vstate_save(vstate, vstate->datap);
 		__riscv_v_vstate_clean(regs);
+	} else if (has_xtheadvector() &&
+		   __riscv_v_vstate_check(regs->status, CLEAN)) {
+		/*
+		 * C906 aliases VXRM/VXSAT in FCSR. Writing these CSRs can
+		 * leave VS clean, yet the deferred vector restore writes
+		 * them back after FCSR. Refresh only the shared fields.
+		 * INITIAL can mean a restore is pending, so hardware need
+		 * not belong to this task in that state.
+		 */
+		vstate->vcsr = __xthead_vcsr_read();
 	}
 }
 

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261214-riscv-xtheadvector-vcsr-4435124d5cb6

Best regards,
--  
Gleb Pesin <dormancygrace@gmail.com>


