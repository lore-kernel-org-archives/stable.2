Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762362;
	b=AuLYI/duHnsHPolw0PLo3Wgo2p1E5u87xzIeUBHFjepVXMUEHCbhqEmHdmCyKT+MPn7O
	 284sEWhiUKfS4Elk6UDuLzDkRW5a8YpRyKwYH4i1ZIubjxJeOtveTw214sveXdUs6apeu
	 Ay7Mu+rETr+zVcNN04UE8/mE5FMAgdPPtFdSpGliGrzYk4gDdZ3lmypcAulB7mSvds/w8
	 7BnIVPCjL0ppM8/kexqNVLAljqDdlZRztsiN3NhgF1jlYZbwvcQM8dU/J5B36/yZv1iVB
	 /Eq4M3K5m17nUHio11nnuJ0AlgfdHuyWmwptU7ywI0Y+4597L76Cuercjpm7CsSlBeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762362;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=iYBlLWfseWt8CiZ8nt9Txn/rX5iXymbtUqMm/yNoOMg=;
	b=EKBTX49lc2irK07LBg2mgJkDoOLFvx9dGp/2F7ji3FH2rk+KIIWN/jURXNCH6/ynRx/t
	 HLvcWRqQQwFa6hTETB0/LbaxVdncr3tZwwzsT1WI21I7fjTZX9bnYPirP9btdB9uRNGZw
	 792G7qrykSArJP1Bj+XL2t2N+MIXK7/dFMzRtq8zIUv4uuksh3GzSfmG1ZmNX/sjPQZj/
	 vHN47XMcV0ZOaV21vA8X8Ky0ULvQEROSzGTS0kdSEbifatq0OVs6NpJrtvsH1O20ifoUc
	 askrl2EaVdqoFS5Pebu7PpN+FdA5NZakBnVJRAvxV54/afIIfcbO+QuNrNCk9n0uTiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=MxcsYKVP;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F0C0606A31A;
	Sun, 20 Dec 2026 10:25:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F0C0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=MxcsYKVP
Received: from PC-202605011814.localdomain (unknown [222.191.246.242])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7190e988c;
	Sun, 20 Dec 2026 18:25:57 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: Russell King <linux@armlinux.org.uk>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Runyu Xiao <runyu.xiao@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ARM: sunxi: mc_smp: Use readl_poll_timeout_atomic() under boot_lock
Date: Sun, 20 Dec 2026 19:25:56 +0900
Message-Id: <20261220102556.4082589-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa292fc97fb03a1kunm9c35f055abaeb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSkJNVkgZSksZSEMeGRoeSlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUlVSkJKVUlPTVVJT0lZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pPSExVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=MxcsYKVPmsA0z0d6xySbc4jRlh9DPG33CmOCWJr3Dz61FBZ2WCBH9RuOcaANTJ+Wl/14q71ouqoBmmcO9umpZzm+Wb8FO8CQGoXbCidKlsyjl/0A8LoUlwm31lscX+O9PJX4v+ENOrHLI6Ua2lPYbcYTm6RpQgqT28Phqln09J0=; s=default; c=relaxed/relaxed; d=seu.edu.cn; v=1;
	bh=iYBlLWfseWt8CiZ8nt9Txn/rX5iXymbtUqMm/yNoOMg=;
	h=date:mime-version:subject:message-id:from;

sunxi_mc_smp_cpu_kill() acquires boot_lock with spin_lock_irq() and then
calls readl_poll_timeout() with a non-zero sleep interval (POLL_USEC =
100 us) while waiting for cluster L2 WFI. Because readl_poll_timeout()
sleeps via usleep_range(), calling it while holding a spinlock with
interrupts disabled triggers a sleeping-in-atomic bug.

Use readl_poll_timeout_atomic() instead, since boot_lock must remain
held to serialize cluster power-down against concurrent secondary CPU
bring-up.

An LLM assisted with this patch. Our static analysis tool flagged this
issue.

Compile-tested only (ARCH=arm sunxi_defconfig W=1 build of
arch/arm/mach-sunxi/mc_smp.o with Clang 21.1.8, zero warnings);
runtime behavior was not tested.

Fixes: 7cbea6327e76 ("ARM: sun9i: smp: Support CPU/cluster power down and hotplugging for cpu1~7")
Cc: stable@vger.kernel.org
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 arch/arm/mach-sunxi/mc_smp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mach-sunxi/mc_smp.c b/arch/arm/mach-sunxi/mc_smp.c
index 277f6aa8e6c25..084551aa08ae0 100644
--- a/arch/arm/mach-sunxi/mc_smp.c
+++ b/arch/arm/mach-sunxi/mc_smp.c
@@ -581,9 +581,9 @@ static int sunxi_mc_smp_cpu_kill(unsigned int l_cpu)
 		goto out;
 
 	/* wait for cluster L2 WFI */
-	ret = readl_poll_timeout(cpucfg_base + CPUCFG_CX_STATUS(cluster), reg,
-				 reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
-				 POLL_USEC, TIMEOUT_USEC);
+	ret = readl_poll_timeout_atomic(cpucfg_base + CPUCFG_CX_STATUS(cluster),
+					reg, reg & CPUCFG_CX_STATUS_STANDBYWFIL2,
+					POLL_USEC, TIMEOUT_USEC);
 	if (ret) {
 		/*
 		 * Ignore timeout on the cluster. Leaving the cluster on
-- 
2.34.1

