Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021087;
	b=0QgpZaPIsobw1MkHSZ8I85MouyIsgsgCRtuk0uhRt7903wOJxP2HbkpQraIn/g/ZR/oD
	 g19dl/zDY2psKHICYbGbsnwEZglQ4OhuNAWYo80Y+WMPm9ql0/SziEMWWxZx215BLUXg1
	 +CQ1+bYSdTX30+u5FxZWqWSW+Tdr6hN6lD4UOk3jYY8Xnbk3MiHosyxTlU9CxRPqspZSe
	 l2afTf+fRwyf0xdzqlpkx+dFehHMCXAgpfZ411we2+X5fQF+sXRwN4dZFwbqhC3abQX4N
	 5dA1/cJtKSp2O80VOCmsZ3JB7GgXqcpiISfA387tnr8Qx+kXOv/kgiR8g4Hkrr2bpwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021087;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yF5F7N7P7ZhEKykZkiq/0cyBkvfFBr/EGzQTsVlU+64=;
	b=VVddFhMj1UJKtvKZ8/XsId+j9RHD2OtllgU3fVniaSf4pcURh9O4ieaNzaXRTJqOhOY+
	 OyuI2DDzZw8PRGSKINYTlxe+TMdfglMA2zFCFWDQj0JNBycEzfMVdIGOEzhXkNPh7n6VJ
	 kudj1lqxOrd8tOsHGrJjy6LbTnaZE8wgsV8t28P1rxzxYgbq9F7qYjE5kZ7Uq+Zy7zo6+
	 BnPsg5FTIyGF4NjDV4tkJh0mDGWUzssf1aTjivbWbrYDUYzN97wo/SWMufLk1gl+vW93Q
	 vNUpaPrGGdewlV+M4EznxM8FWek/L3b/kttTtliQhTbsKSWktCmZC8wq2YR/J/EthHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgxB4tnY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AA50606A686;
	Fri, 11 Dec 2026 20:31:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZgxB4tnY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021087;
	b=YFqaUaAAjPIQUP0LcxDzLYajui4GLUikf79nAkgMcKtBJokMgo3Wese4yQs8Mv8eY4Ra
	 fYD69nVd294WjRaBoJXg/kJr6417lsLlFhQ+Anutd/ej8JlGvT/r9+kWdhIKd7MhBKXWW
	 nxThsDhgIPY9/o+dMa7xjkg1rhw36xGRpVJvkMBSOo3P9OtdM0CEBb13QkbrrbqIsgLI3
	 wE9B9NuA8PM2vQmb2wfSV5Nw/5Ph8ndMKpoasZilxJsManT+oTcC9CSSEBuHhWh0/i9l+
	 2vlJSnWvtpIJaNymR4CMq8tgWiE3vNY4P2LSSaM2zjBtyLA3e3PrrSnHtOrQ59iDJfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021087;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=yF5F7N7P7ZhEKykZkiq/0cyBkvfFBr/EGzQTsVlU+64=;
	b=n7jCFrpGK4s2aZjcf7qzqVLAPnmbIis082Ng5A+Ji7W5HiDB3THzz6nVxAWs1s5XnIHy
	 IJFTri//LpFY+rn3BvalJft/ZB6m7ejHWt81s1DjkNcqJgggM4D6gWZppD5VwL48tTPZX
	 rbb7eKQ1/LvF0xLGFM7MkryM5AoPQKOcCdngo5akhzHYHqDQNUPoyEWMkIfLxYJix0s8+
	 7Mmu8iGrgQYneS32jThwA+r/STgfqjyRW/CqgC51RJz6M4LD9oMCstM8n6dC+bK8Bu9qX
	 JIHZMmelrr1dItpq92YYgKA0NIe2X6elKF6SMYPNSK41qfw/kS0FsZLEMs+/Df2acAQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CFB2B1F01562;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021087;
	bh=yF5F7N7P7ZhEKykZkiq/0cyBkvfFBr/EGzQTsVlU+64=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ZgxB4tnYl/73zuFVLxsMV5UGby3xQlm7veGaqVWb2tcsNIGO9R5KqYW40XucsEPbj
	 XdSCHJ/fZdSFCWQB1GN0PPVh0K/TtacHxpINILdJfzUVi33pClHKl/+sH41PUnpsgd
	 +Lq54uLiAHccrDE3rYRKWBFmUkeY+wR5CHGSgma6XasuaYlhRJQ2p8epAhcose2d+8
	 RKGVEelF/ZAa204K0lW89Mqdh/pY0iWw8n9Kw47fUxk+HcHTwRZ+uZb/QhLANI4TVh
	 YdQtBD32TB8XSHC7e4Enit2nO+niSt377zFBVpgI21WfpZc0HmjO+t+UX3zTndNawE
	 FDyD2r6H49AoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C3ED52A4A;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:26 +0400
Subject: [PATCH net 3/9] net: wwan: t7xx: Don't poll for the UL interrupt
 unmask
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-3-733ff4626976@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=3520;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=5NZX3UF1uhPePImFPaRJNQ760y1vtCtui1XEfBq5uN0=;
 b=ASiiksvj6KIajscS007fJoM4sUMVOMFxzFzTiQ9wCnmKMTvJ6qlcb5MEJpoxYnKIjGjCyKVsp
 QZN2ss4VnXfA7neC2+y5787LKA9iAhxIGhc3X9tMzcRYecrsnKYpIqE
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

t7xx_dpmaif_unmask_ulq_intr() clears the queue's bit in the UL mask
register and then polls until the bit reads back as clear. The threaded
IRQ handler masks the same bit again when a UL done interrupt arrives.
With packets in flight that can happen right after the write, and then
the poll runs until it times out and prints

  Could not unmask the UL interrupt. DPMAIF_AO_UL_AP_L2TIMR0 is 0xfffe1

Because the IRQ thread masks the bit again whenever the next UL done
interrupt arrives, a poll timeout cannot distinguish a lost write from a
normal re-mask.

Since commit 7349a69cf312 ("iopoll: Do not use timekeeping in
read_poll_timeout_atomic()") a poll with no delay counts its timeout
down by 1 ns per iteration. On my machine the 10 ms timeout took 12.07
s, about 1.2 us per register read. Because this runs at the end of the
TX done work, TX completions stop for that long.

The DL side, t7xx_dpmaif_dlq_unmask_rx_done(), doesn't poll after
clearing its mask bit. Do the same here, with one read of the mask
register to flush the posted write.

This was observed on a machine in real use. Under normal home traffic
the message showed up three times on 2026-11-25 and 2026-11-26, each
time after TX had stalled for about 12 s. A trace of the driver showed
the IRQ thread masking the queue again 13 us after the unmask write. I
found the cause with an AI assistant, Claude.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. The same change has run there out of tree
since 2026-11-26, and the message hasn't appeared since. This exact
patch was only build-tested on net, and no kernel selftests cover this
driver.

Fixes: 33f78ab5a38a ("net: wwan: t7xx: Data path HW layer")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_dpmaif.c | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_dpmaif.c b/drivers/net/wwan/t7xx/t7xx_dpmaif.c
index 6d3edadecbec..c275f3c5c4af 100644
--- a/drivers/net/wwan/t7xx/t7xx_dpmaif.c
+++ b/drivers/net/wwan/t7xx/t7xx_dpmaif.c
@@ -102,21 +102,17 @@ static void t7xx_dpmaif_mask_ulq_intr(struct dpmaif_hw_info *hw_info, unsigned i
 void t7xx_dpmaif_unmask_ulq_intr(struct dpmaif_hw_info *hw_info, unsigned int q_num)
 {
 	struct dpmaif_isr_en_mask *isr_en_msk;
-	u32 value, ul_int_que_done;
-	int ret;
+	u32 ul_int_que_done;
 
 	isr_en_msk = &hw_info->isr_en_mask;
 	ul_int_que_done = BIT(q_num + DP_UL_INT_DONE_OFFSET) & DP_UL_INT_QDONE_MSK;
 	isr_en_msk->ap_ul_l2intr_en_msk |= ul_int_que_done;
 	iowrite32(ul_int_que_done, hw_info->pcie_base + DPMAIF_AO_UL_AP_L2TIMCR0);
 
-	ret = ioread32_poll_timeout_atomic(hw_info->pcie_base + DPMAIF_AO_UL_AP_L2TIMR0,
-					   value, (value & ul_int_que_done) != ul_int_que_done, 0,
-					   DPMAIF_CHECK_TIMEOUT_US);
-	if (ret)
-		dev_err(hw_info->dev,
-			"Could not unmask the UL interrupt. DPMAIF_AO_UL_AP_L2TIMR0 is 0x%x\n",
-			value);
+	/* Flush the posted write, but don't wait for the bit to read back as
+	 * clear: a pending UL done interrupt makes the IRQ thread mask it again.
+	 */
+	ioread32(hw_info->pcie_base + DPMAIF_AO_UL_AP_L2TIMR0);
 }
 
 void t7xx_dpmaif_dl_unmask_batcnt_len_err_intr(struct dpmaif_hw_info *hw_info)

-- 
2.56.1


