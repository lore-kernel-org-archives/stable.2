Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499531;
	b=Z4wpy1aY9oj724+Lqh8HSv+RZVUtMcqWOp6gDrn45cP+2lOGL5jOd2Wku3Hj9ybsLMuc
	 MCvuDgiQhozgH5L9SQ3R/p/lGLqYSac+tTQJL4vh8y9jmgqHlKBXIx0s0S+4SjHut3Yd3
	 gc2W3wlnDjxDQHGE5OrBpbhd01qWttAhI8YwSua9ADl47tmkplHJlFRI6oX001tCZ5zrI
	 80sP5kkgtpIDcBbmfH6uk8CiJkVbfXrDy50qMotLiCrYj4hNeUGRLN8SIc0WOGL/SrnHH
	 VF3MY9KkBxiZhkZLa4/TmK+ML7sbJ6RtDrBFskEe2pcdDPOcuiFHRy8zmaGZVyfIFKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
	b=1GxCL2je8Rl5yg44YplOCGvLLVoit8P4kWMEiYjLEC+0zFzOc+pl+BYf5Mn8YYgv9Lc6
	 YzbHoLnhNhE/uVlssqZsx1sHbta1jHWKtlJaRP8NMKCswNIj8PG+tmvqM6/bwIdLXQTL9
	 0xgi4QCrtpWoXkPgi/9s2urx5S9LKKbAf7ERYNqeTn5rxoz+xUa1ymkAmofbwJ0IzoRG5
	 e8vfXIBn+vr4+RVehybs8K6rQlW8hMLhs2N3ezqsRjFflKrRaRQo3Bu7gZfBLGjy6ufAn
	 Qy7E+Pg3Sw2CZJMnCnfUeNxnyyVkQXDISpjBK94IeUvl6IxtHlMtRxeqaaV79b4MYcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDH+NCaU;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D6F606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05D6F606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDH+NCaU
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c59a3761303so875413266b.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499529; x=1799104329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
        b=GDH+NCaUr3SPJdyKLm0l6gK7OZ4/y5rxaLOgswHcYSq5mUFNAEKidIhMY9PMfLQ7K3
         WwUy+HhvnHzXBQ6aVVS6XVMGt3+mw3jJmmyTUv/qnvCd2qWhRdTXMpZnJd1mlz04Cobz
         b5jva9J7iZiPe8SRhEXXWFPevuu/w9+9yHyXhksoU0cwGtL9J6dxg/bN58LBeKqZh/8i
         PHTXoh7bKZkZZXw0EY1NoqEtku9f+V7ImNv9VYiTD++7E/3Ke/l+bmfuOfVuXj7jnA5k
         /FvBkXSIboX5oi93fyQPiceHcKshEoMcpgQrchUXx9jtheJB9k0OCImSC5fcrRyJh9F9
         S0Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499529; x=1799104329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
        b=PPFLcnzriv792Y7sQmHiNjYY9N7/QFlYGR5hIM2SUmNjLxHwpQnyHgjHrOEjG++WfK
         Y4E49wkwUJYhPhF+M4BO1AAAo9Qba8EKzYlB/OAGi7tlbgosNVam+56R7R0HxPE+ovQL
         kyVfFuP/RLgV/ku6bZXSFzhZG/gGa6+1lEvXN7S1iquFonxcafbIj/XQCDuXCfW6o806
         Corjm0hiApCWTau6q6h3Vxjyk2ZKMYVmhh+bs3DbuAuemkOLy4mxWgW3XPuxLJoL2PsL
         g4to5C0X5lrT0k16W20i1aSyOqUY3oq77+ulM68f3oe+XKv/sNvd6W4HGF4vNn2RLFpr
         nd+Q==
X-Forwarded-Encrypted: i=1; AL+hErGL9FIRYxv7Fw4LggX9Dny23xj6nefuevAkNNBB1BY/gtAtMCz6JaOX+u0Q0HDVCzwTGH1Ktlc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGbt1d7GQ2ul0OYbNHsJSXI5+4Mrt895tNEXl3WF7QIeSs6zwxy
	Cm5axO7AESGJZ688JCqNpcw9u0tdMTmAJ3Jq5UdsY8bIwXa6c9c58NUS
X-Gm-Gg: AZFdTZe43Abxtlud3+j9eZlhxqNPnWMJu/lB1/1mBNJI7Gn3YfyqTtOWqX5TqwMOblK
	fxCGR8IwyoRF6BHLwKsW8oZ5tV1hkAJCu+6gmMe6ja8XLIiOzEQc7gnc+Zd5Qgtrt2qmqohp0tt
	CZcyjU09b+y75KqDjp+x92kkb95aHykK3qbwXoGlxmHzVtSyWHox0mYIHHGeEgpK1NGtelDGgY/
	S67c4lLom0Cnx1iAMdtmFnuwiofK/KKrs0Yk8EodGMIqlcIbGC/lRBacXIARp4ywO+hFpZCDvsy
	JgdkCm3winKWTLDtb5H+beExBW8gTRZTWkDzioYyk4Za5U/PdCmul8b1/kRDzpZpctIN6fFr7R8
	QbI83y0aLjLI4JUGDJeSa4CdtT8mW4SP/8fDKvJOYlEntjDL+iznLukSKttzJhiaHw+BXwGeyar
	zruHdftcvwuDC58I0jjcCp8+jmm/YMWor1Rd9IE24ZT27XGqidC7MjvhcTMF4E8i4jZmBnDVO22
	g/0oZmx9+irkJmBFVE/Cw6meHh8//QFQDZvh8vceNg+zVGIUVtOtobtklgnne786PKW0Jjb1Luq
	jyiodzV0plhZxSelrtCaH2f+3YrLF3y2Lo9rEkIDezvuYv7eZUpsD1X4bkKY6EIhBJxNbAzxBbd
	IAWghcS0LrzTdZyTh6IEkJTLjaL7af2Ong6YrFseBneYTPar2//mbkGyeeKyM7Vd6aRcTUtXJk1
	Q+wPENPI/wCf6TgEDVMoj2CG9MzBl6IvIfer/1L7TA
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1445067166b.32.1798499529259;
        Mon, 28 Dec 2026 15:12:09 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:08 -0800 (PST)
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
	stable@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 02:11:49 +0300
Message-Id: <20261228231150.734223-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
 <20261228231150.734223-1-utkuerol71@gmail.com>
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

