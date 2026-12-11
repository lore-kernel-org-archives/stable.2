Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797021088;
	b=a/s5/p9p80XpyFPTXFZl9ITJObGU7nFunnKF0wsjXHh098ONoO6TDtcuNZbMoza+cc5E
	 rwJzRP+tyM7l/E91j2E1m2DgTBSJ0naADD8hR/Rph1HQ442UCr1J4xtS1XkVMpj7gae2F
	 dioMZR2PncjmMKjoc/UD6PVZ3R1pXHp1lSYRTLbuCnts+NmWlkF43GMNyWIfkeT4fhGo/
	 P2Y1a6GlMO0tW9XYLyxpnqo2YZzbR5Jg/fg3Z5nQKRN7Bgr4K1Xl31qb0M8a9m7CNYype
	 mxRBm3r3lOLHkOzyR1Pa7iI7FEsYd2MOfOC0z2wfI/dJ1hOamDiB2pMZW11Ah60901Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797021088;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A+6XfEITDV6CrW5rZEL+BR7lCO6OkRMiu+I7iQkLRw0=;
	b=DRrwlAqUewi0Mf2RA8PXDvJHnYp2xZgHjUwvmpfGyFHGKPNJRrWu1FayEbPKywGhsi0O
	 Qez2MA7OVSTKEUS43rEMGXxdNbRml7H23p+mgRAMarJV2bc7Jd/JKBGceHIGuOHvtQAEU
	 fK9sMidgZgt942Q1AI2BNtHIhXPmRAw3lPArEMT0ULCqdfhKJ8Kal4HSG0j5KwsCSIHCt
	 la0mjmFyBBALPGORjcQ2uZ3PZjYdW6cGFhPqhYMnyMyJ8TYAqkscWx1mYYewe8W0/JMmn
	 3Y7rCZ03SH1SlXWnJspy9wZp6jYNBjJT8x2V5VcHA0RL5bxwJe3zFvysYKqqTl7232A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SF5F418r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62CAE606A69A;
	Fri, 11 Dec 2026 20:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SF5F418r
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797021088;
	b=BiD3PIQKw03jjTsSAS6HbsDy1pykel4cgMGqQv44xH3OTeDuuaOxs87NNegL/cDtGgxK
	 1UdJNFdzaSGrl6bmYEv590nVXLA9h9SHXph30VPkqsC+1euI59fnYs36XFnROta4IGfbf
	 Dq+sskjVHaOsazi0vNwnOgIkwrkWQnGjScCSSHBGVj0ubIleTdF5F+tEUtq2OwlH4a39W
	 chtyeKRlmC/rZ4q8+nP0kr81ZY0aKf4gxzM9gX2A6NLLyDqyguIVbc5FVPuJNyMYZLVEA
	 iFsYve8+/4QnD5TS00KuYjCEUmOnpeg/JMEvYN3O+XjWvY4UK0IrDBmPfJdUo5yrlmg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797021088;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=A+6XfEITDV6CrW5rZEL+BR7lCO6OkRMiu+I7iQkLRw0=;
	b=TS+2Noj8eeDzXVozbpQ1RV/GjwTWfKXbuAAW/MlsSjkimQQsr7N8+FyFvFpum/MU56Nv
	 M5xbm3vL6po0zLl+u9DqFscaC7SS7+4dRc/hc30qT1oZBk2igDEnSwCFU86rXcV0olIs1
	 40aiq2qWRHczouK9/HxoIIh2d7wc8Nt9lPxTdbCnwOuOs8TW6w0ysKn/0eA1fb42B7gor
	 10Um5kKoKb/mM1o61/Eg++FK2sBE5DzXKQLpYMPuzCvC5XllR+IoI3nqBA6Bw/exDgrmW
	 dfxy45TUGQV6NzCddUhT1iBrCOK9awgQ7P7JcsqhD8GnOqRz3fDVPmz6ftJvQF7BpRg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A51EA1F01567;
	Fri, 11 Dec 2026 20:31:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797021088;
	bh=A+6XfEITDV6CrW5rZEL+BR7lCO6OkRMiu+I7iQkLRw0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=SF5F418rb/2TTrHXk5DsQfw34Y24DF30cwqTdFx4qSDAuFi+SPAgdOppGBTuM/zXu
	 Dr/R1VV9JEqcqZ884UI2BrzUvPgRfAWs4T4MQ8URtAxEPEaDChXukpAJmSrYlZu5pC
	 y9LYy6P4PmeJqe1Lb0L1hJWNDPvEVDs+MxQXjL4nU4u8foXeUkV/ARlnhQ2LG1Oyne
	 fAXZDfxG6XVsblXdGLQNhpC3Vhvm/PJQrywTiaPvMSLBU2tWhDIWgU7sGYwkvudJNP
	 PKh11B7DPuxs2fomRh2Ytm7ycqms/xEczyLIH8EDFH7TzZvPDTKMYu7cTcpAXzmjXg
	 ux3yCnz3WYQmA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BE1F352A52;
	Fri, 11 Dec 2026 20:31:25 +0000 (UTC)
From: Maksim Kukuruza via B4 Relay <devnull+cyeteam.proton.me@kernel.org>
Date: Sat, 12 Dec 2026 00:31:28 +0400
Subject: [PATCH net 5/9] net: wwan: t7xx: Retry TX done when the sleep lock
 times out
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
Message-Id: <20261212-b4-t7xx-fm350-s1-v1-5-733ff4626976@proton.me>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797021083; l=2763;
 i=cyeteam@proton.me; s=proton; h=from:subject:message-id;
 bh=cq9LGc6YyZVQIqf5D7D4ti1vRLIiMlzKawVPCowDTOQ=;
 b=ZAIlHMqITpcwWMm6nJ/7+PBAEcAe9Pj0rb/o/+rHZbmtlK4NEU01E6+y1WIZY4hJ75yjStoQa
 /TA5hdmjKe4D3cbotsmiGgd7NyLxJc/0P5xlSiBhA33ABzMBxgW+ym+
X-Developer-Key: i=cyeteam@proton.me; a=ed25519;
 pk=uUJG+WREb5BxI+5gcvuWh+gdI+boUQNjJ4NhBkL1ptI=
X-Endpoint-Received: by B4 Relay for cyeteam@proton.me/proton with
 auth_id=1847
X-Original-From: Maksim Kukuruza <cyeteam@proton.me>
Reply-To: cyeteam@proton.me
Content-Transfer-Encoding: 7bit

From: Maksim Kukuruza <cyeteam@proton.me>

The threaded IRQ handler masks the queue's UL done interrupt and queues
t7xx_dpmaif_tx_done(). That work releases the finished DRBs and then
unmasks the interrupt, but only after t7xx_pci_sleep_disable_complete()
reports that the device has taken the sleep lock. If that wait times out
(20 ms), the work just returns. The interrupt stays masked and nothing
queues the work again, so TX completions stop for good.

Queue the work again in that case, while the queue is started and the
device is powered on. While the lock keeps timing out, the work requeues
itself roughly every 20 ms (the lock wait timeout). Teardown stops it by
clearing que_started before cancel_work_sync().

I found this by reading the code with an AI assistant, Claude. I don't
know if it has triggered in real use. Since the modem was installed here
on 2026-11-23 the wait has timed out once, and the log doesn't say which
caller it was. I validated the fix with fault injection in an
out-of-tree debug build, where a module parameter made one wait in
t7xx_dpmaif_tx_done() report a timeout. With the fix, ping through the
modem kept 0% loss and 8000 flood pings afterwards went through without
a TX timeout. I didn't run the injection without the fix.

Claude Opus 5.5, running in Claude Code, wrote this patch and this
message.

Tested on an ASUS VivoBook S14 M433IA (Ryzen 5 4500U) with a Fibocom
FM350-GL (14c3:4d75, subsystem 1cf8:3502, firmware 29.23.30) that is the
5G uplink of a home router. The same change has run there out of tree
since 2026-12-02. That build also holds the sleep lock for 100 ms after
each push, which this series doesn't do. This exact patch was only
build-tested on net, and no kernel selftests cover this driver.

Fixes: de49ea38ba11 ("net: wwan: t7xx: Device deep sleep lock/unlock")
Cc: stable@vger.kernel.org
Signed-off-by: Maksim Kukuruza <cyeteam@proton.me>
---
 drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
index 1e595282519c..4dfb41dd9e6f 100644
--- a/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
+++ b/drivers/net/wwan/t7xx/t7xx_hif_dpmaif_tx.c
@@ -183,6 +183,11 @@ static void t7xx_dpmaif_tx_done(struct work_struct *work)
 			t7xx_dpmaif_clr_ip_busy_sts(hw_info);
 			t7xx_dpmaif_unmask_ulq_intr(hw_info, txq->index);
 		}
+	} else if (txq->que_started && dpmaif_ctrl->state == DPMAIF_STATE_PWRON) {
+		/* UL done of this queue stays masked until this work unmasks it,
+		 * so nothing else would release the ring. Try again.
+		 */
+		queue_work(txq->worker, &txq->dpmaif_tx_work);
 	}
 
 	t7xx_pci_enable_sleep(dpmaif_ctrl->t7xx_dev);

-- 
2.56.1


