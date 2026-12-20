Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791166;
	b=byWHHdvvUpXS0XMzM8COHnCwf/v51uYOT+JOW+Bz4P0NVjeOmtr846fPstYuEUx/6DAO
	 i7e2tsQZjrW7x6dgaPTsqtije6q1vJJ4FPtFjOqDB4J7c2ZL3YSoGRjx0RIbHqwNDP/sU
	 zxlS8pIlh3PEc2Y0MbRRWnGWYWtyotw88VkrdFbHWDeeg980HXkYb1gshloZkFU91R+Th
	 c+zpZ1QEoHOYuzyDkhf4uGDZfzF7UFIOHH0JoX2n95ZD6OjlkorPFrEL21JCbwZFT1ent
	 pjgSwKQWMrKUYyFYfwgu9oyvTzYI/M3vVtEm6EGeFUtnvzzIkk3fn+HBfcVmhLKh4vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	b=UEUR0TgMU/H6iRunn+YP8ulBrOrPgj2fKHJZzBS9agukWOeDCnz/660Kc7blxoOKNwd9
	 QKOQiaX3tfhq04sDjY6O2rbeAel/boSr0JKiX0lfSFLwshNqqJoJr2VElMCnBG2PfURo/
	 XKPSMX3y+K2xXL0q/w1uNftM5QDO0E4YRgA4VOfZrxgBkCCez4d1vE9QCc36uutpBkeje
	 aaJJ2TkV7ZqTtD0c7OPLS6HvNVRbGPVwmzN+3NE6LurKYApfuTXYORoIsbUDG5r1ipsIl
	 BBol6GhkgZykHBEyTaahVdEm3Ttgi+OewiFr6esBJVYpQ+SUPtJr74Ul0cISw7fubMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaVEpHpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83FA0606A335
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaVEpHpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FB11F000DA;
	Sun, 20 Dec 2026 18:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791166;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KaVEpHpgqvWba2EOtIMJCN3CLLJCsu61eis80AYL+/7dZsFX2lww516bpu4xqIkan
	 gLSsXzTQdTV+qWeLng73H9+DutIdDdtHFyEOIQm3IuGGwewE1/3AlXUiCRa3ftkAN3
	 XU8bVufzqmk9UTl6sqHY+Y4P/m36B3geQTBFAk1ZJ+I6H4Som8KEogPZHzarSOdZ5W
	 PEyKkU2SwPyjOOQGkP2ygb1VgvKWX7XdUQVNzdkgRbAeO7R5jlzF2EqT8RCWyHCGUi
	 u6Avh5cO0FIAxV/LQeTHsOQaqp82rkz6j8P8oumnEEn5E5NGFZyXjFsoHjdUIX0y98
	 y0GzsaT3D/oIQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] s390/probes: Add missing fixup for bctgr and bic
Date: Sun, 20 Dec 2026 13:26:03 -0500
Message-ID: <20261220182559.33049-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122037-depth-landside-b33b@gregkh>
References: <2026122037-depth-landside-b33b@gregkh>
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

