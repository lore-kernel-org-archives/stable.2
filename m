Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644225;
	b=jf++b1Dn5g/gJZ1TufD6GbO203a1XxLGxTkBMAzJ5B1I2PsPZDch1NpULTy5j86/EmI2
	 YKzswIugm4YsMmD58apUvYE2P+TohBzhIee45rkwOhQBXguk/h8DwIwJ9cz/do9BU+sku
	 DR75NfmZw6R3crk6vo9r8uJfJrE9hUeE7ngsHSPv5a6J6y/aervEodHwizwO6k0zoH+RF
	 K4k2ke0uJiCKxcXZf0iVJEGMtoCzfvIRFFaD7tBFTqIPcNiTMT6nlpF7FeLBFiOEYJgd8
	 jDIqMxu7poxVv1AjZBoKaytYb4tju79iKkqyBhe8N2PV51kpdSykQuxW1RimrPDKX6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ynhu1+eaC8ahzQdvqGznptYTG7bgtf+6amN15Xr7+GM=;
	b=U0ZDcWQ6gXETOeU4n9yZPIOykJytH3l9ghj+Bk66pb5ZJd5TMQLveO3vOwqj66RBOo3M
	 N/Gkv1i4YL5ETERLKNzubDwTEqjx6Jkh9nc01rf4H+oLb25AAYrdsrotFknoqu8CadpJ9
	 k5RbQUm5ix5elbsyLloqGeKIhXnqpbM12CQaeTD01VL5mYjmBl/PSDmyLRWdWVC4mn/qX
	 Wxl4jcHWJNCMwbslaPziMIwW8Oc2FEy9NbQy7kbpIozPPoXwK9EurGwRhYEHclTRn1mN3
	 18Z6bCEbFRxIxe3IH1TDQRjYU3bbgaCTYuq9m/kZCmwX8p3ZGhXUilmJXgRRO8V3Zkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mepgw94R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF285606A31D;
	Mon,  7 Dec 2026 11:50:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mepgw94R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956641F00936;
	Mon,  7 Dec 2026 11:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644224;
	bh=Ynhu1+eaC8ahzQdvqGznptYTG7bgtf+6amN15Xr7+GM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mepgw94R4h9cguDqxxqZ69Lk9AzmYxd/PTjBeZpkOu7n4MhzMn+q0ObKBKLh4DXrQ
	 CYXi9Ic8gbcg9geYIm/G6pg97JeEmBXTNgdNWA5Y6W9/wN3jROunebF1GSxAxwoD0P
	 fxh+U/irANmsgxMttgWg2x0o3W333AF0oSrD/cofoAOcLvakdVpteZd5yd2AsiX0ko
	 SYtrezJTs0NdZvGpX+sVvsGhlXNcJhPSFIrydLqFCyAv3i8B/huAb4AO3gMuW/mpl+
	 CANKcAsvs+ONDopEHSDWVasc5UX7aKs6ibkEhZD2h9WOH1C12kSoyjf2Vq0/ecoJOu
	 oIkmoO7HftVtw==
From: Imre Kaloz <kaloz@kernel.org>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	netdev@vger.kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	linux-mips@vger.kernel.org,
	Willem de Bruijn <willemb@google.com>,
	stable@vger.kernel.org
Subject: [PATCH net-next v3 04/13] net: sgi: ioc3-eth: hold ioc3_lock for the link timer's MII reads
Date: Mon,  7 Dec 2026 12:49:56 +0100
Message-ID: <20261207115005.32526-5-kaloz@kernel.org>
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

ioc3_timer() calls mii_check_media() without ioc3_lock, which the
ethtool, ioctl and reset paths hold. Their MDIO transactions on another
CPU can interleave with the timer's, so one reads the other's result.

Take ioc3_lock around mii_check_media().

Discovered by an AI code review agent; the race needs a second CPU and
was not triggered. Regression-tested on an SGI Fuel.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Willem de Bruijn <willemb@google.com>
Closes: https://lore.kernel.org/all/willemb.1d854c02a7876@google.com/
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index 15bd2abb6e97..71d9cf7f7a40 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -576,7 +576,9 @@ static void ioc3_timer(struct timer_list *t)
 	struct ioc3_private *ip = timer_container_of(ip, t, ioc3_timer);
 
 	/* Print the link status if it has changed */
+	spin_lock_irq(&ip->ioc3_lock);
 	mii_check_media(&ip->mii, 1, 0);
+	spin_unlock_irq(&ip->ioc3_lock);
 	ioc3_setup_duplex(ip);
 
 	ip->ioc3_timer.expires = jiffies + ((12 * HZ) / 10); /* 1.2s */
-- 
2.47.3

