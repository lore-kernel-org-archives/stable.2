Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792413;
	b=1neXxZv9ZAXuMSQkeD/mOfRdACX7bgIqla3EPqq1kf3D+cQ74K0UujFHcs7D0v0WampZ
	 x6m3ji310e88GEtUomyl3leO/C6YZDh1+SpBfpZ3fMUVxXvnbbXKdV/cETNAU2NBCq3Zz
	 CWTyeeucwvd1Nj1GN4jVzuFTq7pucxYT9fHwPxxR0EpcYCQP+XQu5wnZ0Ov/+gyhvYEr2
	 GaEb46WCNDg/+ja5wwaQcqsN/rL+qXVdjCIih+1DF1K5RecmuQZF8ADnYUjND/SPZwl0u
	 2V45tavwTesL7p4Hd4b3Ucdj8wTiF/RVyAmWcX84SeDD55gwgfm1LRJ+E71r18ZTk2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GM2sN85VoXfNHHbOfeSsbV4nJ+4nbajCDD/UyK2fL48=;
	b=nm8YgnF9XXJN0WmpWxK33HPjWqr/zvfOF8KQ+STApg+Qzv0R6blIZBT7iviABBlFg8Vn
	 clHQ8vwZGbOKdjkm00JWtIgpUghzptKqTHN3zxh1bfCQZHjaeC1ZPY/NBecfOmBIwp0ZE
	 g2IcOPN2szWUigzzyv0QvNYe26797u64/K/XJY0vU/BPwaTx19Qd9e4ClN5r5Ztrw8KtH
	 R2WmJm0e9TnOXLtO+zCq9qndEVJgsnrtWd6SoaPlnG/UchOMR/9swreca5BNRNUUFEncs
	 OM+XJJ0OS9ZRak6UBlOe3NhYzSuYcNPU6TeMuwyclFqHbMLz0Gr8/q85WHsiRjGQBmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmtd1rOM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A35606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hmtd1rOM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EA01F000DA;
	Sun, 20 Dec 2026 18:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792413;
	bh=GM2sN85VoXfNHHbOfeSsbV4nJ+4nbajCDD/UyK2fL48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hmtd1rOMmeLEvC5MhatGGzshBn27/PTi1nd3NpPaBLD67KHNRoVVEIkkn6WbP+veS
	 ozEmVNGkS+fJmdzEMOG++hEWQzJzzXvOsu3Lc4jbx+dTCBP1E1pjOeVXNtLmv4tsnm
	 CGZEeFpOKi55jcqbRKhRlDXEy1K5xan8gkJtmKM+EQL9G8ppnF1RehVoG9Im/JJmDz
	 5t3cCJuNZZLvYlKemTqRr1YmivGmcjin8HEr9QPahQaA554ZdiHFyeQud5MP8/FDOo
	 1GQxs/7e+BxdPkfw/Sh5TJDXd5HjA72xvQN3MILO3NNSdBsBdCUqInrZyFncbPUeMz
	 XjWD9xpIsesOA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sven Schnelle <svens@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] s390/kprobes: Disable probing of ssm,lpsw,lpswe and lpswey
Date: Sun, 20 Dec 2026 13:46:50 -0500
Message-ID: <20261220184645.111995-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220184645.111995-1-sashal@kernel.org>
References: <2026122039-tightwad-engorge-9067@gregkh>
 <20261220184645.111995-1-sashal@kernel.org>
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
index 598095f4b9243..36f24d6576a4c 100644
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

