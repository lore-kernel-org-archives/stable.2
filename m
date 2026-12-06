Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=fyhcbxExSe7vDtUWcMxVVRB6/OpcR6IY15bjow2qa0QitELrSbnVsTpOmbDMFVR8ur3l
	 9Nh17qIn3Hv0GdDT7vSgmr07r6t+lWBIyZ+shzbixyJgPjgYmBazsMfRsD05/ip0xjRl/
	 4olW3/DW2LJZFmaOnorn5X89XrPaZa9j/Vy4XXkPi5Qyr6JXo0Rsk7np2vADItKApOM43
	 ptoz2qq0+F9L5XLYvPMffb+i7VC5okDnGHu2pgSyQWqd10ja5bSz74mf/0M/C/Pxx5OSD
	 uMvCJPBL3nh7jv+sJPizT8YKbFoZYzM/Mc/kqL+U0qGd5+DjbOPwGXEVoawFtVRlsGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2rg1VfGKXExQyrUrcx10YEc2U/kJAW7G5ZtrGS85QMA=;
	b=y4LxWFjJptaB7Bg4P0Ogvyc4lRk/1DvdQ6DzBK43v60Olagn/CMMMwGnkXKYJYPEFIE8
	 0D3NSpOHZzsr+64bckHqUHf+hEewjdMa0YXTrnWhmWbJTyOQk2dkxBxaGHlHTqYKILi7T
	 zBZ14dqumzwkoCPg59wThyvS0RgyBJKsyA7ovRHPIFGRnRels9As1Uv3OM+G01L1Bi0+I
	 USQH4pR4dusb8EioVw0D7LvIcvqCAMCPxSW9Ph7nDQAHOxbLGJixOMrfMdTXbUdP7tfYH
	 /RTG/uwfVuI9blDdaMUZy4uN7d6diP8pG8MooNlc4T+eRMYdfegGxrBEIEsyrVdo2Fw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L6oBUuQv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D054E606A69E;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D054E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L6oBUuQv
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 32CEE205C26;
	Sun, 06 Dec 2026 18:39:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2rg1VfGKXExQyrUrcx10YEc2U/kJAW7G5ZtrGS85QMA=;
	b=L6oBUuQv6PX0uZ0TnDs8x8RUo5FXsLATT2WmrtWRQ34CUS84Mo9C5jVsamaSyJn9QlDpl9
	0VucsW8p1U5tUEmSU9pQXyIKUST1Qsi2Y/PQtrgxFvqjBEua5zfc2Ol3eGlt7iyQh/GKkM
	Y2qe618CMiMPn0JBA3gdzsDz8duMukvGlzcRHwfQCuDdlrMU8wnePhFYcYWj5u6P1XBDVr
	WfUg0KvmHWyt5i9zHdLWRnTSi+mfpHUr95J3tZUrZuJlbSNLShFmbHvH+lY6J0jAE9OaIY
	dTiYRmCg5F/L5LtgytiX+29/IQbNis9TIFhLcPtDM+MYNO7+c4Bu1uz5CrJZWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578778;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2rg1VfGKXExQyrUrcx10YEc2U/kJAW7G5ZtrGS85QMA=;
	b=BhTP5U9YqiOEg1yAzT5pvBA/wTcWsV/m9YCPBx1b27X2lWj/9NNeWglRQJckx/gKY8rns5
	FJjFNx/aq57qeQktICgf3qBOc1qs2Lv3jBMQg363KAgkYse3WAJC/cumEKcVHyXjz25sb0
	e17zHp+LdyJ+XtpoxU//tvQnEeve9Dy3Cry+5XK1GQTVNHGGExdWTtpBaOS+Fdv1Zt+s/9
	XOmUA6+eC7Hu4C9kDlL/HDb+lSijjbggYvrbz9GCUPc38d7jCqwvzs8QgXi1oXjmKA7WDS
	8RxLUAeYmc2Ov30l9OAtUtulDBo0v8GHT4dP74teSas/pBUVeAVBmI3nJCoZng==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578778; a=rsa-sha256;
	cv=none;
	b=eXwyS+3DleVjdFxOsFXDIKSSuQgRSkAyWHl5rnw+rx77zM6VFDlBgUrsoqnQ0k+gAkENgX
	Jg2pLwmAa/Vt846FEqFzJuoRb6Rw/2O6IF9ONtKoslVifNjAA85aGho/O6Nm+h8t5vL431
	Eq6L3MlARtXeqJJ1ajZkhmbbYUYE2ySMuUYiavyQU54Tk3Yw611BSMe6nfMc1K5EyLgxje
	XOYkXWMZlP+fSG27uVAfV5hr6JKCkBnqq1OMYxspPAUzSOPR+fnWSQmCIgDF6wf6rtW/G4
	JaPp5lch4kw5hNvVSIz1am6a0E/dSFf3GdWf1hyGB6MCeoatb284rrU01P6hSw==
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
Subject: [PATCH net-next 22/24] can: peak_usb: pass the dev_num argument of PCAN-USB Pro GETDEVID
Date: Sun,  6 Dec 2026 18:37:27 +0100
Message-ID: <20261206173931.2992820-23-mkl@pengutronix.de>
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

pcan_usb_pro_get_can_channel_id() builds its GETDEVID record with
pcan_msg_add_rec(), passing only the channel index. However,
pcan_msg_add_rec() handles GETDEVID together with SETBTR and SETDEVID,
and also reads a second argument with va_arg(), to fill the dev_num
field of the record. Reading this missing argument is undefined
behavior: in practice, whatever value is left in the corresponding
register or stack slot is written to the request in dev->cmd_buf.

This value is sent to the device with each GETDEVID request. Moreover,
peak_usb_disconnect() clears PCAN_USB_STATE_CONNECTED before it
unregisters the netdevs, and once it is cleared,
pcan_usb_pro_send_cmd() and pcan_usb_pro_wait_rsp() return success
without any USB transfer. pcan_usb_pro_get_can_channel_id() then
returns the dev_num field of the request as the CAN channel ID, so an
ETHTOOL_GEEPROM request handled in this window makes
peak_usb_get_eeprom() copy that value to userspace, and cache it in
dev->can_channel_id.

Pass 0 as dev_num, so that the request is fully defined, and a null ID
is returned in that case.

Found by Sashiko AI review.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-12-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index 840658723648..0d014f4c08a7 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -435,7 +435,7 @@ static int pcan_usb_pro_get_can_channel_id(struct peak_usb_device *dev,
 	u8 *pc;
 
 	pc = pcan_msg_init_empty(&um, dev->cmd_buf, PCAN_USB_MAX_CMD_LEN);
-	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx);
+	pcan_msg_add_rec(&um, PCAN_USBPRO_GETDEVID, dev->ctrl_idx, 0);
 
 	err =  pcan_usb_pro_send_cmd(dev, &um);
 	if (err)
-- 
2.53.0

