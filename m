Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030408;
	b=dDxOVTKfYkZj6gcJsxjthYi/daP0XzPyezNlMkQ2h/H4hPuPQ+S/LF7ZD1P5BrPY0viw
	 TbtRPSg3AImILzX9ezdyn219hEhwesOBiURgH05uahTazyKnjCh89Vswl3DOye8RQe8aX
	 zXj/2jniiWe+hszvpArAigEO9nKUEDxUzM+L/y2fybd5Q/Kz8Tob+aKX8pvyn/ZMJXmj3
	 +wMkxGhqqiN8lWlt+6lEAKyia930ovrnXV+PyMVrMoQguWEnNERDpOoLffQN0492eTLAZ
	 PAXqMGK8nFl2h4M+XjT5fdZb6Ku9HkQp3nxnqy5Bmk9c5op8PJLpSNqSrGI3GNR6cKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O2EIah4+5H73ZVBlwuDW5dY/U9m1DByemyeitJcUhIU=;
	b=qtYEcVnuwFSIKk21S6m4FfbCf1lV/3vcUQBtaa7A+1HvweEsnBTSvTCIImI7BweROcGt
	 TjIqe8AUFprPPI+IZP9f0ooxMSXCsaGwt7NNFPi5oa2bhQlqYk4PUGcJ1MumucXIkvnk8
	 yUWJru5kYwrzrw0gF+BIGev35gTwLayafN+PkcTgd+Iu/8olDoVi5XPljZquAy7KrUp/t
	 PFaymwr0H7uiwDwHALiUpz9mm1oSLXeM4dDHTAw3zIWhF0adch71+WdTcqDqBYS4O30hf
	 +wEwK0/gC22vVtyYg6nosWrVSGvuPko7JHa6RzSAFYJEmI3aOvilBSdspqz054D/inQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a1BnlfXO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82E48606A333;
	Mon, 30 Nov 2026 09:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82E48606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a1BnlfXO
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E1E1E205AFC;
	Mon, 30 Nov 2026 10:20:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O2EIah4+5H73ZVBlwuDW5dY/U9m1DByemyeitJcUhIU=;
	b=a1BnlfXOtInr/3Q0ihLW6WjOkw9RH86GaeyimNkUO4vvGKT/6cB74c/NYiI0l9q3q4n5HA
	LUTZqmuSfD82EwGvyVyLRvZ0CcAzVvOOyyGkwbMeda/z88Y5x3KwhgNOQFj/auTZPMzFT/
	rdDbHouV1m54BNZLgls6sKIHXRhwZXiLgR9iuaeW618K1dZEArIxZ40ss4DwMdsA832md9
	H2k54aFX9NSgDSGuts2uU0zuZzi9rv2iWvJUxgKHzGTWvBbsAKTYQcvStLxhO1BE//z6Lx
	ZpZhrKgSZGTHybeQnoKa597mPoc1jocq2aCXQ6o5NJH/GAitqWmrBzXfhAnSaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030406;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=O2EIah4+5H73ZVBlwuDW5dY/U9m1DByemyeitJcUhIU=;
	b=dupOuaiJ1pMp5zcjBpsUGtgFm5S//Nmq3cFQdu1QhxbFsKmPeow9UaE5bzJFi+lWJQkRfR
	tx15O+3VD4Se/RdP6DGdlAHTaMAQLTUrIQRyVyQ97KlAOoU/sAuSWeizAJ0IpgZ6zdM5rB
	UPd2O/3v+9ccgDYS18v2op20xzTlK88ZewRO7OXFCVlW2Q/B9qBa/Xmmrw8qNnIAKkK762
	pwWbTHh34hYMrSXjsrYg3mFhFITUQKClcUfIB4M9Jx5ztTzf9FBc37IMGQgzfZdWa8U4ab
	WkCc+w0REzE0s7PDLtWCzFah2I8EZl90PoB49AeXovNf5iUVZ+uh00pL1Pt0tw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030406; a=rsa-sha256;
	cv=none;
	b=KrJ0/YuugTiSrmjLdlfBW3DJLGv+Nsti9rbPCVu86QcJ19ifp7cfAr6nVpH1RSc/Bo6eDK
	dprAxVWjg6d0hiKlxtBZytZ6kJ8VbdiM/TuZrx0jKBUd4Y3Nd4dA9ImuHjjXs27FHBI/PF
	sEeiaqdD49HhnjPpRJWi4DYQDnvHeqxwF1C5oyw61nZYaY9+mY/l3NYaAd3fQ9wlr/+9h7
	q28WjYIAeV1bWPlviRyVf7i3KXB/xC+wZUvQ93n/1/2WQC9Ax114lVhjW+IkWOhW2VEL/7
	QRS7tL5cuO5cc1UMWyLvGTb14gxKoei4mSDntOdOt7NO6pL2KAEKujr6PDRRQA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 4/9] can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
Date: Mon, 30 Nov 2026 10:15:30 +0100
Message-ID: <20261130092003.1946901-5-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130092003.1946901-1-mkl@pengutronix.de>
References: <20261130092003.1946901-1-mkl@pengutronix.de>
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

If the overflow flag is set for a host frame and the allocation of the
error SKB fails, the URB should not be resubmitted immediately.

Instead, call can_rx_offload_irq_finish(), since an SKB may have been added
to rx-offload.

Closes: https://sashiko.dev/#/bug/linux-441137e2-cd75-411f-9ff5-dc4d473c5ddb
Fixes: 24bc41b45583 ("can: gs_usb: convert to NAPI/rx-offload to avoid OoO reception")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-4-9ba1f84c179a@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 6571ee0dd90f..890389a1fa31 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -742,7 +742,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		skb = alloc_can_err_skb(netdev, &cf);
 		if (!skb)
-			goto resubmit_urb;
+			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
 		cf->len = CAN_ERR_DLC;
@@ -751,6 +751,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		gs_usb_rx_offload(dev, skb, hf);
 	}
 
+can_rx_offload_irq_finish:
 	can_rx_offload_irq_finish(&dev->offload);
 
 resubmit_urb:
-- 
2.53.0

