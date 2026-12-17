Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516313;
	b=Zo9A6FCFzR6nf4VRxyBQu14quMx9w6msCowLO/P0NjjVdNbN8m+Hqvh7QLsVr9JCr6FB
	 EjO+SsEU22s4H6PdIU9k88lJ5252whiZA5343KmogOF6R2CwLKM8FhmQyEql1IsqfmZ3V
	 umkeanRA03rKUmdeSDqH5BpSMYr+AmxCHDCajIIau2dgkgVE+SJMl5iavdoBiCCDg39NW
	 AcFJCKowhDOj2F9FxmWGoRo8H/FYWGk2JP7G6i9/7DP1yruIzhL6LYqkA0V6yR9x322i1
	 VxpTYT71UKoFtGCYoPDkb2hxBhFAvJn2RLkzKuNA/4N6SJfHqNfKqea5SCgXDrGDDUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cJoDHFghvO51ZejL98yi9c4Q9wNu3A2q1bkAEURF1Tg=;
	b=4mpwYwF+DHK4URqfqGGNLVwljE3fA+sRfEuhLhvdH7G79hTpZcRcVhCVBdqNkEKo6BvZ
	 dvStr2GxMff4yqg9lmmQFvkNa4fXQZ69Vbzd9eLpHd5XSwIJTwnCojeNJmW7lxDPClRrG
	 lBtgZ+WPh1P1kEVsRZQJWjSY4Fhm8dns15cfPxuJCrx34G+qlIWCGQT3p1we6bLg6JU6V
	 LasWZLo3j6/7XzCr4FHSoPzq4sSWrINdS0b1FhrjHFpw4TYPzlyhE51vBJiSMYznydQq1
	 HDY3ErrcVDxtajCK3VXYmizx+O4bGi7h/kMzwN43SAiI+7aN8ZrbLoKUDrD58tseeyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGkdfD7l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710E5606A32C;
	Thu, 17 Dec 2026 14:05:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dGkdfD7l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D66851F01568;
	Thu, 17 Dec 2026 14:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516313;
	bh=cJoDHFghvO51ZejL98yi9c4Q9wNu3A2q1bkAEURF1Tg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dGkdfD7lJ96GBJxT0Ew1sMjxMumew5ly16vRH2mqfkchqS42EW2QoGa7rCJ7CCbWr
	 js9+2VRqaip3v1t8rMqebjOxopbdAEXYJ6svzHUWMCYbSY6lqCAFJ5MxoPOFVa5Nyz
	 FHY3iEhSdVZ2Vr5ib8fPmVRKaQV11u5p0S6uggieNNa0YHKBoLYKwgZvsoH9h34klG
	 tBshHayA7N7qApe0Gstr/PGykHgYUfFoeYdy7Z6L/EFrkHInXOzf2kOigPxVH6t7ra
	 rhFAzzPkWuQS5M38GvuH+hlp3CGYl24kE3KQzOi2LR/KHeJPWYkg2MpwLcqvNdxdon
	 zA5Y8c1N02xBw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Max Staudt <max@enpas.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 02/10] can: can327: Validate DLC and skip payload copy on RTR frames
Date: Thu, 17 Dec 2026 14:03:26 +0000
Message-ID: <20261217140440.2825660-3-lee@kernel.org>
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

In can327_parse_frame(), hex_to_bin() returns -1 for non-hex characters,
which is stored in the unsigned u8 frame->len as 255.  Values from '9'
to 'F' likewise yield frame->len values up to 15.  For non-RTR frames,
lines up to CAN327_SIZE_RXBUF - 1 (1023) bytes can satisfy the
hexlen < frame->len * 3 + datastart check and overrun the 8-byte
frame->data array.  For RTR frames, the line-length check is skipped
entirely and the subsequent payload copy loop still runs for frame->len
iterations, overrunning frame->data and reading past elm->rxbuf.

Reject negative hex_to_bin() results with -ENODATA, clamp frame->len
using can_cc_dlc2len(), and skip the payload copy loop when CAN_RTR_FLAG
is set.

Fixes: 43da2f07622f ("can: can327: CAN/ldisc driver for ELM327 based OBD-II adapters")
Closes: https://sashiko.dev/#/bug/linux-004d8a99-1cc3-4f80-ad57-254fe43ae341
Cc: stable@vger.kernel.org
Reviewed-by: Max Staudt <max@enpas.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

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
2.98.0.rc1.278.g4ba0cf19fe-goog

