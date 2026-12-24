Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.92.39.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109289;
	b=K7TvLK/dfcCLbQxWbxozRmKgtC73GyQV+ZYKy42XV08nyYqsDTZe4NPYxhM/xqrM7nps
	 JZP//ufJbDOhsMP6s6wL7Fse3BWhFhYZEFmegVKb+3m1CEr0UPPOS2QA7PIIxnc2YfwsN
	 3DR5PoDyByjVu6IzcyzcSlKZD+fdo0pAtOarl0thlZm/+sRHSu8jdHL9sm33xQkEnaulZ
	 gKklGa/ssPvflg4oBFdtq3Oo+nNJeEzMET2o2D0W2oc/MSbqZK6PnpSs+DXBAGNt+Dxbe
	 nTI8SmkIQRTZowSEW9eHjJTJPWFgYuHFMu/p/z1/xDSKRwWlqI+Df8w1VCuaXcYE8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109289;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=ns5vpVBTz02IywUSjNAzSba9MPYugVkrLiW2ZCRxLI0=;
	b=1eLO19nS8zP5G8XfahbrVy82t2kRcGdvd8c8zwR1nM2e1pEJD3VUe/c69fp8C7y51qhN
	 vUvSPQp/LnVEoWpr86QjI4pJ3gNFNo76C9BXg86Yc11rIZiCwG6a7wEYMR/rDu+WgHp8N
	 +GZZWxU0AG9lyAU0HT8V7d6jR+cuPhDvUDPSmzy49SeRc6Sc9i1cUKS0v+2wt7NHHkocd
	 5gAZgArpQNTSJP7OPRFRPFQTzcrIV5zsDf2NjsPFwMTrDowuS9dGX6qWUSD6TNVKucBfE
	 wSH4gR7O0zK7Rz+gCsBaFmlek+3Oa3giC4o+NY001eqMxGjdsBmUN02XaEEQYTEA8/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux.spacemit.com;
	spf=none smtp.mailfrom=linux.spacemit.com;
	dkim=pass header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Sb3AHmYH;
	arc=none smtp.remote-ip=54.92.39.34
Received: from smtpbgjp3.qq.com (smtpbgjp3.qq.com [54.92.39.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BD2E606A31A;
	Thu, 24 Dec 2026 10:48:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BD2E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux.spacemit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.spacemit.com header.i=@linux.spacemit.com header.a=rsa-sha256 header.s=mxsw2412 header.b=Sb3AHmYH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.spacemit.com;
	s=mxsw2412; t=1798109276;
	bh=ns5vpVBTz02IywUSjNAzSba9MPYugVkrLiW2ZCRxLI0=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=Sb3AHmYHIfnZAWUEyxgSNfySMslM8CPWvnGEAz2O09YUk9Y5ronSSWplSy/Zm0alH
	 6uUTOF9E8NvuXyk0yN0ERAdcKFvBgaIbN+6AzkDbc2+bedhrILoQGHwAU+fVb0RDKZ
	 4sVY29UTBbLa50TiwKWPxHw9raTgz2PKrH9NovYM=
X-QQ-mid: zesmtpsz8t1798109272ta4a5fbb9
X-QQ-Originating-IP: FEaySuHO6uS01h/TDGWs/dtgRrZ3HVP5WgZPK7xRYFI=
Received: from snode2 ( [120.237.158.181])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Thu, 24 Dec 2026 18:47:49 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 14907187023779536828
EX-QQ-RecipientCnt: 15
From: Liwen Wu <liwen.wu@linux.spacemit.com>
To: sunilvl@oss.qualcomm.com,
	rafael@kernel.org
Cc: sunilvl@ventanamicro.com,
	lenb@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	wang.yechao255@zte.com.cn,
	zhanjie9@hisilicon.com,
	linux-acpi@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Liwen Wu <liwen.wu@linux.spacemit.com>
Subject: [PATCH] ACPI: RISC-V: Remove obsolete IRQ check in cpc_read_ffh()
Date: Thu, 24 Dec 2026 18:47:48 +0800
Message-ID: <015480A9144297EB+20261224104748.2349861-1-liwen.wu@linux.spacemit.com>
X-Mailer: git-send-email 2.55.0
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:linux.spacemit.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: OEEyPyoJxn7862tsfEfJFfxA3rFxSnMrYQAxBZ46VMe16z1td7oM042z
	eWYQERlCKPxISeDcocTkrEYMeJzW8k0ZGKscLxPcQRBUn9gyD0kxFtzGOggdRbWo6Y0qfKi
	xLO63xAvQzrVQ1kU2gGZEZO8V0gAYco314nrnUfW7N7f9Kq0v5QBMpfZmf9iUV0IWeVwRYF
	Wd1m6zl88oiGu6HhG1kVZmxk+W+0NhHj6R+TsEi4SQxSh1egZeVGn72RgeGOsZ9ehjQFuW/
	pE0Hx4dvJIXXf/SRyP1VfoGbi1ebXtGULpsz3HU5S3MZX35hIFFbvZCf/5iXtf+Eki/z02R
	QfWmmhvIxxK15j6vr5mdDpsIwGbhxGatPTJGuPxOssQjwjp/ZTWaTSKGri5aNDt+XKtjI6n
	efW7t4oYauHuGEwVW37lJ4jI2aJ+H+edZbaxrLvtM2FIrTNkseeATk1Fc5Bfps+dKZE3LIt
	UUGlxcP5JjI4AJN+pvPFtMJGHGCeImMGdPA3dtyj5fC5b5id3ZKPe5XXrJxW+E4YiSw+j3+
	aff1repGX/zHbu2AbD7BTLq410aXcqtqYAwbpksaRZCpF6zXap9CRsD6taYqDL0f4YzaQx2
	aFvzIuM/+8AtO0PsDESCUhzP/H97uV7elH/ZntLcGTsM4BpN6b9cO7SfvsV6/TcLaUmpFzQ
	cY01CHlRIMp2daQtOdiKgDp5QZ8s2zH76qoQ50h5R6r6e1lQQm04Wmmu+sRvOIuxh5jJZ7K
	IDvQ+emiV2yEnNd6L7B7ODdXAG/8Joz/aOWPcboA6V+S9cSwJ+7Qdy+LKhKhxLHw7N86RPk
	6PcWrNiR+PUxlwKEIxDv91UdbbEhtqrRYSACNUEJ93WH4sDogMCpDTNZfnxxC2USNcgWwuJ
	EWkfXikXna17eDqDEIGEy5VeGq1SlFnUU3aYHOUF1l5i6OXGLtsCjfX9fy6ZFdlxYoghkHr
	WrTl5iXwIwO4Bs8y6QB8B4jGT+x8+YElqsJxQAwd5C5Bg+yl1zXG9ubSDh0EPuVXi9ga+XL
	Nu9+UDKs+v4JUkjX594cDa/jCZllFiSC5KPry/cuB3LWL1EZGq
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

Commit fcd035659dae ("ACPI: RISC-V: Fix false warning in
cppc_read_ffh() for same-CPU reads") added support for local FFH
reads with IRQs disabled. However, the original IRQ check remains
in place, causing cpc_read_ffh() to return -EPERM before reaching
the new local read paths.

This prevents CPPC FIE from reading FFH feedback counters from the
scheduler tick. On a SpacemiT V100 server, the resulting warning
flood during poweroff prevents the system from shutting down.

Remove the obsolete check as both the SBI and CSR read paths
already reject cross-CPU accesses with IRQs disabled.

Fixes: fcd035659dae ("ACPI: RISC-V: Fix false warning in cppc_read_ffh() for same-CPU reads")
Cc: stable@vger.kernel.org
Signed-off-by: Liwen Wu <liwen.wu@linux.spacemit.com>
---
Tested on a SpacemiT V100 RISC-V server with 80 CPUs. With this
patch applied, CPPC FIE works correctly and the system powers off
normally.

 drivers/acpi/riscv/cppc.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/acpi/riscv/cppc.c b/drivers/acpi/riscv/cppc.c
index 6eff147..774816a 100644
--- a/drivers/acpi/riscv/cppc.c
+++ b/drivers/acpi/riscv/cppc.c
@@ -99,9 +99,6 @@ int cpc_read_ffh(int cpu, struct cpc_reg *reg, u64 *val)
 	struct sbi_cppc_data data;
 	int ret;
 
-	if (WARN_ON_ONCE(irqs_disabled()))
-		return -EPERM;
-
 	if (FFH_CPPC_TYPE(reg->address) == FFH_CPPC_SBI) {
 		if (!cppc_ext_present)
 			return -EINVAL;
