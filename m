Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487569;
	b=InlZy3F6FtsfPuxHH5TTkOlBSQAa+Y/Ez+q+MlY7d1nEz/t3yVgMBhYHtFymVfybbMkT
	 Jr1wHc+s8SRyappK1Vz3wuwFP6Vti7gsndgJ7coBdGAxAWdJKe2IwIwbXgRMG3bIokojb
	 F2NL/IE9T1dgQ7b8wwOUOoPQRwiKAepdP9/MXIYhlfCapCB9c/Evft0Vw/N6HAZubWtqT
	 g1Q6koPjib9Tx7CLrDimExULkVGozI5b2M8JmZMBcMrFfiwl1nr2d5Sju/Cx3unzfgTKS
	 HY6HFvaTd4DC7aDGlaC/Eu9p7aIehOzgYwddeqWFXJ7EMeT8R7rrNua2L5k1eVrXrzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPipnLDKAgGntYKSaoKcGrGUItfuAafhKiSW87p9OjA=;
	b=2biV3datVUZTbrkEPPBDxNM/UICJeToaDg9yIQbLfq7ZL6Fxy/WQOJU3ilRYok0jX6Zl
	 fVAYjN1tv+egEfDaJl8Hhn/7tLYZDK4ukeRBenBzr8iymLZIWLy6sWRTYgQGZz8WKya/u
	 quHgsue8Srjm1MQ1IXPFxs2zn0HpnOTeVdCRxp4W/JMRaHg/pxZ3Yc1lllKDxT5uvi4lT
	 ATl6CuAV8M5qRCsdc+6e2rVa6D959S08LpatV3z2CVnSnV1IykgtumdwprMet+Kqh3KIs
	 ZPF7VtsBbZUG1DB3yw7TFP25ZF7fWh6tElrofcnGo74kNf7/tbq1hRr99A7IOeeCFBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhpwtRzA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5298C606A31F;
	Mon, 28 Dec 2026 19:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MhpwtRzA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32C91F000DA;
	Mon, 28 Dec 2026 19:52:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487569;
	bh=LPipnLDKAgGntYKSaoKcGrGUItfuAafhKiSW87p9OjA=;
	h=From:To:Cc:Subject:Date;
	b=MhpwtRzAZb+YpOoF+rjnpo/ZA5ATXxEkWtohfxMLPU2zPWtGrzl4z3SJZZcvvjZ0K
	 SWKDHGm3hl11qb7an74qAXXi/qpS2keUgQLucbjd5WQSxXRsJ8dzW4tg9nQrh2mgYN
	 XdWZgi/0uys+5LXnkUAzhH01C8Fh4LzWyCZ9i4uMTdF8s4iugABbl/s0GFh5a+CkY8
	 Mcs1Xg8qyHT7lUNjKo4OqZmpbjirdKTrmE/F0JK6HMmTilqsVM3tk9hkt8qvYeM4Zd
	 a0J0VbYgcksmmPJ6Fg0WYuV0QvMSzkAHh+L3qlJA+wF5FEiVA1/7KJUs18ToU9AcSN
	 Wqt2Q3AovE8yw==
From: Eric Biggers <ebiggers@kernel.org>
To: linux-riscv@lists.infradead.org,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>,
	llvm@lists.linux.dev,
	Zongmin Zhou <zhouzongmin@kylinos.cn>,
	Eric Biggers <ebiggers@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] riscv: Pass -fno-jump-tables to pre-MMU code
Date: Mon, 28 Dec 2026 11:52:01 -0800
Message-ID: <20261228195201.833518-1-ebiggers@kernel.org>
X-Mailer: git-send-email 2.98.0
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

Pre-MMU code runs before virtual memory is enabled, so it is built with
-fno-pie and -mcmodel=medany to avoid GOT accesses and absolute
addresses.  However, even with -mcmodel=medany, Clang still emits jump
tables in .rodata with absolute virtual addresses in non-PIE code.

On 32-bit RISC-V kernels built with Clang, this breaks boot when
CONFIG_RISCV_ALTERNATIVE_EARLY is enabled.  In __sbi_base_ecall(), Clang
folds the success check and the sbi_err_map_linux_errno() switch into a
jump table.  During apply_early_boot_alternatives(), __sbi_base_ecall()
loads a virtual address from that table and jumps to it with the MMU
still off, hanging boot.  Commit 298510bbc7c3 ("riscv: errata: select
RISCV_ALTERNATIVE_EARLY for THEAD GHOSTWRITE") exposed this on RV32.

Pass -fno-jump-tables to the pre-MMU compilation units so the compiler
emits PC-relative branches instead of jump tables.  Also document this
requirement in Documentation/arch/riscv/boot.rst.

Fixes: 1ff95eb2bebd ("riscv: Fix RISCV_ALTERNATIVE_EARLY")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Biggers <ebiggers@kernel.org>
---
 Documentation/arch/riscv/boot.rst | 3 +++
 arch/riscv/errata/Makefile        | 1 +
 arch/riscv/kernel/Makefile        | 6 +++---
 arch/riscv/mm/Makefile            | 2 +-
 4 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/Documentation/arch/riscv/boot.rst b/Documentation/arch/riscv/boot.rst
index 6077b587a842e..5ed6cc2faa675 100644
--- a/Documentation/arch/riscv/boot.rst
+++ b/Documentation/arch/riscv/boot.rst
@@ -161,6 +161,9 @@ That code must be very carefully compiled as:
   is only relocated virtually.
 - ``-mcmodel=medany``: Any access to a global symbol must be PC-relative to
   avoid any relocations to happen before the MMU is setup.
+- ``-fno-jump-tables``: Jump tables generated for switch statements in non-PIE
+  code can contain absolute virtual addresses, which cannot be used before the
+  MMU is enabled.
 - *all* instrumentation must also be disabled (that includes KASAN, ftrace and
   others).
 
diff --git a/arch/riscv/errata/Makefile b/arch/riscv/errata/Makefile
index 02a7a3335b1d5..fc77d473dbd38 100644
--- a/arch/riscv/errata/Makefile
+++ b/arch/riscv/errata/Makefile
@@ -7,6 +7,7 @@ KBUILD_CFLAGS += -fno-pie -mcmodel=medany
 endif
 
 ifdef CONFIG_RISCV_ALTERNATIVE_EARLY
+KBUILD_CFLAGS += -fno-jump-tables
 ifdef CONFIG_FORTIFY_SOURCE
 KBUILD_CFLAGS += -D__NO_FORTIFY
 endif
diff --git a/arch/riscv/kernel/Makefile b/arch/riscv/kernel/Makefile
index f54c336bf547c..9a7ae9c77ab4b 100644
--- a/arch/riscv/kernel/Makefile
+++ b/arch/riscv/kernel/Makefile
@@ -12,9 +12,9 @@ endif
 
 # cmodel=medany and notrace when patching early
 ifdef CONFIG_RISCV_ALTERNATIVE_EARLY
-CFLAGS_alternative.o := -mcmodel=medany
-CFLAGS_cpufeature.o := -mcmodel=medany
-CFLAGS_sbi_ecall.o := -mcmodel=medany
+CFLAGS_alternative.o := -mcmodel=medany -fno-jump-tables
+CFLAGS_cpufeature.o := -mcmodel=medany -fno-jump-tables
+CFLAGS_sbi_ecall.o := -mcmodel=medany -fno-jump-tables
 ifdef CONFIG_FTRACE
 CFLAGS_REMOVE_alternative.o = $(CC_FLAGS_FTRACE)
 CFLAGS_REMOVE_cpufeature.o = $(CC_FLAGS_FTRACE)
diff --git a/arch/riscv/mm/Makefile b/arch/riscv/mm/Makefile
index b916a68d324ad..89a4865e178fb 100644
--- a/arch/riscv/mm/Makefile
+++ b/arch/riscv/mm/Makefile
@@ -1,6 +1,6 @@
 # SPDX-License-Identifier: GPL-2.0-only
 
-CFLAGS_init.o := -mcmodel=medany
+CFLAGS_init.o := -mcmodel=medany -fno-jump-tables
 ifdef CONFIG_RELOCATABLE
 CFLAGS_init.o += -fno-pie
 endif

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.98.0

