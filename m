Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997021;
	b=zIzXBrN4XxAI7iOwa38g8v6XIh1bmV/Xx6CbPlCECONvE3EdFV3fI6jlmuEQw5U63T98
	 GgnrKdmGTbr7cYXJPeomFxIPub1IMMVCvRcpcVhfsZHb5CCB31wUZckSsR1ng014WoOH8
	 Gc1LyHQkJp15aHUiV3X9xD2GnRuMjdq4/uv0rJfSOksULPQlHEQMdewl/n3wDvAq7NiRI
	 oICkscqT6KBZuphVVLoGSceImETsVJY9M9hOtaBPP0SrEJxHss27LznRbMQsBWQzX3vIa
	 xnCczom/pyeKS98YZ/gRnNBiQUQPcij88D8bYFAfAqRq872ThQCPzj2wAxbHH+Q+onQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997021;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MhVWXdjNefKNGOoRI0sHygh1XEWx6fP7DTkpxyfCLXw=;
	b=UQAHMJyniS/z7AEe8E0AMJ3Jsy7UC3BDCHjKAyqaABG7R8dkUi6VIGDg2cX1edczwuWk
	 JrJFnk2K11NDoGTehR1ACYYVebnIGbdDFcb83mNrfo0V2qGN0PrhqPt0SNBXYtT4zNOvQ
	 9WPfCtmoCQwaJBpzVO+VMCSzgXMRmcjjj78PRMphfk1XZZI8swl1N2fgjawsPng8L38Vk
	 UYxotlvPGUpqOn3sgHZ6c64bk72nNfBCwHzIF2gLh3Y0t/bkHIqYQ9/YsXth5gnyxL/6u
	 ahdZ7ZsIF8eBW5r55Wg5y5n7ixTNBsnN5BcRKdedfkiPm8yoUPdS02CkKFskuS4SuJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrzycSPA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1698D606A327;
	Fri, 11 Dec 2026 13:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RrzycSPA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF621F00A06;
	Fri, 11 Dec 2026 13:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997020;
	bh=MhVWXdjNefKNGOoRI0sHygh1XEWx6fP7DTkpxyfCLXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrzycSPAT6FeTwdd98t8wpzbGtSmevNiwjoymxaj7M/nFQK3X9pjfnPpXlph4LsvV
	 iqtusiJSYIg7StJtmesmQ845nunnDwD77xDdK+UdMcFw7CmO0tFnm/qln8Q79eVDME
	 Hzgnh1FDR8Mfo6OL7IHP+BM7usNf4q161l2I4wC0QJVX877Kkb2+TAjDfGZoDI7MOG
	 69IorCI5EhbCeTHv1CoJq0a3+2PSYRkRelFWUhmkKFjIfSForQxxYWKsbxJz+CiXUN
	 Vmp0G3DO/PnMwwfBjwKNvDrl/Lb9+VrFBxhwFkEIs8Eg2SJgN4vVf4mwvy3/gN277W
	 tDsxsCDii6x2A==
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
Subject: [PATCH 09/10] can: ems_usb: Prevent double-free of RX DMA buffers in unlink_all_urbs()
Date: Fri, 11 Dec 2026 13:47:52 +0000
Message-ID: <20261211134857.3855305-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

