Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798542886;
	b=hPpoMH7QvRsdewGRsR8ELxI/NIAFZPwzeQSdr6LlY/2cZzeAlqTtowVp096fp4BuwubN
	 XXossOFsN/Kenw91GoM3fpkTBg5cVB9BkxRcV7ZtpJCb7L/SV6AWl/W/EXvtcctQ7Sgro
	 u+gO+VSttO6M+9O5b1x1KW0/kgXN+RLbSoMa9OXnSpYaLe+WZHADLVAaxSDq5QRpq1F4p
	 EWNt+fC3Z8uyEp9+w0+ogY0DQVvJVit8Ue+6hZzRNAWcspgkXZkH0tZUlHwVypZY1c9ra
	 js4s5E99aKrBURHFeDndJRU+v5VcN4myVeoJHE3vuV85bLsL3IEZ9D1CBzGUSH1bvXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798542886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
	b=0u5J6tExpQtZZvQDENYsgQGaPAK/jVf5HHkRE20YlFWF581W7XnF/a74DBsT8hgR1CUl
	 mPv1uLMgB+8T11h58wB7waNSb0GVuH47bJuaKxaxjG47JOZHVhWX8la3QwZh10yYKPkLv
	 zZzYn4IKB+ldXy+VKN9aWg0167T4Yp6C3aF7Uawdhdo+eD/paTFm8gspSPfDa0QU1s/a3
	 jeOPfyrLUbBD5fwvLIciqa3gDuLuPy5U//GLXdtjiLZD5tHR9cROiiLsoS8JfGYseb5uE
	 ndf92OoK4e3XA+rdZLt0ieG45odyJpGuHSX1x2tO+THT2pbB4iNVO5Vkm8DpKsh+ddw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuwQM+wX;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C63606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 11:14:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C63606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fuwQM+wX
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7607efdb3so54203375ad.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 03:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798542885; x=1799147685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=fuwQM+wXyM7eg/onakPJD6O98uGUaP7PC7GTqSU/6F+58B5fm2u0474v4Cufrtfilv
         lW0AI33Z4t5yn+Hc3GypgHsYRx+Cg58SBV2aRzW6Gq2ylgoQ/Lq0/l5jbrrotAnVlCXY
         g4D72QtUbACFNj+x3wCEHa7eto2GqAl+K7KVvsZLFQq/DIvyErOLOQGI703FztN6H+UF
         OvMuKqulgPSY/Leoee8YXGPxmhwaPHmbD3Vs4S9t1ifNrwuC/bGGRM5NJJFMBZrWh0j7
         fcIaT0Qz+lQYycxbAcvQint3hXpAqcTJXvB7ghGw2KZ5fAcIM1qB91dn0Kqh7a5ZzeWP
         X9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798542885; x=1799147685;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9SiJjYwpEHTxJKGyIg8GR/IYkZm8BBdbQyZ9i/QUys=;
        b=QspBYztNavENgeF6Jo4Baf0h2JdTfI/zg65ClDwL5dYwMzivI39c3+gT1pLTjWhl9E
         cVsOM9h41xSvJlwbVQSmKIahyuA2ofdMZLcjs50xYAu9bsbWYs+xZMJEPsUOXMnZR9O8
         zKikM23QexMUCvnU1P+jIC3ndVPRTuSO/IK+fRur9mnMhhza6blYp5QuiefMM1ngq1E2
         by63MEdqtUuOkSPU9vwt+CLAAaHLiP48b2BcrWc4+jiTrJNjDXuQOe/TN425yUSM1ZAj
         DZBvjeGtmqeuB2Xs0Aaz1WNnFHk2+2E6hS11A5XXhWppBVZ6zQDlZkyKirv0mm+DNNO1
         rbBw==
X-Forwarded-Encrypted: i=1; AL+hErHdvDxH70q/ZUgmbu3uqLZ3NE1gQFGoqvN9to5SQAIccnK3bjpU14mRukhq5dUIqdCJIRW8PG0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpxxxVL5+RAZNnjuCFt6+hSwd5kl0jfZ8/98UicCuRjGJ0OCYp
	bNNMS4AzMAsMHDlaLMg52rFWl3ekmxuzgQNnIebE1MpAvo1f5j2nDe2q
X-Gm-Gg: AZFdTZc1BnPzIZgR/pUP27hUwgPEO7P+FA+wvlRBLDscDKgqumk2aKZJu3IbADjHCiJ
	QWCCixkVEwdffNGIauJ8vytN7ZTWHtyb+icurBA/yPo4NyiklY1nGL11gYKB9eWfQoCwqlWDgdu
	dsblZSNwLhgrtEMBo4iJ4+B/85TGQG7lA5RFeNTGeSMCB4mL2MLp0yPtzZzVQQwvN3yAMZcKkgh
	Ft7nAluhkyQrhJ1K0L8FmGD5NhxtCJx915n6+8LqN2HlZsXxTTc10bVREZgqhEaSyxA4ksT1VHu
	nr5L9kEX+j5D6vEbRJBpHIEECz+6gx6i+ym458JCkf/b0isHuy5WCBkmP8RhNqKjTk9c8+1vhHy
	NSxjl3t4q/mnRVLzO/tWXy/HGpoMLeGrzuDNtNKw6WpcVvJ1b2/JLG2jhzATgd/f0jwpSKQLfOl
	bIJuCCqu+VL0KD6J2r11bQPpUZNVyoHs1Nqn3mAHQGa9zuiG7wjrYhRLwJAiBokbgNPWtHoW/Tu
	9oZ9bWxgim5ppJqr1a7qmZKSpMmWBXfiskOAin+dWvHVdcVY3bnFM4oOmeP9dZ0D831VVvPiHsm
	G4PZHtpKAk55S6FFwOReqYt7Z7AQt1BI1XOG0VhjnrqZu9k8aTf+LzU2cQx173fr
X-Received: by 2002:a17:902:d987:b0:2f5:4aae:126e with SMTP id d9443c01a7336-2f7e33c77efmr89570005ad.32.1798542885018;
        Tue, 29 Dec 2026 03:14:45 -0800 (PST)
Received: from Lty-Desktop.localdomain ([114.245.32.185])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c6e22920sm86716675ad.22.2026.12.29.03.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 03:14:44 -0800 (PST)
From: Tianyu Li <lty2wxm@gmail.com>
To: Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	Naveen N Rao <naveen@kernel.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	davem@davemloft.net,
	Mike Rapoport <rppt@kernel.org>,
	Luis Chamberlain <mcgrof@kernel.org>,
	linux-riscv@lists.infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] riscv: kprobes: call set_memory_rox() for kprobe insn page
Date: Tue, 29 Dec 2026 19:14:41 +0800
Message-ID: <20261229111441.7479-1-lty2wxm@gmail.com>
X-Mailer: git-send-email 2.53.0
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

On RISC-V, commit 4d7b321a9ce0 ("riscv: extend execmem_params for
generated code allocations") dropped the arch-specific alloc_insn_page()
and relies on the generic execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE).

When CONFIG_STRICT_MODULE_RWX is enabled, EXECMEM_KPROBES allocates a
vmalloc page with PAGE_KERNEL_READ_EXEC, but __vmalloc_node_range() only
sets permissions on the vmalloc mapping and does not update the linear
mapping alias of the underlying physical page. On riscv64 (7.4-rc6),
registering a kprobe using an XOL slot (e.g. vfs_read+0x10) adds a 4K
RX vmalloc PTE in /sys/kernel/debug/kernel_page_tables while leaving the
corresponding linear mapping entry untouched and writable (RW).

This leaves a writable direct-map alias to an executable kprobe
instruction page, breaking W^X enforcement. arm64 fixed the same issue
in commit 195a1b7d8388 ("arm64: kprobes: call set_memory_rox() for
kprobe page") and commit 0ec364c0c95f ("arm64: kprobes: check the return
value of set_memory_rox()").

Override alloc_insn_page() on CONFIG_MMU to call set_memory_rox() when
CONFIG_STRICT_MODULE_RWX is enabled, preserving the behavior of
commit bdc46e507b59 ("riscv: mm: make EXECMEM_KPROBES writable without
CONFIG_STRICT_MODULE_RWX") when CONFIG_STRICT_MODULE_RWX is disabled, so
that __set_memory() splits and updates the linear mapping alias
accordingly. Check the return value of set_memory_rox() and free the
page on failure.

Fixes: 4d7b321a9ce0 ("riscv: extend execmem_params for generated code allocations")
Cc: stable@vger.kernel.org
Signed-off-by: Tianyu Li <lty2wxm@gmail.com>
---
 arch/riscv/kernel/probes/kprobes.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/riscv/kernel/probes/kprobes.c b/arch/riscv/kernel/probes/kprobes.c
index 9e2afabf94e8..27d448d46409 100644
--- a/arch/riscv/kernel/probes/kprobes.c
+++ b/arch/riscv/kernel/probes/kprobes.c
@@ -2,7 +2,9 @@
 
 #define pr_fmt(fmt) "kprobes: " fmt
 
+#include <linux/execmem.h>
 #include <linux/kprobes.h>
+#include <linux/set_memory.h>
 #include <linux/extable.h>
 #include <linux/slab.h>
 #include <linux/stop_machine.h>
@@ -19,6 +21,23 @@
 DEFINE_PER_CPU(struct kprobe *, current_kprobe) = NULL;
 DEFINE_PER_CPU(struct kprobe_ctlblk, kprobe_ctlblk);
 
+#ifdef CONFIG_MMU
+void *alloc_insn_page(void)
+{
+	void *addr;
+
+	addr = execmem_alloc(EXECMEM_KPROBES, PAGE_SIZE);
+	if (!addr)
+		return NULL;
+	if (IS_ENABLED(CONFIG_STRICT_MODULE_RWX) &&
+	    set_memory_rox((unsigned long)addr, 1)) {
+		execmem_free(addr);
+		return NULL;
+	}
+	return addr;
+}
+#endif
+
 static void __kprobes
 post_kprobe_handler(struct kprobe *, struct kprobe_ctlblk *, struct pt_regs *);
 
-- 
2.53.0

