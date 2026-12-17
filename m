Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516349;
	b=zm5SkhYS8tLjnOveMDRSPn8WvAns8AQbQFbaNcRxUHBn28zmOwlvnIJ66B4asnb7mS8k
	 yZC/b6JlRTbuhC7CsBOYeIGWunp7xOgJamjUC32PSF+H+l3IGLU2FGHvgx0kBzl9Oh23I
	 FBgNRL7RA3IgBiMJ4AhpGL1oh98ydy+MDM0MvarTtZY1P4OVZj6X+p/E9HCro+H+3dRfh
	 iX1lbps6CEoaFYUiTlEFOrDj7BkItiaZB1q8Md7RQc7ZCMasnIDBT8/6MxtwHB3ynBfSh
	 aKiSNXb8O+LB3JYgSo+wbKcal5fI8TyuI46W+WG4vvAo06rQRuiI3PRZNCAZ/8HpUUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6t1IZuTEdVEbSsDPKYIzZ1sjn5E3XtRWKCJi5EC9pko=;
	b=Ys5fT8PU4+rnxf9gIZdEWBOyRYoewV8grDpZ8/fFhl7wEskIl/66p8F69LC2Lm4Y04rz
	 Tnc88RSZ769A5bjdLg/A03Wm3QPIUnVIyLL+MIAkwcZA/R8DAd1MqVUeQsfGGmqZHdUJZ
	 vJOb96Ra2UAnDnpaWHS9RiE70IrdIznalVrwpU02AOQXwPS3rSv6a0hilLdkqcgBAGqpp
	 Bs5BPH13i21iikNVLaLi9SacQitag98tntXA2iTjUyBUI1IvHplW4wlAUBBRIBufS7DGc
	 8JecqMXyfWsMex+LF0gHXJcNgTiFhZX/oxMEft0PSZ6ngZfYsny3WVcwr+WyUGtQgRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V84iHsMK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ED81606A31D;
	Thu, 17 Dec 2026 14:05:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V84iHsMK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D4491F01564;
	Thu, 17 Dec 2026 14:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516349;
	bh=6t1IZuTEdVEbSsDPKYIzZ1sjn5E3XtRWKCJi5EC9pko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V84iHsMK/hvYM2U9IBY5IOLIYNCwoZktSdR5Kac9dJN6uUVoT1hDS7E6JAfLc8b+Q
	 ndLooxJ30jNXqqzj9Q7IrNZ0dudihsTbgV4117xTLkJ+EL+Un/GE6cwg1b2kQkYa7C
	 AXoZtPuo8Z6vfhLf9Oz4hNKMqeXaXmZM23bnJV63U7iRpZerfGBoARTre3Un7QEixE
	 XPR49I1cUyaHv40oMiNHniiK24uLADVbW9aP1CP13efXBRvV2QqlBIxLQ94feivdzC
	 fVSOt5Dhwul4472DGQCA/sTk7HGP54AFexZsd9QyveuEwLnR2OhzVwm7VF0Tond0qv
	 TqErViQUcaxRw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Kvaser AB <support@kvaser.com>,
	Henning Colliander <henning.colliander@evidente.se>,
	Christer Beskow <chbe@kvaser.com>,
	Jimmy Assarsson <extja@kvaser.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 07/10] can: kvaser_pciefd: Bound DMA word index against DMA buffer size
Date: Thu, 17 Dec 2026 14:03:31 +0000
Message-ID: <20261217140440.2825660-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217140440.2825660-1-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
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

v2 => v3:
 - Bounds-check against the Classical/FD payload length while keeping the
   existing can_fd_dlc2len() DMA packet stride intact
 - Rebase onto latest linux-next

v1 => v2:
 - Check KVASER_PCIEFD_RPACKET_FDF and use can_cc_dlc2len() for
   Classical CAN frames so raw DLC 9..15 frames are not over-counted

 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
index d8c9bfb20230..f33ed1596641 100644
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
+			pos += DIV_ROUND_UP(can_fd_dlc2len(dlc), 4);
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
2.98.0.rc1.278.g4ba0cf19fe-goog

