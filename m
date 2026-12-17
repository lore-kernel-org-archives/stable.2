Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492486;
	b=WEG5lde8EqG9jkZmwbtAUrxqWEozxTGoLafk0OABcEwWPO77sykXrwkkM/ApLel31bCN
	 bVLcZdAHER4Z5XezgQyJ0jcb8+uJN1lHtvIokBBDVo6ytQjGVwLBkW+FrCUh7uTXon8Dt
	 rnTg/eNnNoTb3fPCt1TB0gehTIBjrjh660Dyj/uCnabTsi7qG/GdCVVnlu1CKbFpzxHs9
	 yeJRxb+ngQwOSYNuFHcCoXUKDDwRL3QFg3+um5+6VQ6FLeC0qWZR9SN6k1/9twtZEQr1f
	 HUpdUd//6Cmgsz4zuJUMYazNnyQHZwkuOj+QOqdzjdxN/NDycL1mNwBBo5cWNltu1dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=K7igVJZBTsW3tpa0ml3kIYN5Yui6HcNZ5bTgNZLmga8=;
	b=paWtgf49DVeFBVWMWoixhIe69e3JopJJQ/X6w1pJe8PHjxI/2N+6XV8hv+tg5nfAMwSs
	 54JBmfsORFaPehMNKFEr8xcWP7zObBLnZru8QmJtIz2t5quVtlvYh7QXCWovqtp1Haysj
	 8W4hw6caiYnl73ox7sS1Nz8gnnAK/hSW1n870S4B1QxtQ4FL23oUv0BP1hm7MmZMYNV6/
	 bqacz3Z4acsJkWXG+cRnbqg65efBfsybaTmmY7F2GMWJsQdtVYsPq0cHUVciudN72CJnK
	 Fn7rf+5FN+UFKiak+BKh7+G+TdogRMSQL4/GZSxo44ECM7yEVyo4bRQxVc0zC1YNO0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=seu.edu.cn;
	spf=pass smtp.mailfrom=seu.edu.cn;
	dkim=pass header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=X7CT+QAB;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE9C606A31D;
	Thu, 17 Dec 2026 07:28:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE9C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=seu.edu.cn header.i=@seu.edu.cn header.a=rsa-sha256 header.s=default header.b=X7CT+QAB
Received: from PC-202605011814.localdomain (unknown [58.241.16.34])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7144cb77a;
	Thu, 17 Dec 2026 15:27:54 +0800 (GMT+08:00)
From: Runyu Xiao <runyu.xiao@seu.edu.cn>
To: netdev@vger.kernel.org
Cc: Russell King <linux@armlinux.org.uk>,
	Andrew Lunn <andrew@lunn.ch>,
	Heiner Kallweit <hkallweit1@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	stable@vger.kernel.org,
	Jiacheng Zheng <jc.zheng@seu.edu.cn>,
	Jianhao Xu <jianhao.xu@seu.edu.cn>
Subject: [PATCH net] net: phylink: Stop PCS polling synchronously during reconfiguration
Date: Thu, 17 Dec 2026 16:27:48 +0900
Message-Id: <20261217072748.2026120-1-runyu.xiao@seu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa282e6819603a1kunm864f8a2e35443
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSBlCVhhPGUhMGE0dSh0fQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJT0pVSk1VSE9ZV1kWGg8SFR0UWUFZT0tIVUpLSEpPSE
	xVSktLVUpCS0tZBg++
DKIM-Signature: a=rsa-sha256;
	b=X7CT+QABGT1NvjTcpv6XJMk7osWEuvinIpPaPxoJe/VsfNjxz+fL8+nheZ9IK7Yq6ygqnFoasomXYE3n6qzRLeX5lPG0Wrwa3YyqW1EKHIofb65bobnjWpDcP9PRxx18fflPzAIVZ+HgSGt46RLrXUUTh2ldCh2q3PaFrrqzrjg=; c=relaxed/relaxed; s=default; d=seu.edu.cn; v=1;
	bh=K7igVJZBTsW3tpa0ml3kIYN5Yui6HcNZ5bTgNZLmga8=;
	h=date:mime-version:subject:message-id:from;

Switching to a PCS that does not need polling can leave phylink
scheduling a resolve every second.

phylink_major_config() stops polling with timer_delete(). If
phylink_fixed_poll() is already running, the timer may no longer be
pending but the callback can still rearm it. The new PCS does not need
polling, so phylink_pcs_poll_start() leaves that timer alone.

Use timer_delete_sync() to wait for the callback and remove the timer if
it was rearmed. The stop path can sleep and holds no lock needed by the
callback. Unlike timer_shutdown_sync(), this leaves the timer available
for a later PCS configuration.

A test module switched virtual MDIO, PHY and PCS devices from polled
SGMII to non-polled 2500BASEX in QEMU/KVM. A one-shot 160 ms delay in
phylink_fixed_poll() widened the race window. In the 2.4 seconds
starting 200 ms after the switch, the new PCS received two
pcs_get_state() calls before the fix and none afterwards. No physical
hardware was tested. No kernel selftests were run.

Our static analysis tool flagged this issue. An LLM assisted with this
patch.

Fixes: d1e86325af37 ("net: phylink: add mac_select_pcs() method to phylink_mac_ops")
Cc: stable@vger.kernel.org
Reported-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
Co-developed-by: Jiacheng Zheng <jc.zheng@seu.edu.cn>
Signed-off-by: Jiacheng Zheng <jc.zheng@seu.edu.cn>
Signed-off-by: Runyu Xiao <runyu.xiao@seu.edu.cn>
---
 drivers/net/phy/phylink.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/phy/phylink.c b/drivers/net/phy/phylink.c
index e885da1..77bfecf 100644
--- a/drivers/net/phy/phylink.c
+++ b/drivers/net/phy/phylink.c
@@ -977,7 +977,7 @@ static unsigned int phylink_inband_caps(struct phylink *pl,
 static void phylink_pcs_poll_stop(struct phylink *pl)
 {
 	if (pl->cfg_link_an_mode == MLO_AN_INBAND)
-		timer_delete(&pl->link_poll);
+		timer_delete_sync(&pl->link_poll);
 }
 
 static void phylink_pcs_poll_start(struct phylink *pl)
-- 
2.34.1

