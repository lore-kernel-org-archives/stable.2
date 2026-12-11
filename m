Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021087;
	b=EA+grajYoQhcUwElkyK0LrV5sc98SSCAEOnUOqUCY6suPMxHzH02r0plZwONpGX1EG3M
	 MzwvoYHiEbx4JJgCan+9h1GyiIzE5p/jgcOLXOA2eI9ifwvRJfUQmCCBUxjfq3o9ipIrN
	 PQBbLecwTvaPYrNb2MkJfs6GKnP0PnOlUzP8XEArgNp/SqbD17hvE/T51ewx2onr3CDnh
	 SXkE7EE93KzQAfJcvs27NuL0do4DT3Rh9nYSQLq5Xi0S6TGx09ejblMUSSGPHNGuSyxJW
	 vuqvSQmpdp0U64moUJGNHd70fgwhGRUXo+AnvlJ9M3SvVMn1EXlr6cJDbeO50afX7XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021087;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EUXi9USFMLrcIDBF8I4uQpo7C8PcRpvoE8wvIVADUpU=;
	b=qImUq5V5QEwEtXcJ33Bd/UJYUsO6xi16/cVqDP25Ltw4I+ULxTrLWRDlgFRQ+ENqa1yB
	 haycwoRfr5n9umvDAcvi58vYoIKlUfb0ujufS2lSD7BQUKH74LUuFp1X8y2tA1mj+pMUB
	 ueuIbPQzCAOxC3b5j/KEH5fZVHAyrGiIbekUFBjUUeaoteCKVkVDsR/qoO9VL5/FdanQy
	 kq+hoK/Dd/R/F6xSkuu5fks4gpoxprYX/PmlWC/4KkKHwrDu2FMDwcs6MND/Sme8fSppV
	 1XryLAdPB2195jWlqVzGETTH4mzRrOZEq9ji0UPwjtQXLedQ2J43kvMutMOZ1P5QWFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJvVY9+Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD51606A33C;
	Fri, 11 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJvVY9+Q
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021087;
	b=duuhbbTAi/NG24pE3AeziN/GXkuHtrMRjAfoH7YLQiT0zHEIKxh9T2nMwnkUvORDHtt7
	 U54zHfGoF69NreSVtH7Jipp8KKz/xx9pHltjMrBQKK4IuX+kfPG+ZVpTE7nuPal3nPOyp
	 Lg76dHoiJD7qnCgY6K8nbmnL8UQp5VWF11DkEGYahgps37Jug/TYEIIsgiFlWFmNZbqsa
	 ftQkipWaYwqVWzJecPATqO7RjUhY6cqChReVhIf+c09YLPo1l3IL6foPUBjk2C1MTbG7r
	 mcNCp59665NAVG2VjyPROW6wZSLiiFCwuPyo2S/DXNyq0ewACX10OqrmatjqKeYhpCQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021087;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EUXi9USFMLrcIDBF8I4uQpo7C8PcRpvoE8wvIVADUpU=;
	b=eW1AUNklhZCgIkcAnCykUYDuaqa/6lzBMwggYRVQ8bogfGA+dJZtbXONtBXZ5wuIoEX8
	 7mb4PgsJylTZ64jhbeSWd9/AM9AgoKat0C+7po04qMBdqVF5SBXPuldJFLZhwsv0h6G+m
	 7X5yMr1+LVLo2VzVay15BKHS/imlKyQmgcaso7G1tVytl662OdD73apbBgDwMpVwfk66m
	 lNVbDVfDZd0Zbj5CCOP0iLeNHsI4jypuxqZhr9ajGYFgQe54LUP3ZWBhffBRugNVpfKeS
	 2e7ufSorX9EkJNRIxUmYEmDPcIMtkhzvjH+AD0fEUuTjItDb2Rf/VFHQXz5PAS7RaHA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9F2781F01564;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021086;
	bh=EUXi9USFMLrcIDBF8I4uQpo7C8PcRpvoE8wvIVADUpU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oJvVY9+QcakwiIpc/dPyK2GMIrymcstXZubsktoHtnM85SYAN/xrtntjYTx4rTCHs
	 WESrsYCePFIGM1nuG0kIuoPiiz5bhtW5eCi5qLhIzaKTyyYUbeQLMEVvTmc2eMWojP
	 ZFTaU1gw65x5VVnxIsmay8eojlL70MI7RBUoUgqYRyzYGV37Lw1xiYHQCYCb+Ji7JZ
	 1iGtSb4WiY8wFOTWYp0679BpqY/3LJVnlbKmFVh30DHowj907JkWvmvfxsOq1c1jNT
	 URrkDOoREc3bqHQDTK5P9u/uD48tb6VX7na+eaHm6eAPGElkzMXi7x0+rAr0qiwhrN
	 BYDIFCWL7vwhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2C89752A46;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:25 +0400
Subject: [PATCH net 2/9] net: wwan: t7xx: Move on from a TX slot that has
 no skb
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-2-733ff4626976@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=3844;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=zHkUk6hopHad5IJ9VEL3LRX1spyTaiYYPi/cG9fvKl8=;
 b=RAoKekG/r++NaDsGsmPk3Gi6rsG2SNOchYD9GJo9tUzhpEorv9kzvrQmzuNtAIGk05+Cz50PP
 gyXC20UQOp1Ba/yrXBo0HpNX5HbUcz5AM4szg3V9jHvLeeGsGmlfoxO
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

When t7xx_dpmaif_release_tx_buffer() finds a last payload DRB without an
skb, it logs an error and continues the loop. Because the continue skips
the index update and the budget increment at the bottom of the loop, the
next iteration looks at the same slot again. Each pass unmaps the same
buffer again and prints the same error until the release count runs out,
and the slot's budget is never returned.

A slot's skb is cleared when the slot is released, after its buffer has
been unmapped. So a payload DRB without an skb has nothing left to
unmap, and unmapping its address again can tear down an IOVA that now
belongs to another buffer.

That fits what the stock driver did on my machine on 2026-11-24. At
18:12:24, in a burst of these errors with unmap warnings, the IOMMU
reported two read faults from the modem, at 0xcfaad140 and 0xcca38040.

Skip the unmap for such a slot, log the error rate limited, and go on to
the next slot. With patch 1 applied the release loop no longer runs when
rel_cnt is 0, so this patch is a safety net if the software and hardware
indices ever disagree.

I found this by reading the code with an AI assistant, Claude, while
looking into the bursts of "DRB check fail, invalid skb" errors that the
stock driver printed on my machine. A burst of identical lines with
repeated unmap warnings fits one slot being looked at over and over. I
validated the fix with fault injection in an out-of-tree debug build,
where a module parameter freed and cleared the skb of one slot inside
the release loop, just before the check. With the fix the driver logged
one error and moved on, ping through the modem kept 0% loss, and 8000
flood pings right after went through without a TX timeout. I didn't run
the injection without the fix.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. Moving on from the slot has run there out of
tree since 2026-11-25. That build avoids the second unmap in a different
way, by clearing data_len after the unmap. This exact patch was only
build-tested on net, and no kernel selftests cover this driver.

Fixes: d642b012df70 ("net: wwan: t7xx: Add data path interface")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
index 63a828a78d0a..1e595282519c 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
@@ -99,18 +99,18 @@ static unsigned int t7xx_dpmaif_release_tx_buffer(struct dpmaif_ctrl *dpmaif_ctr
 		cur_drb = drb_base + cur_idx;
 		if (FIELD_GET(DRB_HDR_DTYP, le32_to_cpu(cur_drb->header)) == DES_DTYP_PD) {
 			cur_drb_skb = drb_skb_base + cur_idx;
-			if (!cur_drb_skb->is_msg)
+			/* A slot without an skb has been unmapped already */
+			if (!cur_drb_skb->is_msg && cur_drb_skb->skb)
 				dma_unmap_single(dpmaif_ctrl->dev, cur_drb_skb->bus_addr,
 						 cur_drb_skb->data_len, DMA_TO_DEVICE);
 
 			if (!FIELD_GET(DRB_HDR_CONT, le32_to_cpu(cur_drb->header))) {
-				if (!cur_drb_skb->skb) {
-					dev_err(dpmaif_ctrl->dev,
-						"txq%u: DRB check fail, invalid skb\n", q_num);
-					continue;
-				}
-
-				dev_kfree_skb_any(cur_drb_skb->skb);
+				if (cur_drb_skb->skb)
+					dev_kfree_skb_any(cur_drb_skb->skb);
+				else
+					dev_err_ratelimited(dpmaif_ctrl->dev,
+							    "txq%u: DRB check fail, invalid skb\n",
+							    q_num);
 			}
 
 			cur_drb_skb->skb = NULL;

-- 
2.56.1


