Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516069;
	b=MyKFCAv/gXzM0Bh5Y25/bpbIHLI/24Xe61clJCZaBcpx8kXWGh62DearPQa3X9vOlIdQ
	 RSrsIp+AMf7s+N80gYWck8chb3ejD5UDf6IXTyZ91+3uMnHHSxmmZ37CaWnf4Ylc9W8xv
	 DmeKWxYnNv+UTzdN8Ov/XV1l88TLcGRsI3xsJaRi+OA32f9nWaPB7HMQ0O4qq2MmhecSN
	 I9EGBMQDPNcV7LjjvRNmymvJqTuhXEV2dx64mqBf4z9yYRTH9lsy9ohw3esX3V+RW28yj
	 82eH8bdg+OKVKAi+M1fnRoLyMrJRWyELgGrycVzJrWggcojggKcCQ8ncAXQLNKxuYOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516069;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QqyZz1aLJfP8kb/9v8/tr53cZsxAx5ZiyuCgokZXZjs=;
	b=4DFlr5Hr2lLNXm0dIdgdZ2BOAwl3FHaCDJr4MnS/lxCIwihlHLCt1YJN2SpxzhylXYfH
	 7/3V0Vltu8aQWwhfJ1hO8tMUhYPHkTT82Sh6iAZUWu/726Ny4zCPltTMBKeJnMtiuzvaT
	 H4/peRspyrErgHWwOGfa8tQ464vJ3AiyYoFBS5U4pwB6k59mP5rzaxPSDNmGrLLLiR+OG
	 YJYqqxGEFogYHz3EI7j8swx0+yl0/dOWbzhsDIB3//YchiuSWAOcgRMEqUfql6Kn3Ky7s
	 IAZ657nrAx5b2h9w/pzsLVTYwQ1T3L0iIxiVKecsiITHMKo2K94Hbt0y1RcI6/WCvCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zcq93WD3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C8E0606A6BB;
	Thu, 17 Dec 2026 14:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zcq93WD3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516069;
	b=Qh1dQyt7QhEzrx0smR1xqrNv/HPhx7g46Hgvg00KRJDdV7p24aOOWoVFeNWfkMJEtEFw
	 cNouzL5vicQ3PDKYhoLgbmIXmTT83sjJJTkvj784RRluROU89576WXfwEjjOQkcfxCl9U
	 wrZOELNluOj1ZK2rq/EiFYVdO766NSN2ZSpGyY1YPkvRETHdmvfQQjpkUnnQ/lj8jEveT
	 R3kQkIFiUhThPAw85U9i8+eI7XS2OyyuIMGbVcBLig2KHWJK4m84q7h2YoH0rfpzCTwvX
	 cw45czVHQhBozVtTaVJCuK+tuYg13aVM2MS7qQ4YHJs8G3P+uc5y2m1ORtMekGUV7Xw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516069;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=QqyZz1aLJfP8kb/9v8/tr53cZsxAx5ZiyuCgokZXZjs=;
	b=KY+C9aLO8AKdB+6Z8846OZP8QdWXZ65KMa39RbLU/xJWa5MQJLzAxFfffLWPDYkkJ49a
	 Ehl1u/gNTxjBQ8NWemsDI8gMlrhRm8keTS6C4f2od3oI+2JTMi2+kPRoVn33JxkwHueoT
	 jzw5IBAQY5AqWIjmSN9R/zji82UT2EZQ+FWPfY2xSTDvut55g/5p7K2amUVkFbIAj1AOE
	 wNlNihNzVFPUgV7YDv8L2qQFrfbNCI6boW4TGlBtfzepuT6Q05i/iQS8d+1Mp5wAdjQ7K
	 ccbfvDBw6QgPNyUTWMFzvCU19F3OlrpD5R+z5wqxWMvCSXOQfxW6xAUwyDusKnx4tUw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 757DD1F0156F;
	Thu, 17 Dec 2026 14:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516069;
	bh=QqyZz1aLJfP8kb/9v8/tr53cZsxAx5ZiyuCgokZXZjs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Zcq93WD33M3USfhWqpuACEZ3fqqZr78q9b19S8J+FMuoQOGFOY9SEJyViB79ePb3K
	 KM7GY7Fp4dd9tyayPjL/NyXLoUhyCzUpskyAglCfwJcetm2LRzZNtcNs9UFAy+mlqm
	 tsO4oFityiUB50syzRDj4b1awWjLRmvfhqcV1gTn5C0WaspRC9+PzM0e27/FR8BVhu
	 sHqNH2H0cLTsEeC8siyNTj5S9cCHxuu+vuawGUIpEQdzD8EERHTPZuyEuQp7tn6v4c
	 wUxKs60zfqlEwP95HPfztv948tCT9Bbhj97lw1gEDnU2UJVETA72nJV+2ivlZUWofi
	 7LHrZXV9yx9RQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FB1D54D3D;
	Thu, 17 Dec 2026 14:01:06 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:01:01 +0100
Subject: [PATCH v12 15/15] can: peak_usb: don't send uninitialized heap
 bytes to the device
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
Message-Id: <20261217-canfd_check_channel_idx-v12-15-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=2634;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=UWCT8NhmJd4cOwcHhbyh50ryfAnwib+eIGro1v6zjtA=;
 b=4y+dCz31qD6HLHSC8j16rDBpn2KLlQSewx2iXXRJBQHXK249FrGo0ARYKsQGHy+Cwc5NqK2wz
 BvrxuBTcXxGBwrB4iwlOVc0UFoarzq21hdwcDy1adpteFMtu5+ArzvB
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

peak_usb_start() also allocates the TX URB buffers with kmalloc(), and
every TX URB sends its whole buffer: 64 bytes for the PCAN-USB and the
PCAN-USB Pro, 512 bytes for the PCAN-USB FD family. The dev_encode_msg()
callbacks only write the message they build at the start of it (and
pcan_usb_fd_encode_msg() leaves some of its fields unset), so the first
frames sent after a channel is opened carry uninitialized heap bytes
too.

Allocate these buffers with kzalloc(), so that the unset bytes are
zero, as for the command buffers of the driver.

Found while checking the other adapters for the uninitialized command
bytes reported by Sashiko AI review. The TX buffers were pointed out by
a review of this series with an LLM assistant.

Fixes: bb4785551f64 ("can: usb: PEAK-System Technik USB adapters driver core")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
index c0645ac3b192..73a31dea0f14 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
@@ -511,7 +511,7 @@ static int peak_usb_start(struct peak_usb_device *dev)
 			break;
 		}
 
-		buf = kmalloc(dev->adapter->tx_buffer_size, GFP_KERNEL);
+		buf = kzalloc(dev->adapter->tx_buffer_size, GFP_KERNEL);
 		if (!buf) {
 			usb_free_urb(urb);
 			err = -ENOMEM;
@@ -733,7 +733,7 @@ static int peak_usb_restart(struct peak_usb_device *dev)
 		return -ENOMEM;
 
 	/* also allocate enough space for the commands to send */
-	buf = kmalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
+	buf = kzalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
 	if (!buf) {
 		usb_free_urb(urb);
 		return -ENOMEM;

-- 
2.53.0


