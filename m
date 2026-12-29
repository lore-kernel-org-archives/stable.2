Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503371;
	b=AZayLAoGV2wnGcvOlHgtu7vcPyRhtOXut+PbG5Atuz45+OpTxQyJB6o7Rjeclxb4+UY5
	 5OGUqEIy72wLTVYszrQKpLKIQVLJA+fNVxshoI4tbYakT9EJwCI5iDvXEBqXjLOVEJTyN
	 5xgFVcqI68m2hIVKUdFNaPvqr2Z/bAN37sRLlnRDVM1bW2N/EbPIoKSyu5DsNJBUK2jfM
	 ZssWMuODJb4r6WTckmQK8X/P9VGbUZT2b8IFM6sohLA+AFyqSK8BQq2zcU2zVyBeVlpyl
	 GToBA8ha5LNNlCvOIwORFI8q7FhL0osMbPEh+q5w43dTzD7z4Z0c3GcNrc2oRsNE1Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwLIL7hwE6H00t0rWiPW+6KI4c9CwoJagNXA9O1W7dg=;
	b=QthNhV0/oQQzQTvaEMiRbNbuXKtM6A2MySyd6AkAbAE1nc/Kuy02FRbrXeievBc6WBVh
	 IcVwhWYChlVhdsnE2CvC+PttcaymwSoakWOwFNnmNA3S06DJgIvkKL19nWnw3+gU7Efbu
	 VjG/mR13IQpFvf1Qq4aRIGWpDwMywl9kCUthIB+8Zvbn58WIr+1XqJGirFikjxTf8d7IO
	 5om8IUn1WXPctxrNPyseMzswkvEdiCZhFKSwG/jhbNPR3sPKsiMfwTfzt7/ZLJav/rNsK
	 vlgawjMoEf07rvtrDiAGtgarLWZ7acPCY2Y1xWliarV3AbEqQ1dXk6w3Y2aWUQcm4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+bdHXkr;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 432AD606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 432AD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M+bdHXkr
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6de557d8b86so998657a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:16:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503369; x=1799108169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwLIL7hwE6H00t0rWiPW+6KI4c9CwoJagNXA9O1W7dg=;
        b=M+bdHXkriKjJg33OxBqh8uhKUWP7FteUtk19ZNJZnaeE0zsKSX33x6tqSYliDvT2nc
         CXq9W4z6lhbW2ndilVDX+lem1k79zeP0RAqKJ/uVpV/hiVKyBlPwfobiCa00Z/23vC2S
         0hgd3l0jZkvKvme6QzvMu7ILe/2hW58FN6IAU6Dlti+xt32SwzbX1nA2rz+lcisYA1KG
         LMs22PV43LCBUavTrBSN4dvRUB689vJ9OtsnZQ+MIbAGSglh0PGoyLReW+fZ13udufkQ
         GwD0hWp7VYU6g5NgXGm5QUnd56w4FDVZyBjl/uo9zhkRiZZPuZLyoJSRFhFzmtUfpRI+
         LYGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503369; x=1799108169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwLIL7hwE6H00t0rWiPW+6KI4c9CwoJagNXA9O1W7dg=;
        b=vAbwbJwXtVbKBivDGY57YM3+926cyGIyTO0oMcuacUOIod0q/V2x3B2SLUo4wOJIcw
         KrUKQP3mLIz0u342RmaDSqmznhXZGIbRWAw3TcirJLlg3C9AGnN3CSg9vxEX529Iqulh
         oqi2czHdV/GQH6VPWdvZeguHlG/XAOcRkYJMvHYzPoXlH3a1+b7/JcifFBOw50vrHeWN
         aGM9iSnrJ618ggjEsgnItD2YfcxyriVIOetw/qlwzr4Ugd6f0WbZNRQtBNzprHZVWrHv
         2HHbJa3mO9jCNm/CuF5npBTxsoOHHUlvvIyjRDasBsmAtg/LKwtJQJySmhhcUlSCcwj0
         dbtg==
X-Forwarded-Encrypted: i=1; AL+hErE1L4yIQdDhAZKW6mAGreUnDpuIVZityhEQFMmHZ5CfbRDIT9KBjRQyV6hgTpYzka2MYXvilDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0onYyVHPTgMgHntpGXQR1qNm6blxGjKDwNIakKCgoRRRgIktc
	As3kIRcIGS0/imGHK7wB8jqsx+MCNZ1Ya9wFWrSXnW8lMHn3BfGodnbQ
X-Gm-Gg: AZFdTZcXi5xHSOB7XurfRNob4mgHIPl5y8H30Bb5m8YVZzaFok29kca0UJQwZMuDLzj
	hcYo/vcb+kQxeGULkM4oDNVaIdQP620XfsPOXOqeNYqKzRFoHldxa5DcDzIVigdNBxGH0fTC9wB
	wqJ2hPhtIXnYmBAD8rHLvfeI6gyekNtokiKkyvIKuJHntfVpgyBCcbcsSK+UkMOiDPwVAc6ifQe
	pgJXcjIrrJ1bw0s8bBSmUsl6/RPJPcC1PALmqplPLfoIFE0EpvPNr2E9wqQDcHNpwyfjYvXWBuO
	ATFrMwQXrnMbpXuUos4tUg3BmfvDeHhLK2xS3UAqRpgyAw97Li2W+v2KhUKEBxQ8kFAmrRd1tX8
	GKUA8BjwZ14MCGwlqzljK1jDkvAWCLpzvlrOf9rlxbpR5qZ0u4dsz6qChh0UZ/zxEPTR4D08HaL
	6k/IIQi+YjeIAeJzlA1D49aDQvPPeYwkB8vuU8ycg7vnTamMk5WPSk5GonOduItrRygMKWpG3ix
	//WzbSjcjJKE5+4JOuxXWv4M/CkLHr0CN9X7Plgvpulair0gBds1XqDdxVAvtHD82tpTzHtVsiQ
	CzTMGnOEyFKYliqSE1kbW+qCKZjC/RDdBOadNJf2AbjUJIvspJTABp8Vqf17j4VNFlJz8UVkhrO
	CLzzM0GDy3KA3gTrbfE7EbV1g7iOKPc4vxYOKdIQSRw7gjqFnri/ziFawyX/j+PcHVKmc4IltVX
	uBFwi6Rpb6SpPv0h+pGlbv/xqorvXa40pEoN1yQHsu
X-Received: by 2002:a05:6402:4286:b0:6d2:3db4:1319 with SMTP id 4fb4d7f45d1cf-6d2ffabd16cmr10741323a12.22.1798503368357;
        Mon, 28 Dec 2026 16:16:08 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d51b307850sm4989121a12.2.2026.12.28.16.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:07 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org,
	Josef Schlehofer <pepe.schlehofer@gmail.com>
Subject: [PATCH bpf v3 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 03:14:59 +0300
Message-Id: <20261229001500.742424-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229001500.742424-1-utkuerol71@gmail.com>
References: <20261228230655.733979-1-utkuerol71@gmail.com>
 <20261229001500.742424-1-utkuerol71@gmail.com>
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

When an ALU instruction follows a register MOV to the same destination,
the powerpc32 JIT drops the MOV and lets the ALU instruction read the
source of the MOV directly. The check for this only looks at the opcodes
and the destination registers, so it also merges when that changes the
result. For the merge to be correct, all of these would have to hold:

 - insn[i] is not a jump target. Otherwise a branch that skips the MOV
   lands on the merged instruction and still uses the source of the MOV
   instead of the current value of the destination.

 - The source register of insn[i], if it has one, is not its destination
   register. Otherwise it is read as an operand while it still holds the
   value from before the dropped MOV.

 - The MOV is not sign extending (insn[i - 1].off == 0). Otherwise the
   sign extension is lost.

None of them is checked. The result then differs from the interpreter
and from the value the verifier tracks for the register, so bounds
established by the verifier may not hold at run time. The first case
does not need unusual code, a conditional assignment followed by
arithmetic on the same variable is enough.

This breaks real programs. The verifier often emits a zero extension
(w0 = w0) after a 32-bit register move, which is the second case: the
JIT drops the move and the ALU instruction reads the stale destination.
On a P2020 (e500v2) this makes the OpenWrt unetd BPF program that lowers
the TCP MSS a no-op and makes tcp_in_udp_tc write wrong checksums.

The fold also miscompiles classic BPF, which never gets a verifier env:
bpf_convert_filter() turns BPF_MISC | BPF_TXA into BPF_MOV64_REG, so a
socket filter (SO_ATTACH_FILTER) or a seccomp program, both unprivileged,
can hit the same fold.

Remove the merge. This costs a register move in the cases where it was
correct, but the JIT does not track jump targets, so keeping it would
need new code that is harder to backport. src2_reg is now always dst_reg,
it is left in place to keep the fix small.

This was found and fixed with the assistance of an AI coding tool
(Claude Code) while working on the shift fix in the next patch. Tested
under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y and
BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter on 12 small
programs that cover the three cases. Over three boots each, 10 differed
before and none after. A reproducer is available to maintainers on
request.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Cc: stable@vger.kernel.org
Tested-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..86adafddc372 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -331,7 +331,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 
 	for (i = 0; i < flen; i++) {
 		u32 code = insn[i].code;
-		u32 prevcode = i ? insn[i - 1].code : 0;
 		u32 dst_reg = bpf_to_ppc(insn[i].dst_reg);
 		u32 dst_reg_h = dst_reg - 1;
 		u32 src_reg = bpf_to_ppc(insn[i].src_reg);
@@ -349,15 +348,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 true_cond;
 		u32 tmp_idx;
 
-		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
-		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
-		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
-			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
-			src2_reg_h = src2_reg - 1;
-			ctx->idx = addrs[i - 1] / 4;
-		}
-
 		/*
 		 * addrs[] maps a BPF bytecode address into a real offset from
 		 * the start of the body code.
-- 
2.34.1

