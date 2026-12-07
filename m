Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644241;
	b=kHMY4yeOcGtaaTvdJ96f/MRxEs2zxUv33hbSuW+H02NOSr6BLl/QPkbrgcMC8zABgkUo
	 sqstDel9rZkH0QkrPrtIB8qM+jv5itGrSh73wMr8EgoaPlMWAz78K6SPmAx9rrWdI/KEv
	 Lb7Acl/fgd/GaS0T4WZqRm23+SgqM9tEgBBPjIYAKVxa8OGrGTG9dDSqSUOt0iaiahW4z
	 vkxce53sIr3aO8oFsHIQx09CHE6qftrtRVExp/bLUislh+fhPe7F35ICF/RjpaWvulm12
	 /kMYOTfKO2TYB7Z4YpsYQvC+d8LiZ35pjCafnS//waukb6ZRNnaKGhPVdMvsA29W/5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ivn3hRxasrSsHkpOf8G5mRu7xWQUhkX9DlgkMEHk1o4=;
	b=eQNngE3J/JSy9eZrgDbfLRmsbiz45YJjPYufC/Cb8kLzYKKYxpCOpzZTfOMuQAkKUaA+
	 cvgGS6EO4L89juzlGWrkWhAMeyTz0/PvYvM9RAZwWcolrtZRcMZEiC236hnhQAJUfOAJd
	 wnJ9TlKhTzlpzn6HOfPi7L3Is0pbQVni9EzY+BeW+3xqeLa/XMC4hz/4P6ryzYRyzkb5h
	 xm/UEJqxP/Vsk5yvrKR6f8mce7oWlRcqQyKsPAN2+/5edo/zgiPJ7vqI1scq1gCV4e9Z8
	 KueHY7dRzNe8e3cQ1HzzePHaouDXnQsLZVibTlDbtt47BYLhcnnVJi6sQE41WG8SNrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JqlI/beq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D740606A31D;
	Mon,  7 Dec 2026 11:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JqlI/beq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 031741F00A10;
	Mon,  7 Dec 2026 11:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796644240;
	bh=ivn3hRxasrSsHkpOf8G5mRu7xWQUhkX9DlgkMEHk1o4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JqlI/beqvXdoha9Q9jqf4WcKUjpm43bymseTCkw1GTE9jvSVcRNhI5TfDFmI1c2EP
	 Kt/Y9gIMhbLQVhGBMan/NFHH8QfpdY9xCqweahk2V72ZIVyeQr+xgVSJv4TwQrXPTa
	 2TjOJ73CMxycC2z4yqBZQnPJF4HMVZKkZ6AXu6MceP8gOlsgvH9eZgrViNnRE5OCC3
	 AqOFmk7vf8ScQwdI+ihOdm7sp4jcI8X5Roo1ZjeGh8gy03kpFHc3/5zbXlogsJF9vV
	 HIb/Rb0hTo3czrzPdQoWqoDMJKyvyQ0lBUyh+eJ7r2lQV+oRQRnswLHKB7ITXXCzjh
	 834HqT6+QDLVw==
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
Subject: [PATCH net-next v3 09/13] net: sgi: ioc3-eth: stop the queue when an error reset fails
Date: Mon,  7 Dec 2026 12:50:01 +0100
Message-ID: <20261207115005.32526-10-kaloz@kernel.org>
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

When ioc3_error() cannot allocate RX buffers, it leaves the chip stopped
but the queue running, so ndo_start_xmit fills a dead TX ring and the
watchdog fires only once it is full.

Stop the queue, so the watchdog retries the reset.

Discovered by an AI code review agent; tested on an SGI Fuel by
injecting the failure.

Fixes: 850d2fed5bce ("net: sgi: ioc3-eth: refactor rx buffer allocation")
Cc: stable@vger.kernel.org
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
---
 drivers/net/ethernet/sgi/ioc3-eth.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/ethernet/sgi/ioc3-eth.c b/drivers/net/ethernet/sgi/ioc3-eth.c
index b6708c219677..c4c2647656d2 100644
--- a/drivers/net/ethernet/sgi/ioc3-eth.c
+++ b/drivers/net/ethernet/sgi/ioc3-eth.c
@@ -516,6 +516,7 @@ static void ioc3_error(struct net_device *dev, u32 eisr)
 	ioc3_init(dev);
 	if (ioc3_alloc_rx_bufs(dev)) {
 		netdev_err(dev, "%s: rx buffer allocation failed\n", __func__);
+		netif_stop_queue(dev);
 		spin_unlock(&ip->ioc3_lock);
 		return;
 	}
-- 
2.47.3

