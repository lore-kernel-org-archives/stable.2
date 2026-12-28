Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496162;
	b=NajNvQyr+j+x4W2dxqK7zYsTZdeYOPP2relDWjJLRky2vGvPC0BPI4gzrvkuAH+F8/fz
	 4OCGpatxS2o55aMWX/pGmV62LcDvKTygn1h/Vty0hJeTtZXtPsjYiYQj1pu+6t4S9Gwyc
	 WnUD+OiQYyvezeEgbgm7WSzKfDdDyev/yOwoAKL2HeeelsnJsFQ525vP/S7837HU5YHyo
	 uCoXzwDXt412Idyf6me4CmBnwuPHNyAspJPMIuGyS2AzisRbtNIeyJq/nxnGyLeu2lMcw
	 TdOCkj+8xhUwC7Wlvm/Gy0q9w+b7M86TQB+6ZUwy+2rrEkocKLYLi6gH7qWa6esBxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a4Z3VYb0vx/4/Wd4ZasAe8soQZ0uuURuH8523f3tWkQ=;
	b=H4gt6G8A+fiZ36zZqAkWFKQKEQ7BMwRr/8Z88dL8OZFtZg2qiMiKoojvVDxh0oFjwFuT
	 OXhfzcbve58O81R/tGGlnesxcsAdmY2HByTMPI6+iCU77x0qChQlcM5W3HSSRXNGZsUlC
	 K4N1CRgfMX3BJfUiskaFzAXv7OS/XuSQrX45eGgQ3F7GfqcMZJX+Pw3BOaM+rgyqqh8HM
	 exSjEWw6l1ja/KcVeFW/o/zelLFlyOog11AlOi2vMOKw2W2cVx7VxpXOjfS3c77qFmLVa
	 iW9uTgDgn/udiX5OaGLtMwhg06mM9LsNvuAk1bOHxp3N8w4jnMs7kdezcsSgUwg0m5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etYDcBVI;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EDB1606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EDB1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=etYDcBVI
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c598afac7ebso719225066b.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496160; x=1799100960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a4Z3VYb0vx/4/Wd4ZasAe8soQZ0uuURuH8523f3tWkQ=;
        b=etYDcBVIC3XYcSzpjVmT11/w2s1x9oDbEim6P5FLLNUjDbO3I5LBIPss4daBUCV2R8
         xZC8oQ5u6ZinnFX7Boi+xsToEZ8dP4dglnSbnClVtVp46fAgTwmsUFHv6/7H8L3GP35n
         +QEM/7Y14XPpd1jZFxglEF3WzVvP03gMcgEWsb+zbfoOKYYIlK9lkDA3VJcqF6KR+ERB
         R92ltTdxH1z2LUN7qj6piINLNVUbeuvQ1qFyr4Slnw4HioferXZ4kmbCEjFuKjno1oww
         YZWlbqK2TwWOSjDqMRm/LJyBDy506bCJV/iT5+I/+I2NI3liKFWuev3JokSvL8vAC7+h
         8yCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496160; x=1799100960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a4Z3VYb0vx/4/Wd4ZasAe8soQZ0uuURuH8523f3tWkQ=;
        b=EOByQzUEOnZinyyUusTsdEp0ldD0eq50MrQ2Vzzy1B4zrmEDwkt3kKCZOJ/zLLOIpP
         8n7fOAxtVxs1F/wbsbpPJOSaTrLY3SmMWDhFMBHwLZAqPd8NKGk2ybwCvtroBj4dTd75
         Woql9BatBbMilrGiiuYKAJKT2w3bUmV9ESwMKlEIztYyKvIVxRgGcQ1ZAfbcQIuA2uts
         Mct2si+fAlBA6tPQe6WNcfo1eXFSsBg2WekAwwGS2cybVjniynrlR+aZbip14lD/VUTV
         SE1iXF8xtFcpvFg3wxNlbKAOduBxn0sEv3bf6LEZsDpqHE2lMuhrdYcnE6CL2quBxJYV
         xaUw==
X-Forwarded-Encrypted: i=1; AL+hErE5RV8Vdr+hiVmScK5B0bA+2EYH6j+/a0+l0CczWXGzWzZviKe3IPD8ykSjBompzAkGgQPRfmg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQvtTUtS04sENqJc4DsMk84utQLIfMN8Hr67foMkWdRGzrkxMu
	voH27s3xvAjPWkXlyICrmky2M8Vkl2iAfv4isSeL/B98gaQD9cZOVRwE
X-Gm-Gg: AZFdTZfBUWAaXTh8Bs0ynSEf/e6jfT7YTBpZoKdGpMcZ+YcUQSNCEclhg3XU8urWPeB
	H9B8MApwYTZXGVreXSNYIipKUDl8kh445eSu+hv5504znThtZe8yCT1IMbaQftVctWcRhrDassl
	O41rkmH7BI++LfTaiHzdO4Hxxk+Ric6XRAA6X73nKd9DrcM1STo/eKOw+dg9C8tt1Ue0aUbUZJX
	znkmLnponEiTFZIPfoOCTkocrBy+hBtcKv4y2zmYOZ0EiGTkDu0ShlPxT+O26uQduWl7eT0+jOx
	A3QYwhn/ODHx5kW100G33RTn4k4+EECpFeO7DIFYaQlxBqbgQQAKoxvhAwGNWR+AAOiSJzAAIrL
	MA9bqv/w85NCVeZEhPNPzpt3v1gYw/OVOvd0i4LulCU1sI+KHZY6KVyI6pNPI7zFpGR4accB1+n
	WGIVzLC/Q8siRltnX3ebmQKfB3hX5WaJXcTIBvQqq83FpeIQoy2wPywfXYEjmPOmXD2hMBK7XXH
	GEvKpryczUvTBVcfMWzWz/zcxAL5fEGl8kkTaiDGxEbsAyTL0mGWubFm4T5kY04cr3Rgod/Y6yr
	LO0CklWsSuDKehnQBE0sarnXxSSwNSdHcsVN5gkW/WTn42VfTnsRPnY9zyLY+TBt2SEtKXTZJen
	tMjlDeHGCvfs5GFytR3OTzRB8+eb/hgB6YGia9/WXnIonR7Th33KnLx7Uqj5OQ2sGvgOkIqr1EP
	AJP4CcZDESrJkfyCKaTh6C7/nAKVpAowNtWiwZ+jYo
X-Received: by 2002:a17:907:1990:b0:c55:8609:1d33 with SMTP id a640c23a62f3a-c59ea810e84mr1202275566b.24.1798496159633;
        Mon, 28 Dec 2026 14:15:59 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.15.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:15:59 -0800 (PST)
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
Subject: [PATCH bpf 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 01:15:46 +0300
Message-Id: <20261228221547.711994-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228221547.711994-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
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
need new code that is harder to backport. It can be added back on top
with the three conditions above. src2_reg is now always dst_reg, it is
left in place to keep the fix small.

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

