Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003080;
	b=H+X3HypM+Oqt9MBu+DlKM1zQ01Vw0uDOZIe45EjZlDnnD0HmmYSgcd9Cepw5AvMwrZUI
	 jdVAvie1tv83nRdsJdE+G00rkFmWzuS7QDxlhzaw1eQCHj0dzQrMmEQQeoYonBLgaQK1U
	 Qhzdn0MQxr+3o8MlhdL6ofnq8NPgBnRK5mQ4yyrmKlYyvz2D6bEMikib1sSQLzbPMK6T+
	 kIg1eN0xkemi9cFp90A+sve8gMzclOqLd/kkhheioUpMSG14cTH+LTfMknXBr/30oXszp
	 WHu5ZqLjnv1KtmvNb1fWsSLVVldk9ricP2kE5InzPqDkW8ToKR9AMYO85UNci4b2N2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003080;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+hAI5OTDsly1ToKNzIcBjtUrkdjhxYnxziaNyjVbrus=;
	b=FXXRYfAwOw6PicC3gfag8LGnwj43ywRLk3JNa+8mD97mFA3RtlDres7B2VwdqtYClPsp
	 sWdG0ABK68ljMeXX5cJd033v4+QRr/bRKco5HlRC0MFEq8XfIkeGz8PCNdTLkIYQ4DQxT
	 fR3OAslCfJ+Zka5NO9erWOyNih+duMvhPuo4t5NRUHCeS4DhIqKjf5DKhsirQMBdkSZWw
	 k23TRCX/8kwkCPJlfaltdtdGpJV48oypyZ8HfxOioS4jkRl0iZszXzS1LOiaJtC4Cakd7
	 fPooIsHjB4XANfeAhfWnnAwQuih3gXOcO0TTNtnRqNF868bMzUt/2Zw2r43Y7MpKA4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEX0b+4s;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CA4360A2626;
	Fri, 11 Dec 2026 15:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lEX0b+4s
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003080;
	b=TP0FzBmxdS+wzCbYz5wEyU8ktC2kyYZEmYppsEjOysffuxFIeGoGEmUmyPrX96W9mLz8
	 CU0sm5tAzX8yEOfazyHD1W2SGDOSbHMLjWy5Sq2hCdFGrVghM7uB+q5rJI8qBejV9ffnP
	 L5Wo3lqBdUneH8WhECI7B92AbunoxO5sesWZkcJN9xZ4m/k+mqT7m76fY1MTA0YIum68z
	 9o2SI4p9PQHE04csorGiRVo5XdSz5WP3NZADLymfxn/0uDpD5a3bAFSyarlsSXDiWeSR0
	 VWWNaVEYJo05q5EV3kdNlmnEwwbjZ19tJe0l4go+KnIXNPrSAl22L9b0+GOFzsoeJMw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003080;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+hAI5OTDsly1ToKNzIcBjtUrkdjhxYnxziaNyjVbrus=;
	b=u1tj8RP4yRVAQYViLh9NvRMkAhUH6ct9cZKKuSMn9UAsf31eSub1UIcIRhmmgbd5RPQu
	 6QktGCFof8hiw409sOfxwGr3uQGNIdp+XYvvUYbBQOYKAKqe6jgSS/qptTt+ZKsLS6VMu
	 scPhFypd6tbKjRObRZnk5yMz2pZkv0cooDC/mL6sisgFbI7D7MYD2OvsITfqoYYlMmiqR
	 pn9lJ2STT4C6Q1Iw6udD8UKZnv9hnm791v6oGWZH4Ztlmfe6ts9eOjl+5FW9HdaTOzZyd
	 55ilHRM3fTgMOrMfeki85q8F/BRKteW15SDHpp0M08SGJ/vTm8mKBRLNenj1f1x2/ZA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A1C501F0156E;
	Fri, 11 Dec 2026 15:31:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003080;
	bh=+hAI5OTDsly1ToKNzIcBjtUrkdjhxYnxziaNyjVbrus=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lEX0b+4s2nqFDbZ287FIatstdiEVCiegP6tXnCKqwKLB+yPtBdqAZGnC9ows0uEE4
	 uc7Mtpc8EXp3s+1VSXUsFPoJ/kG4MetKWL2Ojx/aGV4nTgWh+a22odOZX6i9Iy6YiG
	 4OUnroKDpU9dmR1TAiO1nTMUE/dvzLFaoTzjoh68uYWXA12z73gkPFII7JDXGnlKLP
	 CjgMoGYp7mcUR9V7nVkJ/bwmAHJaNGQOrx7XhsrDoNct96Lv4rREF0ZLbYJLM0YTey
	 0UjPvnKSQJGj9C52yCicNFi4n5AtF2+Ho5xwvMX2rsE0w8/KnObbHxDJBGVaw14kDO
	 Y847vMUqFIBQQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2DDDE528E1;
	Fri, 11 Dec 2026 15:31:17 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:56 +0100
Subject: [PATCH v10 15/15] can: peak_usb: don't send uninitialized heap
 bytes in restart commands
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
Message-Id: <20261211-canfd_check_channel_idx-v10-15-dae38e6429e4@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=1833;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=Wg+E/3MR+WPZf2AOmrKxsAjmBJIU9woP8WtHX1HVtss=;
 b=0kt1+UbNCMEkYDP1JDHMD6Ls/qOa3VNBfui0ZpY8qPhBQ1VmQBOnlJ7K7Pkfz6KKRRggJHnDv
 C6BjF43lwXIC92jfDpGrhlMyrtzI5XB4xUjB7qimsAO8XmmxOjqVR5I
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

peak_usb_restart() allocates the buffer of the asynchronous restart
command with kmalloc(), and lets the dev_restart_async() callback of
the adapter build the command in it. None of these callbacks fills the
whole part of the buffer that it sends to the device:

- pcan_usb_restart_async() sets 3 of the PCAN_USB_CMD_LEN (16) bytes
  that it sends;
- pcan_usb_pro_restart_async() builds an 8-byte message, but sends the
  whole PCAN_USB_MAX_CMD_LEN (32) bytes buffer;
- pcan_usb_fd_build_restart_cmd() leaves the unused field of
  struct pucan_wr_err_cnt and the args of the final struct
  pucan_command unset.

Uninitialized heap bytes are thus sent to the device each time a
channel is restarted after bus off.

Allocate the buffer with kzalloc(), so that the unset bytes are zero,
as for the other command buffers of the driver.

Found while checking the other adapters for the uninitialized command
bytes reported by Sashiko AI review.

Fixes: bb4785551f64 ("can: usb: PEAK-System Technik USB adapters driver core")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
index 8767af1d048f..398dccb9f37e 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
@@ -728,7 +728,7 @@ static int peak_usb_restart(struct peak_usb_device *dev)
 		return -ENOMEM;
 
 	/* also allocate enough space for the commands to send */
-	buf = kmalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
+	buf = kzalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
 	if (!buf) {
 		usb_free_urb(urb);
 		return -ENOMEM;

-- 
2.53.0


