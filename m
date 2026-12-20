Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791614;
	b=pjGIxHPETzmRubYpQKZ2brDsbLAZ5LMBEaQoYorj+3f6eJrayKFg+ZqT90UrQsUzX1XB
	 vx7dxCBj9Tvt2w2/IGCe7IVtLZJgH/c3GyimJIdi4UytaKFRZwZhI53rvNKyAT9GPJA3D
	 0j/Uy9mvW3X952NqBhZ+sRFDiwbDAFvkh6uFmSfGpmOytyEld+TWpr5rLsGEgwucPKfYB
	 po4qsGzc+oc7O1tkFNPQSycx4YOH8i7pFgOfjSQTzYjhjhewSDA+T+LQIuLKXBxjJ0MQt
	 tcsucRsYUHL/Rq8d7NrtkeYJQ31bLDEGzo3sSc+aSOhVXbJCIlKKk9/FG+H9f1IFvkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	b=VOFCPxDJTwVGiR6VBLLxiqlJJpOUMG/U/qblvf9ffxXQ7YpetfQUcAhHVRXCXeweXgkt
	 loFhizHbWa/8zm/uho8seYD+cdKPbHBB3wL091GSvwtBmGE2WBC9KAPBy+G9iXlYtL+BF
	 o22Ai5j6kfYPJmMbwSuIGkGouQmGlwKyd1ertNDUgy4G+m1QQrNrFdT5S+zgblPEN0cbq
	 vXr9wMpGyAJ2Noo6h9wlei9Fv4WUFWE9eDTrsSw3Wdihsy5PPTn62MqNlo01pvzI94tYC
	 tBNkKKPB1q4QSfIP2Fb21Ry5ZCmoDZICTEiAS1v+n7LRqxS7U99siTkus/Wlg8M3/lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFBguGiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA5F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 18:33:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JFBguGiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD95B1F000D9;
	Sun, 20 Dec 2026 18:33:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791614;
	bh=6TZV8oxc25BI4KygW4RROwDnaGolBIb9LP5UfOX6gY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JFBguGiyeS5FMl0j0h0usdP3Kq7xG1Ny/b/2riYcwFF9i2HApUs96BMiV+GtNz2SG
	 GjD8yU4hg2N75Dgm1W5fUw7LqbDUeoxPPpOb7DfJRoDf6e06V3hzHwpgtQa9sx4g3L
	 NuTsak26c6OvswgRoMO+GJ+o4PoCaYpSH1taJCqVZAB8yzRggbczGkwhLTaXJtOkqC
	 RzCUTENyzHwqvcOfgpBp/+Ubap3WMY3UGSRQrTy3GVfKV3WBwa1x0jUffTu+KSIXkz
	 wB4ZHhz5DgFGwq/KuvMTG8IfsqNPELQHwbXZV51XIdcbr04GdgGVZwUQjU7d+JiaYO
	 gwyoxWWU9+/Rg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] s390/probes: Add missing fixup for bctgr and bic
Date: Sun, 20 Dec 2026 13:33:31 -0500
Message-ID: <20261220183327.73855-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122038-vacate-squatted-14ee@gregkh>
References: <2026122038-vacate-squatted-14ee@gregkh>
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

