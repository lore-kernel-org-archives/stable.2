Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717387;
	b=OjSx9U2+OieFs3OjrsNdRQrtC7cT6pLelA+PZLiOQRFgk1iGpI+22mQ9ujImvLIZqm4T
	 jbBuFFGDmXHFJG7Vo3t3TVM+dspWYYYN1X+Hkv3U0WgP0RJcr9w9NKF9lNONeZ6/t1PUY
	 GSDyikcqU+cV/Pm2ZZ5aAGpVa12JMjb85yfQ5/c6PngvS52JKNjoSl5+X1+b5LlF8A8rm
	 JyxfZ8a+YOoSMXumZmD0SRb3Q8yqM2GgCRumfsW+1MbhCIHFK4MGBzeEnfASWgKYFXGWW
	 piqQP6SzwFPr0e7sfO/aX75ScRdoFSepgRng8qytj3dFVaTYd2BCYYrBqu4734vuVWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=03EKR9hibSq4lMPyq/5knLioAcKZ8bYyYA44pXVUoy8=;
	b=TRPXb6tXIZR8ZPsWng1s+3WHad6TbmsDJhpb17nHmomx+te/my7hK7toMFbuCK6y8Qz+
	 SsTYWdK1or25RU4zivObJxoCCdjZtSa26JbDdW0KpUmiyeAKgyNcSEFWiCFup+PInPOxx
	 W+rymERDnJPa8HzyHiZH7yuKnJQLBxplIGIrnJ54nP0xFjnS8utOYvUsBKsoDAPKcaq4S
	 kngOb6t9Ey2nfYffagEKBekUE48Ei73zE4S9/lCENTsyUJuUz/nLaE7RRbEmzENirJSAT
	 Z2/eUSsnxs6t/1EtKI97wsMBRSLcOGaLiG/Q8ea54L4FWKOq2mWxtY4Wh3ws5zc03QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXJPrLeI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64FF606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:56:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXJPrLeI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF7D11F000D9;
	Sat, 19 Dec 2026 21:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717387;
	bh=03EKR9hibSq4lMPyq/5knLioAcKZ8bYyYA44pXVUoy8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iXJPrLeIiQDkiVHnW+epP1DdvnhMKQy5lgT8Do3NwZ2CMwHv1q1Xorcbt0ECi+Hcv
	 OArpHZGTWOu6JSgKfAPyHtEBN9wi4D/z+/zCxg2P09NGSNTfBmVrFn77e7i8W2Oj8C
	 kBg07rdcXp09Uav3Na6a7Bnr3tQXwEU2KacpHD25ohxMKZd1ZLf+7NZRdSp2K9qbda
	 T19H79cAbThx4o2MJcTRaQ7tTZi8rmrRHoy9MmSPTj5kLg2eV9/xzdR1Cso+Hahppk
	 EQlkZlAcfUenrGqq623N4Zb/jnEM9R+mARR56EwwcekpStpJdGgg/Q4qrwe+i4plix
	 3Vfn70/BR9urQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nathan Chancellor <nathan@kernel.org>,
	kernel test robot <lkp@intel.com>,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] lkdtm/bugs: Remove volatile from element_count
Date: Sat, 19 Dec 2026 16:56:25 -0500
Message-ID: <20261219215608.2906683-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121954-tactile-lethargic-4ecb@gregkh>
References: <2026121954-tactile-lethargic-4ecb@gregkh>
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
[ sashal: Adapted the change to fam_count in lkdtm_FAM_BOUNDS() since element_count and lkdtm_PTR_BOUNDS() are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/lkdtm/bugs.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/misc/lkdtm/bugs.c b/drivers/misc/lkdtm/bugs.c
index 376047beea3d6..8e26a89621462 100644
--- a/drivers/misc/lkdtm/bugs.c
+++ b/drivers/misc/lkdtm/bugs.c
@@ -420,12 +420,14 @@ struct lkdtm_annotated {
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

