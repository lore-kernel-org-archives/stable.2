Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516065;
	b=pWRpZh3cKrzgHZBzZt0ScTzBl4Fpd5L8sdDiKFr29X7DKQvlUmK4KzaetOw6N1JXizQx
	 usheBQqlw0FxRf6Oliy8RvdZgc5EMuhmGXOqVuEMjwBGm+JviRBC1TtWPeyBHt4Xxgi76
	 +C31yZNelqd1dXNKyzQ2lJ6z5cu1SM0sP/LoCdASPx9HdWQ47FMQbdbN4uGZ8RAt5w1Uu
	 1zGgEejxgXdATgRYewQBRmZANrcK/xBq5ZOAvS09ygnrhCUgEvkjnUL0EvKZWvV1STGou
	 J00hzzI3R3Hq3oOMZ/36lmmD+sT8l0H81lXIF8a0+CREY8UI/DI/dZI33FG2H3kTrMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516065;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	b=k/AkbAb8A5SIpFOjE9L0O75vGwAODue/y6U33B6c1JmLr1KsDagFlfJL2BhV3dfa9MCs
	 ArxV/KV5Glp4+jCqe+MbZJFOFgJI51RZ4ZOtZyP9nY88W6bTEBKbCK3yQWKLnfwGuZSDS
	 wycM/hWvTCrVYE6BVV5+LolsFVokJnioOF+hwrXJYMY57iDHbNcaOqaYSuL1KUiVFTWjm
	 gAhaF8LWafgdwWs1iZdTyQK8APNrcWvuCdqyF4c8y0X7EjJwoYO1l6wrT9FMOuIoQq3hz
	 7Flt+a4xdUTqM6PocRrqslUab6045iyhEk1bkbXquzzz091dC5F56zGi99hEVlovZnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FVd/wxVF";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55BC606A32E;
	Thu, 17 Dec 2026 14:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FVd/wxVF
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516064;
	b=z4EASJf0njASEGh1C6trhLMopoqqkhfREn5x0EjoNc5KmOcdrIeVVLmLKw7Z9u5Vdd+Z
	 zDRvTfJCoIlCLIhEPjQYtl4RADXdBOtOvXkcqZrHH4r1Vgcsf+WAaaL6on3Ys1nNEpFOz
	 dQza28l6kiEhhGJXA+xbzODgn1bltY9clxOueozylXD9iP/vnkcIX6qjo4UvRQv9kIsUG
	 w6YMajSP0HFeuEshOfUGkFn+PBbzgbiQH5dejlN/Vc4/fImzl7SN2nIChEzO5nB/ql22r
	 JN5ycsohLa06KGqpHObkAKQ3asNpWpJb3XOSzzYAE5zyoGhbHqnL6qsuQkhDoxewT4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516064;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	b=Ss10PQ8pK3FZS2F1y32j2kTXOIO8wi13GeJLGroBnnQzjoLNJ6yns88Uxu+g6MpQcb1M
	 mixpDFZ6Xz88tVdK9q/ph5GRMwpfeEVySLhH40uk9tzu1SSRwsQJH813xuSUdDvvZqbxQ
	 jn8lLUaUHcAt8gD5DIxOpXjUGE562J/qQEY6I9DdJcbNdjDVCPZas62pthSB22XfeQuTe
	 hPFhI6mpNBCXjQFDpr+aiZG4hrlmiapANkHzayQtwglkjwMSaZmKDk38z/S/8eM9+8LmM
	 J6cMMj6Sk1kl1T9trpOMNs6Vu4zSDdWdm7GAMgD2nWgUxrhI8qaxJf3aEZdrmLguOoA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C6A911F01567;
	Thu, 17 Dec 2026 14:01:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516064;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FVd/wxVFJEh3r7uQ8OYbbbFWLd8b89WlEqODCopmqoa9vzGfxJgwwEpmiBLISksIf
	 kmMZTVbTdAEV8z0w01/qZi8zpOxGlGS8drizqTegFsJfofX+gBmVMkIgJO3F0qggwk
	 8xDiSkcPIHm+E9WeRFCP755BGkNHtEn0+n/F7Qa6b1FwPbqmEKVu3Vh9U9HL8bI3uq
	 b1FAIaxQa9KXmBR+P2Rgvzr1sCnYuukPi4iVZjt/BAw9kYPQms8b/OEXfGms3rLu/o
	 yXjJWRHAXbwgzen1nKYWVbZXxrMxtkErZzGrT/WLkOo/CB2sKzo1y620JW7lg4xmdj
	 1CknqNfpAqSlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A02754D0B;
	Thu, 17 Dec 2026 14:01:03 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:48 +0100
Subject: [PATCH v12 02/15] can: peak_usb: fix missing CAN_ERR_FLAG when
 reporting error counters
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-canfd_check_channel_idx-v12-2-adc1da3ca7b8@peak-system.fr>
References: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
In-Reply-To: <20261217-canfd_check_channel_idx-v12-0-adc1da3ca7b8@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=1298;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=0W47R3mFovKMVk+EUDFIcOvQqrXLvBtgWQK776K0o7U=;
 b=jPLT0x0UrkPfj4flj9tpzSuiiRAp45TRWqSEHAn0ciI6jKZqaMVR9I3qNlhgr7GyKOwKHIsUE
 z7nDAiUyXT7AkCs8/RJ7zz5rxGgVCaxI0gOerh8F21UlmkWhHc60vck
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr

From: Stefan Günther <stefangun@pm.me>

When the device reports error counters, the driver incorrectly uses an
assignment (=) instead of a bitwise OR (|=) for CAN_ERR_CNT. This wipes
out the CAN_ERR_FLAG and CAN_ERR_CRTL flags, causing the error frame to
be sent to userspace as a regular CAN frame with ID 0x200.

Fix this by using a bitwise OR to preserve the flags.

Signed-off-by: Stefan Günther <stefangun@pm.me>
Cc: stable@vger.kernel.org
Fixes: 3e5c291c7942 ("can: add CAN_ERR_CNT flag to notify availability of error counter")
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb.c b/drivers/net/can/usb/peak_usb/pcan_usb.c
index 0926e9affa95..64ade4756ef2 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb.c
@@ -526,7 +526,7 @@ static int pcan_usb_decode_error(struct pcan_usb_msg_context *mc, u8 n,
 			/* Supply TX/RX error counters in case of
 			 * controller error.
 			 */
-			cf->can_id = CAN_ERR_CNT;
+			cf->can_id |= CAN_ERR_CNT;
 			cf->data[6] = mc->pdev->bec.txerr;
 			cf->data[7] = mc->pdev->bec.rxerr;
 		}

-- 
2.53.0


