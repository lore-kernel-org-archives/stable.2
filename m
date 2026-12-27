Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798403471;
	b=NTEzDO65wZLWt29E1b3NoFTUNsULrFZORH97cj2kprsGFoPun2Be/u68oTLb58yNqIBD
	 rLgDmy/K+A5b0cDuNmjBTdO3kllFVpiN94XrFpwDxQ9WBgTue+r8AB3VuyyU7OMHTKvXg
	 /kmd/cM8fGm5OEin0yHpePJjsFH/JRx7yYwov3GACjsSLbSYFXT7YHHX4pR+x2/q0Do/q
	 aMMwFDfFiS2kVCYhi6/g+zq2FZsjGoVW35cFaAN6OtRKOALo1eTD1kpJLBBHmRtYOUrkj
	 3LVvflCoZM4QnDL90aEsLLZkOkb3HrxsDSNMLUws4HGYibfZDHpkVOdakZNj0Lrrh1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798403471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
	b=kswEqFWMMHfa6XhQlJyX8Ja80Zjhe6zh1TDULlDSpEPeCi8l15UONQyDBONLeRBBd188
	 VSBMIbC7J90AIBjL69TCIm88JUr8ZdtJpJb9wpZA8DVfd9EAH5EIMJrmK1XabvLCVkUgY
	 CikEkqry1z31AaUgTxRQ+BXkDeyhoB2Ye+e0/wit7ooCKFMtPZdo+O0TS9Ew8xL5xzGcy
	 e361Zi7id04kad1RX2wYi7ek5D1iOtino4SZAAXYQANGFZu7cnN13eS3WmRgAwj1LOvEK
	 XzKHt2cwGTYjB9+RF/qd92/kwSQOY/ebrQWQzphX+mmPRqR0xv483iOdH62W1bkddFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChM5sM3v;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33A47606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 20:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33A47606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ChM5sM3v
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4f16819c856so407177f8f.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 12:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798403469; x=1799008269; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
        b=ChM5sM3vZYTqvGIfBjkOFPM6nCIHcex+w5pgl7hZPH+sBsys34099bXQ368zsLqKPn
         DdmgZHIfEJseugpOnKZFLLtjz7YoGIphMSx5JBlixDm3VjdK46BeBghruvnn2X4pl4V+
         MqUe8dE9UE/IpQS5hRsRVf/yZWxz0P79eKAjfIiVYP1/kJh9rADmPG4hmCbAhCzzSeNJ
         R1yAG8/3ax6WmesvylwYdCmLX1FX81YgVICRZc+ruHMcGnfwIzbuX51Uh53zMccFKgTM
         QO4Zi5QDvAJ3NiU2dMXMHOoOT/TVfn0cNAJldN4olxdItSfu1yJc1P4KcLseI+7h7a5M
         exWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798403469; x=1799008269;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JrBrOrm19QrTr1nOcYguH2dch8AC5DsjX2xKI4zHbYw=;
        b=1xPsGd5A81209ALKBNLfOQ4RZWfqYAIKi9singOrfGdNVQXU64rK4mb4acjPkB12jB
         OT0VTRDLWHyw08JRB3keAf/HZUbyAd67zFFj6bbyBhBLnqoimdM5j0HefNLWPm/skgFd
         MDkOuEa1K51zS5fGLv+oW4bbUFAm4qHJF/E5vgd4VX8nKScA0TiiUtp0wsexEmT03RNE
         v2oGOS39Yn2WJgGGsYwp9hK7s9pw2Oxhvp+G0gq4Tog3/lueWBeXrq0zG9eXiexVBNDH
         5Z9XcXGb8QCsSVQD4sBXR2YuFPhLnsg7H88S4kvOERw7/wjQ5DRmTatembmkfqKttx5V
         BIsg==
X-Forwarded-Encrypted: i=1; AL+hErGjlSYAvg6dE6UgqNeA/+0dDIFsjKISZldc/vs6uDVHJa3y2lhK1V5WtL1zZrNRe43rxzq0DZ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG14j5Pgb0WUziUGJuoUbOwZoWe6VO9ajMCObYS7NIBmy0BqxMH
	RGt1IRWajUsGDfohl0HM2RMRpkurNVXX9wmVq+oWJNrKzFRqc2518EQk
X-Gm-Gg: AZFdTZdfMInQ15vF4uFzuv+X67gnLX8nLdT2dYKZu6bH5eLaNjhE4Kh08BUbKRNKuDb
	X4ImJg8Q/cZOp7eVKqztWaVwyMHzvUy4cRxtHIX/MIqrsiqavXOoe+J49hxHPYwWKC7PrCVQ8HJ
	EG6Kopdgo++xYR/RahyRlgRXYmUPskh4mveexBtI6cyFgJdHebzMGTIv4mvMJv64rsZ6vqpbkiu
	3k2xVHaKVwv/K466UZq6h/Xi8vUfPkdMytk4Bt/qsyRj+vsIeRhbpy3bXWPIz4syQonQ+FR7Rd3
	0+wZBJB+3yOZ4lpSE+pKOaV6vEZT8zQtWHvFWpoWRxdcEqzkMTAd0uzbuY1FcRsNr79YW3zOZy7
	gZwcUXBi/jdWLnniwFI3xCyXIYy1OIDu3RsSrmGMdQuDpsMn3dYqIuVwXOpy3cNVDKuV9p0dvPj
	wZHbk2AbGhWkz1lDRGOvkirrT+cPQtgLN2p4/MtiDHfkEsTSXG0vXESIEGqWLnnAiUDBdKgt7J2
	vsLqZbcI4ExeovbiRemH0P9B/5QFOJnLqKpGWSWCSrKck9B28iXL34FNMJ1NXnx7zpklRjx5MPU
	2GRnUr5gZkT6kcbG+7cA83JLMfTwhRCFnXfyvjW245g7BrJp73qe/Qc2b/UZEjLKllW/gNfx6WA
	I3NwTNA==
X-Received: by 2002:a05:6000:40e1:b0:4ef:dfb5:d65b with SMTP id ffacd0b85a97d-4effe8b93cemr28791463f8f.4.1798403469293;
        Sun, 27 Dec 2026 12:31:09 -0800 (PST)
Received: from uwuputer.fritz.box ([2001:a61:25a8:4e01:89df:a57d:564f:f507])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm35081358f8f.41.2026.12.27.12.31.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 12:31:08 -0800 (PST)
From: Artem Siryk <artemsiryk9@gmail.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu
Cc: alex@ghiti.fr,
	rppt@kernel.org,
	bjorn@kernel.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org,
	Artem Siryk <artemsiryk9@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] riscv: mm: Pre-allocate the bpf/modules PGD entries with CONFIG_EXECMEM
Date: Sun, 27 Dec 2026 21:30:39 +0100
Message-ID: <20261227203039.15575-1-artemsiryk9@gmail.com>
X-Mailer: git-send-email 2.56.0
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

The BPF JIT allocates its memory between BPF_JIT_REGION_START and
MODULES_END. pgtable_cache_init() pre-allocates the PGD entries of this
area only if CONFIG_MODULES is set. That was enough while CONFIG_BPF_JIT
depended on CONFIG_MODULES, but it no longer does.

With CONFIG_BPF_JIT=y, CONFIG_MODULES=n and Sv39, the entry can be
missing. It is then created in init_mm alone, and the process that loads
the first program faults on the new memory:

  Unable to handle kernel paging request at virtual address ffffffff78000000
  [ffffffff78000000] pgd=0000000000000000, p4d=0000000000000000, pud=0000000000000000
  epc : __memset+0x60/0xfe
  [<ffffffff803152d0>] __memset+0x60/0xfe
  [<ffffffff80067fd4>] bpf_prog_pack_alloc+0x256/0x2ba
  [<ffffffff80069456>] bpf_jit_binary_pack_alloc+0x68/0x108
  [<ffffffff8000e84a>] bpf_int_jit_compile+0x2fe/0x3d6
  Kernel panic - not syncing: Fatal exception

Check CONFIG_EXECMEM instead, which both modules and the BPF JIT select.

Found while fuzzing the BPF JIT in QEMU. The analysis, the change and this
message were drafted with an AI assistant (Claude); I reviewed them and
tested the change in QEMU. Maintainers can get a reproducer from me.

Fixes: 2c9e5d4a0082 ("bpf: remove CONFIG_BPF_JIT dependency on CONFIG_MODULES of")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Siryk <artemsiryk9@gmail.com>
---
 arch/riscv/mm/init.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 3d4b5ebd89aa..3cb354143d9d 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -1452,7 +1452,7 @@ static void __init preallocate_pgd_pages_range(unsigned long start, unsigned lon
 void __init pgtable_cache_init(void)
 {
 	preallocate_pgd_pages_range(VMALLOC_START, VMALLOC_END, "vmalloc");
-	if (IS_ENABLED(CONFIG_MODULES))
+	if (IS_ENABLED(CONFIG_EXECMEM))
 		preallocate_pgd_pages_range(MODULES_VADDR, MODULES_END, "bpf/modules");
 	if (IS_ENABLED(CONFIG_MEMORY_HOTPLUG)) {
 		preallocate_pgd_pages_range(VMEMMAP_START, VMEMMAP_END, "vmemmap");
-- 
2.56.0

