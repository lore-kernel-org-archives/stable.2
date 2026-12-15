Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797347911;
	b=XhBZhvQVv3x4C5P4TjFAlRN93LLQmL5ZhpTp9ICVTDgAdDE20+8WL1+aOcu27G/+QyAF
	 3FU1aHwOeEPCqdPFPg8XwXhZzqsyeuSsIRD5pgbn3+kqI/YfoGdxcDPcpUfYCzJj2qKRq
	 angK4d+C0oBdEKwXy3JbtQgURYRvfnYoUPS9snwvku9tnLi3Umq+6OBiRB0Km4X2qW7bX
	 O8bv6Nbl2DvI5bLdBJq7qjyuvPPSVTSTZHV2+tkuOFbpvot0Lw4TtswokQQGPMeW+gwgK
	 CD7hUi+rdjgyC4/O0aYyAnlf97fxHaMSLFnMU5QDsokjLYc+bfOQkI4spQoGkV4URGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347911;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1g2Ap3VUTBQpnMSdIre8EeRiD1Q6hFAS6DqcK+n0YsI=;
	b=0xcpzhqFQyZsWRUQN9n66l/GH3MahpfSTehLCL2nKbTd2S0OA3khoXziW3sgHS/nwgXH
	 QScLiNQgDl/18kXoda0Yx32E3+ujBmUkkmvls1hDMsBz/W9mO4gYua38u9uYxNsmZskQC
	 OoJhRTS3xuHfrG+k4WsLdtSj5370JbMW9p7qqkQ0tG8Nfmv+QNUHHyvOBsudUR1o2XJDa
	 5/zDKHf1Gz35s4CHSUMU6WMXaWNpt7WupLWPNFV3sVDPnDnL461wp9Wn5l2Ff4tgZtPY3
	 9+3a88KIJfTRmsOb8COm2An07MiR1ufNYigHqA/M0HYlfGW+frIemdi+DDQxEkW+0nQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkYtTai0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F9E660A381A;
	Tue, 15 Dec 2026 15:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DkYtTai0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797347910;
	b=KHS6Yl1IO5CdvWyBX1UCTt4L0NLCHDjAnGJLlDID7dcOmNgQSgL1jcOSH/Z8d1HJNwik
	 SFEbzuqRva0EoaLHJAgc862MVL22gZBqe5JNXf7crDUaKHqPK1QO644hYIw6gEd4qgKZG
	 sA6SByq/RLA1MlTAZTAxFPDpy6wPk4VnS5hV9n/xeAoZsSgMvklqw2bQaEvv0RPKGxnfQ
	 JDKbLoHgcFE8CNQOMwHmFAFlQaYhgtGiStABgQBtkvdRCrgA3KzZQS4eqtYiFrAHY83yV
	 0vlAi9GxGgq9xIa8KDfzEiFMlj0ZvRjH5l6Sf5LY0MmI2X6Tnn7MTL1NTxpXPoo8WtQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797347910;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1g2Ap3VUTBQpnMSdIre8EeRiD1Q6hFAS6DqcK+n0YsI=;
	b=xnL5Ft8HH+4qHj01ORYe1yTCbUWqxoVS5F+6T3MFsw/1MmeLFqF7vHDuKrklS10uDH4j
	 ZOq/3cpPimeFHXcAEkLYkss1t2+zrL4nLNQ/aduXOgCZ9aYg8Y4+ECTXLrUUB8CYKTEzt
	 PYT7oyL51GZZNvnnsnphP0Z/Dvds2LqAGvx0hswbQeu+/YhM8v9yrgSzDXZtZVbycn0r6
	 h6IlFjKXxdXdaL2LEQYANTUgbHe4HnhK4n8wTskI6c7MbEHDb4jglWVQSpEKYF6J/qqI6
	 /QfrXsAMAAX508q2vu0rjkVYRU1fSgJqxTmKK7rFMiNIx9b54r7/9bKt2t9s40Mrwfg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F4E11F0156D;
	Tue, 15 Dec 2026 15:18:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347910;
	bh=1g2Ap3VUTBQpnMSdIre8EeRiD1Q6hFAS6DqcK+n0YsI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=DkYtTai0dAUrXOHbv0dd2ljJMqkBunGbMUeKIuxrQiPj9sREID3CMr9ObseiXDYSz
	 5jJPPku1zrxFZvOnslvKb2Z2ZHnXLoeUCtXFhuF7Xqy0Hpr4kq1Jg+6iC62ttr+hSl
	 yULIcyOqHJuP9uow3Cu1L8TvFsoNsy82PLRR3scGawYHNn9r52qpZr6AQfydKdfJjz
	 GfDX7HKMX1lT58lbByaIGcFhEwHG/4/zdPget4FaPzkEEa6TWWuMKPjDLq7Z1DSrs0
	 1jkV2v0WeEmx9irqEvlfkNyTz/DDoEgu93GPb7Lr6wi05CdVFLunZpljKvFRnc7roA
	 /DXdaQq3QiLOg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8FF7C5422B;
	Tue, 15 Dec 2026 15:18:26 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Tue, 15 Dec 2026 16:18:16 +0100
Subject: [PATCH v11 15/15] can: peak_usb: don't send uninitialized heap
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
Message-Id: <20261215-canfd_check_channel_idx-v11-15-f90986b7ff65@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797347901; l=1833;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=sMMGO6UU5Thi1UxUr8NPthiFIANwTTZS3JotKPbW6GQ=;
 b=i+qg21reDjSn3/6M0gL2HJzIIs2CVyUXidF8TqecbBqXA3MuWE483XKkMBr2k2Duz3STDfaQy
 8mvvVoj4E7qBUBEpDaqAq+hjF+ndI1bzcRLx37zwfAI5MWNfdiPZsPm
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
index b881a7db5972..5f91a01dd194 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
@@ -732,7 +732,7 @@ static int peak_usb_restart(struct peak_usb_device *dev)
 		return -ENOMEM;
 
 	/* also allocate enough space for the commands to send */
-	buf = kmalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
+	buf = kzalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
 	if (!buf) {
 		usb_free_urb(urb);
 		return -ENOMEM;

-- 
2.53.0


