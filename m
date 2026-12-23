Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036570;
	b=jCNgZROPfAryepTKVwLDZv/FOXTm0IS1aQYjajofWem8bFolGgrVjtdfR/X8M0UamNij
	 wk+pW9xfeEs43vPX2pc3gH9gQPHxVXrFR1tyC0JSRFB02KiNlGiZfKXeAMEO+kI/0FcZd
	 s4WYyIKpddkvY0p417NRWTecyVI6T2VCe2w5QZY8BdYxVv423GV9qz9sZARE//7ws7eQy
	 WDKHymUkiQecsjC8+6CIrEgBkL1eJe8dN+PEl58t4FB/usCJe7HmHJTBbYpV/C7gDPJEV
	 rmegQKPZuvoeEiu1JMi4/MvF9OyJ93TxAQPNwD9cZyakOr+rpgwKg24LCRVlASadVEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ix+0URsXJWy0E1tB6lbihz7FdRKhxkxSVdSgAe3q4i0=;
	b=W3AWLQjNiSxIUX1uPdq7Rx58xg9Ek0YGdF3TCeWL1uAjkFcMKDewp34vEc9/vHPr/Yb7
	 1T47bPFnvbZFzAP05ZYbeQIepdw1cGhUzCzaqeyiM3mMUS+aABEbf2N3PZ9wCB0J8WLoB
	 1m3KlYMBqxNd650HhTt/BCD85X+IkVsLxtG7Xe0y6zJ02BhZb9fn1PrL57hKSdvgkiKYR
	 AC4GUHrmyXKiKFMoz8e353Lnw9bbfUcVcUYMTkkCVHSMv0gRJXIf2gyP9uCZyNwgANuWx
	 X517kEJm/qoj4W4rla/eB0FLgcfyDJEUNkk4ThxH1hlwbb9TdiGAitcCgVc5gX3kq2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkMQUSQd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E22606A31A;
	Wed, 23 Dec 2026 14:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkMQUSQd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5461F000D9;
	Wed, 23 Dec 2026 14:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036569;
	bh=ix+0URsXJWy0E1tB6lbihz7FdRKhxkxSVdSgAe3q4i0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MkMQUSQdOQsmi6u0jbDkP+X502ia14G9lZw6mcveDTN6BPeRA5qHpathXpRTue/Nc
	 tBNnYC4C9j8jL5sDmxtB/yH1Xlae7ymMNw3gOo9zV45pVGGEaakQEJZMjzljqSTQMY
	 GNTIuqiVzmyivS84gEkOKi9ChVZG/3AhszDfFbe6t5xNW2c7MlaElWfdFwgNbuMfBc
	 9aXpPBzfgYeIaDZ9XVZYy/HYEXRy0J3HrLjEUqmXg1XuvoIx31p4ge8jEyigYCDIko
	 i6cp7fC2hLC++y97x2VLLl1LLA/GAd3KgZsLt3eIRMYJlA2Cr+wXiFvIXm1b2Y93Vz
	 0jD4IcwH27frw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Fan Wu <fanwu01@zju.edu.cn>,
	Kvaser AB <support@kvaser.com>,
	Christer Beskow <chbe@kvaser.com>,
	Henning Colliander <henning.colliander@evidente.se>,
	Jimmy Assarsson <extja@kvaser.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 07/10] can: kvaser_pciefd: Bound DMA word index against DMA buffer size
Date: Wed, 23 Dec 2026 14:33:52 +0000
Message-ID: <20261223143500.2034586-8-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223143500.2034586-1-lee@kernel.org>
References: <20261223143500.2034586-1-lee@kernel.org>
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
the DMA buffer before reading them.  For Classical CAN frames (without
KVASER_PCIEFD_RPACKET_FDF), compute the payload length with
can_cc_dlc2len() matching kvaser_pciefd_handle_data_packet() so raw
Classical CAN DLC values 9..15 under CAN_CTRLMODE_CC_LEN8_DLC clamp to
8 bytes (2 words) rather than 12..64 bytes.

Fixes: 26ad340e582d ("can: kvaser_pciefd: Add driver for Kvaser PCIEcan devices")
Closes: https://sashiko.dev/#/bug/linux-b4602a33-ccf2-4d0b-af53-0cbf67d122f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Advance pos by the validated nr_words (matching the Classical/FD
   bounds check and kvaser_pciefd_handle_data_packet()) and document the
   Classical CAN can_cc_dlc2len() clamp in the commit message
 - Rebase onto latest linux-next

v2 => v3:
 - Bound DMA reads using the Classical/FD frame length while preserving
   the existing can_fd_dlc2len() word stride
 - Rebase onto latest linux-next

v1 => v2:
 - Use can_cc_dlc2len() for Classical CAN frames when
   KVASER_PCIEFD_RPACKET_FDF is clear

 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 +++++++++++++++----
 1 file changed, 20 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
index a0597db72086..26cd04e789a5 100644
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
2.98.0.rc2.307.g244b56dba8-goog

