Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.3.11.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039178;
	b=31UZPlcWUGVhgy3AQc442ApelqDZr1+y5wuU/Z37/mqCGq9ZBoQNqcrquWZVbjBN1SZ7
	 +RZ9VFQVxZWdoS/eXLa2/Nx76gIRGPwY1gtPwr3oMmekR97KJLETTcqgxUK3YnBO65NGx
	 aPlHbgi2+hBS6CspbiLFWpQA3QAlNbAh/Ra1hCzpSKH9dkDnsloTxxXIST9zUxS2cfV0g
	 8N0iLhpsA6RlCdbQdDPo2EKD26NRZQ3dq9/L7tEdPKEHxKczYeG0gAcmdTyRrgYLc80DU
	 joNlWcUCpKEiZdF8VrA+E2rf5V3bv6IJ7pSR4pPEy7wZHlLf5A1QuuXLMAYmFoqr+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039178;
	h=DMARC-Filter:Received:DKIM-Signature:Received:DKIM-Signature:
	 X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:
	 X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:
	 X-Hashcash:X-Hashcash:X-Hashcash:X-Hashcash:Message-ID:Date:
	 MIME-Version:Subject:From:To:Cc:References:Content-Language:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=AEv2kbbkQch2A0nCILv9NgoGQiJC9IjRWqUP8rI78gg=;
	b=tX23X5pkg8Nu7TyaNbmBuXAS+8dEhoRq9Nhq4COkgHx5aF/RI/W1kRrsf8+xpCevR7a4
	 jr/uSVJzFt3/0pvRPxr0s94sWAohHE0nIWzRX7qMUyPylMkDoaswXoMFp3e9EgB2xCoWk
	 gHJUV6kSJkVRySV7krO57YyTZD1qIVEBJcQonO1jDS1CZ5PpLjQAXcEAgV9VieHkLEzuw
	 nX32Uc3Fi322Jv0kszyTYtPphFpUsNLzh6AzSD0FxKj6TUKba2SOZZeD95dl62b7uqPBh
	 embg//HOgeYjw33gDsmJtQDCYe/HQgHcdpbT1oUQp80AFemxzZfI7kw5/G/FKJIZMzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dashjr.org;
	spf=pass smtp.mailfrom=dashjr.org;
	dkim=pass header.d=dashjr.org header.i=@dashjr.org header.a=rsa-sha256 header.s=zinan header.b=CbNzlpsB;
	dkim=pass header.d=dashjr.org header.i=@dashjr.org header.a=rsa-sha256 header.s=zinan header.b=bKAyZK8z;
	arc=none smtp.remote-ip=192.3.11.21
Received: from zinan.dashjr.org (zinan.dashjr.org [192.3.11.21])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FDAD606A31A;
	Sat, 12 Dec 2026 01:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dashjr.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dashjr.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=dashjr.org header.i=@dashjr.org header.a=rsa-sha256 header.s=zinan header.b=CbNzlpsB;
	dkim=pass (1024-bit key) header.d=dashjr.org header.i=@dashjr.org header.a=rsa-sha256 header.s=zinan header.b=bKAyZK8z
Received: from me (localhost.localdomain [127.0.0.1])
	by zinan.dashjr.org (Postfix) with SMTP id BD8CD38AF4DA;
	Sat, 12 Dec 2026 01:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dashjr.org; s=zinan;
	t=1797039176; bh=nwnDXJyAg9M2hYslUti24cCPaTAUDi5ouZhThrN2Pg4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=CbNzlpsBQhkSlDz7/VL9A+P28Ixw8ppSgbCW2l7PHXjUIAXV30jPNb4ouS+5XHe7q
	 Oq3Q78ySO6MlLYm78pHZLhvgRG3PMgANL3X1V4NvdzYqbwoc1D/9KlA5bt+OWQ+ELu
	 4FHzbJDiwYsmC3vwdnIgcoizPADvWDHr/cCUKO5M=
Received: from [1.2.3.4] (redacted.redacted [1.2.3.4])
	(Authenticated sender: mailrelay)
	by zinan.dashjr.org (Postfix) with ESMTPSA id D542038B02CB;
	Thu,  3 Dec 2026 00:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dashjr.org; s=zinan;
	t=1796256311; bh=nwnDXJyAg9M2hYslUti24cCPaTAUDi5ouZhThrN2Pg4=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=bKAyZK8z0DmPBH0qfn9+pgMJQmMzJQcHHJQwc5OG9561zLKA5o+MBiBidDQtzQBbG
	 IJVOfxvBCyzXyPb7Ut4weOLItsKfJpTYXgeNB6S8d+5iUXU3EIry+O7w0WeJiQwsmA
	 leRvTh09u2+InWoAqTSPNzGpDrLRg+XGx5T1be6Q=
X-Hashcash: 1:23:261203:maxime.chevallier@bootlin.com::f5QGYnPxH25dlzNV:agFjx
X-Hashcash: 1:23:261203:netdev@vger.kernel.org::+GfMJCKZOqxBxaSR:X58P
X-Hashcash: 1:23:261203:andrew+netdev@lunn.ch::PkjQlH5uOgBE+5+J:cmKN
X-Hashcash: 1:23:261203:davem@davemloft.net::OqYTfdObdclk+4tr:yu/q
X-Hashcash: 1:23:261203:edumazet@kernel.org::56gmEyAyy94h/n=o:aMKD
X-Hashcash: 1:23:261203:kuba@kernel.org::zdR9dGbCF8NipeHh:pGRh
X-Hashcash: 1:23:261203:pabeni@redhat.com::Q6W9w+UQN+9/ZSNq:NOXY
X-Hashcash: 1:23:261203:willemb@google.com::dOjx2qNamMTKlWUQ:VYYv
X-Hashcash: 1:23:261203:horms@kernel.org::t=d4YYTMWdeB0IUy:hXs=
X-Hashcash: 1:23:261203:leitao@debian.org::=ybIpRsRuR7gZLvT:iby/
X-Hashcash: 1:23:261203:gustavold@gmail.com::x3mi3/VWoYUhESxe:eGMm
X-Hashcash: 1:23:261203:mcoquelin.stm32@gmail.com::m6J/9WY6jLlwmoFr:w5nR
X-Hashcash: 1:23:261203:alexandre.torgue@foss.st.com::EDDteOTFBJXqMYHT:XwSG
X-Hashcash: 1:23:261203:linux-stm32@st-md-mailman.stormreply.com::ht2Sp0riNjx4+jlX:D+K+
X-Hashcash: 1:23:261203:linux-arm-kernel@lists.infradead.org::TEB4k+PIow=tAtUF:uObN
X-Hashcash: 1:23:261203:stable@vger.kernel.org::EMDloomimhcuno9t:QRMH
Message-ID: <50dd925f-88ad-4ee7-9171-9c77fe42c6b4@dashjr.org>
Date: Wed, 2 Dec 2026 19:03:53 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Subject: [PATCH net 1/1] net: stmmac: use plain TX queue lock in the NAPI poll
From: Luke Dashjr <luke@dashjr.org>
To: Maxime Chevallier <maxime.chevallier@bootlin.com>, netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Breno Leitao <leitao@debian.org>, Gustavo Luiz Duarte <gustavold@gmail.com>,
 Maxime Coquelin <mcoquelin.stm32@gmail.com>,
 Alexandre Torgue <alexandre.torgue@foss.st.com>,
 linux-stm32@st-md-mailman.stormreply.com,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
References: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
Content-Language: en-US, en-GB
In-Reply-To: <4083b9a1-a447-4dde-a377-4aafd41bd182@dashjr.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Netpoll may run a device NAPI ->poll() callback with hard IRQs disabled
while it holds that NAPI's poll owner. netconsole takes this path: when
a transmit does not complete immediately, __netpoll_send_skb() retries
through netpoll_poll_dev(), which claims napi->poll_owner and runs the
driver poll callback with a zero budget.

stmmac_tx_clean() serializes against the TX queue with the BH-enabling
__netif_tx_lock_bh()/__netif_tx_unlock_bh() pair. The unlock ends in
local_bh_enable(), which services pending softirqs inline. Because
irqs_disabled() does not imply in_interrupt(), a pending NET_RX_SOFTIRQ
can run net_rx_action() -> napi_poll() -> netpoll_poll_lock() on the
same CPU, and netpoll_poll_lock() then spins forever on the
napi->poll_owner that this CPU still holds. The CPU hangs, which defeats
the no-UART recovery path that relies on early netconsole.

stmmac_tx_clean() is only called from the two NAPI poll callbacks,
stmmac_napi_poll_tx() and stmmac_napi_poll_rxtx(). A poll callback always
runs with bottom halves already disabled: softirq context, the
threaded-NAPI kthread (which takes local_bh_disable() around ->poll()), or
netpoll with hard IRQs disabled. The BH-enabling lock is therefore
redundant in the first two and harmful in the last. Use the plain
__netif_tx_lock()/__netif_tx_unlock() pair, as the core transmit path
(HARD_TX_LOCK) and the other poll callbacks already do; the queue lock
and its ownership accounting are unchanged.

The same class of bug was fixed the same way in the USB CDC drivers:
cdc_ncm in commit 108ca34cf4b4 ("net: usb: cdc_ncm: don't enable BHs in
tx_fixup under netpoll"), and cdc_mbim the same way. There too a _bh
unlock reached by netpoll with IRQs off ran softirqs inside the
netpoll-held section, and the plain lock was used because every caller
already has BHs or IRQs off.

The bug was first observed on a downstream 6.12.112-based kernel with
out-of-tree iMAPx910 support, where an unpatched image hung in about 2-3
of 12 boots during the netconsole printk-backlog replay.

Validation and testing were on mainline 7.4.0-rc5. The natural
reproduction did not modify the kernel: it needed only a local, test-only
tweak to QEMU's npcm_gmac model that defers the TX-completion interrupt to
emulate DMA latency. The deterministic case additionally built a local
test module (removed for submission) that drives netpoll_poll_dev() with
IRQs disabled. Booting the emulated npcm845-evb with the console on the
extended netconsole, the unpatched kernel hung in netpoll_poll_lock() in
17 of 20 boots, while all 20 boots reached /init with this change. No
physical hardware was available, so the testing is emulation only; no QEMU
code is part of this submission. No kernel selftest exercises this path.

AI-assistance disclosure: the bug was found by an AI code review assistant
(GPT-6.2-Sol, high reasoning effort); its guardrails refused a follow-up
request to help prepare the report, so a second AI assistant, DeepSeek
V4.1 Flash (high reasoning), was used for the source analysis, the
reproduction, the testing and this changelog.

Fixes: 8fce33317023 ("net: stmmac: Rework coalesce timer and fix 
multi-queue races")
Cc: <stable@vger.kernel.org> # 6.1.y
Signed-off-by: Luke Dashjr <luke-jr+git@utopios.org>
---
drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 4 ++--
1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c 
b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index a685ce4..a13ee14 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -2862,7 +2862,7 @@ static int stmmac_tx_clean(struct stmmac_priv 
*priv, int budget, u32 queue,
unsigned int entry, xmits = 0, count = 0;
u32 tx_packets = 0, tx_errors = 0;

-__netif_tx_lock_bh(netdev_get_tx_queue(priv->dev, queue));
+__netif_tx_lock(netdev_get_tx_queue(priv->dev, queue), smp_processor_id());

tx_q->xsk_frames_done = 0;

@@ -3032,7 +3032,7 @@ static int stmmac_tx_clean(struct stmmac_priv 
*priv, int budget, u32 queue,

priv->xstats.tx_errors += tx_errors;

-__netif_tx_unlock_bh(netdev_get_tx_queue(priv->dev, queue));
+__netif_tx_unlock(netdev_get_tx_queue(priv->dev, queue));

/* Combine decisions from TX clean and XSK TX */
return max(count, xmits);
-- 
2.43.0


