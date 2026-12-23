Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036534;
	b=L7yEXqWx0dxl5TO6H7i3oUAZwoA/ISLEqDY4mX813mZbuP/QzTmVncBhW/2hMMNrBomS
	 Ayn7LZEYTo+6Wc/atQzaai98h+k22HzCrihjK/NSyWJ1cMFUBd0m8OWpDzXsayitviSZ0
	 5tKs8aOI0XDcvnFIMM7dA/AQ0eqpaWsxofemcQ8BecFCEdyByieTCno4vmS4sM6MF+Ug6
	 KpJhxll2dPiOVXyvxa1SKMyEtOdbzYDMImb/iDspMik2DrQPJa15NQXZcb8VxsIF40JuW
	 PL6KL/IumZfLmgG8hUA8QZM2xUfV3MmsU70AKhiyZ41pSNA6X9BKkSy3VW5nPIOxPHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=N13Orzy7oUJDEeVl2VEUADnReMq5WmIFHCUHG4/VGIM=;
	b=0d8hAAodb8aruaLo7jvIV9aw6GPgnx0t7+w+OjCo/m3/b/tmPHm/hyj2a8rV6iAcfk3x
	 I42LxDQEB1bpLqfCWOs61pmEEN3NG70kSyVayrpqySbQgcztlEfC24uNIgJM7s6mKWHNG
	 Ko01uQZ2Iy2EcCh5G8B7pJ5w4zTZekmJbm7aNTOmkDubbOyJhu9LWZxKu07fPTGzNnT1x
	 6I2ha3P1WLVzVrII8qV8YMN5RNS3zey9hUnpi68I4VTAeZvYb/EETGhwX2aAxqf4mSf4P
	 Q513la/1olnMQXSQXQqHeR+s6jFr0/CqEm52rV0Qra66Le2MZqACjPA03/6udubJK1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqrNjrGE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C0E606A31A;
	Wed, 23 Dec 2026 14:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MqrNjrGE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6785C1F000DC;
	Wed, 23 Dec 2026 14:35:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036533;
	bh=N13Orzy7oUJDEeVl2VEUADnReMq5WmIFHCUHG4/VGIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MqrNjrGENHuEaQhoHQmvFeY50iYqxU/MALvIsVnIIxeCAG3twATf4njLgZusCnudz
	 sGV5SaHt2WKsktgQ4iF1bNgmIsYUk8e7m6kf7V1cmOOXJY/wZ8JAx4IMUPcrhmkIIi
	 7rysxUSIz/PvpE9lXX0QOFEe4XOAB7njxeGqkM8qNDMxJkWWQ5I5EKLHZWd6usVJlP
	 xqqfzfsWIyZmsrM+FmSmiV4J00iKRix8LvE/d3W6bjwwVMYqKvFV0C12AygsQMKXgo
	 Hhwa8guobU3GWnIYzfeW4uMlFQuVv8ilRVelP3Qnqe7dBSc0hB5yyJTL9quIk6tbTg
	 SaZBnbN88m5oA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Max Staudt <max@enpas.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 02/10] can: can327: Validate DLC and skip payload copy on RTR frames
Date: Wed, 23 Dec 2026 14:33:47 +0000
Message-ID: <20261223143500.2034586-3-lee@kernel.org>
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

In can327_parse_frame(), hex_to_bin() returns -1 for non-hex characters,
which is stored in the unsigned u8 frame->len as 255.  Values from '9'
to 'F' likewise yield frame->len values up to 15.  For non-RTR frames,
lines up to CAN327_SIZE_RXBUF - 1 (1023) bytes can satisfy the
hexlen < frame->len * 3 + datastart check and overrun the 8-byte
frame->data array.  For RTR frames, the line-length check is skipped
entirely and the subsequent payload copy loop still runs for frame->len
iterations, overrunning frame->data and reading stale data beyond
the current line in elm->rxbuf.

Reject negative hex_to_bin() results with -ENODATA, clamp frame->len
using can_cc_dlc2len(), and skip the payload copy loop when CAN_RTR_FLAG
is set.

Fixes: 43da2f07622f ("can: can327: CAN/ldisc driver for ELM327 based OBD-II adapters")
Closes: https://sashiko.dev/#/bug/linux-004d8a99-1cc3-4f80-ad57-254fe43ae341
Cc: stable@vger.kernel.org
Reviewed-by: Max Staudt <max@enpas.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v3 => v4:
 - Clarify the non-RTR line-length check wording in the commit message
   (no code change)
 - Rebase onto latest linux-next

v2 => v3:
 - Mention -ENODATA accurately in the commit message (no code change)
 - Rebase onto latest linux-next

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
2.98.0.rc2.307.g244b56dba8-goog

