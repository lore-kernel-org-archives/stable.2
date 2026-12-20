Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787237;
	b=x5NKlNB0E0ChbmFt0O3BBkWIiRqnMJOQX1ghIY6ggRBWtKm1gxVex5xA3t4tntbdghd2
	 O4gHr/8KBQYEWDrw+izGg/ceF7fZuWiGw2rEZdieKDaVzwsOKBJ6MX4++WwcvQCAxTIL4
	 SJ2THK4NpdkEpVtw/DQ+sf4hdb66+NxEG+UJuwb/M58fVE6JffHJZ+rt2jmOaD+pzRj0y
	 bw17CgTYBtOCimm/C8+Vg7iJNAqWEcULbJdVob13GgFMXI2DpaRIwdMZ1YFXFGb9Q88nG
	 l2xNO5lR7VxJduiSKU4DHozj+8BzLFCuDyMre1w7AP3cotUnL97Fip1VlVh8rvfdXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=f+v/5fViTa2xZpNI6DDhqFvrIpDMGM+lmBd2TXRtFps=;
	b=tZfHJoNNhq3XJ5wxtE7Yau09Y4IoFjKSMGXL8Lqxe2pFujXVT1FP5T8EwrjYEudjwPkl
	 +nLUjk4LiLqCYymoIhRuRCrA68CFF/6blvuKJaTSZRS4LND6t74JHiIpDvam8ym/MyAOK
	 WY+60c+HxBvSWb+9PDtEOUm2U7XjDw9QsZXFB5PFFWGMAi+zX2L9iBj0qBAssRYRhKRQT
	 SI+AKVqtSuzZyzyYm9IDVsLmSJVz1ZedniWbezG34BdT/kEN3+wdtnfMtXcki3pTJHfJK
	 EpDJOW9iUBHyg//P3xkeLn4axkuIP2AchCJrEz2X9CGk+TgVUwjkJOqGkOY15JtDeVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H18mVsZ4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478DF606A338
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H18mVsZ4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AA3C1F000DA;
	Sun, 20 Dec 2026 17:20:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787236;
	bh=f+v/5fViTa2xZpNI6DDhqFvrIpDMGM+lmBd2TXRtFps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H18mVsZ4Dge9B+sPwxlZb6dMFqc8Q9FL494+riNDOgKkrVdoj7hQblfPOlMdPLc8W
	 La7YYo7fKDYUt0PWceWWImpSo5lifsmWoHiDqVQ9rpJO0esuIA9WXU2KhjnzDp6zCV
	 /SSh++W2OT4ymonn1xX3ns8HMQ8fxBHVLT4Q44mPPUdGI1C8a7YUdbTE3VUk+j74Lv
	 XPfvCO0q0S/CisgteMDyCV/6C+LEPkIc5IrT4zN/lQc67q2UwaoLebtJQxERITlTBV
	 DvEFBGDSPjoBolPEB9RUSOMLMUrE8e85OsEJR6WlCyDzOxyqrNQRRqAXVSkV6wGXyV
	 9RRXb3tzxAb3w==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: n.schier@fritz.com,
	ndesaulniers@google.com,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.18] kbuild: Move clang's -Wunsequenced-volatile to W=2
Date: Sun, 20 Dec 2026 10:20:29 -0700
Message-ID: <20261220172029.3811500-1-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122009-scale-jogging-6f40@gregkh>
References: <2026122009-scale-jogging-6f40@gregkh>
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
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
 scripts/Makefile.extrawarn | 1 +
 1 file changed, 1 insertion(+)

diff --git a/scripts/Makefile.extrawarn b/scripts/Makefile.extrawarn
index d2d8b898fe80..cb2c4fbc4637 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -177,6 +177,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_GCC

base-commit: 359caa91964a05083003897172d71d822cf93e98
-- 
2.56.1

