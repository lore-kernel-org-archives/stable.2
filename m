Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787365;
	b=I5j+AajMaQ1dpyXCVVEoe7FHEvZwZksHQ89f30D10GygOntcvydUmpdIDXh+B+H+k+Fd
	 qFgoVRPXT8R+SJnPC0RDx2HrcIXz0uJWtLZ8can5FSBPT5bFKwrEogTEFCyPoWFCmCuC5
	 lKJVnTtrmVSmpAZdLEwKNcp63evXvdupcmwZedYKCtb6ovmiHNfGISsGEmaVczkqId72m
	 uwxnHu54XJXE/4cg86NxS/9kW6wSJb99FVsjXGt0WODtC2v1qgylOxvZx4xUd8E+i8UPq
	 73z0SdRTWVj9b2swE5Dh+dHvzA17icBkdbyiRLftbwKmg8Bn1JzS2z5cN6NLgcutCFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sFoBChv/CRAW9g9pAhmruhBT2HbiX4Uva8BgDXrMq8Y=;
	b=3t8QrqUeRc2IkZF7g/CH0nVhNK1Tqr264u77nsIYpjWzVRKK9HrnDXO2VsfxIm/ZPIU1
	 TJZ9TwgDbJHsDs2NWBhBpxbQBAyv8Vd0qfCZXVVqKGIWh+8U+v6ONfcMxGWZ+aPt7T13z
	 YjCdazei9pxG5DV0mdW/GKyJRJdUDBLhXTqtRFbL6+loyTTMm/PxsA15iActkpn7pjYfy
	 RMZBsguEbYNogA/tySSm/CBmEcgvtkHhjFgET7GwYw5sOytsWut+VsQye/2f8dWseE4Um
	 2Cqv/QNX3onuyIHQne1Ds+2jAxEyya2hX2IrUd5hWVD+G/kanmwhM1W/2Wnok+4i2ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juZ68YAw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAD07606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juZ68YAw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E353A1F000D9;
	Sun, 20 Dec 2026 17:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787365;
	bh=sFoBChv/CRAW9g9pAhmruhBT2HbiX4Uva8BgDXrMq8Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=juZ68YAw04u94nS6OKPcuizGNTOguN0chE5+xrf2cBTXpU1w1p5DSgDq2aVKmg0YD
	 Z3eGYDHcFXfuDOw6SHLWopr9G4gSD1nAvCkMx2wfhHtQGMu+UR8gBcqXhc5f53S7TJ
	 7JIuw/2MWZiUDovwl7W3nfS6EDVkUg/9YHBfHx0Dutgkz7Pbl6r2kzoJ7DfMEhVOKR
	 PXvBA7sDyV07coffmioq/fOKHdc/TYFKNK0OZnhv1MQD8T8ETgLN0lyyutFa5FAiQS
	 zUcQcDu1uIGRpCo/H+ACqMJF0PqXLpPwQ799uqLR5fxeOPNLc+WaFQe7yryYxnE/Go
	 LtTsKLp1NzTHw==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: n.schier@fritz.com,
	ndesaulniers@google.com,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.1] kbuild: Move clang's -Wunsequenced-volatile to W=2
Date: Sun, 20 Dec 2026 10:22:38 -0700
Message-ID: <20261220172238.3812009-1-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122012-bankable-primarily-e50b@gregkh>
References: <2026122012-bankable-primarily-e50b@gregkh>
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

commit 78630b946bdd7b6ff208d49aaab4aa1a5294620c upstream.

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
Reviewed-by: Nicolas Schier <n.schier@fritz.com>
Acked-by: Nick Desaulniers <ndesaulniers@google.com>
Link: https://patch.msgid.link/20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org
[nathan: Adjust patch for 6.1 backport of 4d8996081dd1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
 scripts/Makefile.extrawarn | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index 7d2b6910ac0a..f307bd4d0fff 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -89,9 +89,15 @@ KBUILD_CFLAGS += $(call cc-option, -Wunused-macros)
 
 KBUILD_CPPFLAGS += -DKBUILD_EXTRA_WARN2
 
-else ifdef CONFIG_CC_IS_GCC
+else
 
+ifdef CONFIG_CC_IS_GCC
 KBUILD_CFLAGS += $(call cc-disable-warning, constant-logical-operand)
+endif
+
+ifdef CONFIG_CC_IS_CLANG
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
+endif
 
 endif
 

base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.56.1

