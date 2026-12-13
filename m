Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182620;
	b=J5B3ch8izeEKcxuHZz018x9q2GmcGe3/FWR04/imfkw8M90FCBIdAi6TNLYu36yvhyzT
	 UDNUboRtE6ZGUfdhyJut6JWTRFffNwaqfotafhY4YjdwLVganEwiSijle6PpBSQ3zY1G6
	 NbP31bWNz14B+6NrnuWY84qGIHlYaCeV+yTNWsWCm6zAFdff4Z2Fd0D70ZQdxKztTS3EC
	 ByTXQQtPO6HJN3JdMsBU23nfz2uRVyA3lLUNUaB20niC8p9AX2uJUsYLAPIcmVd6BXrxt
	 2vfVxkKUm4D6rdPW23YCzQ/r+hPf1f7gDJwLbuLv9eoyACuVqxvS+U1AYNgSwzdRFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182620;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YG+5R4pobBupgqgV+B6WY7Dc2xpWo0Gd9TGQWiPOYEE=;
	b=V4HwFbiCbkDP9O39msWvkNmMBCAGcdu6jiGQ8c3imrrGe2TnUHHupp46CfIE7iK217CN
	 XL9IUZ1F/DDp90oRUGd6VVibYUVzTHzcr0Ogx0EtMrHktaD97gGhUdXiVifD154vM8GBv
	 lUISFsVrGkAHMdxfd8QeEFGlnsG+CVNVm3Lmtp2c0XlaJH1uMyJ0RxhUfNEOwNP3KR8IP
	 41y22kEh3Xnlk5e7OQnFP0mcTgdMIRCA4IVM2Z+DsVlQAwW1PO5xJdtGt/eyY5RZZDvgx
	 1HdN7O5LRUV3q/KvBgbXjG7QudtZZaUbSiLU1dNIEreLy1eRLUNgpR6CMnyxeDaSmQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtJxIQLB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF439606A327;
	Sun, 13 Dec 2026 17:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtJxIQLB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09831F01562;
	Sun, 13 Dec 2026 17:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182620;
	bh=YG+5R4pobBupgqgV+B6WY7Dc2xpWo0Gd9TGQWiPOYEE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jtJxIQLB33rkYXfD/KkAR5KSaoP5g2FZkWcGPccZuFxC9V394PrqHU35dPwFkruir
	 EDLzfUM5aOKnmYRHER/C2hjuLyUGA+y1Jl/O99XdBiGM02GuRVnRSj31gV2KHjPNvV
	 YKIQmN8t7mXCA13F4eW1y1Q5sM6W0vCyGNSyWuOdBVersuIX3REcwYYSXqSKTA7CFw
	 yEoJqcc7Hum7M/BT0SaYXFUBv1OduLQv5SY0v0Vcx1vQiC85+5J6tIvbybXMh+eOte
	 LAO5FftrUvNPC8sEzPaJTV5bGF1Uzm47yZcHAZVvf1j5aQVyphjTidVpOv85dxz07q
	 8DN8qNYnhj8vQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Kvaser AB <support@kvaser.com>,
	Henning Colliander <henning.colliander@evidente.se>,
	Jimmy Assarsson <extja@kvaser.com>,
	Christer Beskow <chbe@kvaser.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 07/10] can: kvaser_pciefd: Bound DMA word index against DMA buffer size
Date: Sun, 13 Dec 2026 17:21:24 +0000
Message-ID: <20261213172231.3533738-8-lee@kernel.org>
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

In kvaser_pciefd_read_buffer() and kvaser_pciefd_read_packet(), pos
indexes a 32-bit word array (__le32 *buffer), yet the loop bound checks
pos < KVASER_PCIEFD_DMA_SIZE (in bytes rather than words) and packet
reads do not check remaining space before reading headers, timestamps,
and payload words.  This allows out-of-bounds reads up to four times
past the DMA buffer.

Bound pos by KVASER_PCIEFD_DMA_SIZE / sizeof(__le32) in the loop and
validate that the header, timestamp, and data payload words fit within
the DMA buffer before reading them.

Fixes: 26ad340e582d ("can: kvaser_pciefd: Add driver for Kvaser PCIEcan devices")
Closes: https://sashiko.dev/#/bug/linux-b4602a33-ccf2-4d0b-af53-0cbf67d122f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Check KVASER_PCIEFD_RPACKET_FDF and use can_cc_dlc2len() for
   Classical CAN frames so raw DLC 9..15 frames are not over-counted

 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
index d8c9bfb20230..6cf04d4bf1a6 100644
--- a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
+++ b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
@@ -1556,6 +1556,7 @@ static int kvaser_pciefd_read_packet(struct kvaser_pciefd *pcie, int *start_pos,
 	struct kvaser_pciefd_rx_packet packet;
 	struct kvaser_pciefd_rx_packet *p = &packet;
 	u8 type;
+	const int max_pos = KVASER_PCIEFD_DMA_SIZE / sizeof(__le32);
 	int pos = *start_pos;
 	int size;
 	int ret = 0;
@@ -1566,6 +1567,9 @@ static int kvaser_pciefd_read_packet(struct kvaser_pciefd *pcie, int *start_pos,
 		return 0;
 	}
 
+	if (pos + 4 > max_pos)
+		return -EIO;
+
 	p->header[0] = le32_to_cpu(buffer[pos++]);
 	p->header[1] = le32_to_cpu(buffer[pos++]);
 
@@ -1577,13 +1581,24 @@ static int kvaser_pciefd_read_packet(struct kvaser_pciefd *pcie, int *start_pos,
 	type = FIELD_GET(KVASER_PCIEFD_PACKET_TYPE_MASK, p->header[1]);
 	switch (type) {
 	case KVASER_PCIEFD_PACK_TYPE_DATA:
-		ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
 		if (!(p->header[0] & KVASER_PCIEFD_RPACKET_RTR)) {
+			u8 dlc = FIELD_GET(KVASER_PCIEFD_RPACKET_DLC_MASK,
+					   p->header[1]);
 			u8 data_len;
+			int nr_words;
 
-			data_len = can_fd_dlc2len(FIELD_GET(KVASER_PCIEFD_RPACKET_DLC_MASK,
-							    p->header[1]));
-			pos += DIV_ROUND_UP(data_len, 4);
+			if (p->header[1] & KVASER_PCIEFD_RPACKET_FDF)
+				data_len = can_fd_dlc2len(dlc);
+			else
+				data_len = can_cc_dlc2len(dlc);
+			nr_words = DIV_ROUND_UP(data_len, 4);
+			if (pos + nr_words > max_pos)
+				return -EIO;
+
+			ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
+			pos += nr_words;
+		} else {
+			ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
 		}
 		break;
 
@@ -1640,7 +1655,7 @@ static int kvaser_pciefd_read_buffer(struct kvaser_pciefd *pcie, int dma_buf)
 
 	do {
 		res = kvaser_pciefd_read_packet(pcie, &pos, dma_buf);
-	} while (!res && pos > 0 && pos < KVASER_PCIEFD_DMA_SIZE);
+	} while (!res && pos > 0 && pos < KVASER_PCIEFD_DMA_SIZE / sizeof(__le32));
 
 	/* Report ACKs in this buffer to BQL en masse for correct periods */
 	for (i = 0; i < pcie->nr_channels; ++i) {
-- 
2.56.1.987.g2ec0ab4260-goog

