Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021088;
	b=vA7vvx23eYiwGnGeVE3qSotf2/KAC7HEKcGRvf/tb9wvqB4VOqvf+Wdoyz2ufkmBb0tQ
	 1zu6wG3enzZ75mv8xKhGFWilsXfKGC0kxEdjoTGE09bOCNlFDHZT/Y39dLkqJcjn88Uoo
	 7YsH7esXMIOn3K8/SVgpMQY8prjBoOGBv3jYkEVHc5Nr57dU6lcA/rXwvLXT5zRfOO+ta
	 9FiG6q7HCi4+CDMIGTy4+/xSJkYLuWda5oxIqmaEnj73aD4XII39PUuZXreleOP9Bttbw
	 0S/4g0RLAbKHq98pRuO5uz7egiGVLliYwzUUF0TEflaPRUQHuu0el2RZ5CMXRCtNrFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021088;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cdEF8aXdzZ66fw7TVd3fhNL9J/jADZ4qiK+T+jWzlrM=;
	b=diLSZnVNc+GOCGVylcpTvxpOB7RKkOObqRYJiecTePpXXhTyC28kA1qqk1fSoQMBDvBC
	 Hj5xHlWjw8w+D02W0uB6H/qKkkEkhW/hC8pt7a0e4EqyriskiweL7lzkna0SwLDZ5IA5a
	 qY8eZgA3NA0FHh/5+1l9eD48koGKaUBk/vtHJWuNXilNsUP3aPTPLNoMXLgvyafVU69xY
	 aUEMVY60dAxGe3+TbIDiNQM3juGGwKZN/qQVyyWkIRCBEWfqsm+kbw7Aghmv0h1LMfsy0
	 Yh15Izt+zo48xZdXrQbVBGfs2q7AWLrhRhkh1BSgEzpU096u9e2fAToqwgmT0rh132w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DutBPvYG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA82606A6A5;
	Fri, 11 Dec 2026 20:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DutBPvYG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021088;
	b=hlP2h5SnP/p3+414lNAUTvYE8VNjU3Te8dzBqXVLTLc7pBezP/i2OYpxHBupQetUF7dx
	 GEjbtMfKi7lurSRI0aXN28e41Aopp5BFanUDmi3u/MCsh6fBWPj0j6jhgu/9La60HJR8k
	 Fd6PR4raEVVLC6DTenRdCx+NegMpAum3+gxw+UWAxwMHZY7XGzZk1yAq+lpo+Y5Rt9hJt
	 QSncsMDryZRIqpeGePug9n9Qo7M3m0pPQmrffh0FX1+PRbGEc+4+hOEpbwvfIYih1NHsQ
	 vPUKqoRpJ6PpcSOsw+Z+bln5puC8+rPPzyotwkNElrMWuFnOYEDhxz/w2MxRyMSQRdg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cdEF8aXdzZ66fw7TVd3fhNL9J/jADZ4qiK+T+jWzlrM=;
	b=COehAoJxyF/eeZK1cUyiqyt6T46MSA1kM/0i8IEsBJ+91646GPwacg6YzsI3twi35N26
	 5rkJoKX0ffj+/usoCeOvtLwntQtsxOH0cBPUwHGlTxwR8jdHrWFGPmdxXEM+4Ob4WcoUx
	 QhwiNnqNhtLPksIU5pBK8cvyKAM0UfGtKZ2/7F5/3aStTXTq1+VYHXYKshUuILXtnAIKI
	 q7qkrEiQY2X/nO1cvpkkwOWIPfZ1kBI0kKhNL68E8ay6LqT5uGSWwfrGNzf5bufJrHNf+
	 7PWe///lBdIfdIySzVFQ/s7MD9wMzXhoxdG6UFptlpebmCX9inyC7J8xgv/gy+z0YAw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 460DA1F0156B;
	Fri, 11 Dec 2026 20:31:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021088;
	bh=cdEF8aXdzZ66fw7TVd3fhNL9J/jADZ4qiK+T+jWzlrM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DutBPvYGZBurh4sbzuQnEppKOeXXaCRee5FkJ5RmeN0Y23Y5TfTAPS1QBZd/7mhMB
	 ucYSehjkY7tVWwI3PUZGj/vt3WTOHQYUsN6TLjb9Kbvux2Xb/VIRb7biweezLxgD1T
	 imMyFW1MZBkH/ACXSdxhUqEgkvCQfRX2sxTGdCP/cIzg4wJ7eaUepM5uJ1+UeUnDfo
	 rYP94V6lV2Wj0Wns5UAEvlxDAOUmAFGTKQ9XWEtbM60F1s+KnNuduyfv+688pjLq4f
	 mH1ASeqdrWAO6heUrVa5phIMYd5Jvbu2TIR0qAewWAoAdYFTprZAWKpMHQefQiljo4
	 rDdEvYTBwRu7A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 57FA052A5E;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:31 +0400
Subject: [PATCH net 8/9] net: wwan: t7xx: Set the MAC header of RX packets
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-8-733ff4626976@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=2860;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=Il42rD2xeHYGIffUV9nAiMth4HeJBtEPy79JD7I61+I=;
 b=y/gC8M9b3hon5A8dujTMQ4MG+SENq4dd1R338h8/a5MwmoimHH2G/lsIwQBw6a4YuSx4OlMnP
 90NstyJ4qEoCAGK+myBMWDemsJ4OzqWILMfhI59SZoW8TtRPAiy2ekM
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

t7xx_ccmni_recv_skb() hands the skb to napi_gro_receive() without
setting the MAC header. Before commit 1e4033b53db4 ("net:
skb_reset_mac_len() must check if mac_header was set") the receive path
then computes mac_len from the unset offset. On Debian's 6.12.118 that
came out as 129. An ingress tc mirred redirect to an ifb device, the
usual setup for CAKE ingress shaping, then pushed 129 bytes in front of
skb->data, and the kernel panicked on the first received packet:

  skbuff: skb_under_panic: text:ffffffffc25dfe3b len:213 put:129
  head:ffff8c9605023000 data:ffff8c9605022fff tail:0xd4 end:0xec0
  dev:wwan0
  kernel BUG at net/core/skbuff.c:209!
  Call Trace:
   skb_push.cold+0x10/0x10
   tcf_mirred_to_dev+0x31b/0x4e0 [act_mirred]
   tcf_mirred_act+0x139/0x5e0 [act_mirred]
   __netif_receive_skb_core.constprop.0+0x6ce/0x10a0
   __netif_receive_skb_list_core+0x142/0x2e0
   t7xx_dpmaif_napi_rx_poll+0x5d7/0x810 [mtk_t7xx]

Since that commit skb_reset_mac_len() sets mac_len to 0 instead, and
with CONFIG_DEBUG_NET it warns, as skb_mac_header() does.
__netif_receive_skb_core() resets the network header before it calls
skb_reset_mac_len(), so setting the MAC header to skb->data gives
mac_len == 0 both before and after 1e4033b53db4.

wwan0 is a raw IP device, so reset the MAC header to the start of the IP
header, as qmi_wwan does in raw IP mode.

This was observed on a machine in real use. The panic happened during
boot after I moved the machine to Debian's 6.12, and the oops was saved
in EFI variables across the reboot. I traced it to this driver with an
AI assistant, Claude.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. The same change has run there out of tree
since 2026-12-02, on 6.12.118 and 6.12.121 with the same ingress
redirect, and the panic hasn't come back. This exact patch was only
build-tested on net, and no kernel selftests cover this driver.

Fixes: 05d19bf500f8 ("net: wwan: t7xx: Add WWAN network interface")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_netdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wwan/t7xx/t7xx_netdev.c b/drivers/net/wwan/t7xx/t7xx_netdev.c
index 2dcab76a6a49..a4419752c383 100644
--- a/drivers/net/wwan/t7xx/t7xx_netdev.c
+++ b/drivers/net/wwan/t7xx/t7xx_netdev.c
@@ -460,6 +460,7 @@ static void t7xx_ccmni_recv_skb(struct t7xx_ccmni_ctrl *ccmni_ctlb, struct sk_bu
 	else
 		skb->protocol = htons(ETH_P_IP);
 
+	skb_reset_mac_header(skb);
 	skb_len = skb->len;
 	napi_gro_receive(napi, skb);
 	net_dev->stats.rx_packets++;

-- 
2.56.1


