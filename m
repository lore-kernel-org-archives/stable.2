Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459276;
	b=JDI7cdfiRO2wu7BDA+ev10xTJNdluH5jShF1anad8raiNZ5P+tUUrXaIOltSafNr3hif
	 6wQmT3/MYYGbREgYjWNUg5LR/Q2QLgtg7FpfTryPWNIqkgyR8VW+seJbVjRe2olRJRpLV
	 xCDvP7P1dN1NH3/pJRamC6Xj6H0GfBazRh/t/HPNsuua57ErxWbHsXo4FqmJObb033qFE
	 /qBii8js+uDQQ0nJV8nRNUd7/P1f0bOHkROaj/BYLd57Rd6bnvgN67/4BSuroeHJIuKdV
	 3dp2RvAZK/chBRRBom6L0beTG+xjMV+gwhuoa/InjLby5SY+USEssHolfVBEQiaho+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
	b=GPg9orz3J4irHtmkKxVf0z1NtZsJK+p3PDUBqDAnXC8fzEbt07mUqI9EgTxsTait7oPU
	 SyrW63+Ud29cUrXpqaH4fcPPObP+PyAAQmNGMtAq4RD3Pe0Kw4M2lWaJ5zxMq/AbCCpb7
	 +IkzmqxxfPYFWvmSPEpCoRQmkHfpeDNLyeCfBKhA6J0xvyKKJe3i5DNvU+HIaKqRbX/LA
	 74NQtm2ha0jmIZ3r/KxBtXu8uhzLgx/Zvu4uNguY+mSR4kEcw/Ps/23JMH3zMdEDv3RV/
	 bNpFoiX5aMB6317ZyJroTP1ZPMWlD2AW2I4AY89OPInePilqurFAYtXItI3UUAbZc9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRR3iQhw;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880A1606A686
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:01:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880A1606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRR3iQhw
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so40829345e9.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:01:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459275; x=1799064075; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
        b=DRR3iQhw9kt6UhZ6580eDqYJfVued3UZbO1KPHBpOUGrhtHzrL5hWyXF9XwH9i1nLc
         03EA3QvUe5oIS0g9lgnkiow4Z96X8d651zsVCyTm9cfxIDhxNg3hTu6DYeGou1VeMLCj
         Pg4Z/LT1usvZcrWKZ1r4TkebACYa5o73hfaUA4JVFM3/aBJt2pnJv3w9NwYRCVkcSClf
         Qxf2B2ZngIBMaL78FdRWGirk5Ca+NuK83nrvny+RD0GMtUY0xhJ8Hk4HJ/DHmEmWspLc
         2T9D2CmpBV/dqo8A9Gp9KJQwim5Y55slerHxvm+tTNs3eyjgyEj/6u245dNjW7udd+Vf
         QUGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459275; x=1799064075;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nbLNyLDw0kJCaKczgR2W+tx1L9qpT9q+IeCsuGnSAyM=;
        b=vrw0b09dYibP6k2jmPqv2WJcywaQz/t2uF8SyTwwExF+Iuc5P5NqyDdjuI/iM699XV
         bOI23tRcWNgFnJmQFLgmjUOShHhQ5aHbwOCDjJq7LYa06shmzpXyrZsjjbNyVFRFmFlX
         ApptLJojTuJVVgjG2Mz5FqWsWMrDfFlYS4mXmasfoKBNKh9tnm3IaOWkKCbZIvUXtgNk
         XZq640SmBAZJ/IygAsSAosZX8GyHrbX4CQBfPULgGwNRZ7+t5iJIvpUAQO8DpRvWmEBT
         uxCBEg51O0CfgB/WSK81idfHXy0HJCGG7zz4bW4daawvFaTnOmrF27KT1/H7IbMzWr7+
         nIaQ==
X-Forwarded-Encrypted: i=1; AL+hErGk2+/YJo/gxXO3IIaB4FvF3qcVQsW7ksB7uHjXiAjf0rkeytFR/ZI4vNYkukIM94qhdBzAWFA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAfJolReubfsQEqg6GVbMU7pj9+lKp9phac2b2/uOVIEnIgiR4
	O9d5bur0Z5mutI4zLRC9DX+gcsSMs3T00qndmzIONk6EKYzjAOGQk9DV
X-Gm-Gg: AZFdTZemymckK1zdu3LsjIDm/Zv5MaXZuZBoRUJX5bv0a/nDAsxPzSmdoR6LAVXRAie
	kk/ik/JB9vNMqADQM9LVyMCqBeTk0Rt2chVTmLqwmjv4n2qXRRNz10BnWVhbtYvxFBm8cxxFEMx
	bg8FkBsrCIGvMO/JQNICGPSoB/5GJfo2wFhpRI/qv1P7OYeajQw1edDNFkaDWv10oUVvDy7YSh9
	t4WdYiZjaondNw2V9jdt5J5GN+hB89xTIce0fnJI9vNknydLJqdexuTiLoNCxf9jyMuZXw05FDw
	8+62o9jywqDrh4v9VmxcVQj4ZI1VMntlc8oPGK3fETgp5h3dD6mMIwYioK0T+EeBy0ZEoWFOWej
	0tm70w2vs8UYPvH5lUxBnmZmMOQ13icjY1fIYQwuOrKe3azjF2rUGSFGmKzAMu+EOOL9GLmIOAR
	nB0mVMN4T7XysDetYP4ST3c1CVks87V3g47cHIjmz1PU7iwjzC3LbpkzCflCRuXJvPvhKT/fcbu
	7N2i1LQ5q3OmRw8oV6VihpJ86+KWroV2xJdUFs9AQHzE4NzAPXaiS7KcngND3aEdTcq0XTUB96b
	rl91/OKhT9vWZQfoR8tMRYv6eiu4OK28kq9ISjjNYoJWxrXHI6EvpnqUGw2cEQgFwkDB13eG5ed
	hrPEzpuNeyNK9KO2BjD550+r2ro/xZCTZXMaUta0xK3uyqauhDEhLk87s8g4Pu6In7Qe6oRpRh9
	BFsESSap/+IMLfTRohPScFDyabKpxywwmXjSE5T6+xgLWVSFkp22qtd2j38gEfZ1fBw/tYpILlw
	y1d3NK+scEJuB/fgXzFlyPw
X-Received: by 2002:a05:600c:3e85:b0:4bd:86e1:712c with SMTP id 5b1f17b1804b1-4bdcf8dc30bmr313138545e9.27.1798459274531;
        Mon, 28 Dec 2026 04:01:14 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:14 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Hari Bathini <hbathini@linux.ibm.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Nicholas Piggin <npiggin@gmail.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Lukas Stockner <lukas@lukasstockner.de>,
	linuxppc-dev@lists.ozlabs.org,
	bpf@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/4] powerpc32/bpf: Fix division and modulo by an immediate power of two
Date: Mon, 28 Dec 2026 13:01:08 +0100
Message-ID: <20261228120110.57898-3-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
References: <20261228120110.57898-1-pepe.schlehofer@gmail.com>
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

The JIT replaces a division by a power of two with a shift, but some
results are wrong:

The unsigned 64-bit division uses an arithmetic shift, which is wrong
when the highest bit of the dividend is set.

The unsigned 64-bit division and modulo use the absolute value of a
negative immediate. But the immediate is sign extended to 64 bits, so as
an unsigned number it is very large. Return -EOPNOTSUPP for it, as for
the other 64-bit divisions that the JIT does not support.

The signed divisions round down and not towards zero, and the 32-bit one
does not work with INT_MIN. On Linux 7.3.10, this makes one test of
test_bpf fail on e500v2:

test_bpf: #876 ALU32_SDIV_K: all immediate value magnitudes jited:1 ret 0 != 1 (0x0 != 0x1)FAIL (1 times)

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Fixes: 8ecf3c1dab1c ("powerpc/bpf/32: Fix failing test_bpf tests")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 60 +++++++++++++++++++------------
 1 file changed, 37 insertions(+), 23 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 8b842642c05d..bac2bf1d4303 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -344,6 +344,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 save_reg, ret_reg;
 		s16 off = insn[i].off;
 		s32 imm = insn[i].imm;
+		/* abs(INT_MIN) does not fit into an int */
+		u32 abs_imm = imm < 0 ? -(u32)imm : imm;
 		bool func_addr_fixed;
 		u64 func_addr;
 		u32 true_cond;
@@ -511,11 +513,11 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				return -EINVAL;
 			if (imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
-			} else if (is_power_of_2((u32)imm)) {
-				if (off)
-					EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
-				else
-					EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2(imm)));
+			} else if (off && imm > 0 && is_power_of_2(imm)) {
+				EMIT(PPC_RAW_SRAWI(dst_reg, src2_reg, ilog2(imm)));
+				EMIT(PPC_RAW_ADDZE(dst_reg, dst_reg));
+			} else if (!off && is_power_of_2((u32)imm)) {
+				EMIT(PPC_RAW_SRWI(dst_reg, src2_reg, ilog2((u32)imm)));
 			} else {
 				PPC_LI32(_R0, imm);
 				if (off)
@@ -552,46 +554,58 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		case BPF_ALU64 | BPF_MOD | BPF_K: /* dst %= imm */
 			if (!imm)
 				return -EINVAL;
-			if (imm < 0)
-				imm = -imm;
-			if (!is_power_of_2(imm))
+			/* Without a sign, a negative imm is a large number */
+			if (!is_power_of_2(abs_imm) || (!off && imm < 0))
 				return -EOPNOTSUPP;
-			if (imm == 1) {
+			if (abs_imm == 1) {
 				EMIT(PPC_RAW_LI(dst_reg, 0));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			} else if (off) {
 				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, 31));
 				EMIT(PPC_RAW_XOR(dst_reg, src2_reg, dst_reg_h));
 				EMIT(PPC_RAW_SUBFC(dst_reg, dst_reg_h, dst_reg));
-				EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 32 - ilog2(imm), 31));
+				EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 32 - ilog2(abs_imm), 31));
 				EMIT(PPC_RAW_XOR(dst_reg, dst_reg, dst_reg_h));
 				EMIT(PPC_RAW_SUBFC(dst_reg, dst_reg_h, dst_reg));
 				EMIT(PPC_RAW_SUBFE(dst_reg_h, dst_reg_h, dst_reg_h));
 			} else {
-				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0, 32 - ilog2(imm), 31));
+				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 0, 32 - ilog2(abs_imm), 31));
 				EMIT(PPC_RAW_LI(dst_reg_h, 0));
 			}
 			break;
 		case BPF_ALU64 | BPF_DIV | BPF_K: /* dst /= imm */
 			if (!imm)
 				return -EINVAL;
-			if (!is_power_of_2(abs(imm)))
+			/* Without a sign, a negative imm is a large number */
+			if (!is_power_of_2(abs_imm) || (!off && imm < 0))
 				return -EOPNOTSUPP;
 
-			if (imm < 0) {
-				EMIT(PPC_RAW_SUBFIC(dst_reg, src2_reg, 0));
-				EMIT(PPC_RAW_SUBFZE(dst_reg_h, src2_reg_h));
-				imm = -imm;
-				src2_reg = dst_reg;
-			}
-			if (imm == 1) {
+			if (abs_imm == 1) {
 				EMIT(PPC_RAW_MR(dst_reg, src2_reg));
 				EMIT(PPC_RAW_MR(dst_reg_h, src2_reg_h));
 			} else {
-				imm = ilog2(imm);
-				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - imm, imm, 31));
-				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - imm, 0, imm - 1));
-				EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, imm));
+				int shift = ilog2(abs_imm);
+
+				if (off) {
+					/* A shift rounds down, a division towards zero */
+					EMIT(PPC_RAW_SRAWI(_R0, src2_reg_h, 31));
+					EMIT(PPC_RAW_RLWINM(_R0, _R0, 0, 32 - shift, 31));
+					EMIT(PPC_RAW_ADDC(dst_reg, src2_reg, _R0));
+					EMIT(PPC_RAW_ADDZE(dst_reg_h, src2_reg_h));
+					src2_reg = dst_reg;
+					src2_reg_h = dst_reg_h;
+				}
+				EMIT(PPC_RAW_RLWINM(dst_reg, src2_reg, 32 - shift, shift, 31));
+				EMIT(PPC_RAW_RLWIMI(dst_reg, src2_reg_h, 32 - shift, 0,
+						    shift - 1));
+				if (off)
+					EMIT(PPC_RAW_SRAWI(dst_reg_h, src2_reg_h, shift));
+				else
+					EMIT(PPC_RAW_SRWI(dst_reg_h, src2_reg_h, shift));
+			}
+			if (imm < 0) {
+				EMIT(PPC_RAW_SUBFIC(dst_reg, dst_reg, 0));
+				EMIT(PPC_RAW_SUBFZE(dst_reg_h, dst_reg_h));
 			}
 			break;
 		case BPF_ALU | BPF_NEG: /* (u32) dst = -dst */
-- 
2.54.0 (Apple Git-157)

