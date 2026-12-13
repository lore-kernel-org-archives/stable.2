Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182584;
	b=ZEbZCGBgGrZaOSY0VHurn8ROJj5XG7V77j7asDMEJp4x51nJ3ji8vJQg1ITdr9NT8Q+8
	 Eck+Ad7oNiByT0pPHETA/iUcOH54D4bXAkgpJf+YCYfjvgPFg/2Vm9z82TTCVAvVAPfUE
	 3cBApNg6yA3XXNTG85GTOn7K37ehavpEM7wBbDSf5VXzYVovjVwu1oqvCHwAtT62oD+Yj
	 +IdosjA2kSyWke4ze2aDiYxgHYXi/Urp1Xa9+w1hzDWOnuqokSJflPDlAB31YSCZcXgmA
	 N8AL6F512JSuI4+2ZiHODQaV8J0KImwX++PTinFdw8HMV9pGt9b/JwZWjctMbu2ABxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=MamiKxAXSyzdXFwSudX7jGhE/jmqpzZ2glH1U5Cc5EQ=;
	b=EXUzGoShOVAXvFV4R1HJcnmDG+NTox3Fdh3I9LQiMvd3PSvRjnFuv/OKaD3Pt8qtfwt4
	 nTs78IadTPBPXlLFaJ4RM2IP7LVtFgcFqb65c0TleGZSkWBcnk5hDwcD/0zEzotXbY2tL
	 Gd+QKlwLnQwnKEZJ45fP/rjieD5olo7NIUBFjyv5F2t0SbFUC4yIyCb4uM6QLdHS5Rv2E
	 Ohayah/lY+ewo+qZh4VlQ+23o1UzbhHLeFf0dMQqXjywX7/P+5buUNJR/uwiTEUjfTjTc
	 o4bNTjz0KkO5m6gOXonO4ralYccwqUtf/VQDpebktBGPO76OAnXjG92xoyYre04Kq/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot53AuqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 949D0606A32D;
	Sun, 13 Dec 2026 17:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ot53AuqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB831F01562;
	Sun, 13 Dec 2026 17:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182584;
	bh=MamiKxAXSyzdXFwSudX7jGhE/jmqpzZ2glH1U5Cc5EQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ot53AuqMXkIbU7ygGA/xWi2FNQX41Ld18vy6V4wOugzTf3r3rovthIF/N7iExICcA
	 GmJQhUwTIgEd9lQg1EAMks3GWrMhhuwzKajTURjxKV/b6BNEYgxfl7VuRQpiRxQbRC
	 mAuU07KG+1CT5B2Xqvuim/oKxuqxkNmbgCerRwbpHnCs6cim4n+CeKJkUyH1zeDJe/
	 T7kzlFKxzM2cYsPljKIl92ph7ZHa6FppbuFfyV8n5yEpRjOtd+NVbVj8uZNTiVRuVd
	 MIYbA9NSuJudIQ73P9wGbSn41yL6B0kyaFGATBs6vpwz966NxH9IkuypDp9+bdJ/y7
	 fGW57gXGOF+5g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Max Staudt <max@enpas.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 02/10] can: can327: Validate DLC and skip payload copy on RTR frames
Date: Sun, 13 Dec 2026 17:21:19 +0000
Message-ID: <20261213172231.3533738-3-lee@kernel.org>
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

In can327_parse_frame(), elm->rxbuf[datastart - 2] may be a space
character (causing hex_to_bin() to return -1, which wraps to 255 in
u8 frame->len) or a hex digit above 8.  Because RTR frames bypass the
subsequent line-length check, the payload loop then writes up to 255
bytes into the 8-byte frame->data array, overflowing the skb.

Reject negative hex_to_bin() results, clamp the DLC using
can_cc_dlc2len(), and skip parsing payload bytes when CAN_RTR_FLAG is
set.

Fixes: 43da2f07622f ("can: can327: CAN/ldisc driver for ELM327 based OBD-II adapters")
Closes: https://sashiko.dev/#/bug/linux-004d8a99-1cc3-4f80-ad57-254fe43ae341
Cc: stable@vger.kernel.org
Reviewed-by: Max Staudt <max@enpas.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Fold Reviewed-by from Max Staudt
 - Rebase onto latest linux-next

 drivers/net/can/can327.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/can327.c b/drivers/net/can/can327.c
index 90f5e35f3c8f..74910ca2391d 100644
--- a/drivers/net/can/can327.c
+++ b/drivers/net/can/can327.c
@@ -460,7 +460,12 @@ static int can327_parse_frame(struct can327 *elm, size_t len)
 	 */
 
 	/* Read CAN data length */
-	frame->len = (hex_to_bin(elm->rxbuf[datastart - 2]) << 0);
+	i = hex_to_bin(elm->rxbuf[datastart - 2]);
+	if (i < 0) {
+		kfree_skb(skb);
+		return -ENODATA;
+	}
+	frame->len = can_cc_dlc2len(i);
 
 	/* Read CAN ID */
 	if (frame->can_id & CAN_EFF_FLAG) {
@@ -507,10 +512,12 @@ static int can327_parse_frame(struct can327 *elm, size_t len)
 	}
 
 	/* Parse the data nibbles. */
-	for (i = 0; i < frame->len; i++) {
-		frame->data[i] =
-			(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
-			(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
+	if (!(frame->can_id & CAN_RTR_FLAG)) {
+		for (i = 0; i < frame->len; i++) {
+			frame->data[i] =
+				(hex_to_bin(elm->rxbuf[datastart + 3 * i]) << 4) |
+				(hex_to_bin(elm->rxbuf[datastart + 3 * i + 1]));
+		}
 	}
 
 	/* Feed the frame to the network layer. */
-- 
2.56.1.987.g2ec0ab4260-goog

