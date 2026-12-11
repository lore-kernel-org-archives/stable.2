Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003076;
	b=5SZp7RPeIloPC/1AGbK3b78CM8rXbv3uRu8SIT37UXEThwPtVxb7D7tOahZNDsq/WNyP
	 Qok1QZWuOFGgrsj96+JkeF6XkosSgIIRS/54czRcy/383L03YOBmL72wT5STLBg1JTjOV
	 BZV31lblQ2CtC7/NK+JtPVJaIa1UOQpY7OY1BvdAE3OUZz1AMYnUKD7x9Bjj2211nN56K
	 QJbBct3NA/H/Ztm3AduegwCJrJGFZfKpkLAq/+JVWLmYNd/kCLgy1GJtGofnWESdkPYAE
	 R8Pfnu91EUW8jiF3Hu6JpUL6WrG5fKkzqMkOcHOzVYc6N/jEO6mBrhIlTGqzODH6KRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003076;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	b=0fVMMYQsdvYeaGyLfBom4/+ZvgyiS0iAAqUrGy9ax/6IsCrF8V4qA5EfMScC/wUfWuzQ
	 rqC/2/Wz46N6rWf9zj5NHZ1NTLzs94XSJSjoaFVl8NoDb3DjwoKCc1xD3zgxa5PgW706/
	 b29L6cNvGp+6xxY3qAE2lgHaaJ1HKZ8eKF9pThrgrQ7FfJBS0CFbzCatJcvPBn0L3altg
	 1iAIJOn2B3KVG9HqDBnweaTb5nTI8pX/SB6iKgdVT8thTklIZ4xuKnshxcLEIMQY0z/fO
	 2olnoqwTLokD7/6BvesAQgQ0CK2+yly64n2YqUmLm/VCZfDLCItdk5TTlln6lseU9bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSPP57E0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C82E606A330;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSPP57E0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003075;
	b=flB9oeHpUruVT6Mjd51NloM8etwmeZfjKmYqcwWRpAQP0xHO52AzE+UcXsJF/HtRB7F0
	 6gdfE11Yn29wFWR/zFiRgkD3yR0NEii5+vnUCee+5urhGHPxUy0DJYPW3dVlPW4rPqvWA
	 W01/MdLl09/0ZKcPoEH6rTLn4U/1gy2OoJOBxE1qmXY7TN1eImEGWXz+7qCVH5MAnGqjN
	 VFzqzCDIi2AF6DdKxWCNpgdT0FSKgOifnmXxRw8iScYBBI9IGhK/cJZ0yZC5g6/mELXf8
	 yVNHob9jsOdhkXp4nv7ntyLdPwFbtLqhnozWgEcLWD1n1aEKYnXG48qR61awvNneaJA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003075;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	b=j8AG22svDtcAdyWSg4P17YNHE3YzUbEUAdS7tfkSGc75eyr1Mvj+KrkOuYDN2MtjxyPA
	 cV0TApAyC1waLIulCEcBJQ0OyRtjNi03LIb96waUdVRLa0GOHjxRlzhFYJxRFvjKqFwgq
	 37TtLqKacqUXljdxy1iGr2SylDJdcQoDed0bszV1Qz56QLIoeTdHZQyk/zSIUKqOmfUXw
	 pwvO7WauOep+412i2c9QBjTmTqwFMQtxdvXPmCb14+IgQOVRb7tsHMBQZeJuhHdt7jZE5
	 mbQhjbUQoF8HyO9En2tZDbaWmlJ4T/ilZKpzDiWQ4rVDj7IjvyoELbiZWm8b9RWHX8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 148AF1F01566;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003075;
	bh=L0nMCyVBs/3/gm1hPcZKVXGkg4EHuaKi/CdONrUNBic=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eSPP57E0rATpAMDV+Zg3UFXgDMtZdByZai+3wdC7SNoYc71EOXNwsj0rJDcFk35Hh
	 emJAr/VRjK/fSwy2UeWeVdpt7n+ypvXszE10PmVztegF1p16WybnxiabtRctRYQLwr
	 GiXWpiLmP4tpzuLNyB70M0hp/uDW3zUpRFDmwG0URlgSUk7DW+F7j/QCRr9RSDyfdm
	 a2PoReWFg446XpseO0ab9QX0v+qSpKoH+cUljjfcm5oMXwKx3ZA4liLBFqhyC/tC4N
	 yMk1ED0+Ov6IrYBEwGZCnW+zjS+CzzpAlGvcgM+AoTyfnAZ4Jca5uOwmw6W+Qe249W
	 3ikNOsSck8XUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 922674D875;
	Fri, 11 Dec 2026 15:31:14 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:43 +0100
Subject: [PATCH v10 02/15] can: peak_usb: fix missing CAN_ERR_FLAG when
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
Message-Id: <20261211-canfd_check_channel_idx-v10-2-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=1298;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=0W47R3mFovKMVk+EUDFIcOvQqrXLvBtgWQK776K0o7U=;
 b=ZzzQGy1i0SbnvD+Vu9+lDuoosMBW7upNSY4Rju7khdE1aLDlw41dpFI5/79WLKmGF5Etwqsyw
 T2Gx3cZqQHMC0W4WabI7qOFdF95Fs0SW43mqbGLvMRdk8vmr7haxngO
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


