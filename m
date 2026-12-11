Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021086;
	b=zPIyRc4N55aXF8xe+CSe1PmPw2+pbmvOqv6BAbeTawhN4Heh/OHUYHfwGTKkb3Cul1TI
	 ZdGq/2cnXT69HCBMb7hHGoaBSWLoB9rclrzx9Nb3USo5tn+GtFEUC1/GgMTcMREBNqyvB
	 DL1eX+g/ZmWBK78RG/1JBe9Cb5GYoiqrgqjxcszTGaaLu7kz8B1N+syFDliY212ZK2bJ+
	 upXkKkfF0CiFAWKzQGZ7MNLicJ+JPkCI+NbrIao1+MQuIH5kCD/Z1RurxxBdMD8hbp8bd
	 P2/wVLdvHeRc8BaS4u0W8wAbfVt13Y5/W9Ma7s9pzfT53jgXlNoiL8sxope/G22uOpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021086;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxxzHrjPXFrrMFlprul461fJbUxDmNWPmrL1C1HVDK4=;
	b=gk9vf3GxCMjdae5kZTsvT5Nuqh26PlmXh52VhNl4ZVdo031qx2qa5zE5thk44+s7zcmI
	 JU9S2RazvNb05u0sTGsnfYpFR6eqXB1nZwYQPqDHWCLwHSVjg2Bu/vkSlqUCVfaB4r3Kd
	 BMjFMZbjLjIIv+1KnqyCsSOU4FOpb9X6S2miaHADTp+dT32BK5xJQK1f0ir8HMcmQqKW9
	 qaTJ0Pg21wjj5FPn8NdRN+Qsad2y2q3/8/aAe3Ph1Z8Sf3l26mAWJ5IoIniDw9rFm4ywF
	 SWnKgkX/FyEEw4sT6z18kHsF61otrOgtCe/wQTqale0U9usJKn+NZE1xHE4dTDksUYw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvB2kYYM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CB1E606A32F;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GvB2kYYM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021086;
	b=YZcgHiMpo1U9UHFCzt/VXKepGm0M/0rK2NlkBHg+LRw4JJ9/UHMBCe1du2vI3d3HI1ZJ
	 Ma7btUR5Cby5YUbcKpxYf8G/e9XeSfroipA9U48R/qaUD5ffgGTjoaJxTTl/6zZs0LBzu
	 MTirM8VpHvoMjQIG/IBNeSca0Gu5dgZzNgumOwT72Yf4qwumxAe9ZcMREE1CaLaMz+niy
	 fS6Goc5gukBwWdvgaYnd/gaJRKdMXkTdbZlBSE1pKq4FoKxlWy/wa0RWjJ66/kBDcxECs
	 NCEquP7NLR/BIWwbRQ/AYau/32WnCTY3+rGpilK6xYREDsnu6LzV5sNtE90EXOWZuGQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021086;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lxxzHrjPXFrrMFlprul461fJbUxDmNWPmrL1C1HVDK4=;
	b=qO1osRf/rZsRihPaKLwAr8YOdin1sl2pk+RNOGvYxNr11YGKkQawM750u8x88Sv8kdkX
	 gNP/mhlMSj3f2Eu7R4XCMuCJpuUrj1NSVHji32dMLb9FN4O6DmO1lddzvX7IpMNwwaKbr
	 f836F+cnd0ISwD4oq0YhknHrHUBW7l7yUAuMcmHBb7jXIcBOPb+s4ra2S7wYTPObfnYZS
	 1w0bJ55k75sZk7UZNYUqLtgiq3Hb7SrAkbUCI4g8K8rJDK7nL6o35aHXy1+3K411LkWWU
	 JbXHbYdz1Xq4REWd1rRgDhIOX0GPSyx1FA2z3WYnpYtRpwcUBmkmvd8uRbQffxVH+gg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 70DF61F01567;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021086;
	bh=lxxzHrjPXFrrMFlprul461fJbUxDmNWPmrL1C1HVDK4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GvB2kYYMWkaXLfO/XZ9rznZEi0uZNbszgpuVaEIQHSim1xD/dt5e0BfCJOs8ClQK8
	 x7P6whscqkqmWKdaZpErktI2EGMAh0x7Os1c5XccLsh+KDaTVKCqqPI0iyuzrA8r4U
	 h79uRLS/wYsBjBtUq73A/fo0fiCXj2LPSg4Xk8RjXT5V+v6HnWK+Fz5tlHjaq6CVBT
	 1p7SC66bzZ201QZI2Vp+Dmgb5fRl+tFQk4dr8yY8qD4A2l7xJY5p0yAkWx4Luv8e5K
	 2H0IcH5JfiITy4fCWKWSnlYR8lniDuE3zExxWrzw/FLVkg7oyW6qTcrG1A3RdsTAVL
	 SgH/Z7JaUdqbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F0D0C52A2F;
	Fri, 11 Dec 2026 20:31:24 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:24 +0400
Subject: [PATCH net 1/9] net: wwan: t7xx: Skip TX release when no DRB is
 done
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-1-733ff4626976@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=3368;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=A/+ZJZp2ycN18khZcfzFAzd7wojtGDq+MUz6XYu7n9c=;
 b=fcT0rjb4K8cNuxMe7ABuSnegEZjvFoC39C2zlssngaqUQuV1g36nDrZinnRfFH6XONtAhByGl
 TBLgEqbnG5CAXIRgsIxqgcI7WXbZIZTp+Ano3DwFBa8CGvVbcrXn4VO
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

t7xx_dpmaif_tx_release() counts the DRBs the hardware has read since the
last release and then calls

	real_rel_cnt = min_not_zero(budget, rel_cnt);

When the read index hasn't moved, rel_cnt is 0 and min_not_zero()
returns the budget. t7xx_dpmaif_tx_done() passes drb_size_cnt (6144), so
t7xx_dpmaif_release_tx_buffer() runs 6144 iterations from the release
index although the hardware has read nothing new. It unmaps and frees
the buffers of packets the device hasn't fetched yet. Then it unmaps
again slots that were released earlier, whose DRBs still look like
payload descriptors. At the first of those that ends a packet it finds
no skb and logs "DRB check fail, invalid skb". That error path doesn't
advance the index, so the remaining iterations stay on that slot and log
the error again each time.

Return early when there is nothing to release.

This was observed on a machine in real use. With the stock driver, TX on
my FM350-GL stopped five times in about seven hours. Each time the
journal kept 44 to 254 "DRB check fail, invalid skb" errors within 1-3
s, along with iommu_dma_unmap_phys() warnings from
t7xx_dpmaif_tx_done(), and journald reported 150,000 to 310,000 missed
kernel messages. Twice there were AMD-Vi IO_PAGE_FAULT events as well. I
found the cause by reading the code with an AI assistant, Claude. Such
empty passes are common. A debug counter in my out-of-tree build hit 886
of them in three days of normal use, counting every entry with rel_cnt
== 0 without checking whether unfetched packets were in flight at the
time.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. The same check has run there out of tree
since 2026-11-25, on a 7.2 kernel and since 2026-12-02 on Debian's
6.12.118 and 6.12.121. Outside of fault injection tests the error hasn't
appeared since. Since 2026-12-02 that build also checks the hardware
read index before using it. That check isn't part of this series, and
outside of fault injection tests it has never fired. This exact patch
was only build-tested on net, and no kernel selftests cover this driver.

Fixes: d642b012df70 ("net: wwan: t7xx: Add data path interface")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
index 236d632cf591..63a828a78d0a 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
@@ -142,10 +142,11 @@ static int t7xx_dpmaif_tx_release(struct dpmaif_ctrl *dpmaif_ctrl,
 
 	rel_cnt = t7xx_ring_buf_rd_wr_count(txq->drb_size_cnt, txq->drb_release_rd_idx,
 					    txq->drb_rd_idx, DPMAIF_READ);
+	if (!rel_cnt)
+		return 0;
 
 	real_rel_cnt = min_not_zero(budget, rel_cnt);
-	if (real_rel_cnt)
-		real_rel_cnt = t7xx_dpmaif_release_tx_buffer(dpmaif_ctrl, q_num, real_rel_cnt);
+	real_rel_cnt = t7xx_dpmaif_release_tx_buffer(dpmaif_ctrl, q_num, real_rel_cnt);
 
 	return real_rel_cnt < rel_cnt ? -EAGAIN : 0;
 }

-- 
2.56.1


