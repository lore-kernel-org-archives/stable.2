Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221312;
	b=jb313kCcZE9bpruLKGtUSY0bywc7Bfq8zF+0DZ0QN90Fofmxi3WjUGFIdNPclrUXmznf
	 PUgK82G7Es+jNqSDaDt5md0RspbgoB6jmDDfm2HSDHbfKTz/CzrQwCmIErPJKsZW7xkDi
	 LW6irgB3+3S6dEKAkjotS1cpjV+qMcM/v5wdlPA1BVDE0zqCDUiVUXzgpCFUU7i0PZbqt
	 YM80ko//tlDpOD0lFmSRXytumRHRGHzTLHlWl9hvfl69r/u7YD8DUwM2E/QcGUOrEpwCk
	 gnlKukrWh1v+Rkj733dbeqGeg3giTpMbpmuE2Cw4CXxNViaQGBoMxcwnLP8cxR4/SQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221312;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fzUaixK/0cpvwwCobSe0oWyoiYhFYdJgsbT//bUuNMo=;
	b=w7JFTSMjgEMI6IIuK9s2Wei3JFZvqMsAs9rzEDzckYgHWCraNDM2uQPa2CuLSEOeXQm4
	 lwzlDJjClf2xDuCygcv7tIIMbDnpZ0Sd2mRr1fCXl+Fh/P1h4xjASzxYWHyQg6gM3Hdit
	 MmvtyWmPT8hPC/ZXOZk4JsvgcUsJmIqhVbkfXmiSXLBkXJVVQx+86vSV4K15ISnmy1vlk
	 hWdTEfdYpJS6lR325DfFABd2NiYet0+YI1hlt0WDnZe/b0BxW3dm5pjEDyBvawdfquXub
	 s+pDThsCoa28cVkXM166NvWS+6DDkmxj6EoWsUhLKG2AKKx9qkwg337gn5Lf3kzJ7PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TqRFVbr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE100606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TqRFVbr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059001F000C1;
	Wed,  2 Dec 2026 14:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796221312;
	bh=fzUaixK/0cpvwwCobSe0oWyoiYhFYdJgsbT//bUuNMo=;
	h=Subject:To:Cc:From:Date;
	b=TqRFVbr9fDMvHdPq8tsdm0p78u7JUO2CCS9SRBL1IU+fKrwBhvlLDI2TwzTJqWKe/
	 uZHwZpCaLQmqi8Bs74B/l68fPlPJ4G3YFuJN7eoHq0k5ojI2Kdkldm/CFIfNsW/zqZ
	 D9uAOwYk7eMQ+VX19/X+g5H4T9qmS4Go/7Iw/nZk=
Subject: FAILED: patch "[PATCH] rcu/nocb: Avoid unsequenced accesses to jiffies in" failed to apply to 6.1-stable tree
To: nathan@kernel.org,jfern@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 02 Dec 2026 14:38:28 +0100
Message-ID: <2026120228-uniformed-smartly-46c2@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x c3f98ff6309a29979e1867bc3c9d4172755ca122
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026120228-uniformed-smartly-46c2@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c3f98ff6309a29979e1867bc3c9d4172755ca122 Mon Sep 17 00:00:00 2001
From: Nathan Chancellor <nathan@kernel.org>
Date: Sat, 14 Nov 2026 21:26:10 -0700
Subject: [PATCH] rcu/nocb: Avoid unsequenced accesses to jiffies in
 show_rcu_nocb_state()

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

diff --git a/kernel/rcu/tree_nocb.h b/kernel/rcu/tree_nocb.h
index b6cfee4e5039..8448a7c578e8 100644
--- a/kernel/rcu/tree_nocb.h
+++ b/kernel/rcu/tree_nocb.h
@@ -1618,6 +1618,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 	struct rcu_segcblist *rsclp = &rdp->cblist;
 	bool waslocked;
 	bool wassleep;
+	unsigned long j;
 
 	if (rdp->nocb_gp_rdp == rdp)
 		show_rcu_nocb_gp_state(rdp);
@@ -1639,6 +1640,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 		rsclp->gp_seq[RCU_NEXT_READY_TAIL].exp);
 	sprintf(bufn, "%ld", rsclp->seglen[RCU_NEXT_TAIL]);
 	sprintf(bufb, "%ld", rcu_cblist_n_cbs(&rdp->nocb_bypass));
+	j = jiffies;
 	pr_info("   CB %d^%d->%d %c%c%c%c%c F%ld L%ld C%d %c%s%c%s%c%s%c%s%c%s q%ld %c CPU %d%s\n",
 		rdp->cpu, rdp->nocb_gp_rdp->cpu,
 		nocb_next_rdp ? nocb_next_rdp->cpu : -1,
@@ -1647,8 +1649,8 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 		"lL"[raw_spin_is_locked(&rdp->nocb_lock)],
 		"sS"[!!rdp->nocb_cb_sleep],
 		".W"[swait_active(&rdp->nocb_cb_wq)],
-		jiffies - rdp->nocb_bypass_first,
-		jiffies - rdp->nocb_nobypass_last,
+		j - rdp->nocb_bypass_first,
+		j - rdp->nocb_nobypass_last,
 		rdp->nocb_nobypass_count,
 		".D"[rcu_segcblist_ready_cbs(rsclp)],
 		rcu_segcblist_segempty(rsclp, RCU_DONE_TAIL) ? "" : bufd,

