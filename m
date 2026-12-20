Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792065;
	b=udbHHpmDbod47r3LL1EK/+w28bYute9GAv/+pF4j/IqO9xRZ27tgBQUgVyySME0uMKRJ
	 WF7qXFRUYunKkJJmj6g/wJAt7LsChcsdlBE9ODyycfYqqo2rTvDAgEcGv97Jh8i6Y03YI
	 ngmQqzjBZbnsTbUe1A+X3XFbf1bd1wOVi7wW622zYQZX3P4rfREXnQL12xMtxo/S1s50E
	 Wuht+7ZCpgBlgHyRPO3PecuOdnbeSx/Wd6778XaCtBuaRoNMOhfL+aAd2h6xkk3w1l/v3
	 LW+Ef1vih+wvrpooaCKgLKSLTblbkcQvuRuOpCq9XOsFVd8Ip9PQ/MF+TMjfvp8ET0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bMQacApYjuKpoKUdVQko+HQV9P+eS66Au64jOqT9Ntc=;
	b=QhFVgS7pquOsFKENkFMJng7+mkzTdrUQ5EB17LGmhTvCObUFpMUnhZu+SY2vyyD/fkw4
	 iXsdYx4u1qYze048F92BaOb5HlG9oagOof7s17gDHDRrNpsrgqWtjtQOZgVQ4U2QBxoKr
	 skA8YFxbOXVcEPMXNfpL8hA+rLR6uzLVKZh/gHEHzWkQSmUcq33sGETxVU5kViuwudvT6
	 DeUv8HfCEXcKB19Pe2DKin+7+Y0Ri2zqxNFDKFy0cJ/KHYLogyxHoLEiaWrH57xRtSfLB
	 jcnmOUYoa8417mkbiI/z7OY27hPlgiNMhAQY6urvDTSk8RDaOPpSDiG5ZODhsliBjhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni6MxpFn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2D5606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:41:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ni6MxpFn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6723E1F000DA;
	Sun, 20 Dec 2026 18:41:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792065;
	bh=bMQacApYjuKpoKUdVQko+HQV9P+eS66Au64jOqT9Ntc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ni6MxpFnMDmXs+5esXNfW478JtEl0szzlztub646vPqwJ/VWkgMuAEMubkLQ181T/
	 Nc3ZZUqMiwoUdtvq1yhxzG7ZyQAI5+BkFFqedbG5X/dVM4VxOLWqzbkLVRL93PCIly
	 VwhJz38yJi2rF0YIh22OyOtX/peOLuV5G0FI/BMUfNFUhCMLVV1JK2hkkIeX8GFGWg
	 HP1ssDlMPV5DHkZ7PLmxJOjttR8azGFQjmhfloWaMo6xw2VAmlAFCqB4TXFrGOsoqp
	 EaKziuzHtFr4hULRmvAm+unAzD1xKTZ/0Zf2bRCfzm03xtKsBLZMUXDfr3QEGDo9EZ
	 Q0xvwGCKKG8jw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Sun, 20 Dec 2026 13:41:02 -0500
Message-ID: <20261220184055.91713-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220184055.91713-1-sashal@kernel.org>
References: <2026122038-unmapped-depose-eb3e@gregkh>
 <20261220184055.91713-1-sashal@kernel.org>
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
index 83f732ca3af4d..444ffa42377d1 100644
--- a/arch/s390/include/asm/kprobes.h
+++ b/arch/s390/include/asm/kprobes.h
@@ -19,10 +19,9 @@
 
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

