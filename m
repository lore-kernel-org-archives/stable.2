Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791825;
	b=iZW+roPm5LYvbXAeLHDe1ip/8Clu13ruqwoveWFwPaKRjSYs1sW3PEt7WXTYE1E1NCDi
	 oq8v7+ewI5RDFw6pdyEzqVGkhKBZlMGBSky5Lwu7zNNOMmWwAO1nl0Cms3C9fNH2NJ7ZB
	 3BUkRvKrJOWsKpRJX0cCUzPSK32G3+oKQheKX019SzakM9cnjEZw0E2fWxBLEEJ+wHlZi
	 lalV6Ws3YATbM58X+S+PUrpwf3RaW50SGyOaqqHp+cbPOt15TroqrsTn+XEPSvn5xMMFe
	 Kj/5fzWbWnOJ++LBuC/+k/9CyB10c93eMVjQAyJSYHCBL9a+3Lp2hKiP7KY0q6dAK4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	b=D1RktcJKeMhjJXzH6F9V073GOZrNLY9z/1QVG0Q7TT8M8E0Z6JvKjrKGzmabGAwOHY8s
	 16wLOt52Q83a2GoaYXt75ApUf9zFhOpBhMs6IhPvjB9IfMuMpPEzpXK6bZnGPXCSgD33K
	 ncYNVT4yS/B/GlolnQy2qK9MVEiUoAIb52z+ZfNtsxQv/hk4APD7bk4SDu1xGpCqkqf1G
	 hfsGUYUJpPJ1boy4raGOTEqgCyCtkHj0WcKu0QqtMBdAsbcUKTPHy1lcS/NPcyFiZxLz7
	 qsRGm7qJbN/YArDxrD3+xTo4SphOnGwGr1LyF/LRTnLuBH4H6hQkZTBgzyz0gKnnZOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGdzSheq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CA8606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:37:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGdzSheq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3C961F000D9;
	Sun, 20 Dec 2026 18:37:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791825;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LGdzSheqVtJ4vrtI6MMWVxcBj5BsFkxAP8zNmwFp7u5YGwT+4M3DqvSK+v5Bj+/uF
	 95BjY5nu0cbaUQBIrQYthqHMXNmRVYuVdMEGWdS9NV5HFXIsXsegF8VFwvA5mCRhna
	 9r7vKCArm2P2sVPDH2ldZ8tatI/Noy4kkijoGax7Zz0m2g3FL/+kR1N71nwwbgHo6y
	 T5gd0hmLOYUqtTwo78/ImHfsxZM9Dv8a/4sM69lgseNvxceLhOIau24PHXUgqjdMSu
	 iamQjegScx2hddMWhyfIN0b5jUnFQD1ItWaYcoN+/VotIFV7Xm7FbDpqGNAD9lMXE4
	 powysndHG+hhA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/2] s390/probes: Add missing fixup for bctgr and bic
Date: Sun, 20 Dec 2026 13:37:02 -0500
Message-ID: <20261220183657.80468-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122038-cameo-likeness-b238@gregkh>
References: <2026122038-cameo-likeness-b238@gregkh>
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

