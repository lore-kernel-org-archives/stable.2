Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797718535;
	b=RfjQnrUIXEOKfx2Dzo89u0y93pawcHio7U9+MrkqtmM1OaH61UtqR+/2TAxeOGFeN4TM
	 OWRHSQ+pAp5/lkVGim1T2xt/POj9sabAEJ8mGVXOVMjpwG4MJoiHtLBRNvlsXfT5I4Ko3
	 ftWgE79D47GmNSp4ZXjV74uV5a2e/ZWqfMZV92ufgVnocokcUXtPensBxVF+sNcuKRtAN
	 guJPBATcCwi/xpO87nWLCllcaGLd3vG/Kk2ixLtGUF1rEyCw+JiqWte5cGW/CQLQY0nFN
	 SbbChU4KQ3ckE6Mbv80LK5Fb3qnNcx1KJI1HQckHswZyeFnIxGWgKYPwWuLw3120JgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797718535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vp+vqF0qufzD4KZfBDKZhK4dzDWZ0P9u/bR7K8qcCM8=;
	b=NcBu+xLX4QobGWVdyUUGHs9DVncxnUKJc10tgSByK2ESev+hX0fOS6udCC0wSyREIern
	 3wpcgyTzNVjPeAcENjpPzeG0pf7nYVV4b4EnBH5gcBWPwpeQ8+pD11mdFDNunoHcmTPYV
	 6ViL0MxNpWw1Hwg8daiAA1mg5CB+RgfSpwXKKsGHGBS7HnIa0SmAkHJcbSFZy2+WdkpBf
	 dVJtn+nzcWaM1UULnWsmx0Vm/j3lZeWNTbSXuvdKRb+hZIy67iG863T6x399aaL6JQLiU
	 +ONx8JZI6wlFpTthq+o6YZrM7gpIqEfN75pCbzmorljOpPYmt8Q1Jut1R6Y0jQQixZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LL0dpene;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D98606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LL0dpene
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F8681F000D9;
	Sat, 19 Dec 2026 22:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797718534;
	bh=Vp+vqF0qufzD4KZfBDKZhK4dzDWZ0P9u/bR7K8qcCM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LL0dpeneEizbWziLNFH4sCPhgDvNrS42bNNVPNGA4reLVv0Jf3gVlHLVwZOXyFQAq
	 mE5+uVMgtGeAgg7aMLNPIwKpLZahic4qkWxAOLu4GlAdFmgiFD1cuLb33AwR434PkP
	 Jzcr/TAKjbAWawx6pfCpOuArJKstVnp+NlgjaRjKe/TJAHsblnk7sMH8aNMmRHqpC/
	 V+imZBPmdldGlYQxthaGZUdzQhE8rzLMtY3cPcLogzYQkM1yKtnbSADgALOJfr2q53
	 t1T3TGCVn5hyA0fKSmDC9UmNcm/ILXMkazsk3oHAZtibhy0gSO2/uRHsuxzra9ULRb
	 jUAaPkw+Hs8Ag==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nathan Chancellor <nathan@kernel.org>,
	kernel test robot <lkp@intel.com>,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] lkdtm/bugs: Remove volatile from element_count
Date: Sat, 19 Dec 2026 17:15:33 -0500
Message-ID: <20261219221517.3026743-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121958-finer-wanting-50d6@gregkh>
References: <2026121958-finer-wanting-50d6@gregkh>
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

From: Nathan Chancellor <nathan@kernel.org>

[ Upstream commit 848eef0b4eda2ebe6dc44edcfdd225f97a016226 ]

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
[ sashal: Adapted the change to use fam_count instead of element_count in lkdtm_FAM_BOUNDS() only. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/lkdtm/bugs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 473ec58f87a2e..f1b18b4a65a48 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -363,12 +363,14 @@ struct lkdtm_annotated {
 	int array[] __counted_by(count);
 };
 
-static volatile int fam_count = 4;
+static int fam_count = 4;
 
 static void lkdtm_FAM_BOUNDS(void)
 {
 	struct lkdtm_annotated *inst;
 
+	OPTIMIZER_HIDE_VAR(fam_count);
+
 	inst = kzalloc(struct_size(inst, array, fam_count + 1), GFP_KERNEL);
 	if (!inst) {
 		pr_err("FAIL: could not allocate test struct!\n");
-- 
2.53.0

