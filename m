Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234454;
	b=jOmtz/RtYpNh/Oqc7J9xWIN+5fgxTF0nUkDjpepjQmR1jCWyKSKUbUolz506J9j81ZCy
	 hVCwPxyrmF1GQ5sZCj4WxZjTbuBu79ezNfmcd7UjiZNUPHq1hQiGCrDxqTqBnLkUprYd2
	 X4hziHsOYnJpTIT/0k70DWgXbxuT7JN07z5F7LL4E3o4BZEtJbNXYZyUSCMkxWBFzNF4m
	 cRhQkagxEpaROWvqI8RxKnrsVkoRaywp8NDzWqcKEqv0eOaqGzIfY/yfsL1vBs0tsENoK
	 ZTIzpQ7ensKtIPW6jBLafjfFmQccW9J4ymam3s3a+pJpiDOWHI8KG7KFPUueLo/tQUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234454;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3XCVE4slMsQloIfT86al4QYWysFN6nwxyKCNHh+ikBM=;
	b=o04y5YKS8gStJEGPsszL76mIJz73qt4KRAkV9gJu2c44ijhccVudLoujzDk6PV5DLjdq
	 C0e1oWcCk+ICdUrat15z2K7HMIIxRFPjs9JEhTe3AcchF6pQUDb+/ceKHATp9su/i753Z
	 oTFm7a9W07CrenSCvs6CVotagdlDWdh3RAEnr2JlY21xSOhhMvZ326xbc+XrmA2yFFEOg
	 tckjwtw9i2LmiYPb93jhYgeIvTN21ng11TB9u82GgXdNmOuaERnX3HtliXO9SJTfF4Er4
	 nr5nfAmHG0LUYUVxJpGlb8wL/GFntUbP7a14L/qVG1Br08ibOzyYDqKeeflgJiRtBnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKBcOIk1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 699B1606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 18:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mKBcOIk1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E66EF1F00893;
	Wed,  2 Dec 2026 18:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796234454;
	bh=3XCVE4slMsQloIfT86al4QYWysFN6nwxyKCNHh+ikBM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mKBcOIk1gXRjK5mY7+dGMKM7Kchvzh/VclMENfxDBhcXKxYVU6ZAsW8Xt66rTMm6L
	 I/3pxECl+vsXJLlE9syCWfbA8Oe3+VpuUSD1HC05oaKn0YVTEmk86kdYOlR6qnNQBe
	 2XYEVJNqroyoTbuRDJo1u+CkIBtMH5UUqbBLtlIKu7S57UPsSQe9SjesbfwDDjJNOc
	 R1fDeh8HxF71EOFU57GvF8XacU7oYEXNSU+ahtRNe9q4Gg+V8TT1+wKIC3lTlqlm+7
	 U94P5JVRW8dm6+cTSRZ/SiBpwiUX13+gsoZ/q46u+ytIi4wFAHun40rQbUJqd1Gyz9
	 MmcfCmXtUbVGw==
From: Nathan Chancellor <nathan@kernel.org>
To: gregkh@linuxfoundation.org,
	stable@vger.kernel.org
Cc: jfern@kernel.org,
	Nathan Chancellor <nathan@kernel.org>
Subject: [PATCH 6.12.y and older] rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
Date: Wed,  2 Dec 2026 11:00:24 -0700
Message-ID: <20261202180024.2963395-1-nathan@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026120227-epilogue-disclose-b763@gregkh>
References: <2026120227-epilogue-disclose-b763@gregkh>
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

commit c3f98ff6309a29979e1867bc3c9d4172755ca122 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in show_rcu_nocb_state(),
which can break the build with CONFIG_WERROR=y / W=e:

  In file included from kernel/rcu/tree.c:5123:
  kernel/rcu/tree_nocb.h:1651:3: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
   1650 |                 jiffies - rdp->nocb_bypass_first,
        |                 ~~~~~~~
   1651 |                 jiffies - rdp->nocb_nobypass_last,
        |                 ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.2.2.10/12, the evaluation of arguments in a
function call is indeterminately sequenced, meaning any side effects in
the arguments are unsequenced.

Add a local variable to hold the value of jiffies before the function
call so that there are no unsequenced side effects, clearing up the
warning.

Cc: stable@vger.kernel.org
Fixes: f7a81b12d6af ("rcu/nocb: Print no-CBs diagnostics when rcutorture writer unduly delayed")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2192
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Joel Fernandes <jfern@kernel.org>
Signed-off-by: Joel Fernandes <jfern@kernel.org>
[nathan: Fix conflicts]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
 kernel/rcu/tree_nocb.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/tree_nocb.h b/kernel/rcu/tree_nocb.h
index e11ca88677bb..3d184bbd13ef 100644
--- a/kernel/rcu/tree_nocb.h
+++ b/kernel/rcu/tree_nocb.h
@@ -1538,6 +1538,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 	struct rcu_segcblist *rsclp = &rdp->cblist;
 	bool waslocked;
 	bool wassleep;
+	unsigned long j;
 
 	if (rdp->nocb_gp_rdp == rdp)
 		show_rcu_nocb_gp_state(rdp);
@@ -1549,6 +1550,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 
 	sprintf(bufw, "%ld", rsclp->gp_seq[RCU_WAIT_TAIL]);
 	sprintf(bufr, "%ld", rsclp->gp_seq[RCU_NEXT_READY_TAIL]);
+	j = jiffies;
 	pr_info("   CB %d^%d->%d %c%c%c%c%c F%ld L%ld C%d %c%c%s%c%s%c%c q%ld %c CPU %d%s\n",
 		rdp->cpu, rdp->nocb_gp_rdp->cpu,
 		nocb_next_rdp ? nocb_next_rdp->cpu : -1,
@@ -1557,8 +1559,8 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 		"lL"[raw_spin_is_locked(&rdp->nocb_lock)],
 		"sS"[!!rdp->nocb_cb_sleep],
 		".W"[swait_active(&rdp->nocb_cb_wq)],
-		jiffies - rdp->nocb_bypass_first,
-		jiffies - rdp->nocb_nobypass_last,
+		j - rdp->nocb_bypass_first,
+		j - rdp->nocb_nobypass_last,
 		rdp->nocb_nobypass_count,
 		".D"[rcu_segcblist_ready_cbs(rsclp)],
 		".W"[!rcu_segcblist_segempty(rsclp, RCU_WAIT_TAIL)],

base-commit: fa3ff5a9ce6f5ada4510bda0d8b891018a0be4b7
-- 
2.56.1

