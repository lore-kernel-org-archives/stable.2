Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584216;
	b=R8RxNTftz5dHyvCn1d6sWddmjQRLP0W6UU2qvHwtWMO46WzjqBOC00UuxjdnY94IO2jp
	 CVTaAyYq3yQ+xqZHpMFLwe+9px9n8/EnY0YQ77gaKDhQTY/bdCBONr+jDQ82hNPKnm33E
	 VDhkhjzf5o5uaELugqNBdjHDhA1exi+c3BA72UanepQc1ksfSmI0rxLjR9z3gDJXCi3mV
	 glH8t8SpNSlJbO5G3IeUuiraJ1+Qn126qGSU4990bblBrj1Me8Kd9btDxaLWT3aba/Vcd
	 sPu2XQRvRQiE2HVovUnAL8iB60u+77SpzC/B7MFhW5sZ12kBXw3Lm3UGp2GDh1L3guQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
	b=c5mx6o9Qz2tQCTzhOf5YHod5bi1wuIHQzYKVQCaG6OfgUjPex44YyPnt3X9rgKW1iwbF
	 J4D0HlXoZG6N3846bAy4kDTWx7+wr1yauAEmUJiFKrMXN1BcWoge2NOENSZMIIhKmTxo3
	 ZxL9jvYuDBHKTRnYDljWNEnk1sTYZ//2t+xwaVgVD3LPFcp1ik8BUPdeRUg6bFgFZ6hEz
	 kQP5J/TYjX6FeN+xTpsa31O110RzTJUy11E1wN7VmTLa1NFqlWPdIJR5XwZRChCD+uAqE
	 cdak4Z8fk/uD685GicG6ZqsKZ7dsF7Q2RS9mjLnr7I//vqStSPk2DKeX3VW17fEyECw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZitFjY7e;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCE4606A686
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CCE4606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZitFjY7e
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so9357459a12.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584214; x=1799189014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
        b=ZitFjY7eX5eMawIQbfypkPAjB76aVDTiHJ2cQiLuJhTk8qKwsAYuPI9py5nOrPfTXZ
         4yNk6o/yweFYzCUF8D7X9dzjNfTDwoyx1U3bi0YqQ8UiZRSh7K2t6eOqqC677Rxw8jfa
         LzX3Hex7gSVBDoofH7igg4jLqy6JLIulH5jeb6Jcb0hhroJ/g4LqQ0hpftr3iIqBYAyI
         XpL1rbS/4PUViju45ZG5RN1Phep4tnIjCV+iLvNh3V5UxqdJ0v3FhHAjW3gUR8kHj4a/
         7d23nULkOyfCnzYmP0056IHl0JyYdo8zdhRAD4Cqz06DTZIXGhAfN42VEYLhnJjfeOnz
         Q2EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584214; x=1799189014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FDHBYwBt0sKMCaE+r/fjkZpBR6/bKUrRIx6ua2vHdmY=;
        b=LI9cx+vFcmyALoQjdORMeFAe9YShIjstH2rabwEvB+zrEwt6Mc2gcOQE6j4zGtw2E2
         B+nbyWmdmHRGZ8b3KZM3d15XBRS/UGJM1rQMj1WbfDJrb5PgfWbXnfPUgc0SJgrD9mg9
         7e3eETAwXiNwJiFq+bJvfgC5ohvJRpzALXAS8dM1nZ+qvKrGuXiFMCtqRwXal9ktt0Ty
         rraUkuiBCJ8yAOrAOaihm/pCormPvBW9Yj4E+OsIF8SzRoEi1Az4Tsgzqxgz2qRhz5o9
         DuqroLZbA4bcv4qdc/DRKlhtpHWl1ioEINywuJgs6INTm+Lwg35TWemy+jBfYNnaWJdJ
         6/cg==
X-Forwarded-Encrypted: i=1; AL+hErFQ27VqS566w6wW1CZWvV6JXfEyTsPb7k67T7sTryPUiYmDvCmnWFm6E/2Cq5o9Qv3CKS02nDg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvRHkx2Rpjtk/RzDXg4aYyCVpNlhfk11XO9hM5D6rql0ws3+Tk
	JHzh8ri/J8A3EXCjSv3YbfRVGFEzEcuoXdRsC3sJWA+l5adO3uikZyr5
X-Gm-Gg: AZFdTZc3VZxnwxH4srf4FUDbYTVNrd5MaY+H8IlySy/FcB4SmabFNwBAMbaecf1/QN1
	zw8s9UkbhsGoylTE9qLUROW3BLwXXA0aR0lzT76rSJ99pcMVL7QkCCbcCQaGIV2LooLQnG87eAK
	99Y6IrBlUcPMgO+IlK0opVQ7J+MNHg7pVEbVs8vFYNHWcJ2Zbcfl9Cqn/VH5bqnZN5Zaq1ClN8V
	Ni8ptZ/2BtgcezY2yTWyLm1RAJ9nqHMvW64XWY1jrOBuDTdnpIimdQQkJ5qxQ2tujZNHTt8OLZJ
	aPgbBgKjKaogZWTp46rDS1CWaLZt/eIfFH+7dFDshKVElmkiLgxzuEpluwvvw5r19U6zL1QvqTM
	llYpbn992/xw+MGmsnAKvDLpvPvXWYwSVF3IUowqlGwZRlgOBWWEgXoaFK+qfwdr3Uv5vLljFV3
	irt1LUrPriGeq49kxrzEsaLGfXOiAjlIM2RntVPdoP3ZeqD5aHcnZ07yR+ojIaPhBwpksTF22ZX
	0fFqGOrxVwc/kCIN18IwUtZKuRAp1T7tULw+EPXSIBzHwPdsvOJx+l0ruKqE/ngdAAxTEqs+t4n
	jbh3xH0nK3PrtgRPrb+qYM8ezs1XQzMytkGpDV5YBGGvL72UDcY7/PGQi0SrnZ5PGQTAIZZMnHK
	trZVRPHxpuw5/OAh3RiJ4D2P7oDVc+i3JSvmA1gaUzgCcoJZnGGA5hd34yBMbWK6Y2zDpaZz3j2
	10nH/Folo7xrUlZciPiWYmWf607A6GMuhURQh9mXiO
X-Received: by 2002:a05:6402:1ecf:b0:6bb:aaf:5d94 with SMTP id 4fb4d7f45d1cf-6d2ff8cb12fmr13200574a12.25.1798584214366;
        Tue, 29 Dec 2026 14:43:34 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm8084924a12.25.2026.12.29.14.43.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:43:34 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	hbathini@linux.ibm.com,
	chleroy@kernel.org,
	naveen@kernel.org
Cc: martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bpf@vger.kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ritesh.list@gmail.com,
	sshegde@linux.ibm.com,
	linuxppc-dev@lists.ozlabs.org,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf 2/3] bpf, powerpc: Fix 64-bit right shifts by the same register on PPC32
Date: Wed, 30 Dec 2026 01:43:22 +0300
Message-Id: <20261229224323.1656722-3-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261229224323.1656722-1-utkuerol71@gmail.com>
References: <20261229224323.1656722-1-utkuerol71@gmail.com>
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

The 64-bit right shifts by register write the low word of dst before the
last use of the shift count. When dst and src are the same register, the
count is overwritten and the high word is shifted by a wrong amount. For
example, r1 >>= r1 with r1 = 0x5892c1e70000ffff gives 0x5892c1e700000000
instead of 0.

Write the low word after the last use of the count. The left shift
already does that.

Found using my test setup and fixed with AI assistance (Claude).
Tested by comparing the JIT with the interpreter under qemu-system-ppc
(mac99) with BPF_JIT_ALWAYS_ON=n, over three boots each: 105 test cases
gave a different result than the interpreter before, and none after.

Fixes: 51c66ad849a7 ("powerpc/bpf: Implement extended BPF on PPC32")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f83787234474..3acef5dac17c 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -735,14 +735,15 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU64 | BPF_RSH | BPF_X: /* dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
+			/* dst_reg may be src_reg: write it last */
 			EMIT(PPC_RAW_SUBFIC(_R0, src_reg, 32));
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
-			EMIT(PPC_RAW_SRW(tmp_reg, dst_reg_h, tmp_reg));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg_h, tmp_reg));
+			EMIT(PPC_RAW_OR(_R0, _R0, tmp_reg));
 			EMIT(PPC_RAW_SRW(dst_reg_h, src2_reg_h, src_reg));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
+			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
 			break;
 		case BPF_ALU | BPF_RSH | BPF_K: /* (u32) dst >>= (u32) imm */
 			if (imm)
@@ -774,16 +775,18 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 			break;
 		case BPF_ALU64 | BPF_ARSH | BPF_X: /* (s64) dst >>= src */
 			bpf_set_seen_register(ctx, tmp_reg);
+			/* dst_reg may be src_reg: write it after the last use of src_reg */
 			EMIT(PPC_RAW_SUBFIC(_R0, src_reg, 32));
-			EMIT(PPC_RAW_SRW(dst_reg, src2_reg, src_reg));
+			EMIT(PPC_RAW_SRW(tmp_reg, src2_reg, src_reg));
 			EMIT(PPC_RAW_SLW(_R0, src2_reg_h, _R0));
+			EMIT(PPC_RAW_OR(_R0, _R0, tmp_reg));
 			EMIT(PPC_RAW_ADDI(tmp_reg, src_reg, 32));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, _R0));
-			EMIT(PPC_RAW_RLWINM(_R0, tmp_reg, 0, 26, 26));
 			EMIT(PPC_RAW_SRAW(tmp_reg, src2_reg_h, tmp_reg));
 			EMIT(PPC_RAW_SRAW(dst_reg_h, src2_reg_h, src_reg));
-			EMIT(PPC_RAW_SLW(tmp_reg, tmp_reg, _R0));
-			EMIT(PPC_RAW_OR(dst_reg, dst_reg, tmp_reg));
+			EMIT(PPC_RAW_ADDI(dst_reg, src_reg, 32));
+			EMIT(PPC_RAW_RLWINM(dst_reg, dst_reg, 0, 26, 26));
+			EMIT(PPC_RAW_SLW(tmp_reg, tmp_reg, dst_reg));
+			EMIT(PPC_RAW_OR(dst_reg, _R0, tmp_reg));
 			break;
 		case BPF_ALU | BPF_ARSH | BPF_K: /* (s32) dst >>= imm */
 			if (imm)
-- 
2.34.1

