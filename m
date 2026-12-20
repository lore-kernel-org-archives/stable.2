Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791615;
	b=S9LH3ccKA/INkDlj5+MBi2XIuWsrolGxbKq1RNH7ufssDxFvEwERgXUFfsWpUzSx7f4p
	 H/l2MS5ZmdKH+4pa5+P/gR2BQQ8mWuEhqj/2yyfudD9t1uhw1kEZrU39gsjGyvPvLTwqx
	 W4KBUUhREZtcaqv3q9QOaefIZ3lWnoVpGKMh43Jd43Clb44OpT0Vcs1OKCiZDcxMuRnPY
	 br/Oq4M8sJxNuPHDZwsvntQBPaclY189JlmP6v0rMNBDNAj6xl+X7bDAafqfVPArnAIDs
	 /lpi226TOwM7Vsp+powNMhrWtTytL4Zes575AjoJWlw+XGgiMtWYlHWOBMV7bdztZ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791615;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0U9+R/XTbfEhKSF3aSb8CjOeJCO6kTjQHf9GOXzsIA8=;
	b=KsEitPLZUTK7TBedyGtvqrvJahle4T3pbeZweTE1lXX/JXnSHn8He45g9hOUTnvRvY/f
	 B85GufjlaucpF2OhTfI5NGbMmBsX3O8LMm5+/uVFQ4x/fGq1TKPA3DCzYOOgyoV7hbcC9
	 ELjVYLWWl8vHoUKi/bsu7faClDQUy7sQ9grrC69ieOvCLyOhY/GWfvvziPSwIgjsVssVJ
	 HuffHNx4e77yqUUNYWt0pe9dcCGS68rlEU3HZfeyafxD6h+M+oyO2S0XHkXLyUzlYt9S8
	 mWbWis8hOaw2djxiXSWwsrqSd/uCjJ+LjXLMLEUm1sNYbn9DppVsrPQrROkPc0sC+Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAhjHPBO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294B6606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAhjHPBO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DD9F1F000DA;
	Sun, 20 Dec 2026 18:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791614;
	bh=0U9+R/XTbfEhKSF3aSb8CjOeJCO6kTjQHf9GOXzsIA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TAhjHPBOdQ59Xf4EvDWoU5SyFstC4l/M7251EdWKFN6FH20+judaUZe5vhCieyQyZ
	 2oxRaKZTKjPReIPpO1EflQU/iFb5mzHoaHpNwrF86e5HKwHhl890I9t/UEvhctnB/T
	 m8i1FdzKwISrt1vxW/aifBaY3xHu4QXAF6mEs2TVWhC5gk1/Kc7iJ8l36m5Kyz4Wqv
	 aUKTHeS/okpVF456plKHEdSHvfvC/rs3aU14jWpZFt1x2EQZ9pn8psjjLudmv14fdp
	 DLAjKJAskPsPjMC8omYRQi86wDvmbJAbv0T9TiYnob7OscgQj9NRChUq3YLFNlh+c/
	 9wNUivALKKxfA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Sun, 20 Dec 2026 13:33:32 -0500
Message-ID: <20261220183327.73855-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220183327.73855-1-sashal@kernel.org>
References: <2026122038-vacate-squatted-14ee@gregkh>
 <20261220183327.73855-1-sashal@kernel.org>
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

