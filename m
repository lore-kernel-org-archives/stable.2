Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550565;
	b=ld5KK4XKpbz15/6jtkAZA1EGOR4XNbIVEiSDK42lNMI3WPWD/ro55blho/V3UW8Nfo5f
	 ueu6YTd9GyNkj/JkunUe+M3WvDwH3MDJgroSQE3MUSdxiPH/7Ed6jZF4TiE1yBv5qxBBH
	 sa/0YFgdZV/rBCZz710EUlT//bLX2L2Qa+iZcVD87ZmlXqnR/G32OWwjRTy3EYvNFsNvl
	 TQe3JxTbM0eDlwBcIdkWwu10ofCeeaQz3GFjyzNOE7MrYebZ+8FbyefeqkVyx6Il1uvWV
	 +JI6ZyIBG2XkQL8/AFva1v9xikg6O4GDa8pkptCBBAdTkYzcYs2tmr7yvUGHEfUKoqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550565;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4Q9pocTpdEE4XcCbN/BpLtjAKaZBlvUzhNjxvwlXSoM=;
	b=rDPxotYaGID39Daj3gVb5P7igKeWon06UCx+GrVvkbbLuMvPuYv3Cqc1w+6R6vDlnq06
	 fh6Kflce/77lVQQ+ZLZBZsuZtDkg3/S8SQ3zOoC5MeINuoPa728dku/qIoZafis3sRb6n
	 anF8960GXWIHhnAlIvTGEuzOTsWypxT5L7AxctIfNH58YLpi/H5ipUjYU5Fqu/CqePdUq
	 xywbnaPGz+IqrDwhjXIR1Bbwq5/K++/TNtR2DWpm+eXO+zG5dxCLZpbNthaHZQ5S0oOOH
	 Q2ib2pbckjvSFMj6X+BoEq9T7RBhuiMlnmfiRP/d1SWwxGXnYy54P10T+6b79nIPrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIGr6XDg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADFD606A31D;
	Thu, 17 Dec 2026 23:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIGr6XDg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772DA1F000D9;
	Thu, 17 Dec 2026 23:36:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550565;
	bh=4Q9pocTpdEE4XcCbN/BpLtjAKaZBlvUzhNjxvwlXSoM=;
	h=From:Date:Subject:To:Cc;
	b=GIGr6XDgsHIFn/VxE6AXPQ0IDJrKnSaQ9dgSR14OxWukt725wAwqC1nPeVDamTGWL
	 HEFb/0HV58aZwe2nH6ReoLz+/eIx8qm6kd56ggCf8+1bVgxL5jzWv0AyMAaQQdZJP6
	 jYfOie5fFhysHol3UKsSxDqAPZ6HPGz5YaAaQvNLYOEXi5hoF//kQLLjJmzwT1NJF+
	 PdUBuUf4bNkNUjVvWvxNOB30HE4j3Qxl9ECuqHB+efhNbDqksgS/CCxt/+Or6wcG3a
	 gwrZCZS/d1UnKxh4hNeUpkPynrIEPdQ4Db9hVwqKT5aspGi1gHqJJ/ncO6rqDBYuGb
	 zFe+xUP7OlPWg==
From: Nathan Chancellor <nathan@kernel.org>
Date: Thu, 17 Dec 2026 16:35:46 -0700
Subject: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXMTQrCMBAG0KuUWRswgdbiVcRFfr7oaEg10xSh9
 O6munybt5KgMITO3UoFCwtPuUEfOvJ3m29QHJrJHM2gjT6pp6ucgqpZ8K7IHkEtU7IzJygHjL6
 PdjQuUhteBZE/v/1y/Vuqe8DPe0nb9gXrQ9e+fwAAAA==
X-Change-ID: 20261217-kbuild-unsequenced-volatile-bee8c5fa82bf
To: Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3923; i=nathan@kernel.org;
 h=from:subject:message-id; bh=U6xDvf4PEDeQyzWHqwqWajFimK6ziWRVv5958vcrPtU=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNkqhdfDg/tMsj80z7ycU/KXTe+jfpuqJCdn/+NtHJlKF
 65HP1jXUcrCIMbFICumyFL9WPW4oeGcs4w3Tk2CmcPKBDKEgYtTACbyZg7D/2LdtCs2umsN116c
 UF//YGaMrdBl7bvZpQ+KyqeLcpZfK2D4H7p2/6/MkIW90h/iIk/kKLb/PN2ksUBakkdJpV9QI4K
 bBQA=
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

Clang recently added -Wunsequenced-volatile [1][2], a sub-warning of
-Wunsequenced, to warn when accessing a volatile object multiple times
unsequenced, which is undefined behavior per C11 5.1.2.3.p2 and 6.5.p2.

The side effects in an initializer list are indeterminately sequenced
relative to each other (C11 6.7.9p23), not unsequenced, resulting in a
bogus warning in kernel/sched/topology.c.

  In file included from kernel/sched/build_utility.c:86:
  kernel/sched/topology.c:2008:29: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced-volatile]
   1998 |                 .last_balance           = jiffies,
        |                                           ~~~~~~~
   1999 |                 .balance_interval       = sd_weight,
   2000 |
   2001 |                 /* 50% success rate */
   2002 |                 .newidle_call           = 512,
   2003 |                 .newidle_success        = 256,
   2004 |                 .newidle_ratio          = 512,
   2005 |                 .newidle_stamp          = now,
   2006 |
   2007 |                 .max_newidle_lb_cost    = 0,
   2008 |                 .last_decay_max_lb_cost = jiffies,
        |                                           ^

There is a proposed fix on the LLVM side [3] but there is no guarantee
it is accepted or applied in a timely manner. This warning appears in
every clang build because build_utility.c always includes topology.c and
is built unconditionally, breaking the build with CONFIG_WERROR=y / W=e
(such as with x86_64_defconfig).

Most of the other instances of -Wunsequenced-volatile found in tree
involve jiffies, which is marked volatile merely to avoid coalescing
loads, not because it has other side effects. Those instances were
generally in old code, so while they may be pointing out undefined
behavior on paper, they do not appear to be problems in practice.

Move -Wunsequenced-volatile to W=2. While it does not happen all that
often, many developers and maintainers uses W=1, so they'd continue to
see this bogus warning. If this warning is fixed not to warn like above,
this could be re-enabled to see how frequently these warnings happen in
new development.

Cc: stable@vger.kernel.org
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Link: https://github.com/llvm/llvm-project/commit/46512279b688d3db7fbda7e97420b9a398d1333 [2]
Link: https://github.com/llvm/llvm-project/pull/248346 [3]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
I plan to pick this up via kbuild-fixes.
---
 scripts/Kconfig.toolchain | 3 +++
 scripts/Makefile.warn     | 1 +
 2 files changed, 4 insertions(+)

diff --git a/scripts/Kconfig.toolchain b/scripts/Kconfig.toolchain
index 1d68075f0469..dfd76b05b6bb 100644
--- a/scripts/Kconfig.toolchain
+++ b/scripts/Kconfig.toolchain
@@ -236,6 +236,9 @@ config CC_OPT_WNO_STRINGOP_TRUNCATION
 config CC_OPT_WNO_CONSTANT_LOGICAL_OPERAND
 	def_string "$(cc-option-str,-Wno-constant-logical-operand)"
 
+config CC_OPT_WNO_UNSEQUENCED_VOLATILE
+	def_string "$(cc-option-str,-Wno-unsequenced-volatile)"
+
 config CC_HAS_COUNTED_BY
 	bool
 	# clang needs to be at least 20.1.0 to avoid potential crashes
diff --git a/scripts/Makefile.warn b/scripts/Makefile.warn
index 03b677bdbb0a..9eb18983c7fb 100644
--- a/scripts/Makefile.warn
+++ b/scripts/Makefile.warn
@@ -163,6 +163,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(CONFIG_CC_OPT_WNO_UNSEQUENCED_VOLATILE)
 endif
 
 ifdef CONFIG_CC_IS_GCC

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261217-kbuild-unsequenced-volatile-bee8c5fa82bf

Best regards,
--  
Cheers,
Nathan

