Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717809;
	b=UxK930/w/zF7wq3ls74/HqOJxr5+OgcfGz3IH/LMD2mCbIrn0M5d4khqjDHiXM6EXUgj
	 fPlQqGpxef+SXFgKM4Sg7fH2+6acVA2uyMU6KzBs8gN2hBGOe3zhqVNZhQXCwXEvLdiXL
	 h9e5n+IYgaA5P/a0UFoRxwB16X3+yTd9n9LIre7PiKDKyNmcZtGrQWp4M5re9YLw8rLqr
	 X6XRtBV1WI1DeMMM4MKmk6O1UtZI5OuNLb/bUpaUqzUoS9nGeHU7dsZ+mmPN/i4cP/cfM
	 Andy46cN0iOIuRrTZNswdTsa4p3EMOvLY4MdH2ZlIXwpukovVX4RkKWBaOYil8dIrnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/KLmBMzAY54I8Q3sIL7fRk12zO4NI1qXhwTkpvuepqg=;
	b=yUnYicmhCLX2aJQQG4IaNUVb8KXU/UX1RsJXtMPKHLqDVumUDNr7F1ExmFM4/G5j6ANd
	 rQmvJfLZK4zAIE8jx02BATE0tIPI7SwQ93SctCWRuRmNAWTzrAChXYgJDbtETKukFsfSk
	 BZXtASMzl8V+zAEXDAReHmaEaW27ayTXJmuZ3RKh2OCLn0uGiUWUJJJP+wOIasMez5mcd
	 ExPvrooRejmZDj2nMkuFTFuopVwMUtUvB6XaM7P0VrihI1qC7iDLtPiQeF96PvrFg/P0Q
	 k6+SPfq/OYjJk5vqf/TVTnReNFa5gh52/BYUxGeVNn9LjEr7RTm/cvPA7DmEa6GMhKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwJ+f287;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A22D606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SwJ+f287
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BF8A1F000D9;
	Sat, 19 Dec 2026 22:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717809;
	bh=/KLmBMzAY54I8Q3sIL7fRk12zO4NI1qXhwTkpvuepqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwJ+f287u0sGztOeOAtIn35mdy3+ieRdLxFXj6i1IbwsDkX2Do0fRWGmSImGMeSAG
	 VGy0RYjGeA+nqBvJ757Y+jkwELGYVy0JQMXcqsSFAeG+lU/kGAr+Z7aK5tTwRF984/
	 DElaAI0lCUFKctS+kuulseGBO0kn/DPtQERa7cEwSm5otnLdc/11nDiHGW1MrFf7m0
	 A1sV/8JjtUWIx2cEcIaYbOp0CV06i6dgubEdbFIuvQSvHaARpPXAT1sDEObcy2H3Q4
	 Az2SstaYrywbLx52zAmEqjkX/7vKou8Txg7rc/bS/VdL2afl9QhLTOqxx1CfANmn0f
	 kH5Z3fvDUBQpw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Nathan Chancellor <nathan@kernel.org>,
	kernel test robot <lkp@intel.com>,
	Kees Cook <kees@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] lkdtm/bugs: Remove volatile from element_count
Date: Sat, 19 Dec 2026 17:03:27 -0500
Message-ID: <20261219220310.2973450-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121954-stool-upswing-dc83@gregkh>
References: <2026121954-stool-upswing-dc83@gregkh>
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
[ sashal: Adapted the element_count change to fam_count in lkdtm_FAM_BOUNDS() only. ]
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

