Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797272545;
	b=JuiIR30zdas5LbHYbC17HZWc8CcFx/vIdQXUc7Meza33lOo+aBA7xFHYHoJ7kexsa5uc
	 G3BhBc3WJ+rO7EYfUGZw0/NoO3VCll0m0Ov0BLQRXBvvPZO5ci3AiN4QY9G3Cdw4X8XAs
	 wczDPhXxGU5WVPWoFGl3YP7C/WcC7xSeGoUunJE4+uRi2VyLXevBFjr1giTdj9c5Xfgth
	 QQHglFqGBIbPRKs3f+DyocJni7Vz0j6tY0FrSqor/0zKP7kJaph3hux8BxV19kswUWmqa
	 cr1tdzl4dLC2FAULlPZ6tev8OaxodpJw5iQvkhYgb9HDvPeZ9D32Hz0LMYV/IZUWJCA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272545;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1uHhs7sHe1rKl6we7vDTJe/TeD16QiXK5AwiG5Gksbw=;
	b=m1pTcCjN6F+hBg7fbiaEDRCywGF+QT9nvID8DWs003QemLOAFEsWD1h3ZoNG5Gk8hVnI
	 NU+pPvrFFuGqmgAoImjq2xbkUBxyLvjO3lVAKSz/GSZ3p/u5Uh/+A5PwjGuxvjJJd/XH+
	 73YLaJJGYxObp+njZa+oKEX0tNvihUN6cwV8utvApfW6kiAyy7ZSLxuJMoCnsnoDt18NR
	 ov2xrXKhjlkiqX8We2WAIZuo77v4autN/4P85JLixTCqPVoBNQlvkqac4GhXF5o4q9axY
	 W7k1nbJ70fBm3bfilEeaLyuKayohk+dkMwHlCOSw5g8cvm4lnWW88ahYpSRPyrbGkpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVX95XkY;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90EC606A331;
	Mon, 14 Dec 2026 18:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hVX95XkY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797272545;
	b=PW6ZdDpJznCPbKGeZlu7VpzLfj0NfE/fEGxPBDPPJG2mOTHMsgu7VMl3Gm+YKSJ4dRq9
	 mFK0Vbc6btWZ/nFhaq5X1zb2fWsKVHewJevDsGayK0K7kZ90CdKs88ZeQAEWpUpbncKfZ
	 fd1T0O+ijeYC3A0JrLWtuyiRZphIYrGrCocxVOPpCbItnaqQXP2v5CNRtcVHipRQU+po0
	 qt0EmTw5gmhZcDkKeDmBjz8n6G0Z2VdKeO4keL9RCWINzFCcGOGRYs3Ara+gUlWld9uIb
	 WIA1AnT+Gr/dtSfFYLjj6Yj9YDihLKlwQN6yvdJElco42IElhdTkZnoYyfXg0Qga0ZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797272545;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1uHhs7sHe1rKl6we7vDTJe/TeD16QiXK5AwiG5Gksbw=;
	b=HAG5fXs4FWa+TjJ1O5zT6BEM16cTrCjc5VCGwNoJrmo5zdXgwClH4P5lk8JUC1/GD2HR
	 tVhoSAxNXpysXPyT9RQka+NpK2+rhv4CtbSh6iPBiBWHaVpdo6TugYSRDEnRMU3fbWfd9
	 4ss/bz1Itvvfj4BiANpKA/D5uCu6sE2jeWSJP4tO5x2OrWSDei2uG1GJjppDCHhTA+0I6
	 mJtx1KIogxU9v3bMlewKwpGZrYESn++L5G6VqWLPC4AOAYwMg3Jlf7wgMzndYt59a3dIQ
	 jPtIpjMCk0M/yylOYJEoUTtvTUIpZLqhrLXVHE4t+uUn/ljZfEyJ2CY4YrPRz3JIejw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 149A91F0156A;
	Mon, 14 Dec 2026 18:22:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797272545;
	bh=1uHhs7sHe1rKl6we7vDTJe/TeD16QiXK5AwiG5Gksbw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hVX95XkY+8tLp6lQgKLpgLbc+8T8krcJU0JjKcxj1GBhzsJpjY9LMzLdWwt647efF
	 5cK0L4XxU4JQpOfk+3k0V4TG/lNnGy4e8qjx21cLe8XCnGr/j9tzG5uC8EFQaN294v
	 H0KRR6Lwy1Hbi+a+7s88BLvmz2lZJDOkyCEuT343SLAG8rxxDdYIvUC0LdkPTT6k7/
	 nUdhk2ZuyU4LZJPdx6/k2G4pi9kMaCPwaFM8Wb9XwZwDB7n+JZgrbpdxzYDWrejb98
	 wimG+44gRzpcG3upgMVi2i7xNN/s9sBy9L98fJFyhGjGol0MhstrmrjOQoMxBV5Mlw
	 14eL9cfX+DZHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9439553CC3;
	Mon, 14 Dec 2026 18:22:24 +0000 (UTC)
From: Gleb Pesin via B4 Relay <devnull+dormancygrace.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 20:22:23 +0200
Subject: [PATCH v2 2/2] riscv: Disable the xtheadvector unit on kernel
 entry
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
Message-Id: <20261214-riscv-xtheadvector-vs-v2-2-c40e59b94766@gmail.com>
References: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
In-Reply-To: <20261214-riscv-xtheadvector-vs-v2-0-c40e59b94766@gmail.com>
To: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Andy Chiu <tchiu@tenstorrent.com>, 
 Charlie Jenkins <thecharlesjenkins@gmail.com>, stable@vger.kernel.org, 
 Gleb Pesin <dormancygrace@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797272542; l=2157;
 i=dormancygrace@gmail.com; s=20261006; h=from:subject:message-id;
 bh=hAvFfePOGjb9QCMHB/79ALgyHmKQipKKf9OCXH3w8dU=;
 b=RihTXCKcrHQlDUuNkAiKSYzJwNiyXoLlA3GLtxnSIuspxhkiNmk1pr7+Fa8xlDPugW89ueRCL
 SrUg8QeeYYdCFQqdxLgbMJXG3RGs+eH81qta+FLac3J63dryGBUY39f
X-Developer-Key: i=dormancygrace@gmail.com; a=ed25519;
 pk=Ha8pk6XE0bhPh/mNtu1MKWgYqiX+CxZdhLyDR1rgD/M=
X-Endpoint-Received: by B4 Relay for dormancygrace@gmail.com/20261006 with
 auth_id=1121
X-Original-From: Gleb Pesin <dormancygrace@gmail.com>
Reply-To: dormancygrace@gmail.com
Content-Transfer-Encoding: 7bit

From: Gleb Pesin <dormancygrace@gmail.com>

handle_exception clears SR_FS_VS on entry so that stray floating-point
or vector instructions in the kernel raise an illegal-instruction
exception. xtheadvector keeps its vector status in SR_VS_THEAD
(sstatus bits 24:23), which that mask does not cover. On 64-bit kernels
bit 23 happens to be cleared as SR_SPELP, so the T-Head field is only
partly reset: DIRTY becomes CLEAN, and the vector unit stays enabled in
the kernel after a trap from a context that used it.

Clear the whole SR_VS_THEAD field on cores with xtheadvector. The status
saved in pt_regs still holds the interrupted value, so the vector state
is restored on return exactly as before. Other cores keep the current
mask, because bit 24 is not part of the vector status there.

Fixes: d863910eabaf ("riscv: vector: Support xtheadvector save/restore")
Cc: stable@vger.kernel.org
Assisted-by: LLM
Signed-off-by: Gleb Pesin <dormancygrace@gmail.com>
---
 arch/riscv/kernel/entry.S | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/arch/riscv/kernel/entry.S b/arch/riscv/kernel/entry.S
index 628b85e..4828dc1 100644
--- a/arch/riscv/kernel/entry.S
+++ b/arch/riscv/kernel/entry.S
@@ -16,6 +16,8 @@
 #include <asm/thread_info.h>
 #include <asm/asm-offsets.h>
 #include <asm/errata_list.h>
+#include <asm/vendor_extensions.h>
+#include <asm/vendor_extensions/thead.h>
 #include <linux/sizes.h>
 
 	.section .irqentry.text, "ax"
@@ -176,9 +178,14 @@ SYM_CODE_START(handle_exception)
 	 * actual user copy routines.
 	 *
 	 * Disable the FPU/Vector to detect illegal usage of floating point
-	 * or vector in kernel space.
+	 * or vector in kernel space. xtheadvector keeps its vector status in
+	 * a different sstatus field; those bits are reserved elsewhere.
 	 */
-	li t0, SR_SUM | SR_FS_VS
+	ALTERNATIVE(__stringify(li t0, SR_SUM | SR_FS_VS),
+		    __stringify(li t0, SR_SUM | SR_FS_VS | SR_VS_THEAD),
+		    THEAD_VENDOR_ID,
+		    RISCV_VENDOR_EXT_ALTERNATIVES_BASE + RISCV_ISA_VENDOR_EXT_XTHEADVECTOR,
+		    CONFIG_RISCV_ISA_XTHEADVECTOR)
 #ifdef CONFIG_64BIT
 	li t1, SR_ELP
 	or t0, t0, t1

-- 
2.53.0


