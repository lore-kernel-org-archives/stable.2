Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791167;
	b=mopu7FfyTqENOkf8VL10C123ON9QWpFc/i8YE7FISJ1MEvE83zfsxHYoNr2G4h7E6FoF
	 tz2JDKK1y7915fTwbLO9LQYJQ5p/llbz76AVWYetC1XYjpiBKMj1hv53wRBeRhOW8seg4
	 5R6dA3kBJs0cxd0wnVtqYbdNztsJvQC8z+yTKY+GFiw2qvxOt2hDe3iBFrO5Ark7mzPTx
	 C4oPFYiVFIGdgIrSUN4oVSc4kZAuW6k44YlkFN0QUm4DbEwdA/zoUeXQXt/r5LTUfo0uZ
	 ppfj2DYZIoeqs0hDtlSFMQowdDpNysEGMzqXqQ5IuvTiy3e4Vx3g6hi1Ul2ex/5ULWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0U9+R/XTbfEhKSF3aSb8CjOeJCO6kTjQHf9GOXzsIA8=;
	b=miGpjEwvGIcNI2An1JB6cYwxc8aJ4+ohuIQt6GfLiaiiFU1DbHtQ6TwGPSESFKkk3VWP
	 IAC44yraonJJUip2NyM5KbmRPerPbRRlilBwz5fiH1lz4S3qysqliAoKaABvg3x/PN6SI
	 9OLPHE1tuV/Gw3EbkY1H1OOzQU0T+1g6APujQHd1jljCXMW+dOjhkr61moUmVwuSSm+LU
	 7h+G2Zz3Jc+ciTxpP14qZJkpH6GFy28XbfbH0sgal79TNbXOVUbox0NFidxYX7YKePAeo
	 /NzmFZ51noE0r5h4ho/+KY4Mo8WSlPkaJRnSDJrZEF/SB6Wq1iMd0MDLA0dZs/zNdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3+tsqIj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340CB606A335
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:26:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R3+tsqIj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DB8D1F000DC;
	Sun, 20 Dec 2026 18:26:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791167;
	bh=0U9+R/XTbfEhKSF3aSb8CjOeJCO6kTjQHf9GOXzsIA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3+tsqIjt+A+KnPLSf/o+sFiJDDmur22lRDCCQYfOrFfXPIiDCJPrx0u/Ugpla9Uf
	 LURX4BaI/6URs5moH9btvZGm/Zcvtv1H3CJ0Uo1JVnHWVlPJYAVPXvzsHhYpWu9Zke
	 oq4cu6jZ0/y58aJ7dIhdrNM97IzWst3cDiNxBAVFws/+gcq5oJhI74sC/GWb6/p4jg
	 Io3szHmLvyJjQRboAMebx9/J9BOV+MYchcyuDNHFfR5hoFnWBUcR0lJEIFExadgOuR
	 l56oczESQdLio4vfvbgCszS4wGabZjWZUt5DAS7XBFa97O5yXPIVEJ3wncrHb1tyfJ
	 WnaYDDxzs5S9g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Sun, 20 Dec 2026 13:26:04 -0500
Message-ID: <20261220182559.33049-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220182559.33049-1-sashal@kernel.org>
References: <2026122037-depth-landside-b33b@gregkh>
 <20261220182559.33049-1-sashal@kernel.org>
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

From: Sven Schnelle <svens@linux.ibm.com>

[ Upstream commit 5489d503c8931565a39d28daaf55e0227722a7c4 ]

These instructions can modify the PER bit and confuse kprobe
handling. Therefore forbid to place probes at these instructions. A
user can simply probe before the instruction.

Fixes: 4ba069b802c2 ("[S390] add kprobes support.")
Cc: stable@vger.kernel.org
Signed-off-by: Sven Schnelle <svens@linux.ibm.com>
Acked-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/include/asm/kprobes.h |  7 +++----
 arch/s390/lib/probes.c          | 19 +++++++++++--------
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/arch/s390/include/asm/kprobes.h b/arch/s390/include/asm/kprobes.h
index 01f1682a73b76..048a7d52d6a8c 100644
--- a/arch/s390/include/asm/kprobes.h
+++ b/arch/s390/include/asm/kprobes.h
@@ -20,10 +20,9 @@
 
 #define BREAKPOINT_INSTRUCTION	0x0002
 
-#define FIXUP_PSW_NORMAL	0x08
-#define FIXUP_BRANCH_NOT_TAKEN	0x04
-#define FIXUP_RETURN_REGISTER	0x02
-#define FIXUP_NOT_REQUIRED	0x01
+#define FIXUP_PSW_NORMAL	0x04
+#define FIXUP_BRANCH_NOT_TAKEN	0x02
+#define FIXUP_RETURN_REGISTER	0x01
 
 int probe_is_prohibited_opcode(u16 *insn);
 int probe_get_fixup_type(u16 *insn);
diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index 404ef98c979d0..0e20acdbde221 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -16,8 +16,10 @@ int probe_is_prohibited_opcode(u16 *insn)
 	switch (insn[0] >> 8) {
 	case 0x0c:	/* bassm */
 	case 0x0b:	/* bsm	 */
-	case 0x83:	/* diag  */
 	case 0x44:	/* ex	 */
+	case 0x80:	/* ssm   */
+	case 0x82:	/* lpsw  */
+	case 0x83:	/* diag  */
 	case 0xac:	/* stnsm */
 	case 0xad:	/* stosm */
 		return -EINVAL;
@@ -26,10 +28,18 @@ int probe_is_prohibited_opcode(u16 *insn)
 		case 0x00: /* exrl   */
 			return -EINVAL;
 		}
+		break;
+	case 0xeb:
+		switch (insn[2] & 0xff) {
+		case 0x71: /* lpswey */
+			return -EINVAL;
+		}
+		break;
 	}
 	switch (insn[0]) {
 	case 0x0101:	/* pr	 */
 	case 0xb25a:	/* bsa	 */
+	case 0xb2b2:	/* lpswe */
 	case 0xb240:	/* bakr  */
 	case 0xb258:	/* bsg	 */
 	case 0xb218:	/* pc	 */
@@ -70,13 +80,6 @@ int probe_get_fixup_type(u16 *insn)
 	case 0x87:	/* bxle	*/
 		fixup = FIXUP_BRANCH_NOT_TAKEN;
 		break;
-	case 0x82:	/* lpsw	*/
-		fixup = FIXUP_NOT_REQUIRED;
-		break;
-	case 0xb2:	/* lpswe */
-		if ((insn[0] & 0xff) == 0xb2)
-			fixup = FIXUP_NOT_REQUIRED;
-		break;
 	case 0xb9:	/* bctgr */
 		if ((insn[0] & 0xff) == 0x46)
 			fixup = FIXUP_BRANCH_NOT_TAKEN;
-- 
2.53.0

