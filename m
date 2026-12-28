Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798482456;
	b=j8KYS06IL6LqKuodUojL1ISgho9+vNF0/ElwlzUFQ1sQgpFvAmJR0G6ts5OPZ3uC86+P
	 l2sA1BUDgqB4LpmOM7Samfi+EjOcepRHTJRkBo78/e5CnT/9jqCfcDoPLBoUiiNr9Kgal
	 88hwO3ydOfVov2ij8DDttFXBbfc1J2EHj0CAzqhyxZd6YaEzQfGjuDnjBhCT72bcW/I5m
	 IDf/nOrjVlnkhkl/aAhp8/M3ZbPbQlhDs+VD+yBvMYopV/aeI9zAZLsDuQUrJl17j2Wea
	 obU+SfWK3wQYILNP6n1E2+oV34CxG/gDpVXHPLafkYIDpeEl/utolyjnNIEebxyOo+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798482456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7AMYwa9Xi3ILSUDFuvqdPR4UIUSaNdQjPay+m5j/1RI=;
	b=f7hZyJCToGEKpDu64rCiYH5DDMDmcZijUHo1+kMIR20CWttt3jluFrfD9HWrPvvyiuwW
	 Xb7EE8lizGBXZmYg3rGzV+nY/o9Q6IfF4aIhXt8N+RuCeA9UsNXiXEoST1QDA7reAmOVq
	 iTkc5ZX+2PLeiviHVDmzOcqR7zOZzCtZMMCJSAhVV7c++2F+XDnBliMAQ8cX8H1Q8YZpw
	 wAgClIeLxOtG/3sMf05YExoX2sduavsNl+60Y/wG/EXLAMEVhxJm4gRrWEmOijECqxsfG
	 vmtjA6ix9NXGi2pCmbcdjV+gjN7ksoWlyRKFQ9I0H1MEuIg0UkOILQgIyqlFrkIgb1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYBVqzwr;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B474606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B474606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYBVqzwr
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso6701089a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 10:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798482454; x=1799087254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7AMYwa9Xi3ILSUDFuvqdPR4UIUSaNdQjPay+m5j/1RI=;
        b=rYBVqzwrcS1hFCYXCtVw5KRdRsJogMpi9KSsWuC3ZvtNxKNWmPogEoSZvG5iqZWH4D
         6jJIQCuygAyS9WD9CYWJwgsgWQfRRZ12mOqE8fx3x3KK6UITmjfPzauqOhKu1Lguvpfy
         QJuw11X3t2pG5xGMDB4VwwdtbsbOLFX2RFNnV79voit7xiDrTpEJQjaiDEkAx1v9+wJ1
         2YNEXd5tZaZBVstCSBJJwiEDm1BtY4k+G7EsoC2Or2dGeJ3HbD57g/t349HZ+b0s9slU
         JWxcw/f3JCsXzMY8vIjt7f2oKWrvU40wVpQaBbpKKGk+TKFPMYhPXr3oSGzncvRl6ZcN
         J4RA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798482454; x=1799087254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7AMYwa9Xi3ILSUDFuvqdPR4UIUSaNdQjPay+m5j/1RI=;
        b=03Yve0h8/wnhaDGkZJ9FWsJq89KV3SxMoP+E5ycAHfShlsXTluw67EjNhQX5bJnE2m
         GOcDrERQJeF7Byu/d2G7o+bMW/fghHGf7fQiN4RlelfEFiGUA/Sr7HFIQlY69dM2aYsk
         YhZ9jLCnBM/Kf3dYpg9HEnZDDGSqtKc2caXGlI/ziCVDTluz+0JHmRY1fkYMFtzy8Juy
         reNX9BvK6+ZqKibz2wf0408UoJnemzt4iJjdwesOunTnfLGiXEYcPuBkO7pPfLMs+OAj
         xCwBsR/3PgB8ZpO8jIV+eCDJ8GtjodgIJuFyAXNG8I+v0beKig0QmKdyotAHzxATlIu4
         dm4w==
X-Forwarded-Encrypted: i=1; AL+hErHyFQ1Tf+w+PEjHQAI2iyzVc6Fd91HDhx4Ngkz+Q0jgQvuqJ5/RDDZ8kDtkGiALvE85uebpuV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDXEPbEfR6ahkdjZA39Ql5DwTjfddcQLEL7aFrXuficWZIeWnR
	unqwgDSGC3OgJweXkPZ0I7IrjPEB7pihknXWuDmqNCILIWKxrntcGCt5
X-Gm-Gg: AZFdTZd6WHEQBEvbFpglNA0jANESW7IsJX/K1besVHa3BdPmpo+4j6AXlNzGqcWgRXY
	7bhWissh1afInH5oCfFvo/QICr1GYnvHbmth2+LEundg4Il+yZ56CpqcOit+Hhsg4AqMs6PPymz
	hGvjcIDi5F9TtZgFJRYfHgQu7DR68X4XttEKmLkfK31feRuw6ThWVdDMp+5QAct/psPnHpH5FwP
	H/IsO2fwDr0cxOBszOUbwXiIIw4ukxityqsHEej9Lmi8jDknQEQ6Vrd/88Q5joTlQQdj8O91Scj
	GE+QeLXFqa8gHpGLlg5GuPEO6vhDadB4txo+vl9wbttJUxYgkz0yebDKF4YmlwqZBcqqztEbQCn
	vq/nXAXlyfTXlgiECEYMbBR0ZhQwxxsHc5YyjLISduHtSWlGk2S41JQqh7koat5lYF0CvXH1dnG
	fbj4cLNUupp/QsI+fK/D4X5PbJsogkHbZtDJm5RECTvKR7miJgalCqZY1wvjWpAnaHpLWrjK+zz
	kiNV4dW+EsVod0/3A4AClkuFjYERMYE3oexPLl6hcMNZKeGC3tOf/wxtDw0XWhLlvyg7uh2Dq8r
	rWbAY1BEOVOaflOQ9CpPLAlS5pY7OsVvg8RliGz9CX8w9gTeCMpg0UEKdXZpDqMB80TT6ua5iSr
	+/lXjJMZ3j3DiDQT8YDR6hc3eAeg/EAk0BtTiPQmO1GUXF1uLixNLM2ZM70cYVnjZCYugkOeQMV
	ACiWUP7OqF086z8sIvVY5xXF1XlEpECQCgX37gIcUKjg==
X-Received: by 2002:a05:6402:c550:b0:6d6:38e:ba62 with SMTP id 4fb4d7f45d1cf-6d6038ebf39mr4652053a12.43.1798482454476;
        Mon, 28 Dec 2026 10:27:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm6839191a12.16.2026.12.28.10.27.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 10:27:33 -0800 (PST)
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
Subject: [PATCH bpf] bpf, powerpc: Mask the count of shifts by register
Date: Mon, 28 Dec 2026 21:27:23 +0300
Message-Id: <20261228182723.664809-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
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

RFC 9669 defines shifts by register as dst <<= (src & mask), dst >>=
(src & mask) and the arithmetic variant, with a mask of 0x3F for
64-bit and 0x1F for 32-bit operations (Section 4.1). The interpreter
implements that. The x86-64 JIT gets it from the hardware, which
masks the count, and so does arm64 for word shifts, so both conform
without extra work.

The shifts by register of the powerpc64 JIT do not conform. The
32-bit forms emit slw, srw and sraw, whose count is taken from the
low six bits of the second operand, so a count of 32..63 clears the
destination (or fills it with the sign for sraw) instead of
shifting by the count masked with 31. The 64-bit forms emit sld,
srd and srad, whose count is taken from the low seven bits, so a
count of 64..127 does the same instead of masking with 63.

This mirrors commit 4d8c247f1a21 ("bpf, s390: Mask the count of
32-bit shifts by register"), except that there only the 32-bit
forms differed; here both widths do, because the Power ISA
shift-count fields are wider than the operand.

The impact is a silent semantic divergence, not a memory-safety
violation: the verifier widens the result of a shift by register to
the full range, so the JIT value stays inside the tracked range and
bounds checks still hold. Logic that relies on the shift result
(hashing, bucketing, indexing) silently computes a different value,
e.g.

  r1 = 32
  r7 = 1
  w7 <<= w1
  r7 &= 1
  r7 *= 8
  ... r6 = map_lookup(...); r6 += r7; *(u64 *)r6 = 1;

stores into the second half of the map value under the interpreter
and the x86-64 JIT, but into the first half under the powerpc64 JIT.
The verifier accepts the program in all three cases.

Mask the count with the operand width before the shift: rlwinm for
the 32-bit forms (& 31) and rldicl for the 64-bit forms (& 63),
emitted into a temporary so the source register is preserved.
Shifts by immediate are unaffected.

Only arch/powerpc/net/bpf_jit_comp64.c is covered here.
arch/powerpc/net/bpf_jit_comp32.c appears to carry the same defect in
its 32-bit forms, so it needs a follow-up patch.

This bug was found and fixed with the assistance of AI coding tools.
It was located by differential testing of the JIT against the eBPF
interpreter after observing that the sibling s390x fix had no
powerpc counterpart. Verified before and after on a pseries POWER9
guest under qemu-system-ppc64 with CONFIG_BPF_JIT_ALWAYS_ON
disabled: the reproducer returns JIT=0/INTERP=1 before and
JIT=1/INTERP=1 after, over three boots each; x86-64 was checked as a
conforming reference (JIT=1/INTERP=1).

Fixes: 156d0e290e96 ("powerpc/ebpf/jit: Implement JIT compiler for extended BPF")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>

---
 arch/powerpc/net/bpf_jit_comp64.c | 28 ++++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp64.c b/arch/powerpc/net/bpf_jit_comp64.c
index 63606a123275..d56dfc7d5dfb 100644
--- a/arch/powerpc/net/bpf_jit_comp64.c
+++ b/arch/powerpc/net/bpf_jit_comp64.c
@@ -1094,15 +1094,27 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 					EMIT(PPC_RAW_XORIS(dst_reg, dst_reg, IMM_H(imm)));
 			}
 			goto bpf_alu32_trunc;
+		/*
+		 * The eBPF ISA defines shifts by register as dst <<= (src & 31)
+		 * for 32-bit and dst <<= (src & 63) for 64-bit (RFC 9669,
+		 * Section 4.1), which the interpreter implements. The Power ISA
+		 * word shifts (slw/srw/sraw) take a 6-bit count and doubleword
+		 * shifts (sld/srd/srad) a 7-bit count, so a count beyond the
+		 * operand width zeroes the result (or fills it with the sign for
+		 * sraw/srad) instead of shifting by the count masked with the
+		 * width. Mask the count into a temporary first.
+		 */
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
 			/* slw clears top 32 bits */
-			EMIT(PPC_RAW_SLW(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(tmp1_reg, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SLW(dst_reg, dst_reg, tmp1_reg));
 			/* skip zero extension move, but set address map. */
 			if (insn_is_zext(&insn[i + 1]))
 				addrs[++i] = ctx->idx * 4;
 			break;
 		case BPF_ALU64 | BPF_LSH | BPF_X: /* dst <<= src; */
-			EMIT(PPC_RAW_SLD(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLDICL(tmp1_reg, src_reg, 0, 58));
+			EMIT(PPC_RAW_SLD(dst_reg, dst_reg, tmp1_reg));
 			break;
 		case BPF_ALU | BPF_LSH | BPF_K: /* (u32) dst <<== (u32) imm */
 			/* with imm 0, we still need to clear top 32 bits */
@@ -1115,12 +1127,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_SLDI(dst_reg, dst_reg, imm));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_X: /* (u32) dst >>= (u32) src */
-			EMIT(PPC_RAW_SRW(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(tmp1_reg, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRW(dst_reg, dst_reg, tmp1_reg));
 			if (insn_is_zext(&insn[i + 1]))
 				addrs[++i] = ctx->idx * 4;
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
-			EMIT(PPC_RAW_SRD(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLDICL(tmp1_reg, src_reg, 0, 58));
+			EMIT(PPC_RAW_SRD(dst_reg, dst_reg, tmp1_reg));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_K: /* (u32) dst >>= (u32) imm */
 			EMIT(PPC_RAW_SRWI(dst_reg, dst_reg, imm));
@@ -1132,10 +1146,12 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				EMIT(PPC_RAW_SRDI(dst_reg, dst_reg, imm));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_X: /* (s32) dst >>= src */
-			EMIT(PPC_RAW_SRAW(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(tmp1_reg, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRAW(dst_reg, dst_reg, tmp1_reg));
 			goto bpf_alu32_trunc;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
-			EMIT(PPC_RAW_SRAD(dst_reg, dst_reg, src_reg));
+			EMIT(PPC_RAW_RLDICL(tmp1_reg, src_reg, 0, 58));
+			EMIT(PPC_RAW_SRAD(dst_reg, dst_reg, tmp1_reg));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_K: /* (s32) dst >>= imm */
 			EMIT(PPC_RAW_SRAWI(dst_reg, dst_reg, imm));
-- 
2.34.1

