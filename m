Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266618;
	b=EFxxNkFpKu72fMnrDCIMk6XuwlDfp48lXdtY5CL5woFgWpOpuUEr/PGL2YIZv/MsQd2a
	 zE5z1+DCZJp3cIjuH39i7YFngMpUdb+eGJnGbdFmAo0J3Rcv3tHCrHTGkp6SL4H/HsEiy
	 orvb8JqiEzUp/ShyyiLjJXIf9Je81EDnOP4XLL8MmO6J3lPDU+lzKdhSOFbp69K42kg3k
	 dIwDJa9HMkUnZTDII2cT/d2cXpUsoS6D4puE9XHsFGjB++jRcmAGC0oi4WtEa1UKbq+6X
	 4oApaw3+mNp6oznpZuuk7n+WK8M5mC9Gx3goABN0cZ+GCNIxcHO1UrPYQ+BNjP37log==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266618;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=HCl6RAyRgWKE3x4OlsnhahnighMv48Jm3Z3i34IcePI=;
	b=jzouOT8Z/6lpIdiw4P+BUroxd2DwBk+9xzdcnGKkdjYKF/tX9Edk2XFABULa6rkYk1Xz
	 CZtjGNKjNb0BMoBKNIpsOxxTpgYEzJKT2GZZbCSAPKjJFPZlb5/YvqtdbV48KVYsrJHZy
	 wLV7CELO2W7FLkXJh+xtC3sYKCy284qZmyXWyOmMqhAOqfZjpRmeH2b3OeRdioFqULdrv
	 jNihra6mfwK+TuHHqfuHHscb/kkGgrTkPM8DAzGzJT66oCDAtZrj5mSoBfunOPHEM0Agf
	 uUQb/WvxszYNrIcWZ9qLFPw5GqD0PbBiiaOG46zGGjHXoV/Wd6HEkJqOQamuPYwMOIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C645606A32C;
	Thu,  3 Dec 2026 02:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C645606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.69.66])
	by gateway (Coremail) with SMTP id _____8Bxn9F12hBrKEIlAA--.38267S3;
	Thu, 03 Dec 2026 10:56:53 +0800 (CST)
Received: from kernelserver (unknown [223.64.69.66])
	by front1 (Coremail) with SMTP id qMiowJAx3c5x2hBrNe44AA--.46350S2;
	Thu, 03 Dec 2026 10:56:51 +0800 (CST)
From: Huacai Chen <chenhuacai@loongson.cn>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: loongarch@lists.linux.dev,
	Xuefeng Li <lixuefeng@loongson.cn>,
	Guo Ren <guoren@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	Jiaxun Yang <jiaxun.yang@flygoat.com>,
	linux-kernel@vger.kernel.org,
	Huacai Chen <chenhuacai@loongson.cn>,
	stable@vger.kernel.org
Subject: [PATCH] LoongArch: Detect WriteCombine (WUC) instead of config
Date: Thu,  3 Dec 2026 10:56:41 +0800
Message-ID: <20261203025641.2002830-1-chenhuacai@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJAx3c5x2hBrNe44AA--.46350S2
X-CM-SenderInfo: hfkh0x5xdftxo6or00hjvr0hdfq/
X-Coremail-Antispam: 1Uk129KBj93XoWxXF48Cw1rZF1rZr1DJw15KFX_yoW5uFy3pF
	9xZrn7JrW8GFn7JrWqq34kur1UXa97G342qa1jka48CF47ZryUZr1vqr9xXFyjq395JFy0
	grn3Gw12qa1UA3XCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkjb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_
	Gr0_Gr1UM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12xvs2x26I8E6xACxx1l5I
	8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17McIj6I8E87Iv67AK
	xVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l42xK82IYc2Ij64
	vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8G
	jcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2I
	x0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK
	8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I
	0E14v26r1j6r4UYxBIdaVFxhVjvjDU0xZFpf9x07j1WlkUUUUU=

PCIe host controller from Loongson-3B6000/3C6000 and newer revisions
of LS7A2000 supports WriteCombine (WUC) now. So detect it via IOCSR
dynamically instead of configure it statically. However you can still
override the detection result via writecombine=on/off boot parameter.

Cc: stable@vger.kernel.org
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
---
 arch/loongarch/Kconfig                 | 16 ----------------
 arch/loongarch/include/asm/loongarch.h |  1 +
 arch/loongarch/kernel/env.c            |  5 +++++
 arch/loongarch/kernel/setup.c          |  7 +------
 4 files changed, 7 insertions(+), 22 deletions(-)

diff --git a/arch/loongarch/Kconfig b/arch/loongarch/Kconfig
index b5ed4881d3c0..33ece05f1968 100644
--- a/arch/loongarch/Kconfig
+++ b/arch/loongarch/Kconfig
@@ -586,22 +586,6 @@ config ARCH_IOREMAP
 	  protection support. However, you can enable LoongArch DMW-based
 	  ioremap() for better performance.
 
-config ARCH_WRITECOMBINE
-	bool "Enable WriteCombine (WUC) for ioremap()"
-	help
-	  LoongArch maintains cache coherency in hardware, but when paired
-	  with LS7A chipsets the WUC attribute (Weak-ordered UnCached, which
-	  is similar to WriteCombine) is out of the scope of cache coherency
-	  machanism for PCIe devices (this is a PCIe protocol violation, which
-	  may be fixed in newer chipsets).
-
-	  This means WUC can only used for write-only memory regions now, so
-	  this option is disabled by default, making WUC silently fallback to
-	  SUC for ioremap(). You can enable this option if the kernel is ensured
-	  to run on hardware without this bug.
-
-	  You can override this setting via writecombine=on/off boot parameter.
-
 config ARCH_STRICT_ALIGN
 	bool "Enable -mstrict-align to prevent unaligned accesses" if EXPERT
 	default y
diff --git a/arch/loongarch/include/asm/loongarch.h b/arch/loongarch/include/asm/loongarch.h
index b26d0e1b2634..32e5e7a66702 100644
--- a/arch/loongarch/include/asm/loongarch.h
+++ b/arch/loongarch/include/asm/loongarch.h
@@ -1189,6 +1189,7 @@
 #define  IOCSRF_VM			BIT_ULL(11)
 #define  IOCSRF_AVEC			BIT_ULL(15)
 #define  IOCSRF_REDIRECT		BIT_ULL(16)
+#define  IOCSRF_WUC			BIT_ULL(17)
 
 #define LOONGARCH_IOCSR_VENDOR		0x10
 
diff --git a/arch/loongarch/kernel/env.c b/arch/loongarch/kernel/env.c
index c529a14deb18..c1f114cc8faa 100644
--- a/arch/loongarch/kernel/env.c
+++ b/arch/loongarch/kernel/env.c
@@ -32,6 +32,11 @@ void __init init_environ(void)
 	early_memunmap(cmdline, COMMAND_LINE_SIZE);
 
 	efi_system_table = fw_arg2;
+
+	if (cpu_has_iocsr) {
+		wc_enabled = iocsr_read32(LOONGARCH_IOCSR_FEATURES) & IOCSRF_WUC;
+		pr_info("Hardware WriteCombine detection: %s\n", wc_enabled ? "on" : "off");
+	}
 }
 
 static int __init init_cpu_fullname(void)
diff --git a/arch/loongarch/kernel/setup.c b/arch/loongarch/kernel/setup.c
index f66f5b6229cc..baa40121de3b 100644
--- a/arch/loongarch/kernel/setup.c
+++ b/arch/loongarch/kernel/setup.c
@@ -165,12 +165,7 @@ static void __init smbios_parse(void)
 	dmi_walk(find_tokens, NULL);
 }
 
-#ifdef CONFIG_ARCH_WRITECOMBINE
-bool wc_enabled = true;
-#else
-bool wc_enabled = false;
-#endif
-
+bool wc_enabled;
 EXPORT_SYMBOL(wc_enabled);
 
 static int __init setup_writecombine(char *p)
-- 
2.52.0

