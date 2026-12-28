Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798496165;
	b=cBMrROcm5HV2FSyhU/gvdwOtwDoc6fWJx+RtYy/XPcAg7lmg1Cxs/getSkUQEhKXIHLd
	 CYwDBFxG94ImeGCdvdETNhAh1ypf4BmqtN0Y8zh9nngSEvRlSiBscxVsD1H5/gR4a/Wnx
	 yaR8Z+OFfhWvO7MPHxxxYaY9aaGUWikkxPjfpdL585GWr7qvzZy2Urzu6VCN0k4QXo0OT
	 cKlFpDXjz14fAskrY56Fn9c/DQA1gadi/D9TW2ygukpLuq1t/2JDbuUaR4/fasx2vWV3B
	 L06ZoonwBvLQEvGrj4+N6Dqq+28n7YaKxItPfQHOdXgCANHnNAgIBcFhJdZVclW3pZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798496165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
	b=qiymrF1Y9O3KhTKPRf/nUNxyaPYjoEFtb0cDNu5cJam37zvOcL1v4bxJUBEPin2z+Z7q
	 l3vhzmA6jQ16W0ObmQDGkCghvq/c97LGzrYqOQLwIXfzey/vw3JcAFocQmeZ4jhDGkKFf
	 U2Q1ebr/GCodGSsQ7yX0uxWERTKcFa+Jh3WGyRAB0zxyg0PIx/6xXEipatD1UpYT7qNAV
	 YB4bHZCnCa6D6xef8BIipUolu7pK/nqL3Pkix6WLpFWSeZxlT34IegB1MUclq1TbHqT2F
	 l1v5uGx5kBdoQTdwfq0b9RrAdPenWtuwAssS2XS/QSf7f22CRdAk3ZpxaAUgOOVn0uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLRn1Icr;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CDB3606A335
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:16:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CDB3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GLRn1Icr
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so772669766b.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:16:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798496164; x=1799100964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=GLRn1IcrOW1vGfEOJN/CUPJ07ojKjojd2BGeZ998eiJxailB+qFq5EsnnJc1fpwa3t
         UvoNzzrG38TLaNeyU8V9gr1d7um6PRVK4MGWbhk7e5iBdAJnDIwjRs4Csp9udLa2hqoa
         pr6Yan9dcIO7Ck723aUmyJ8AwQ975gBNSbbJ2xVme5UC2YsLFYDJ1KV7d/XCm5Pr2TVg
         yS8Be2k5RRFcO+LNOTZqerkVgLXjqGa36ogFnLO03WsL9pC0gGr7zKURLYpqbyU6AzNN
         UjWBAVAh436mmA0CxsbcL3Ed3WmjCIPlH05q8tlcxbofIGJtXyq+AgOqFIuecVjNzhqL
         fHbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798496164; x=1799100964;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ErU0EthJ9VW9JAWxpZzWtpiZHy6jEpkFoyvwo4SaMpQ=;
        b=FiBRPXXEKX42WXXXqnxYR0BLspsLYJLz0Qi9lgkZHBABMn4MftA05sUO8fBsd+xadJ
         0VYR4yICU1i198SMo1Co2hsjP0u8S+MHEcdwAVoyno1yhJUl2Btz6dAWBTuzc3LbcpuW
         1L2jEAmbqZ0KubDbG7RSsRaGvl+d9NeeDLFUoixF+B2FKmY+ES/T8of7JqfyvJmjXHRv
         YBQ8l7cvuBGD1EhsSoh0nHuCxWEpMivjwE/6u+fyjsNM/Ed1KaOgENRC38aX+qKPWPyp
         vhxI5BmBjRqSKnAfc/R4NVg0balv1Tye3r3ckqIg4C2dAlYYxJNWNsF0bQSw842zrxEa
         Mb3w==
X-Forwarded-Encrypted: i=1; AL+hErFVEK9d5Jy0gNUp2UtujAugq5s9Ym874g6tBM3ca+7J2Qe2MXVFRZEiqAAOjGijH0uC0zTvIic=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2U9QR4vQILOb4H22zo+KUnzIozRqu/mB9DKsU8YgQL0poCUL9
	/8SxXC0/Shq7Qb9TThjlNQzDhHfdvDFrbtCLx5tKmFeqRbrE0b42pF9j
X-Gm-Gg: AZFdTZc144vSdnHgB4jbYwLz5WLyb/yeswBhZsnPnzpJXC/i8Nkwd5OmlUN+uNBhgJy
	Rs9zZIcbJ+tNfkX2vGEM4JqWc/T85LT6uYvDjzmS90kHdfAv2VHppnF8nYJt50oiF/vnwJuEVRo
	ga9CIVtdnhkdClif8RZyw8Ms7AF4XiEzGwxn3eCHp5h4xHYlGIMVKZZkA9InkDd3ADA8ACD39VN
	KsAsoQm3TYNdHa/G/EtzMrbIcigu5g7X9YRHU1S+2oZfPrntNzaEjdvtNAamNfGOd5vl5qf075K
	+vo6/NCOK8/hQcOc6/WMYQ+EryWRG2jgFiDPvi3cxDxf0/d/Oa0PsPlanRfrUTbaDcto4ugk7fO
	NBNXFcwz6HgSlVcx29qshlka0nIIrR/H2aGu1157PSc6F04qDeLlypni4Z9kh1DVfzxwJHd2Rg9
	g4rdcXGwIUWcJubX/mvy6izfJtx5tnuYK5i11YmxAWuTPTT7CZasDu6EHtxSRSojYyczSHKuotf
	GSN+mXhfO4n2k8T5q1mDBiwClA9lbRhu7GNPoqk0hDMl+BM5yEACVqUddFf6tjmk9IFcQe34WP5
	Pdd3KnnVNLRKShRsjtLj/tOI9lzeCQB8xMdDXVlB9yk8FHPBRGH3g7+a2AL0NcrpCPrcyp01R3e
	UEIpCLb7vWNTAwf7HB3smfb6zQ4erF8xiIQ/TB5tJIW1ABq+v99klXg/DjkJ9Nyo9k+scIAaL/D
	B+ovJASrL9/0JfrwCRr+hne7RtawlNB3y+YErwQ3qT
X-Received: by 2002:a17:907:60ce:b0:c55:8ac5:91d with SMTP id a640c23a62f3a-c59ea80397emr1212394666b.15.1798496163504;
        Mon, 28 Dec 2026 14:16:03 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm796130966b.80.2026.12.28.14.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:16:03 -0800 (PST)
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
Subject: [PATCH bpf 2/2] bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32
Date: Tue, 29 Dec 2026 01:15:47 +0300
Message-Id: <20261228221547.711994-3-utkuerol71@gmail.com>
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

RFC 9669 masks the count of a shift by register with 0x1F for 32-bit
operations (Section 4.1), and the interpreter implements that.

The powerpc32 JIT emits a bare slw, srw or sraw for these. They take the
count from the low six bits of the register, so when bit 5 of the count
is set the result is zero (or filled with the sign for sraw) instead of
the value shifted by the count masked with 31. For example, with r1 = 32
and w0 = 1, w0 <<= w1 gives 1 in the interpreter and 0 in the JIT.

Mask the count into r0 before the shift. The source register is
preserved, and r0 is already used as a scratch register by the 64-bit
shifts.

The 64-bit shifts by register are not affected: they are built from word
shifts by count, 32 - count and count + 32, for which the 6-bit count
gives the same result as masking the count with 63.

This was found and fixed with the assistance of an AI coding tool
(Claude Code), as a follow-up to the same problem in the powerpc64 JIT.
Tested under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y
and BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter for
LSH/RSH/ARSH by register with 13 counts from 0 to 127 on two values. Over
three boots each, 30 of 78 32-bit cases differed before and none after;
none of the 78 64-bit cases differed before or after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index 86adafddc372..b27e418b3b82 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -666,8 +666,14 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			if (IMM_H(imm))
 				EMIT(PPC_RAW_XORIS(dst_reg, src2_reg, IMM_H(imm)));
 			break;
+		/*
+		 * slw/srw/sraw take a 6-bit count, but the BPF ISA masks the
+		 * count of 32-bit shifts with 31, so mask it first. The 64-bit
+		 * shifts below rely on the 6-bit count and need no masking.
+		 */
 		case BPF_ALU | BPF_LSH | BPF_X: /* (u32) dst <<= (u32) src */
-			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SLW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_LSH | BPF_X: /* dst <<= src; */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -704,7 +710,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_RSH | BPF_X: /* (u32) dst >>= (u32) src */
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
@@ -742,7 +749,8 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			}
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_X: /* (s32) dst >>= src */
-			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_RLWINM(_R0, src_reg, 0, 27, 31));
+			EMIT(PPC_RAW_SRAW(dst_reg, src2_reg, _R0));
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
-- 
2.34.1

