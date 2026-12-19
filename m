Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688680;
	b=42RbrG0ZwphL1sbjJ/25ErQYO5hMQtAes/h81jNUiQLvxskm74o0ZB+v69jGPaueL11Q
	 I8j6nsDZRsMr8WxdyG79O+ZpnJSVGOrSdYlaMVzaDyG5ca+DfXjg5TSfUWwnsRULwiJ8O
	 9UH779P6OaytMAYcYH3vw+evT+9JDvvOQbHMxNERd+qfHnr70Ishx+8ZZYe1cEYDL7X04
	 4t04vFbLhpo2w6jVNktzvV088/hN5aPFNkasZV9S1a/f7BTzDfeVjpYKuWZxkde2vgZQE
	 qtIIZrKRxCq//GSTatRohFYmHT/Cdc6Tw5Vgx2koSiDFefXKjX7Y8PMa4q2G2u9vTJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688680;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s3baWQ6VIEtJUSOu+we6aTqErAhdaPDeTOcmBOB8UuU=;
	b=z/6j/tnOPuh5fEyRtwQetADvfrJmdpfYLgld579LLv7zqzC7o95uYvn8zR6y3f/Vbr+r
	 oyTwMa0g5XuukXCkzb+ms7MNcOZR/okKOr6/eNysjYkJFFbT6fDG1MGuQMm2hZcR1OwvI
	 ticZninu/L+Mu3Wrwf7chmgvwd3WMK/wLwLXrjT5n7Rgo734mYyJC4aLv8G+JZj2WJKvW
	 3GXk6YuvntOjofj1oCh2+2xaCXMK5FDZmjspwnr7wfiAva1rzbceKGZhPvw32Qjh+dpaL
	 0LWgy98hFWJa40laNSgoTdLhskObdXsKagb6hvqHVdeqeLrJbS9GLiQQXH6HfiWpYfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FtVzcHxa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD23606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FtVzcHxa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4006D1F000D9;
	Sat, 19 Dec 2026 13:57:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688680;
	bh=s3baWQ6VIEtJUSOu+we6aTqErAhdaPDeTOcmBOB8UuU=;
	h=Subject:To:Cc:From:Date;
	b=FtVzcHxacA9wD6ezNDAu8O0R6XSlkXyK3XZhOuP6kVuv7jlMCmH394izkcPhXnTD0
	 blS+e+Fi9kY8pNw2/ioZw0fa7uY9n9CHt0as7el/BoEf3u/jFJDZLRY9b/LnzCU4hs
	 UZDNDZFqhYzUVUqlPbETpeu7aOstuhpAxU4f1pcc=
Subject: FAILED: patch "[PATCH] lkdtm/bugs: Remove volatile from element_count" failed to apply to 6.18-stable tree
To: nathan@kernel.org,kees@kernel.org,lkp@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:45:54 +0100
Message-ID: <2026121954-tactile-lethargic-4ecb@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 848eef0b4eda2ebe6dc44edcfdd225f97a016226
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121954-tactile-lethargic-4ecb@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

