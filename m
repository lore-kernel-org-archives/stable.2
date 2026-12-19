Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688687;
	b=orJ456lQ+Pa8FM+fkqfVbfZdSsJoCr+MQSB7t8dvITAWXDzjpEejB6L5Lp4n6yh3udGG
	 oJwqk64ssxUvX2EAjCTgYHgUPAqSueMBma+BV16KbjrrMRoHhGZm+PvWS/IKTtuII/yEh
	 19AS7+l+S5iYP1E52+AS5WEbV6TM6oWYfBlfrHH7kDAQuOsI2EJRpsr/GeTuFj3mWjSAl
	 I8spgXWjPIPbktwqwF/njfVFLUhK1JtP7qQMdKRVwXkkxgAOXiMFWUT47Gh6jwF05LJGO
	 rMWRWLRTOp4TAV4LyswXOMQ0gCjq2JEse1JO7op6k6m24h3SBbKYwrntqrIgPurg/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688687;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SzdP/MzJE3hYZMPK+f98E58ZO7sPnI1y91WsVZB0RCU=;
	b=Zm76MilAqZhVcrcar/EKZOsikXmVnX18GEf+brcVKAQSE+lhBQCcFdavrYSx9G1fwHLJ
	 cWJW6Q9fI5Nyyz5KSm9SozHFFWYmd+5FShSC9Yk1mTZL9A0sPtvKCp7zuX862RJfaB9UE
	 7Voi5ZVSbtkONlL+YM3cCtuQHit1jT7SKfGLls/8Sbp9k98leFdtOzW6xarhjUCn2Hghm
	 iSv7NONokF8vGaN0sf19SM7B2/Hh/4el6E3li+hi/QU1uyugpCtCQVb9+76nwR6Xkw+3H
	 rq9xMR3tzDDMtb5TFV/+96GqSZiTSY7mBY+9D9ONn3xzNF+0kloiCAkmBkt3oozLkBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HXfEFgSG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4FD606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HXfEFgSG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7E911F000D9;
	Sat, 19 Dec 2026 13:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688687;
	bh=SzdP/MzJE3hYZMPK+f98E58ZO7sPnI1y91WsVZB0RCU=;
	h=Subject:To:Cc:From:Date;
	b=HXfEFgSGjunkydlCDzeO5OGpJmj10R8AuI2ohgyQpSa+emMi1NExlfzA0bw4Nfs9P
	 bntnKbN6xTfKFjwaJcVfx6U+WuowO1Lq4Jnit731zaO2Qru8ehtbJCbgz2arqaJ0rL
	 Hgd4HMw07IpfZOHRojh6CqXr+f2Qt5e+DDW7q0d4=
Subject: FAILED: patch "[PATCH] lkdtm/bugs: Remove volatile from element_count" failed to apply to 6.6-stable tree
To: nathan@kernel.org,kees@kernel.org,lkp@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:45:58 +0100
Message-ID: <2026121958-finer-wanting-50d6@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 848eef0b4eda2ebe6dc44edcfdd225f97a016226
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121958-finer-wanting-50d6@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 848eef0b4eda2ebe6dc44edcfdd225f97a016226 Mon Sep 17 00:00:00 2001
From: Nathan Chancellor <nathan@kernel.org>
Date: Sat, 14 Nov 2026 21:35:33 -0700
Subject: [PATCH] lkdtm/bugs: Remove volatile from element_count

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in lkdtm_FAM_BOUNDS(), which
can break the build with CONFIG_WERROR=y / W=e:

  drivers/misc/lkdtm/bugs.c:493:31: error: unsequenced accesses to volatile qualified 'element_count' [-Werror,-Wunsequenced]
    493 |         inst->array[element_count] = element_count;
        |                     ~~~~~~~~~~~~~    ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.16.3, the value computations of the left and
right operands of the assignment operator are unsequenced.

This variable is marked volatile to hide its value from the compiler at
compile time. The same thing can be accomplished with
OPTIMIZER_HIDE_VAR. Drop volatile from element_count to clear up the
warning. The tests still pass and there are no warnings at compile time.

Cc: stable@vger.kernel.org
Fixes: 5d207e83ca41 ("lkdtm: Add FAM_BOUNDS test for __counted_by")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/202611140405.wMowxoPE-lkp@intel.com/
Closes: https://github.com/ClangBuiltLinux/linux/issues/2194
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Link: https://patch.msgid.link/20261114-lkdtm-bugs-wunsequenced-v1-1-b24f15ce1328@kernel.org
Signed-off-by: Kees Cook <kees@kernel.org>

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 2761685cf4f8..7c799fef89a8 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -472,12 +472,14 @@ struct lkdtm_cb_fam {
 	int array[] __counted_by(count);
 };
 
-static volatile int element_count = 4;
+static int element_count = 4;
 
 static void lkdtm_FAM_BOUNDS(void)
 {
 	struct lkdtm_cb_fam *inst;
 
+	OPTIMIZER_HIDE_VAR(element_count);
+
 	inst = kzalloc_flex(*inst, array, element_count + 1);
 	if (!inst) {
 		pr_err("FAIL: could not allocate test struct!\n");
@@ -534,6 +536,8 @@ static void lkdtm_PTR_BOUNDS(void)
 {
 	struct lkdtm_cb_ptr *inst;
 
+	OPTIMIZER_HIDE_VAR(element_count);
+
 	inst = kzalloc_obj(*inst);
 	if (!inst) {
 		pr_err("FAIL: could not allocate struct lkdtm_cb_ptr!\n");

