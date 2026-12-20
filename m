Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792064;
	b=yxlnRvVctrWjFtHQFAMlzk3P/ZDxyOhuV2ffgLgntdzLUj1URo5i3WhDZQE1VwoI1htZ
	 SZaqlTY4uICx/g8s7zQCBtqh6lTp2i5t1C4rdHbyEkWxJ42YVB6jOnjOshpY6+YjuUS/m
	 tC1zXUmemOSDtdmrX9AAPLUaFiwCO8CTAtuOeknvPVEE2+i8cESmBMXYXDEl+iS2t4OqC
	 1+onNKBZzYqHxlWTlampSqKMESFi5OwVCj28ZdeKqUsEknpOAAAQm38jWULoJHn6VZN6r
	 mP+dIUaLtV+Wr7Vqkz+WU4dxsN9Pxr3MGXf+Muze/Og9g0mqRyTiguaRAICQp2lRFTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	b=pPeHQ2K5c3elZw3ksRAtu6gs9zDcudVUJwD9WXJOkByTQvBXL45d+SCkIABqISlkEheZ
	 M5XMc7hfuny35JEXtrN0X2LOYTH9YR273lkQKq7xKGL4lWY4XxrmRfmPVycAFT4jZqllv
	 I84gw001SrAnt9PDb9qP0BB97gn8eI2KNtjm7M0x9q8O34XSxdkFzkc4WcjstdyxPGurr
	 DoTfRnjZwkoSEaOWUe0TbeXObDvUrwfWU7UL6g0dMxXRe76jawZIBQ1k6tL+KeMtD3DTK
	 x5U8I0/qGWIRfA7xRR2JKuS4ZL34uomeKpbLNSgb456dhsTpjJpEk6sPzcrlO68uWEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGHLEnvs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DE35606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:41:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EGHLEnvs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B84441F000D9;
	Sun, 20 Dec 2026 18:41:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792064;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EGHLEnvsjk5vbkx88QKYveXqLxK5CkTqQTSbMwfcfEwKE7OHAkUonvJjqfqKElYAq
	 bKrvXkgRunwALyG4MwJ1VCy+IIyMHlT9MY0z9qSHFJ07Et2Je93ofry5XfFKh7TVoI
	 umZJ4CEzBMuWHV6eFKVyD2gwLHlpgTNJJ5cRvRArX1+ArxdB+FqO4tsvWY1BnNgX//
	 DhCPMmCJJp1iLDWWzi8jFlDP6yqUVA9dL2R+dpAsvQ/BAWmcRkHTKc3U9TSCVOTvRb
	 +NIsEeWz09AEnfowvLlC55/CT6eGAAnF+FPkWFABxKFkhtuECkDo9M6ua/Yj0Gs8Nb
	 YdbpD2AtiXEQA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] s390/probes: Add missing fixup for bctgr and bic
Date: Sun, 20 Dec 2026 13:41:01 -0500
Message-ID: <20261220184055.91713-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122038-unmapped-depose-eb3e@gregkh>
References: <2026122038-unmapped-depose-eb3e@gregkh>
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

