Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792412;
	b=CloeOHSRMRBLpiFyS2hyhTv+o1/8psfp4WwncGFZgjLZja9K4Wt+KOQGQmX5h5g8msDn
	 l7aaxTcQO65uNC1Gnsb+knTczQVOqHfQjfMHljLMEaEWuomCfGNn+GuzvmjxYdTOLvE9E
	 T4nBlcVY1pSd76hT4wSWblyV8ITOairQsHWHMjN/jOsb4tiREpf9sF+jibB1VH++VMavQ
	 v/GkpeYb5raGCt6bRq4nmJ0gvGAMvvQm3C+U7cHyHSCCUIV8jnl3dq1sa6hI4o/FWLmkU
	 i9xzthqUGZYDM6SSKENA3AkpbK5RrVN4s10sMWRkOs1g/mLe1VQPmVIvFv/yCaxbgPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	b=l8Pz5RCokVZa7sbtUTzShN24r9Tcg7p8QxFZYQjsq+GNIm0kvts/3jPsurlI44JR4wTA
	 5q1QtRc8240AqEZsE1BExPkP2dNcgzYbyk/FbEMdO+BWARypvnC9i1VH7Olcbgdr/AM8c
	 fTEynEsDAB/cBnRVqotYme1u/WdhPi5NFE0UsuzN8Ms3K7jFSfdVjvXsXxaa6AFL651ci
	 v+AB4T0e2pjOGrOJKKZb1T9eTObWtIWNtqO/d0ecqFapyH6g8Sl+3c0tcDr0xGhDDllRK
	 dOdESUBYjGhur3HuWJDRpFUAiUrnSoQsqtc6xte1MHqOy4y2Gwtvrp9BGJ7QcLVakZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDV8X+w1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F78C606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:46:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LDV8X+w1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9B7C1F000D9;
	Sun, 20 Dec 2026 18:46:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792412;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LDV8X+w1c63bQx3D9ymo22Ig4j0gqD9HppjUELUJUo2eGQk0DBlRCcHsO9HsYLWpN
	 kU1qimDKkQMWe9J1R4kK4O8vOiyjTnRG4yHLpObzgSbxHNbeC0wzkxZMtpLlTrIqfx
	 oPqFsrV0kwpnyy6N5pjF2+GFrM5hLvqUoPL/wXI2Mr5xgdH/R3uDGFA1uCegrGxLOp
	 4BrKtGb6ZcWFF1DzRiwvSmuti57MqATFTSys8YNVxtIY882GvGib7YjFcntvMLckib
	 3HPo4MSxnOUjjV7u8sgbaoEXs3ypmMcCbfAwFrWwdxwW0foB/Yr4dSS7lcyyPy8qha
	 hccAvYiP6p1Vg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 1/2] s390/probes: Add missing fixup for bctgr and bic
Date: Sun, 20 Dec 2026 13:46:49 -0500
Message-ID: <20261220184645.111995-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122039-tightwad-engorge-9067@gregkh>
References: <2026122039-tightwad-engorge-9067@gregkh>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit ebac476520afb06028c5e539f47badb2415cd85f ]

For the bctgr and bic instructions the probes fixup is missing.
For both instructions the instruction address must only be fixed up
if the branch is not taken. If the branch is taken the instruction
address is already correct.

Return FIXUP_BRANCH_NOT_TAKEN instead of the default FIXUP_PSW_NORMAL
to reflect that.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Stable-dep-of: 5489d503c893 ("s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/lib/probes.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index 0067a37e2aea1..404ef98c979d0 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -77,6 +77,10 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0xff) == 0xb2)
 			fixup = FIXUP_NOT_REQUIRED;
 		break;
+	case 0xb9:	/* bctgr */
+		if ((insn[0] & 0xff) == 0x46)
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+		break;
 	case 0xa7:	/* bras	*/
 		if ((insn[0] & 0x0f) == 0x05)
 			fixup |= FIXUP_RETURN_REGISTER;
@@ -85,6 +89,14 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0x0f) == 0x05)	/* brasl */
 			fixup |= FIXUP_RETURN_REGISTER;
 		break;
+	case 0xe3:
+		switch (insn[2] & 0xff) {
+		case 0x46: /* bctg */
+		case 0x47: /* bic  */
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+			break;
+		}
+		break;
 	case 0xeb:
 		switch (insn[2] & 0xff) {
 		case 0x44: /* bxhg  */
@@ -93,10 +105,6 @@ int probe_get_fixup_type(u16 *insn)
 			break;
 		}
 		break;
-	case 0xe3:	/* bctg	*/
-		if ((insn[2] & 0xff) == 0x46)
-			fixup = FIXUP_BRANCH_NOT_TAKEN;
-		break;
 	case 0xec:
 		switch (insn[2] & 0xff) {
 		case 0xe4: /* cgrb  */
-- 
2.53.0

