Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=hD/bxkzN8MYf2cx+K37UYehNer02tUrY2O6PGA9DZ8fl9XFAkHlQ6YFF6z3QcwXP9LsH
	 UPT6r2kOLt6uj8Ie80NnYzft4PCCvfUHu04p1qNBynJyYg5WXPzib5Qb+Du4UuVXcIxak
	 AkldszE097LDOMmrMS3vRrUM9xYrvf95OHnaDgN4IblOl8A3/WAOJTT5MFmXO6GKuOdhX
	 9g9hUxBgidK6jk7yTfQl2URMTzy2Kvb8qvoEoooo6zvVU6bPHo5phT0i5gC3jUk0hGn6r
	 P12dhdb39dUdEFwRvCe5Q+OIMhfObMFFPo+45qfUvIeIiIdjo3bgATcAZ/rzDvg03lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=futgvh6u2+uKJAs0p8onSuhy5+8wSEjMriXQ7BSyJ70=;
	b=cRfk11HENgwN8Zzylfd/uvwM1hY3U1yguEDt1TWp6AsJb8qTNCkF/D+/PefTAS8sx4+O
	 eJd4haTwopE6Gna65UzSuoeq5nl4T2VNMZgiWZgtAG+JXtQs3Ht4S+LYgOray7rmijvus
	 CwqEr3BSq78zizoY7hpYCL82pAgyBbBH7af/O2pRwi/qBm1e6XFKuopyrHpzW0aHgoox7
	 LnDW8dXGH4JIJsR2sdFLdFgMXaH7M3w1LRCzjp/D62kRSZJjsGHvnYChEnAjYagZ58f2V
	 Wjgpd4+VF/Xle9GU2qN44mWn3Hqp1VpQp/lFj2HK0IGqP7KaMIG9eU0hU8zea3iKdKQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GO37sgvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC04E606A69F;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC04E606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GO37sgvF
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 94B0C205C2A;
	Sun, 06 Dec 2026 18:39:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=futgvh6u2+uKJAs0p8onSuhy5+8wSEjMriXQ7BSyJ70=;
	b=GO37sgvFfhyzasv0VaVNqqou7Dla0E9szG4255f/xhfReDQAhKKon00vDsXx1fisU76Zm6
	+uVgweMR14xDzCW/4SY8h8soXoZetC78Hp5R2bIvBwBG/rIbor59b9cEhYUkRYCrYRGjMS
	SZoOJYk5DVB0QskEgGstaMLxjkcTZOLqIVNuaRejRcqJ5dYZOkbvU+RSWLTDv6Xags9cl+
	DIcBfvtbUrEtNklCSlANaLsfG9jSxyFdQAlj0LcfUt5BMpvsFjDq5zUY95ASRMU031fex3
	PWkme7L5AO3e6dk1PjLf5Mhg93mjS/q8i5IGa2MQ5o15tVBiezKCvWK9lmzd/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=futgvh6u2+uKJAs0p8onSuhy5+8wSEjMriXQ7BSyJ70=;
	b=e7MTLMJBRCUe9tnAcYHE1pQYRJ3UGnZC3c8Uuvp4cienlD6/+d6HsEKR5CF1W3YIvC559+
	rTOWY8bmzrQU4w9y5pkosWhtC2CL2c6QUcYPYGhdaqS1bBK21h9+WfmU5mCQ1wXysj+h08
	G3eeEXGK6NxpTmBXyuq7PkyeEa0zq+w2oE805tFjUXaWADYuMfLoS9mDEbppKzvYQfyi3U
	+7bXViGWji8zuUqMBD6dmEG2RA1dDfqPxdnNyFWXWyt7Jel1A1UUjkErU+xbdc0NgWu14E
	pWDCz51DXPnAmWD6usMzx2ErSPz1mek8xlSauzYxGW6CIFdeZgMbyrlpBX9qMw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578778; a=rsa-sha256;
	cv=none;
	b=UZ99TkMt2iakGhFuTAxGihI/nGxbeYTZNddm+8ct0vNX3NCWVz89L4qwrRDFV5lPN43YMK
	mgQFC9XqMwO1WVU/RdFbOk1DIHJbidzKtXfnc4+vk6r7D1aL54Rofdd0MfLP8DdtaWd6I8
	uzCZs2tDzDBtxjpw1cgfMFb/jcEOnLiPkv0DgaruOqCQkeKHf9I0bhFTTieLzFc/CpMCi+
	41RjGM9CV7JKdmnEc7CRET3ncuxIYBtx0/TeWsHvpqR1qCr7x3xEPKLc76DMv/JTJD7qRw
	rR2/dB5MxALBRBHVvtHPm5yYMI5x4nhtoKBPl1AK8UvJFrOcXqfqcuKZ3Ll3tw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	stable@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 24/24] can: peak_usb: don't send uninitialized heap bytes in restart commands
Date: Sun,  6 Dec 2026 18:37:29 +0100
Message-ID: <20261206173931.2992820-25-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173931.2992820-1-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-14-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_core.c b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
index 1d306160fa35..95c1454b4116 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_core.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_core.c
@@ -702,7 +702,7 @@ static int peak_usb_restart(struct peak_usb_device *dev)
 		return -ENOMEM;
 
 	/* also allocate enough space for the commands to send */
-	buf = kmalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
+	buf = kzalloc(PCAN_USB_MAX_CMD_LEN, GFP_ATOMIC);
 	if (!buf) {
 		usb_free_urb(urb);
 		return -ENOMEM;
-- 
2.53.0

