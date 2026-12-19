Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797688683;
	b=jyJ5RkwhdHQuidXAqEGbAPovpOK5/4wOdy8JAmd3XYyLx3QffSmZQWGNS9qAzdlVXQpw
	 O+t0xCu2G+AE1Rtzvkf8rQHAdjtixEQNGmt3owPkYPcMqj5thb5vqTZLZZ4LVPndbY4kS
	 hdaMmbcv55+e4EHwN4ZadtTWM4e76s7S/LgHjeMUwu4VnynaSotMAgFiAQXOHDwqElBuR
	 +z0VmLrVGTcxcS0cmYHIjUd/HNmU/ory6nvjW1k4vFp3/zgK1lMDunjWf2Zci6QXbkoHi
	 aIGCwH0+MP0jvwXiERz1wHaM7OXjxA7FgQuHaqo7tQyeeKj5A3Ime1fR8HXkAK2FT5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797688683;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vsmw5Xi82GO7CnCLPnoJBFPPfqjYypUU1FQrh5DHWE0=;
	b=rOq99zAnXsLr4c+cMQ1SsCg9A/pcAhSJVpAquvK3/VC1VCl+1NtIh8hdBQeEPtpWxTZy
	 9487u7o3vwpiZ1LQahZWIzEktU3TZ+4ItuSe6qzs1HFUR89hmwbbXAvYTRiuWiZRLa/ww
	 suMvpnTQzRLWs6huxasEhSxQqe69Wuo4MEfrUkvOkUBNNlPcboDt+5fTSidVlf6vvdjvI
	 uxVFs3lzvqerUfPO24rru6D2nt2q3JAw/OJ0iMByOoyfbuXYx9Wu+jhJgWpgh4qP8IWRk
	 xb5n+Tm2Ov69M0Q1vwqDUVY53FFQLaunxgI9yK369wg7M/PbaVETP3euaFLkkn7MAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JvRF5wpA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B6E606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:58:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JvRF5wpA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7B61F000D9;
	Sat, 19 Dec 2026 13:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797688683;
	bh=vsmw5Xi82GO7CnCLPnoJBFPPfqjYypUU1FQrh5DHWE0=;
	h=Subject:To:Cc:From:Date;
	b=JvRF5wpAg2iD8bheaVVU1RSZk0KOx7UjHp/prSb3FeaLHuVpAyR4bwm6J0YVJ6Vqq
	 BlgOy+Mz+s2nXlcupFxTC4S5JUH0YbQ61e6Fl4Q9G6VTWeAiORfGEvizT4R37vKtxQ
	 g/VNpI3nS/SlXuSrRrwaLTVA8lr+UC+jMejcNpGA=
Subject: FAILED: patch "[PATCH] lkdtm/bugs: Remove volatile from element_count" failed to apply to 6.12-stable tree
To: nathan@kernel.org,kees@kernel.org,lkp@intel.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sat, 19 Dec 2026 14:45:55 +0100
Message-ID: <2026121954-stool-upswing-dc83@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 848eef0b4eda2ebe6dc44edcfdd225f97a016226
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121954-stool-upswing-dc83@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

