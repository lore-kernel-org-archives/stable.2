Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192868;
	b=h0/h4zyun9M6g8o+G7p7TAjDhrs55b1Ij4K8nPEenut6qe0ofHG19Fc0SbZXtPbM5bNi
	 M7FQ0Bx/rDqpx6ChS2zrHll1GbAuSQf6bE18hC5jCNLmyE95h1JfA6GdcQbPV5S3iSZu4
	 yKGw0y5m4OJNc/x3fPOKitKneE3Pp6OlYsV4GW2HMsWtpd0Me9r/1gxiFIxaHb3wkTqXB
	 fI/kredBcbYOvexT7W2XUKZ8h6P/uMsOWUze1dJ+A09Kx7edefY4jXQ4Xmo+5kNvmIDLu
	 32NAfbye1mBzKC0CstjetA7briN2zlXQeiQuDlqpX4K6cZuTyBzEG8N35gadghcV63g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192868;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=AT8YbzANYLbHvkPq32Rte4SyePqJc3LvDJz3vZrEN5o=;
	b=B+iTQNRpJgfNDoWKW7+2qk0Pz6EyLPtwWuOzILxzpkzIElP2Kum28PKcfUo3ksBafbp7
	 YylwA3V9IYMnqlVypp9nRks0NT38tPwRs9MKbDtHMJO2IR34Rt9lq5CUrTO0r2/qY/svJ
	 +Nv/TtwLdZDHFbCve+ZSNnZvEwmSap1+/S4JKsjtF77yBiElVmnucReP8XjAx5DX6zJ3L
	 qHRRf/DLXK1PTAuAyOamL0ooXIY5m22WY/M3vp+9RFyRdltuBSavNx1Kw91xhyPkLvRLC
	 PuYMrZ5M0HMoyy7le6ZZKI92an7E+dPPV/a3bVpvRN0svFwMJUM6qilhr+2N1nAPOfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=yVnRWSAf;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F12606A31A;
	Wed,  2 Dec 2026 06:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3F12606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=yVnRWSAf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1796192824;
	bh=AT8YbzANYLbHvkPq32Rte4SyePqJc3LvDJz3vZrEN5o=;
	h=From:Date:Subject:MIME-Version:Message-Id:To;
	b=yVnRWSAfgoi32QTPfjXP5pbKkdLQwp4ELlxs0KWBFXuJFWCEpkcWKsKmMu5nUdS1S
	 OxOt3UzCwm4sNXUkZSqa7OwNQREctS1nUpv48iFmUAC8J2OIl+hR1zg3mNyacuZf8N
	 /Iyweye9+u4N4TlLMrDfH4jEoYxToGowXmtme7AI=
X-QQ-mid: zesmtpgz7t1796192819t4ca0b601
X-QQ-Originating-IP: ljw6ASjfRgvtBnATKEyu+DQBRs2NZOz14hjISQLE/Ns=
Received: from [127.0.1.1] ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 02 Dec 2026 14:26:56 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13635085942873492102
EX-QQ-RecipientCnt: 17
From: Peixin Xie <peixin.xie@linux.spacemit.com>
Date: Wed, 02 Dec 2026 14:26:36 +0800
Subject: [PATCH v2] riscv: cpu: Fix incorrect cached machine IDs on
 secondary harts
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261202-riscv-marchid-fix-v2-1-df424036f330@linux.spacemit.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NzQ6CMBCEX8X07BK2aDGefA/DobaLrJGfdKHBE
 N7dgneP32Tmm0UJBSZR18OiAkUW7rsE+nhQrrHdk4B9YqVzbRDxAoHFRWhtcA17qHmGgmxhSu2
 RclJpNwRK8e68Vz+W6fEiN26irdGwjH347KcRt94/f0RAMN6UZe38+WTw9uZumjMZrKOWx8z1r
 arWdf0CkJLCdc0AAAA=
X-Change-ID: 20261118-riscv-marchid-fix-3ea3672d1e0e
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Guo Ren <guoren@kernel.org>, Conor Dooley <conor.dooley@microchip.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, 
 Inochi Amaoto <inochiama@gmail.com>
Cc: Palmer Dabbelt <palmer@rivosinc.com>, linux-riscv@lists.infradead.org, 
 linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
 stable@vger.kernel.org, Troy Mitchell <troy@kernel.org>, 
 Peixin Xie <peixin.xie@linux.spacemit.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796192817; l=2271;
 i=peixin.xie@linux.spacemit.com; s=20260727; h=from:subject:message-id;
 bh=q2LdxfaH2ZD6MxKQ9IXdBNQpp4h50bdjb2KyPOd+Ui8=;
 b=1skyGy2z3Fd6rZtcqn9G7Wh9ZFNAhKUNP2HoNHMG98Iz4oUY0/KZszImMgHBcwfolbESv4Mts
 xoIBZjM8NFgBIkJd9kWJsikCmjeFfBkuwFomqwzLB836Z92Ny7Jwf2f
X-Developer-Key: i=peixin.xie@linux.spacemit.com; a=ed25519;
 pk=jczO0FmEQZBoClfXslkwCsHKDmSRchQ1hQr8W7yiiXg=
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:linux.spacemit.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MGQsPUAtswmvK2QjJHuZMDzhjlOU8tVrVXy29dDGrIAwwCGWefW20HdW
	Uf68uNRdL7Jc4agfKxVToNUiTgT1+j+Vc+fQ8Kpg8fJqzXwZxmiekg9ObtS3s2o4YnTUbDt
	4tJfa6HuqI99WnJ2uvUCovNI//hfN/PmKwHciSD733TUp2AZcrPPlNk0tVr48hT54t6IAkC
	a/Dq2//RHb9XwMG8QTxtKf4MnfET6cLsY3YMABxTPmjPC71atBJsuIGEEs5dqZd3Z/PvRM0
	6dwn7B2mInsRrumjS/ehxFOFPEMny4vZnnPddRziu6f/JgZ2kyO08ZkFSzdWrYtmgLqKe6D
	wPgzyzQ0oYMaIU6JmOKxYwS48bWtBl62mJGl9FqBc+wJNbxns9h+3QW9b6T6P+MN6HQOEfX
	EbZGZsZ+hPMRgUFWAy5nzJ3iTzBtl9RMp99PB4aI9fImb+fetIV/MPTH/kflmOO7Z/z6iYw
	DkRSBw1bvLB5trf9VpQhOw86crqaFUU2ByGj79+QqWuKFZBhdbNAgD5/LXMiXOFWob59jdT
	d4VHJStgMe0SJEcKxWOXIBMAVvI6cWU3tCt0HuNIfEt7MK2d7wvSq4/Y1DIe9P0omaaoMbg
	FEOrd1F5v1quHtxDpE2gz8VyHGzMMHcn7USVKPxg+dZpSDkcwDLPGpLO8SRieDjNB6VbKP3
	Vjje4p58jtY8Y2v43R9mDElPV5vIHFo+JtZ8np8cZxfFRaO1VDSjjQNtZFOhW317TouHgLg
	i5rMg5LsRJEuxU4fLTroH+Z/KrHkWqBxrY21YO8TkurAZz2hDlBEsSp5dDqgIlXnuOb1Ss6
	KyuisIZxVVyQRyhI1jmo8wS2WIlnzlLGkAGpRzzZKnG1NgBmzG+DZwHYYQ+bRelAkkB1M93
	ol6+ySW0ypcLVplGhdfEqH2elhtrGY0t3VT0H8QcdJv8g5IeYLFNiObZtQKMmz8RweBMzzt
	R6loBi8Q1rXuiBSARSQUaUcPPAOH3sQqvd50H7XBtXxYiGFTqCt/zDqdMJiEUqApgyxAIlY
	g5ECwJ0iQwgHGlZQ8IbxWy3vqfXCbBGqRf5dKkXdJnkyh3xqv6RdRArfTorLI+9MFNcFowx
	saMY42xDxbMH4vzpqRHLwXf3fcZyiwhl0EUYEosnr3XgVloKSqCF8V4tz7chrZRWTbKDKhP
	f0Uw
X-QQ-XMRINFO: Nq+8W0+stu50tPAe92KXseR0ZZmBTk3gLg==
X-QQ-RECHKSPAM: 0

During early ISA-string parsing, the boot hart stores its mvendorid
and marchid in riscv_cpuinfo. This happens before setup_per_cpu_areas(),
which copies the static per-CPU data to each CPU's allocated area.

When riscv_cpuinfo_starting() runs on the other harts, the copied IDs
are already nonzero, so it skips reading their own IDs. As a result,
secondary harts can retain the boot hart's IDs.

Read mvendorid and marchid unconditionally on each hart, as already
done for mimpid.

Fixes: e482eab4d1eb ("riscv: cpufeature: Fix thead vector hwcap removal")
Cc: stable@vger.kernel.org
Reviewed-by: Troy Mitchell <troy@kernel.org>
Reviewed-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: GUO Ren (XuanTie) <guoren@kernel.org>
Signed-off-by: Peixin Xie <peixin.xie@linux.spacemit.com>
---
Changes in v2:
- Collect Reviewed-by tags; no code changes.
- Link to v1: https://patch.msgid.link/20261118-riscv-marchid-fix-v1-1-6d677fcd5461@linux.spacemit.com
---
 arch/riscv/kernel/cpu.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kernel/cpu.c b/arch/riscv/kernel/cpu.c
index af84b97af3a1..64c0c83eff76 100644
--- a/arch/riscv/kernel/cpu.c
+++ b/arch/riscv/kernel/cpu.c
@@ -197,16 +197,12 @@ static int riscv_cpuinfo_starting(unsigned int cpu)
 	struct riscv_cpuinfo *ci = this_cpu_ptr(&riscv_cpuinfo);
 
 #if IS_ENABLED(CONFIG_RISCV_SBI)
-	if (!ci->mvendorid)
-		ci->mvendorid = sbi_spec_is_0_1() ? 0 : sbi_get_mvendorid();
-	if (!ci->marchid)
-		ci->marchid = sbi_spec_is_0_1() ? 0 : sbi_get_marchid();
+	ci->mvendorid = sbi_spec_is_0_1() ? 0 : sbi_get_mvendorid();
+	ci->marchid = sbi_spec_is_0_1() ? 0 : sbi_get_marchid();
 	ci->mimpid = sbi_spec_is_0_1() ? 0 : sbi_get_mimpid();
 #elif IS_ENABLED(CONFIG_RISCV_M_MODE)
-	if (!ci->mvendorid)
-		ci->mvendorid = csr_read(CSR_MVENDORID);
-	if (!ci->marchid)
-		ci->marchid = csr_read(CSR_MARCHID);
+	ci->mvendorid = csr_read(CSR_MVENDORID);
+	ci->marchid = csr_read(CSR_MARCHID);
 	ci->mimpid = csr_read(CSR_MIMPID);
 #else
 	ci->mvendorid = 0;

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261118-riscv-marchid-fix-3ea3672d1e0e

Best regards,
--  
Peixin Xie <peixin.xie@linux.spacemit.com>

