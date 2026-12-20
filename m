Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787340;
	b=uYsHAkB3APKdtAOCsWsRCRt1ApDKwHUPIoldXKr28CsArOxq8019ECK+vzRnPfwYnY+K
	 ubFvf765US2Lp8r0tH16l0+iaPN/gGbK4PeEUYfFOUjAJYmvIa1PeKL6oZ4buY7CFYQTI
	 gHK5u5tzsaM2NzuF8XSgfRLOUPaQG2f/nsGuvfNcKQ8Mna5MWJh5W8Zd1kBDbM3Qg0Sfr
	 H48dM6dKKtBCE/1Bb0tW6wGOzsCE08kx/YEKcdPfBp0ygUTpsoMOVxQCH0/ZONBni4Ye6
	 Nr7EFr+Dk/Nzxy57Na4g4MHBucgl8CqXRI0Uxj3iSIsb7l+BV2/Zgonacugn6pPcvxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+BYsrpfUU7qSIEIu3kKAsNlSpTyiDNJF+bRcWqyg8gI=;
	b=UrXEIDvpVOxrWkE3w8ksuoSiyCzQtzdmrZnftpfkhHdHcGyFm/q4qamoFI5Gyb6atgiw
	 8Dl1uNUZLGVcjCJ4wvWtLrpSUAhvtcHNuc50jb/n5O/wZYiFMDDoohruwNRdsm9X6HGbF
	 nIgBuuPHLT1J4baHNFFr+RtPGbIlWFKDjbn/vzV95u3v7is8uk7+Z2bay8BmWx/jTtpg+
	 GkdrbSaHM1Z2EzAyMp08WkyKX7Jp+NGXWzqQb4rjPEtam+vDHAyQgAmPsMzs6RqBnvCd6
	 kEIdbeaxEK47DOHg6Omb0/reWIpQG3FQ756M7izpEpSM6ToZz1AUV4Ob4NxeyuFmksg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9ctRDym;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE97606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:22:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A9ctRDym
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D73441F000D9;
	Sun, 20 Dec 2026 17:22:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797787340;
	bh=+BYsrpfUU7qSIEIu3kKAsNlSpTyiDNJF+bRcWqyg8gI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A9ctRDymx2anhb5fLi81nwi16MCeXui8jwqOxlDWsyeQI2aqH+KsN0QngPP6U4twf
	 tNmjyX9fT1tfey3i5nD6JD4qGDCziYyrfCvoS4LH200cMVVey8oSK/VyI5MvyfxDII
	 Ej6EBJd/sXxb/NEjqZq2xxf5l/ACE+3ykpAM8ZzNHEC//3i2ZcUDjnaHeRlKNbFR0p
	 G04tSCDtnILrr8WdTfnng+tAMmbCSfMo+xAG2jcop4jI+xKqZcVHikkCkSKWw5AvsO
	 v5kBshqZ057PtEzxXWCvZ5kvZBYlAhh2FKYXl60dn/Rs6ggF7XC+XjWX8w2srcwYeK
	 +2ZN+dgqfxcaw==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	sashal@kernel.org,
	stable@vger.kernel.org
Cc: n.schier@fritz.com,
	ndesaulniers@google.com,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.6] kbuild: Move clang's -Wunsequenced-volatile to W=2
Date: Sun, 20 Dec 2026 10:22:12 -0700
Message-ID: <20261220172212.3811861-1-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026122011-penalty-identify-a570@gregkh>
References: <2026122011-penalty-identify-a570@gregkh>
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
index 32cc19635634..25ba93967dee 100644
--- a/scripts/Makefile.extrawarn
+++ b/scripts/Makefile.extrawarn
@@ -188,6 +188,7 @@ KBUILD_CFLAGS += -Wno-shift-negative-value
 
 ifdef CONFIG_CC_IS_CLANG
 KBUILD_CFLAGS += -Wno-enum-enum-conversion
+KBUILD_CFLAGS += $(call cc-option,-Wno-unsequenced-volatile)
 endif
 
 ifdef CONFIG_CC_IS_CLANG

base-commit: 92d8838b168bf8ed26c1ac4cc2704287f121cb75
-- 
2.56.1

