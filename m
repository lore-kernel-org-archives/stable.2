Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347905;
	b=llcJXtRhn+YSmXyZMcbMrfpD0+ctlS17EKluqfEUFGZRdNMCjPWg3sO4Y2hUP8PHcz4i
	 Lz+3iCWAPDP29Vpx2azWK9ZBI2ChqKv4754NeuPYi2P13pgj7AAMK4+/UiT9xt8JWQOP5
	 XHPBiwTjxRLploaG0ozUrd3hBrorHGeyQUSf7tfLbf2sR0R5geHT5h6fLXwyP/h++RyQW
	 /rtzdMaAanIoMLq7pOLpuleM1X3n8C82sj/MM7XV1iTdT18DO+2LYRiXud/uSWDusG297
	 MqMND77nJSDTP5z53Ynj3fotHbrvpUtTy3d8FdijXgGjxZo1LHzh/zQjnN00TwJCkug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347905;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	b=lugK9+WhX56aNI3CLNAqXFzwldXJ5om1B0eM04f5SLOrfyebw1dOoBlw5ixl1uWxfx/R
	 FAM1Zj0mRwV11pMZK8+IxqK2z19u+gQq1BZ9qZw8FqxroX72xC2FKCylSWAEA7vra78jk
	 JMi8LwAacVtYHbD/80bzWeXE871J7BuHCL+fQWetazkMkQJ62nrjetpDXeieM7gLvQ4qx
	 ho1WDNbp4cbl3gGzUEEzfH7FxGdJUBRkfNC7wlmqZyOJPrHDtydo6RaUoYcNZa7K4R2v1
	 br+lAzCdwjlHXgq+nPz4iVBmAAzjJgGFZbz437tn7FKEuEbD6pHnaMwPvjh+9slyRyA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmNxM0JO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2E9C606A326;
	Tue, 15 Dec 2026 15:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RmNxM0JO
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347904;
	b=zrRg8dl6HB112fd0ECz2tf41NJmJQvLvAAqyid3zLK2AFmc5fshVuOcv4ruDf9ZCZqzi
	 ocA2ZvAPSKVPMFKgj2dKjnAA/swNEX0U3hlfn00GuYMrbzK0hEW563UFSIau0V+FWKAtx
	 32iU/1KyS4ayHuDgYtPBjK944nBoDEdGJaK6jRQGpYyn6vLxyMUzCR6hhD07brcgUKXVW
	 rLUw5lPxqZJFPXdQoVJgygeaOt3nbdF3QUOpRVG0embXXlOvSc1cHjeHRysdZFdZpiTSX
	 ckfsCFd6NX4iuldUDh/RAPFkCDXuWvM1BwIsVEHNxPdGvKoDUhxyisdlGtYROpwT9gw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347904;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	b=AIM5WQk/aP0314125sGXko3rzMkDblUiykNkSOqoREu2o87dSkynYIqY8Si7zF+aksf7
	 PxhLodG6e8XPxoqLfiEUjmItmW1nwSD9AOMfbhOSvWnyMSk5S3wcIiv0wdNE4Kvza2y74
	 imQfrCn3FSXD1Lf9R0sloRsy7Rm1jsaA/I3XiAU19Dc43EnfX/lDKY4nAFH/og8IyjliG
	 8bTQRavmIdkuYrWYg1tS3VYxALL/wMUxlUFXkxvb5YqZbsdmR/4u0x0I4jnzqUvx0S/Eq
	 p9Ic8i6b9W9YryLVotQmc5SI5eKzZhZIa94ipi7OPEwq8gQMdh1FpF1KUDJOLR+RJOw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id ECB361F01565;
	Tue, 15 Dec 2026 15:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347904;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RmNxM0JOUUbSwXzyZ6Y7atxy7ru+UcRalvcsAanHxbNoC0Z8hOlev0q0Yh9qnU/jM
	 0Nvmcd4HiWPvGzkNqLkWxs+GUHnwtnw5lJ6eyf0rUCIJBZUQJcii/yZpatgKFZW+Nl
	 P4A4M47mwB7Uz9/atkavKugwjps/oUJ/1xcd+xK6Uau+K+S6PibtQekwPug4lHNmpp
	 J0zCqhBLyHT2re9TkbMpeEDeXy+ebUtzzIZWeNrzUwGUyJK00luCdEVRiqY+Rym6Ob
	 ns5kTrhJY/BGe/Jpct/7d8uPG0AYXSWrIy1/eY5ADLYBhql8MHoBsoPn4Zn+QO4Eda
	 8M8cSDy9w+LnA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7947B541FD;
	Tue, 15 Dec 2026 15:18:23 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:03 +0100
Subject: [PATCH v11 02/15] can: peak_usb: fix missing CAN_ERR_FLAG when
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
Message-Id: <20261215-canfd_check_channel_idx-v11-2-f90986b7ff65@peak-system.fr>
References: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
In-Reply-To: <20261215-canfd_check_channel_idx-v11-0-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=1298;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=0W47R3mFovKMVk+EUDFIcOvQqrXLvBtgWQK776K0o7U=;
 b=TgwVrDLP2zEZymOILPWoGKco4Vwf1E1iCRByJ6BRVGXd0PFKbX/V9UtwhtdKMLeHtSaVxmaWS
 AeYpOPp6iZtBrwFiel47So3OwwztqYXw4hoirCf9H0QWau4DxQgZPjI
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


