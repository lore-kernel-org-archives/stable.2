Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996970;
	b=20lKf8rb1WtVWeYNKrk1QGv9m0mop9oquuLHq7u69WQ5WfX6X5buKBGLRejgpxYMOCtz
	 f0QcvRaM92f2N+2c9WWnCJbV1uRBNlsikzcGNFmwGXYZrndHoM7/4BoiLSiUYL77ZQGBI
	 OxHR4S/xE3+25sVI1dGxjHnAqxHTAVTfoh/MPo179Lg0fdt2NqGZ2QdDZb0kIiT1C6ZWP
	 eFwGabBJVQP1r+NOK0q3fTqceEoFXRZqpcYGJ+WQHRANHtmFCxcD9TF3TqGuC3AVMr5n3
	 jISXJiSy0Y5ZMpLomdrHx4f/uR8qmlMk4LEx6jREc5wS20+tngiwoUotpebTaPBsLSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VsQL158ymUDiXQi7bUJ1W/wlroqXyigPCeqlUXtPL5U=;
	b=QVyEHVM+zF6Dm60OwdLFevQpdAToYPc5yRhiFMS9+OsW3l0WZo4l+aNjawE98wIdDjHn
	 GFvTOEMmxQ8mTc6GoMl3Ag6gyNRQ7/YD/2hgGPfW7UvP2gS/Zlbjj1svcn/0No3KcSAOB
	 ZMJfW6b+JvNs8PQjVjJVV8cBn5CafAGA2UB9q+yPg6p0BA6ai4qHDcPlH4SX4EfcknRbu
	 7JJU3wE/KlQBTnd8gulsAbld5YX/5ZCjU6xE5Bp3t4ea4FPUdyVcVlFBeJE3lrXQjmnHc
	 wV59J6ZDwtSFwD9dnEowiPqmA85EoiM2w+XGjc6b3Wqx/X9FTpGi2L7QjbAKslBfTvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkn2GH+y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD976606A32D;
	Fri, 11 Dec 2026 13:49:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkn2GH+y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3843B1F0093B;
	Fri, 11 Dec 2026 13:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996970;
	bh=VsQL158ymUDiXQi7bUJ1W/wlroqXyigPCeqlUXtPL5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mkn2GH+ydQgQwvkGy0YW/L5SV6sva2Tjh5+GqH1gJ0/RI+Rh9Nbcxs2lhA0Efj/kC
	 MtjZhYVEBGB1fuf2Zhpuwa6OOliOjhWoXiE5O0Zfd04K8NGjHuw4omLknDStZvtCSd
	 Fz1Ye7TvR5nGFU+++qj37eO/KRSVScqJIvl+H9W67EnhOS2pnrdOa57ifQNrhY3spn
	 tOabxcYxGZRn3BXqIpCx8oxfEiYCJLM6Bej5lDYVnPHHoNClGeYlXSFRkCYm7p+7g9
	 g1BYwOiAEEey3pn7R8wOl4C1ZCcinpikvmmcDX7D9KXTuxDeGUGSSa/DzlNjBkVnL5
	 MFxA27Kmo5P3Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Max Staudt <max@enpas.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 02/10] can: can327: Validate DLC and skip payload copy on RTR frames
Date: Fri, 11 Dec 2026 13:47:45 +0000
Message-ID: <20261211134857.3855305-3-lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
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

