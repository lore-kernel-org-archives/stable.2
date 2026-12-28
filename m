Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459278;
	b=i9zzFt5ZGBFmZbG84UDguF1I+va+GesO6r0W3ebyYdEDVpZgaYaXBIM+D7z331R2Imsm
	 GhHI5Cf4jjjgR901uy7aUVomPF+u+eLuw4DpvBhxvXXWA1yHPK17014zXbj9DNXq3RQmu
	 LTVMy78XQ/G4AQ5wSNIPyMmhtmHVsbT6VIbacM0hKpn8fHjBJ+yWJAdi9LJ0l3fuY3Dov
	 9+QgsNd4QYhW88VX/sAdThUhaTMkTPU2WFpJUB7x5iV1TcX+ngiJECbRU2PQK7Td2HbPH
	 KVirbnTGZrb4W/EqcHtxFbEaIi9Q65k0GM2FGQE4AW67Eym4ggRGvTWvbfnUhIpd3OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
	b=4Upc/6BtgIMS4b/Hau+gHk6uqz8aLVMGdtA1oPZy+xX64CRmPZPOTRZJNwSj0UjJ7rwb
	 8XHTu0SFKhTGklJE8QW/j4wmJ8lgAs4NFHwfgKxyD+ZtKSSMfO6I2jz1c4dLLV6BwnIyn
	 uo6kNqwg1fNceICZrm95r9rrEQ9Zqfog6t+76BoZviPp7BKE5LtyyL46dQsHLTxIPcN+u
	 ha9wuv9NOhuLLWfKy6KqP0soasIJ6zrliC/TELvAxIx5ZjGiLQAYjxwk0fAoK9r69TJdc
	 TCTN0/Ma4uOnkOe12wCBAzlsMx+H+ogA0Pr3lmLKz14BF5PTlln7vH0Bb4vmHPueDhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4gKi0uF;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCA5D606A692
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCA5D606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=h4gKi0uF
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so36492635e9.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798459276; x=1799064076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
        b=h4gKi0uFe7TzKarb+tRHqubIm+UVJcJpWcsmC1Ut2nVM0sJHcEqV8CGAN8Wv/5qloH
         w8Tl795/ldbsiL8O7GhTZ1Mg3Wkd/Xj/Zj7q4ms2qsCPeHgJTbXynJ+xPR2UB2hUjbeg
         dvplDkQzQsCe37gBcqNuOSZ5VtDY14yJODMua1SSV1/YAag1EZQ32lRES68j8uJXVPXz
         J2r7GRDC6/LS2a7gBHAgzFa7d5NC+5RDEKlAR9z/mjmvLTz1ojjWa+tCrz3jK35dH4Wz
         f4VEXromc5nBCLAi+Mqr2xBeIjo7rN7C+xnMZ4ez48Nf4IZgYPL3YbEHUZI7ZGuWusdW
         kQdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459276; x=1799064076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ecdT5opCgDqafxXeu2OwfTzkaXfJqf5QogN04ClZu10=;
        b=TaHU0j/I10Na9kQGwxdvnlX8MsijN5sOjEECXyh5HRlYDZnVABTJ4VZF0OrPlGqa0d
         CX6VtAujhg7C8toLbE5U3IaRb7f39URa/5c6wM5r62izyOUALcnM/Y9DTcdagXjPegON
         ooaNRv+/ImBurkTGj7VyutcnBPU3WpQd76jq/34PSH7QitgTqdFMUJRtH42h18qAGsbK
         cx5YB8zy8oRXyNFsFSVYspEyyxsO4xiR1237Q8K2NXxN19bIVZLepij+wWFCuQuud84+
         9fg6iZBYFPSIfTyuk/S6arCdtnrjSdWQSmGc9dKep1MsZBxdeepOMGr5WhigpYNT991s
         8kuA==
X-Forwarded-Encrypted: i=1; AL+hErH6yDx6xLSr8aHeV1WygkpZ2che5SsF/V/tUeGG7gK1XLJVQFuIIGqCRO/4DT6gs0Nj+iaXgKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGn2OMP1BbP4bKEnMWZKhcnZDyosMNPZ3ktJe37hCkmbkYR+Hsg
	AWtYJYpt0Hwv4VH8VLJFL1zJb2qzbIEfzE8R8/FZrQOq6SRvwBw7I0MP
X-Gm-Gg: AZFdTZe1WX4eFZhoZejRj0QM7v9Wl1L7P4Cubl2IRZVjo217vCM3awRauICfuBIzCFF
	WP0rzswz2UfjYtM0xqaErAGD+8JWzF6Y4CjX7oC63MciF+W5tLt8blPCu9fLR2LH11AxNJnjFlG
	T8nkva3K09DMeGbqPCSQFyPTVJfikcIHOMTnAg4eN6/2ZMvoBrS7+51r/0hyRcfAk3WwZKU8kZE
	7A2g1o2ZK83CVh64Lj5abQB8tL0iKAOXxYeXN2W5j6HGo4f0bfa0oyAdcvPDZtMRl4mFuYbc2lK
	mryroDvGIiPFhNpO8C1RiT3dbRv4xOBk7MwcO0yq+vZs9IAK9EWFLSSyUt0yawoRL9HVe2znuNN
	JTS8GV/OdBuq9rcDhOlAjnKgccp/d+NcK6HHk57Dz+AG4QrxBcYRrvplQyCP5w6kIwG7AUabLw6
	Wj1e+XJihKuyON07OIIlyUFuOKBuFqyQ56LLZdHs0ZvoiNpjkDKszCdcUWRiXKYdbfMvGf5iXkV
	CSXwFRTsnxePmQPX+d3eZ12cQyziabXNcmXLQbbzZjuOL5LtudXx1JXEqu1K16k5eirQI6KG4Q+
	dIf9zxFnASrs/rPuUgta0oW3OYmus+SbI0NZQQpaRDr65mlYb214W3wMY0RlI1Xg42HqLGf8TdW
	jklYOkk3zbzsJYW7ACu93EiRmg3fRpVnkJM2bgREIlXGm+PJWnQNPyLPpa7PJ5F32/aV/LEoosN
	f4oivN7KiAdHspC0+lxek5Z7xGgH1JKJazXLWjKXOB1QWiIuTKA/X3JlY0GVcgqcDu5qQtJ+FBP
	VNX
X-Received: by 2002:a05:600c:3b2a:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bdcf8bfc8amr305288355e9.17.1798459275822;
        Mon, 28 Dec 2026 04:01:15 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-1573-e1f4-a2fa-9031.ipv6.o2.cz. [2a00:1028:8388:a84e:1573:e1f4:a2fa:9031])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm482248735e9.2.2026.12.28.04.01.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 04:01:15 -0800 (PST)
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
Subject: [PATCH 3/4] powerpc32/bpf: Clear the upper half in a skipped 64-bit BPF_PROBE_MEM load
Date: Mon, 28 Dec 2026 13:01:09 +0100
Message-ID: <20261228120110.57898-4-pepe.schlehofer@gmail.com>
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

When the address of a BPF_PROBE_MEM load is not a kernel address, the JIT
skips the load and sets the register to 0. But when the verifier inserts
zero extensions, it clears only the lower half. The verifier never
inserts anything for a 64-bit load, so the upper half keeps an old value.

Always clear both halves.

Fixes: e919c0b2323b ("bpf ppc32: Access only if addr is kernel address")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index bac2bf1d4303..df11a67027fc 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -1056,14 +1056,15 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 				PPC_BCC_SHORT(COND_GT, (ctx->idx + 4) * 4);
 				EMIT(PPC_RAW_LI(dst_reg, 0));
 				/*
-				 * For BPF_DW case, "li reg_h,0" would be needed when
-				 * !fp->aux->verifier_zext. Emit NOP otherwise.
+				 * For BPF_DW case, "li reg_h,0" is needed. The verifier
+				 * does not insert a zero extension after a 64-bit load.
+				 * Emit NOP otherwise.
 				 *
 				 * Note that "li reg_h,0" is emitted for BPF_B/H/W case,
 				 * if necessary. So, jump there instead of emitting an
 				 * additional "li reg_h,0" instruction.
 				 */
-				if (size == BPF_DW && !fp->aux->verifier_zext)
+				if (size == BPF_DW)
 					EMIT(PPC_RAW_LI(dst_reg_h, 0));
 				else
 					EMIT(PPC_RAW_NOP());
-- 
2.54.0 (Apple Git-157)

