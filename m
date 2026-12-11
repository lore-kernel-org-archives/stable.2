Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021088;
	b=CvOpuCHINGY/LuVHxELLKoXCn0wd55urDZVbduBgui+20v+IMEn7Z6A4PrKOmMdDCcTB
	 dpZpNLpY3gijrIu3HLGs2tlFdBHDrWVQaZbhP1vWz12rC1wq88+bZWKbdgxprtPDnje0f
	 5TFMI8YZht9ks2UbPcKZWVo3fvR1V2awcVp8rcTEJKwT2L4NO9JSXs0vrQcfedG9tUiZI
	 pCINfZ/TvE2zYW/LmBtXNgEY6bctL1j8BT0ik/2ZvKGwfakUlbTfY5ne0eKLly3MRx3Jt
	 KIxqhm75IUf/+Fe82bfj9i4M70UETouZaTchDhNLEJtQKT7OzT0V0Ptaa0UANXjzmPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021088;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ClyLM3PZlaDELPyLgm9ZnfrbDPiqBXYy/1slj14XfA=;
	b=MqYVJmTQGiSYoPDO+J0huC/+wGUYNaLon1u83r6ZZ0FllzxAMk3Imt3MMpjDw/bln+OA
	 2LQfF5EvMEnzQ1BNa7c1R2/GnSICCKsJGGEag0GTE7DXwX2dncKRLhGoF6EOLHFnAwtQW
	 Yao5Zz2qKjDKTH8HhJfyfXnE2K5iVHPRlrE6THNIuo4QEDE6vEatiWxkF19KXKeIBOncN
	 qummFAZOfdsBbIWthjlVMPl8IMtT6zTaIZS/UQAufMKSj5JsMScxQfPh4M/FjBiRVR9ou
	 lLoKRTIb8xU+pYLSghVdqLpquh/B0EgYRfTmyv1UiPUdwjWScXbc5SuOazhwr0y3CVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mC5wBaUa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DD5606A6A2;
	Fri, 11 Dec 2026 20:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mC5wBaUa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021088;
	b=jxZpUFR8BZyD9AB0lU6CfzsbSTuasKTpPuuBxXFxxTlWzoysChiWsqbeovp7tByq7VZ+
	 OFavJ1nTbcaP7pTzm1Bgf+myZ+6fl9uaq6aawpPih6BrKhbPmnoHdprVOrBXyqq1wbQCU
	 ZC0mKXNCCo2XjGuH615brvnpU9uexQUxgG6wYjDUYLXbj2kUx/rSixbC7nRSXVMRWCY01
	 5QuQm2vfiiTIA5g+5jXJ3u5Evx33ZVTvkThVwwNeoiDr1xe4L2i9A7IyYuBrfPnHGfeUY
	 KFG4AAvOYi/bC34P7NR/HVQWJ1P6+65Da4BQLHgoS8uc5qtQYU9uUfz7EmZWe4BcgRA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9ClyLM3PZlaDELPyLgm9ZnfrbDPiqBXYy/1slj14XfA=;
	b=AxKcbdrEQpv2juPkz8n+dLoWocDTCFFXlB4oDKzC1sEuKf8OpA1MSP+OmCO3Etiuyw6w
	 0so3nSicknY/OzrZ7rGHYwk1Foa0coXGI8pTnVp9TpZRsMprcRgcQ9F/5nsFaa0rjlwYd
	 jj1fAdqj3buwRUoc9xNiULSIG32uDkhnnK6DUv4iZFsv6bcaudye1aahKMnU5z3u7lguB
	 bJFky6/z+gGtJZo/bLsnaR9MZv4zB7ietwQyPOX9C7ScVoxom+888WBvyzso15JjD2oH+
	 CDoDLiVsjNDZeoGAMuhIpXbCWw75tf6G2kTOMykF4ZftJWBkf8pR1OCAs8FYSNvoQbQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A767E1F01568;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021088;
	bh=9ClyLM3PZlaDELPyLgm9ZnfrbDPiqBXYy/1slj14XfA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mC5wBaUaehJpdhyXOqx2OxP5FLn8ClckwQu9okjVkDE3D9K6kYo14w600xuVhwsiF
	 /eSwACCeDptZvhmynRd24FBraSsB/85CZ0vU5PE0CdjZ0HDUYCjV62m7hOXnBFobWv
	 25uBzlUMFgW2G2ze+JAb6IoSAfqncbU7B2jZGOro7BHrU+0TBAeTYWaYgLIWlDD0rV
	 nbXBiQHTB+FZ+/0CKnT67PRazxVvWsSzwxFDuWmwTlFHXXfxffeCBt4A11vLVukYDr
	 RD3lKI4kCdHCln64iI1Epa7dBnWWNV1nakLaftedftd1jhkOZdtcREFyla/UdggOvR
	 xFpw3WKCP49ZA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EF40352A56;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:29 +0400
Subject: [PATCH net 6/9] net: wwan: t7xx: Take the sleep lock before
 writing TX DRBs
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-6-733ff4626976@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=4598;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=gZ8uPYX3LpdpUTmF/OcVkdsOShqrlwCDKB/JnpLe+GM=;
 b=rhRyquGOnGSdYalDrQkZ4DZ+DYo8v51Xo1CNc3C9oNFZQTRd/qnSZTPObUGClVVkKoZdcnDLV
 00dUNRWnk5VB7ATtT6LIowkdMNX6v+j0oWIuz2e+fnLQXdNwO4nGrgO
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

t7xx_do_tx_hw_push() calls t7xx_txq_burst_send_skb(), which writes the
DRBs of the queued packets and advances drb_wr_idx, and only then waits
in t7xx_pci_sleep_disable_complete(). If that wait times out, the
function returns without ringing the doorbell for DRBs it has already
written. Those packets are off the skb list by then, and the next
doorbell announces only the newer DRBs. From then on the device's view
of the ring stays behind the driver's by the DRBs that were never
announced.

Wait for the sleep lock before writing any DRB. On a timeout the packets
stay queued, and the push thread tries again because its list isn't
empty. While the device refuses the lock, the push thread retries once
per 20 ms lock timeout.

With that order the push thread writes nothing while the device doesn't
grant the lock. The TX budget then no longer runs out, and the queue
would never stop. So t7xx_dpmaif_tx_send_skb() now also reports the
queue full once the skb list holds drb_size_cnt / 2 packets, as many as
the ring can take at two DRBs per packet.

An AI code review (Gemini) first flagged the ordering, and I confirmed
it by reading the code with another AI assistant, Claude. It may have
triggered in real use. On 2026-11-25 the wait timed out once ("Resource
wait complete timed out"). 12.9 s later a doorbell update timed out
("Timeout updating UL add"), and every doorbell after that found the UL
add register busy until the module was reloaded. The timing fits this
path, but the log can't show which caller timed out. I validated the new
order with fault injection in an out-of-tree debug build, where a module
parameter made the wait in the push path report a timeout once. With the
fix, ping kept 0% loss and 8000 flood pings afterwards went through
without a TX timeout. I didn't run the injection without the fix.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. The new order has run there out of tree
since 2026-12-02. That build also holds the sleep lock for 100 ms after
each push, and it doesn't limit the skb list. This exact patch was only
build-tested on net, and no kernel selftests cover this driver.

Fixes: de49ea38ba11 ("net: wwan: t7xx: Device deep sleep lock/unlock")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 22 ++++++++++++----------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
index 4dfb41dd9e6f..80714b86a70f 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
@@ -415,7 +415,11 @@ static int t7xx_txq_burst_send_skb(struct dpmaif_tx_queue *txq)
 
 static void t7xx_do_tx_hw_push(struct dpmaif_ctrl *dpmaif_ctrl)
 {
-	bool wait_disable_sleep = true;
+	/* Wait for the PCIe resource to unlock before any DRB is written.
+	 * On a timeout the packets stay queued and the push thread retries.
+	 */
+	if (!t7xx_pci_sleep_disable_complete(dpmaif_ctrl->t7xx_dev))
+		return;
 
 	do {
 		struct dpmaif_tx_queue *txq;
@@ -432,14 +436,6 @@ static void t7xx_do_tx_hw_push(struct dpmaif_ctrl *dpmaif_ctrl)
 			continue;
 		}
 
-		/* Wait for the PCIe resource to unlock */
-		if (wait_disable_sleep) {
-			if (!t7xx_pci_sleep_disable_complete(dpmaif_ctrl->t7xx_dev))
-				return;
-
-			wait_disable_sleep = false;
-		}
-
 		t7xx_dpmaif_ul_update_hw_drb_cnt(&dpmaif_ctrl->hw_info, txq->index,
 						 drb_send_cnt * DPMAIF_UL_DRB_SIZE_WORD);
 
@@ -515,7 +511,13 @@ int t7xx_dpmaif_tx_send_skb(struct dpmaif_ctrl *dpmaif_ctrl, unsigned int txq_nu
 	struct dpmaif_callbacks *cb = dpmaif_ctrl->callbacks;
 	struct t7xx_skb_cb *skb_cb;
 
-	if (atomic_read(&txq->tx_budget) <= t7xx_skb_drb_cnt(skb)) {
+	/* A packet takes at least two DRBs, so the ring holds at most
+	 * drb_size_cnt / 2 of them. While the device doesn't grant the sleep
+	 * lock, the push thread writes nothing and the budget doesn't drop,
+	 * so also stop the queue when that many packets are waiting.
+	 */
+	if (atomic_read(&txq->tx_budget) <= t7xx_skb_drb_cnt(skb) ||
+	    skb_queue_len_lockless(&txq->tx_skb_head) >= txq->drb_size_cnt / 2) {
 		cb->state_notify(dpmaif_ctrl->t7xx_dev, DMPAIF_TXQ_STATE_FULL, txq_number);
 		return -EBUSY;
 	}

-- 
2.56.1


