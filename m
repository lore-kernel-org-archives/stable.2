Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644215;
	b=rJ4EJbt4RuMCoy/jzNKFtToPclowvpjZjWDfvZAPfiyAEHkPOqGpveSN26OAUeB4a27n
	 xcD1/ghFr8ZTmMZwCj1sVDxeKjS74pmJNjMSZE0uZ8Kf3jy5/9qAotf4NFpdeoNhJ1M07
	 9iyaNap/h4vsZqXzqGGZaTjdO5ZK6KgVT6xA3V8WKtFtGEN9jhq20dqnQSmi659D1Jfdy
	 WaU3EqZVV9RI27TjyFOcnR9IqhAHwqETQijMaHFm3iZsI16PwtYcvgbjfmVfgf9+qCpO4
	 LKlVk9/qqVw7HcJwapfUvvrRMPdSRyc8voUaNREjPrXedBRTRf0du5xY3q1drRMy2EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LI7qvakNfVNZLIlggeqWrzEvBG7cRYrOkPGumoDVCDE=;
	b=HzPdahVcCkQ6xCaDHkP/hv0N/Sg4Q+gvbcm3atlwl5thBeWg5vOXwv3qQTubicchFBkN
	 tHctVyD3YnkeT2pQ7tTxdJlLOalLy19VK46cKEH7G4/RHV/rl/JNlbalwsy/LyxgGLS5E
	 nNQhxiIm57TgZBcQGOSGgGI7UxpZ/Qe5dp6/TJiQ7MoWkqmYT57XAPaFxlVblpwbqdaKF
	 iI435E4RunVUVfqy/ZzrukR1lEBwH8YedhImvC4yaoDqRNx+0SmIoCKkA/Mi4xwvZebo6
	 O1QzdUe4kKK8Ng7qwJoIVR35ATSQbmNRt3FvJ9DzXHNY/lM/66dwlasy1wRDQ/w1lgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb0UWaua;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B8B606A31D;
	Mon,  7 Dec 2026 11:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gb0UWaua
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D62771F0093B;
	Mon,  7 Dec 2026 11:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644214;
	bh=LI7qvakNfVNZLIlggeqWrzEvBG7cRYrOkPGumoDVCDE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gb0UWauavGiY80Mh+R0DztbLAAA3+KWh5iJZuMHWEso+IjCnhhlWbjyJrVzWf0Llr
	 Wpkgn2DEIR94qQVbCKqHLW2Pru+ZFHKNMbTrr427zwrfG0o2P8Blx3VRNsHfEB6clX
	 UgCinkoul43cG6u/Lz+/KJ+apZIWyxlTOgn6wyCCO8xaLNZAZ8vSOFSP9H/0by6/V8
	 0IZ5NfJxkDQ9iBtiA2N6LT7uhaVAjlrU9hdKtCD3XzbmKw6c6aVBPIYvWFbruO165E
	 cKqFA0Ee4wHNV51luFRdDxq1iihlsMdY2vl/nvZuJvQ1CzkY76/kKj473qfed0InkR
	 ZhszSqOTIrW+w==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net-next v3 01/13] net: sgi: ioc3-eth: stop handling events after an error reset
Date: Mon,  7 Dec 2026 12:49:53 +0100
Message-ID: <20261207115005.32526-2-kaloz@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207115005.32526-1-kaloz@kernel.org>
References: <20261207115005.32526-1-kaloz@kernel.org>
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

When ioc3_error() fails to allocate RX buffers, the chip is not
restarted, but ioc3_interrupt() still runs ioc3_tx(), which walks the
emptied TX ring to the stale ETCIR index and dereferences a NULL skb.

Return after ioc3_error(), which freed both rings' buffers.

Found and tested on an SGI Fuel with an injected RX overflow and
allocation failure.

Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index ee284a4f75ff..0199b10bdf1e 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -540,8 +540,11 @@ static irqreturn_t ioc3_interrupt(int irq, void *dev_id)
 	readl(&regs->eisr);				/* Flush */
 
 	if (eisr & (EISR_RXOFLO | EISR_RXBUFOFLO | EISR_RXMEMERR |
-		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR))
+		    EISR_RXPARERR | EISR_TXBUFUFLO | EISR_TXMEMERR)) {
+		/* The reset freed the buffers these RX/TX events refer to */
 		ioc3_error(dev_id, eisr);
+		return IRQ_HANDLED;
+	}
 	if (eisr & EISR_RXTIMERINT)
 		ioc3_rx(dev_id);
 	if (eisr & EISR_TXEXPLICIT)
-- 
2.47.3

