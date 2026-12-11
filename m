Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021087;
	b=VJ6kSjUWCm8hMw+KUMAjUp7PUMcr+tuuc3XKMOnRKSR2Y0njyrvaeKOtMoT6FqgSQcVl
	 q6jgc7L08YdkE2ei+m1RSensGMjPrtAGnBrEK4BsK4p1Ep8GSSAXHqJD+3FdKFrkaE0tw
	 0tasRBw4VBy9D+FAp5f8fzGUmRf9Osuo77QlCgBCstco1yPMWREABJ1y8AakLTzUXH11I
	 CInY4Sw4uAFBIGR+IkMaxCR59AfQ3snRQIfs8ucIVaBBLgAEshnQe/zthI+7XTcKgjRmS
	 JKWmV93y3n77PynAs6ia3jhM4r0reLtvoGRpp2X824HpQT/u52CN+2DXvBwpVk9xQIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021087;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RMFEUuaZkQr6Iu25DoiMjKWRZRslfzfLNDIfocQSZ7o=;
	b=nvrNDJ14B2ab1/MOy7qrzJM2uHgBh1qtxKo0b4mWZV8/X+q9x6GJgAMbewfNExg//63t
	 X3T98Wgj4iqdmeJKBKX7fjOjKiprAVOR+nZ4S/7yMK2Hk5cQ42Hr2iIZFrwXy78mAmu9i
	 2AkEv9Ao4qgnXr8giqp6bGS4Zaxiym8H/oL4vd3q7PfBuDZbHRgUYNU2dd2c7945ruji/
	 xYe2LcPMyimMdkp+NBIHTPhVYXcDb+ZC5b1fzH4b0eiMewgIT4Og/we4nIPmzbPyzK4KS
	 mvI77QSJuM32tNR8CwHNG1bcjwuRxfEknpaSPA11mRdM4Nx1RBIY0Rm03x95XbPlg1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3jIjieL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85091606A685;
	Fri, 11 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3jIjieL
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021087;
	b=eKiygtcC7dQbLHRy+fOg5voXsDZw9UyK7JuZwpbJCQ5v9dmV9RN/oP0YR9tqywJpanlf
	 znVz9f3Yac3j+UKEQ8kXScx7tO6SXWbW2h64XZigBt1/v/0iUW2PPqAFq/FQk+5Ok6Plm
	 9z3Vml/FwQXiYKBKc3ZrDgnBq3Ynke/8o+64XDwWJURKMRk5vhAJaU+Z59FuNTId9yj8r
	 nWYoQno10VKgKBE1HNt2LOaC/lXXv0HGupLT9NbbvMzRGrfsLdMFTsXRFXMlRtoncT3TN
	 27M0Y4XeekBktjwuD0guaZZbHADKS5MR+Sf7FxXXKLL6qqqD/KF/fszexj/QuG5ff3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021087;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=RMFEUuaZkQr6Iu25DoiMjKWRZRslfzfLNDIfocQSZ7o=;
	b=pPNzKb6wNEFmacSSbqB+9TagnJ9zRhCNJRLIAGDYPvieGUbsw4aKrKoUQHNpbTnY0wns
	 x+SqZVnwBtx3ujgOzFEp/gDdK0pAoi0jc3aTljjr08sonYuoWMeBkhyuly+iMwPDGj6nn
	 n9fzFcxjyncNuOf37wdUWKcuPWFVgYWPrRy+tA7IFH3epvoVg/2FqAH5BO0agK4S0jtZf
	 HY7oyB9jWEtoMY61cKTUToI44j8uiiYGHtlaDd/o8JmsC8NOjqrOYup8ekrxYqHNHFJ6L
	 +YkvGAPAVUkQHFWzvpm/RS3n1JLy7EI6fxX7flyES+nf++o4Wce6bh91/zZaXKw1pTA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E04A1F0156A;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021087;
	bh=RMFEUuaZkQr6Iu25DoiMjKWRZRslfzfLNDIfocQSZ7o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=m3jIjieLqSMSEBqkwN2og512XLH2k+IIR/UWDWovObr3PEQjhqshA6e2DW1s4iqDS
	 WB1kghbq8oLuGJMJtf5AHFQoRJ+fC+kb0++fNMZ8cI4j6GpqEfMBnpa0bopoU3xb4R
	 Kb/8zYCU/p1Gp+eScTK0MQrco8fqDJrwJyMvSX/t8v5AztXW8GwXaozvzFL2QlYHs4
	 Vqw6/QlvL3mLQbf5inFBLc8jieQD5MgEZGwYiDIfbc6wLGTKPN8mCwL0WnZQi8R9vU
	 Y50CtKZy/6IL0UnSnc+CTV89yD9pr41IlC1igtLe6FMWJiSZ95eecBQiaK4DGqyeTG
	 HlnYRgplm5foQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8F42552A4E;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:27 +0400
Subject: [PATCH net 4/9] net: wwan: t7xx: Add a delay to the atomic polls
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-4-733ff4626976@proton.me>
References: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
In-Reply-To: <20261212-b4-t7xx-fm350-s1-v1-0-733ff4626976@proton.me>
To: Chandrashekar Devegowda <chandrashekar.devegowda@intel.com>, 
 Liu Haijun <haijun.liu@mediatek.com>, 
 Ricardo Martinez <ricardo.martinez@linux.intel.com>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>, 
 Sergey Ryazanov <ryazanov.s.a@gmail.com>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, Maksim Kukuruza <cyeteam@proton.me>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=11048;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=eV+wwiK4xpTuje71H24eqvaUWeKv4ZAH6z4F31FEcEY=;
 b=VSD5Y/OMi5+TV4DRI+2EeaR8R0GoJICZI54WGoeFbzFClR8SGZJ6x8Zms6AgjPB6fo2pyeQm5
 0o/nyCbcRqYC4CtLptqrmMnRLKsBYFGOTxhrDdkVWeF9MyzDrDaaCMz
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

All but two of the ioread32_poll_timeout_atomic() calls in
t7xx_dpmaif.c, and the read_poll_timeout_atomic() call in
t7xx_mask_dlq_intr(), pass a delay of 0. Since commit 7349a69cf312
("iopoll: Do not use timekeeping in read_poll_timeout_atomic()") the
atomic helpers don't read the clock. They subtract the delay plus 1 ns
from the timeout on each iteration, so with no delay a 10 ms timeout
allows 10^7 register reads. Over PCIe on my machine that takes 12 to 13
s, and the 100 ms init timeouts would take about two minutes. The mask
polls run in the IRQ thread on every UL and DL done interrupt.

Use DPMAIF_CHECK_DELAY_US (10 us), which the two PIT init polls already
use, for the init and mask polls. The polls on the UL and DL add
registers run for every doorbell, so give them a new
DPMAIF_CHECK_ADD_DELAY_US of 1 us. With a register read taking about 1.2
us here, a poll that times out now gives up after about 1.1 times its
timeout with the 10 us delay and about 2.2 times with the 1 us delay,
where it took about 1200 times before. udelay() only runs after a read
whose condition isn't yet met, so a register that's ready on the first
read pays no extra delay. The zero-delay polls were fine while the
helpers still read the clock. 7349a69cf312 is where they turned into
12-second spins.

This was observed on a machine in real use. On 2026-11-25 the UL add
register stayed busy, and the driver printed "UL add is not ready" 30
times, 12.9 s apart, each print the end of one full poll. I found the
cause by reading iopoll.h with an AI assistant, Claude.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. These delays have run there out of tree
since 2026-11-26. The driver hasn't logged a timeout of any kind since.
This exact patch was only build-tested on net, and no kernel selftests
cover this driver.

Fixes: 7349a69cf312 ("iopoll: Do not use timekeeping in read_poll_timeout_atomic()")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_dpmaif.c | 59 +++++++++++++++++++------------------
 drivers/net/wwan/t7xx/t7xx_dpmaif.h |  1 +
 2 files changed, 31 insertions(+), 29 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_dpmaif.c b/drivers/net/wwan/t7xx/t7xx_dpmaif.c
index c275f3c5c4af..91fdc2276d06 100644
--- a/drivers/net/wwan/t7xx/t7xx_dpmaif.c
+++ b/drivers/net/wwan/t7xx/t7xx_dpmaif.c
@@ -47,8 +47,8 @@ static int t7xx_dpmaif_init_intr(struct dpmaif_hw_info *hw_info)
 
 	/* Check mask status */
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_AO_UL_AP_L2TIMR0,
-					   value, (value & ul_intr_enable) != ul_intr_enable, 0,
-					   DPMAIF_CHECK_INIT_TIMEOUT_US);
+					   value, (value & ul_intr_enable) != ul_intr_enable,
+					   DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_INIT_TIMEOUT_US);
 	if (ret)
 		return ret;
 
@@ -62,8 +62,8 @@ static int t7xx_dpmaif_init_intr(struct dpmaif_hw_info *hw_info)
 	/* Set DL ISR PD enable mask */
 	iowrite32(~ul_intr_enable, hw_info->pcie_base + DPMAIF_AO_UL_APDL_L2TIMSR0);
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_AO_UL_APDL_L2TIMR0,
-					   value, (value & ul_intr_enable) != ul_intr_enable, 0,
-					   DPMAIF_CHECK_INIT_TIMEOUT_US);
+					   value, (value & ul_intr_enable) != ul_intr_enable,
+					   DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_INIT_TIMEOUT_US);
 	if (ret)
 		return ret;
 
@@ -91,8 +91,8 @@ static void t7xx_dpmaif_mask_ulq_intr(struct dpmaif_hw_info *hw_info, unsigned i
 	iowrite32(ul_int_que_done, hw_info->pcie_base + DPMAIF_AO_UL_AP_L2TIMSR0);
 
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_AO_UL_AP_L2TIMR0,
-					   value, (value & ul_int_que_done) == ul_int_que_done, 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   value, (value & ul_int_que_done) == ul_int_que_done,
+					   DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (ret)
 		dev_err(hw_info->dev,
 			"Could not mask the UL interrupt. DPMAIF_AO_UL_AP_L2TIMR0 is 0x%x\n",
@@ -145,7 +145,8 @@ static int t7xx_mask_dlq_intr(struct dpmaif_hw_info *hw_info, unsigned int qno)
 	iowrite32(q_done, hw_info->pcie_base + DPMAIF_AO_UL_APDL_L2TIMSR0);
 
 	ret = read_poll_timeout_atomic(t7xx_update_dlq_intr, value, value & q_done,
-				       0, DPMAIF_CHECK_TIMEOUT_US, false, hw_info, q_done);
+				       DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_TIMEOUT_US,
+				       false, hw_info, q_done);
 	if (ret) {
 		dev_err(hw_info->dev,
 			"Could not mask the DL interrupt. DPMAIF_AO_UL_AP_L2TIMR0 is 0x%x\n",
@@ -396,8 +397,8 @@ static int t7xx_dpmaif_sram_init(struct dpmaif_hw_info *hw_info)
 	iowrite32(value, hw_info->pcie_base + DPMAIF_AP_MEM_CLR);
 
 	return ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_AP_MEM_CLR,
-					    value, !(value & DPMAIF_MEM_CLR), 0,
-					    DPMAIF_CHECK_INIT_TIMEOUT_US);
+					    value, !(value & DPMAIF_MEM_CLR),
+					    DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_INIT_TIMEOUT_US);
 }
 
 static void t7xx_dpmaif_hw_reset(struct dpmaif_hw_info *hw_info)
@@ -520,8 +521,8 @@ static int t7xx_dpmaif_dl_bat_init_done(struct dpmaif_hw_info *hw_info, bool frg
 	dl_bat_init |= DPMAIF_DL_BAT_INIT_EN;
 
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_BAT_INIT,
-					   value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY), 0,
-					   DPMAIF_CHECK_INIT_TIMEOUT_US);
+					   value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY),
+					   DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_INIT_TIMEOUT_US);
 	if (ret) {
 		dev_err(hw_info->dev, "Data plane modem DL BAT is not ready\n");
 		return ret;
@@ -530,8 +531,8 @@ static int t7xx_dpmaif_dl_bat_init_done(struct dpmaif_hw_info *hw_info, bool frg
 	iowrite32(dl_bat_init, hw_info->pcie_base + DPMAIF_DL_BAT_INIT);
 
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_BAT_INIT,
-					   value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY), 0,
-					   DPMAIF_CHECK_INIT_TIMEOUT_US);
+					   value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY),
+					   DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_INIT_TIMEOUT_US);
 	if (ret)
 		dev_err(hw_info->dev, "Data plane modem DL BAT initialization failed\n");
 
@@ -793,15 +794,15 @@ static void t7xx_dpmaif_dl_all_q_en(struct dpmaif_hw_info *hw_info, bool enable)
 	dl_bat_init |= DPMAIF_DL_BAT_INIT_EN;
 
 	timeout = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_BAT_INIT,
-					       value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY), 0,
-					       DPMAIF_CHECK_TIMEOUT_US);
+					       value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY),
+					       DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (timeout)
 		dev_err(hw_info->dev, "Timeout updating BAT setting to HW\n");
 
 	iowrite32(dl_bat_init, hw_info->pcie_base + DPMAIF_DL_BAT_INIT);
 	timeout = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_BAT_INIT,
-					       value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY), 0,
-					       DPMAIF_CHECK_TIMEOUT_US);
+					       value, !(value & DPMAIF_DL_BAT_INIT_NOT_READY),
+					       DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (timeout)
 		dev_err(hw_info->dev, "Data plane modem DL BAT is not ready\n");
 }
@@ -930,8 +931,8 @@ static int t7xx_dpmaif_hw_init_done(struct dpmaif_hw_info *hw_info)
 	iowrite32(ap_cfg, hw_info->pcie_base + DPMAIF_AP_OVERWRITE_CFG);
 
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_AP_OVERWRITE_CFG,
-					   ap_cfg, !(ap_cfg & DPMAIF_SRAM_SYNC), 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   ap_cfg, !(ap_cfg & DPMAIF_SRAM_SYNC),
+					   DPMAIF_CHECK_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (ret)
 		return ret;
 
@@ -976,8 +977,8 @@ void t7xx_dpmaif_ul_update_hw_drb_cnt(struct dpmaif_hw_info *hw_info, unsigned i
 	ul_update |= DPMAIF_UL_ADD_UPDATE;
 
 	err = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_ULQ_ADD_DESC_CH_n(q_num),
-					   value, !(value & DPMAIF_UL_ADD_NOT_READY), 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   value, !(value & DPMAIF_UL_ADD_NOT_READY),
+					   DPMAIF_CHECK_ADD_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (err) {
 		dev_err(hw_info->dev, "UL add is not ready\n");
 		return;
@@ -986,8 +987,8 @@ void t7xx_dpmaif_ul_update_hw_drb_cnt(struct dpmaif_hw_info *hw_info, unsigned i
 	iowrite32(ul_update, hw_info->pcie_base + DPMAIF_ULQ_ADD_DESC_CH_n(q_num));
 
 	err = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_ULQ_ADD_DESC_CH_n(q_num),
-					   value, !(value & DPMAIF_UL_ADD_NOT_READY), 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   value, !(value & DPMAIF_UL_ADD_NOT_READY),
+					   DPMAIF_CHECK_ADD_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (err)
 		dev_err(hw_info->dev, "Timeout updating UL add\n");
 }
@@ -1009,8 +1010,8 @@ int t7xx_dpmaif_dlq_add_pit_remain_cnt(struct dpmaif_hw_info *hw_info, unsigned
 	dl_update |= DPMAIF_DL_ADD_UPDATE | (dlq_pit_idx << DPMAIF_ADD_DLQ_PIT_CHAN_OFS);
 
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_DLQPIT_ADD,
-					   value, !(value & DPMAIF_DL_ADD_NOT_READY), 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   value, !(value & DPMAIF_DL_ADD_NOT_READY),
+					   DPMAIF_CHECK_ADD_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (ret) {
 		dev_err(hw_info->dev, "Data plane modem is not ready to add dlq\n");
 		return ret;
@@ -1019,8 +1020,8 @@ int t7xx_dpmaif_dlq_add_pit_remain_cnt(struct dpmaif_hw_info *hw_info, unsigned
 	iowrite32(dl_update, hw_info->pcie_base + DPMAIF_DL_DLQPIT_ADD);
 
 	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_DLQPIT_ADD,
-					   value, !(value & DPMAIF_DL_ADD_NOT_READY), 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   value, !(value & DPMAIF_DL_ADD_NOT_READY),
+					   DPMAIF_CHECK_ADD_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 	if (ret) {
 		dev_err(hw_info->dev, "Data plane modem add dlq failed\n");
 		return ret;
@@ -1044,8 +1045,8 @@ static int t7xx_dl_add_timedout(struct dpmaif_hw_info *hw_info)
 	u32 value;
 
 	return ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_DL_BAT_ADD,
-					   value, !(value & DPMAIF_DL_ADD_NOT_READY), 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
+					   value, !(value & DPMAIF_DL_ADD_NOT_READY),
+					   DPMAIF_CHECK_ADD_DELAY_US, DPMAIF_CHECK_TIMEOUT_US);
 }
 
 int t7xx_dpmaif_dl_snd_hw_bat_cnt(struct dpmaif_hw_info *hw_info, unsigned int bat_entry_cnt)
diff --git a/drivers/net/wwan/t7xx/t7xx_dpmaif.h b/drivers/net/wwan/t7xx/t7xx_dpmaif.h
index ae292355a33d..7f91dd308a32 100644
--- a/drivers/net/wwan/t7xx/t7xx_dpmaif.h
+++ b/drivers/net/wwan/t7xx/t7xx_dpmaif.h
@@ -28,6 +28,7 @@
 #define DPMAIF_CHECK_TIMEOUT_US		10000
 #define DPMAIF_CHECK_INIT_TIMEOUT_US	100000
 #define DPMAIF_CHECK_DELAY_US		10
+#define DPMAIF_CHECK_ADD_DELAY_US	1
 
 #define DPMAIF_RXQ_NUM			2
 #define DPMAIF_TXQ_NUM			5

-- 
2.56.1


