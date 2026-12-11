Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997006;
	b=VsGehXHAWWlZgT6wRUcwsdAYYuUkvS89lhlQqd9ciSGsMTZLt9XsFOazF6B2Wzcv0QEU
	 GxTs6k0Mx3e6T8m+sJpla8qxVXdMkwGBUg0QFqAKYrocbPYppxPl6tLLDtnEWtyaa3R09
	 VKQn0neJgGuWI9LbWfrzeBJYCLr7sANT++gTCcV0/QmbmVnApIQM2aTZz555QesWz0bpn
	 LX7dhXICjyPVWHvMbYzj6eWPdEvEVkOh78iGs7YsI2YTHk42aVppJkR0Ir/Y6KhKbuW9W
	 9RFbc/aZGGZppsVWuW1BA0QKOeikN6OGYYMxmsHHQMycI1zWvEs+W4EFm1qGR6DRD+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997006;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vh1CWX9O7IWnYWY/MBB3FfZEWhBnOjOju29v2tI8DFI=;
	b=b1Uty9iiaX3XzIgiAiw9zGZr2Envv+3iLPH0LKajRJyFtPMMQwZZ27Vmsrc+2dzha/XF
	 0ormZ2YMiknAYFzjZLH5Z1AGpP6wRL6pVbxsYNEOnKnuR+J5sgsXYinBbA+WLZKEcmcsn
	 GyxMwPh9H7lDmmGGVOqvezEQ4Lr4NE1+fbbpVTyfi8TPp77fSTIO2mFK3n5jN/E73mwfq
	 oMwDXBbOGh0j5YbE2MOl3BHq5SOiu0hVBnFi6s+JX23Am7uCAHsbeX6qtrpiERjjbamLn
	 UvDr40kClUJIa2Dy4A3gkh9pEB+nFSDmcOoK+7Mm4dbWytU4Fe3ehoSzYkjKJc0jG1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3KjoJRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91FC4606A31A;
	Fri, 11 Dec 2026 13:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n3KjoJRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED4A1F0092B;
	Fri, 11 Dec 2026 13:50:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997006;
	bh=vh1CWX9O7IWnYWY/MBB3FfZEWhBnOjOju29v2tI8DFI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n3KjoJRUuxwp0wlDj28WkmIK3uc7KrtANZIIcx32fqnUW2B2I9F7jvDFy1NBtNizs
	 nFDz4C44Q+ZUkr9f9Lgn4yQe4E9a8C5N6WzrD7Dr+xKt2ulri/xrBQROWZ5k6T7f+g
	 Wo7RcwYPqSDYibnvY+WENIqWbhmWU6rTK3U9tH21uEWNsy0+Pld4Fprz22ZMLJUgmI
	 jEvPknqYEIW2RUmX3kC/2w4EpoPVprJohfVAoaZ0hChy+VwKkEttsodRWLtRzqF8/C
	 llRJekIHY73eWPmlgOuMPx09CEVSIEcDMEo9WRXJrj+2VquyeCrV44HUo8gMOfSSOg
	 J56UCGUf5IlnQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Kvaser AB <support@kvaser.com>,
	Christer Beskow <chbe@kvaser.com>,
	Jimmy Assarsson <extja@kvaser.com>,
	Henning Colliander <henning.colliander@evidente.se>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 07/10] can: kvaser_pciefd: Bound DMA word index against DMA buffer size
Date: Fri, 11 Dec 2026 13:47:50 +0000
Message-ID: <20261211134857.3855305-8-lee@kernel.org>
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
 .../net/can/kvaser_pciefd/kvaser_pciefd_core.c  | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c b/drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c
index d8c9bfb20230..7d518b38806a 100644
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
 
@@ -1577,13 +1581,20 @@ static int kvaser_pciefd_read_packet(struct kvaser_pciefd *pcie, int *start_pos,
 	type = FIELD_GET(KVASER_PCIEFD_PACKET_TYPE_MASK, p->header[1]);
 	switch (type) {
 	case KVASER_PCIEFD_PACK_TYPE_DATA:
-		ret = kvaser_pciefd_handle_data_packet(pcie, p, &buffer[pos]);
 		if (!(p->header[0] & KVASER_PCIEFD_RPACKET_RTR)) {
 			u8 data_len;
+			int nr_words;
 
 			data_len = can_fd_dlc2len(FIELD_GET(KVASER_PCIEFD_RPACKET_DLC_MASK,
 							    p->header[1]));
-			pos += DIV_ROUND_UP(data_len, 4);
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
 
@@ -1640,7 +1651,7 @@ static int kvaser_pciefd_read_buffer(struct kvaser_pciefd *pcie, int dma_buf)
 
 	do {
 		res = kvaser_pciefd_read_packet(pcie, &pos, dma_buf);
-	} while (!res && pos > 0 && pos < KVASER_PCIEFD_DMA_SIZE);
+	} while (!res && pos > 0 && pos < KVASER_PCIEFD_DMA_SIZE / sizeof(__le32));
 
 	/* Report ACKs in this buffer to BQL en masse for correct periods */
 	for (i = 0; i < pcie->nr_channels; ++i) {
-- 
2.56.1.987.g2ec0ab4260-goog

