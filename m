Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182635;
	b=tD7TorYwUrt9wYwPoeGHpFq+GMLAgtevgy+wszRgH0GirQg0NMwYgdSyMXfhunS9Gxyy
	 MXUbie/flqkqQbrOZ5XMVJ0luxf18v60nmsiyhuZ/k0IBhAxEUvJreIq+7Pfy0ROASdIQ
	 RUXumkG88tO4t9ZKX628TeFgStKX3j3vRbabZQJashMH5T4z3v2P1s07g55yp1y/EA/j4
	 3eu4tt8Dwr8O/dbJo4AV9vDghP1ylnfWHgnGSjYmlVo5r+SuGFiHENNBOPYtXkCcYEfs7
	 92o4WVC7dD6h4k9VDCR7g+yBN8BY2ngHLYMD57iO97CUA9lvFKeLbEwzRODyC7Rt96w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=G5GVAD2fui9lkLw+lPopUmAXEHO3v4El5g0JPt9kGLM=;
	b=rU5pSMrCBJ8qXHjVKNS2fpvW4VW24LYpPzvhtSUPPXipLl7Cj+EN6T6Wg7vYGVURz9GD
	 A/Tzby8D2vXPAhiWWMUMLpd3G4GvKfOKKyhZwdw874RuWA+H1v4+PHhKcRgNSAKGSLlpS
	 5NcBHn8GFeXuSV4FZ3eyzgco9C2Htvpk0L0bIu0VtFNC05FCQyO+3TMuIm2YNqrgQPxgs
	 VKBr9WqI5b14T0oUWPI6VWp/+h9EwTFSAam51UeZISmRvbERM7mXpjKAyiDO9qkqkruTs
	 gcJ/Yyhlk8R4whUzTbOzpYF5nUzSkFWU0B/s5KyfdN5OBapd54Xrw3XJdgElW/zG9/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqDigok9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34484606A31D;
	Sun, 13 Dec 2026 17:23:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mqDigok9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 843821F00936;
	Sun, 13 Dec 2026 17:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182635;
	bh=G5GVAD2fui9lkLw+lPopUmAXEHO3v4El5g0JPt9kGLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mqDigok9p6QZ1V4Eng7Qa0dJ2bAXxbbA6dRZeprNEjhQ5El7WqANbpbzPMae9/qyG
	 tTgvaFYi09OUYuGy6LieBNoQDL2VdJdDgYWYzL25qnm+TP/fXGmYE0bOQ30h8Xfizj
	 ZzWN+RRcup+qJMKDPiQ8MFMfwHHZzD5uW9xNugknA9IMETuIxICOHWwnPdMqthq54H
	 xXd3W5Bgd3FCm3JXecbzAZWBznZ62dHqi9YRwLJdIisgGhVYZLNt5aCoFcd/jM6P+t
	 BZj+QlU5AoWAqPscPDsrbXD4JvyOZT6oaEUSnyAe1cvS9rLXRI18GwGOJK114CZ6aq
	 jPFaH+1QLwU+A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Sebastian Haas <haas@ems-wuensche.com>,
	Pavel Skripkin <paskripkin@gmail.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 09/10] can: ems_usb: Prevent double-free of RX DMA buffers in unlink_all_urbs()
Date: Sun, 13 Dec 2026 17:21:26 +0000
Message-ID: <20261213172231.3533738-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213172231.3533738-1-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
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

ems_usb_disconnect() calls unregister_netdev(), which invokes
ems_usb_close() and unlink_all_urbs(), and then calls
unlink_all_urbs() a second time.  Because unlink_all_urbs() does not
clear dev->rxbuf[i] after calling usb_free_coherent(), each RX buffer
is freed twice.

Check dev->rxbuf[i] before calling usb_free_coherent() and set it to
NULL afterwards.

Fixes: 9969e3c5f40c ("can: ems_usb: fix memory leak")
Closes: https://sashiko.dev/#/bug/linux-35ae4a6a-479c-4f7d-973a-6522202db4b4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto latest linux-next (no functional change)

 drivers/net/can/usb/ems_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index 24cf8f651f8f..fedec4efd645 100644
--- a/drivers/net/can/usb/ems_usb.c
+++ b/drivers/net/can/usb/ems_usb.c
@@ -752,9 +752,13 @@ static void unlink_all_urbs(struct ems_usb *dev)
 
 	usb_kill_anchored_urbs(&dev->rx_submitted);
 
-	for (i = 0; i < MAX_RX_URBS; ++i)
-		usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
-				  dev->rxbuf[i], dev->rxbuf_dma[i]);
+	for (i = 0; i < MAX_RX_URBS; ++i) {
+		if (dev->rxbuf[i]) {
+			usb_free_coherent(dev->udev, RX_BUFFER_SIZE,
+					  dev->rxbuf[i], dev->rxbuf_dma[i]);
+			dev->rxbuf[i] = NULL;
+		}
+	}
 
 	usb_kill_anchored_urbs(&dev->tx_submitted);
 	atomic_set(&dev->active_tx_urbs, 0);
-- 
2.56.1.987.g2ec0ab4260-goog

