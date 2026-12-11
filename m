Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997028;
	b=ZvQ1Giet3xoMSVBwwSN5aw11xd+oLEkApMsPMr+P3zNQfpYmx28ZPdzMpxlQmp0g0ngd
	 VwNhqsygWT63ul1VwYkzcNHPGgDk9mBpHqdpGsN/aiScUIUvv02VwGmYDSFEsILpVzhD9
	 +bK7laIxNs1Nf/gpHlCau2fcjkALMAd563+xmB/SKWU4/WhZvJ9zbPhgwf25cqO2II8IK
	 jctHvaWMr3JtPTiUL2Sshlxiynd+dMxo/IKGl0Oa58ryj9osWZ7kswyOIWOPRZopPeQMi
	 7w7PFFHjGTTNB8sOZqo2b8gzw65u+JCR7vL9qSE0gIO6+26vrqbKwN+8h4JvOKmXKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ybXY+k5/QiRsm3XsuNcEm4l6Lilt7DX/pGlfEIy5mKA=;
	b=zcdhpGrAXTm4g7VZtUH8guPv8kW29x5ixwWWeALFuHWuTrXk5TiAC2F0mArP5Q3JUD0/
	 PTDjlj3tfBBtZpb5/e8WVCdMsLTff6g+2O3bjCui4tjkok/pzVtabMArFc4kvWs0GT/2X
	 uYmxAgb9e25EzBInAqopO3X+ObrTWb3BO37N6RqKHMOe7eCs2xKdjTu4tsSG08kY1N6oU
	 HHTFPbpxBrLVT/xRmUYIKJmo7KQ1eCQHCvs8CC2Lk8n476GOOsKYWehexRm1nSeFDJMCW
	 SYBzpq8Cma8y1TXt2pUE84OZ2bawPDAMLsUvz5AJl9yeSX3dGHWjfxDBGpGIyY2gUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjOZbuKX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 330A7606A331;
	Fri, 11 Dec 2026 13:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XjOZbuKX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66CDD1F00A11;
	Fri, 11 Dec 2026 13:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997028;
	bh=ybXY+k5/QiRsm3XsuNcEm4l6Lilt7DX/pGlfEIy5mKA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XjOZbuKX/Cbf0yu/F3jR3tuP3Y2InWyhFJLh+BiQg20wEYY9NvpAjcCy17RAJEowT
	 RuyB1TfSHp1lAnmQ2HvxdHf28yMcCx9paK6nrckg0lcKvstnkqa1eq/KnaE6MdkoCj
	 bcdSfX8zA9CdZ1XYRAh+SBjYRa+4IBVsDDvnEEc5+qkT8f/k5L+tRIYwUCn8MAiPMI
	 Wy0WR4mIDLvKj5FMsNuAf1oiIk7CZ3O4s1ly2aqDRr4aMOguE8wDgv8938AjEFBM2L
	 1KM9mEwLmIfuZMT3XPvV3DkpTtkB809vtVKndZYEL2S2b4DnB481AvDxoWLY2NAN23
	 VK4+eHP19Kfvw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Sebastian Haas <haas@ems-wuensche.com>,
	"David S. Miller" <davem@davemloft.net>,
	Wolfgang Grandegger <wg@grandegger.com>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 10/10] can: ems_usb: Call close_candev() before ems_usb_write_mode() on close
Date: Fri, 11 Dec 2026 13:47:53 +0000
Message-ID: <20261211134857.3855305-11-lee@kernel.org>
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

ems_usb_close() calls ems_usb_write_mode() before close_candev() cancels
the CAN restart work.  A concurrent bus-off restart can invoke
ems_usb_set_mode() -> ems_usb_write_mode() at the same time, racing on
dev->tx_msg_buffer while a synchronous bulk URB is in flight and
re-waking the netdev TX queue.

Move close_candev() before netif_stop_queue() and ems_usb_write_mode()
so restart work is cancelled synchronously first.

Fixes: 702171adeed3 ("ems_usb: Added support for EMS CPC-USB/ARM7 CAN/USB interface")
Closes: https://sashiko.dev/#/bug/linux-4a4b564c-5831-4ca4-ab7b-5bebfad960f4
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/usb/ems_usb.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/ems_usb.c b/drivers/net/can/usb/ems_usb.c
index fedec4efd645..ad09f75b9c89 100644
--- a/drivers/net/can/usb/ems_usb.c
+++ b/drivers/net/can/usb/ems_usb.c
@@ -928,14 +928,14 @@ static int ems_usb_close(struct net_device *netdev)
 	/* Stop polling */
 	unlink_all_urbs(dev);
 
+	close_candev(netdev);
+
 	netif_stop_queue(netdev);
 
 	/* Set CAN controller to reset mode */
 	if (ems_usb_write_mode(dev, SJA1000_MOD_RM))
 		netdev_warn(netdev, "couldn't stop device");
 
-	close_candev(netdev);
-
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

