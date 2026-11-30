Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796030408;
	b=s1EcHHMOiEp+Mvg/ELhL+Ap7grEHonTAxKEMlgNYC/T7UtGR/J9P0Fg++8AkKMIbv4BI
	 tIikiQ+gdEAfNlPCbQSK1wekNZ16MnEwOpcPIVYjWwGLdfBwcl/CUDUQMgzp57izn61NP
	 HamEp/ll45e7AvYzXFPNRqOTpMEA8gD0Pmob1pKBaHgcjq7Mi/WFBX3c9EuUYxS2T0PYE
	 S2DjaMPVDn49xILEG50gJgBuSFjpLfJpwcrQuoKHVlbY82rziYd3Wt3u4BSprsm8I8KEW
	 WHVr/lVAX1hjqSwXnx3pa2QPRYzb0o9Kz8mKh7FobZpxWglXfV8uYAwWM4q6ZUIpm6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796030408;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WOZq7Lih2c0AK8Gtemo7PjN7gajB82CQp+GnotlLkuk=;
	b=pEZ4hAQxaf8dXCngFSnuXpXgdhbqHp0NTAhdAfVk5W5x4Us3QHhREnduYEc6LwlEqINb
	 c6fEdYb2pLWhNnQyN8wvDi39LOSjTj0lqlAnnHCtcHpkkrI9T2IA1aM4FLlMGqTxn/aML
	 9zCIuPdnTIzRA6524TNWFAAergQ3a+xEDGYMTdviAVLF+la9dtJQ7taiGwZXnP/h/2Nui
	 PMF2vgHfkNCOPOIQi4z9a0GlQYDPHz/ZPRN13+v8EWVkaKnhCO1OoUYG+1apNjetgdtc7
	 XpHdEdFJ6vk1YMDTYUnnl+JmDe/TBdv3bvI0S2FjIKa/z2heUeO5dijbuM79mJef1pA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RI7ImanN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6A8606A332;
	Mon, 30 Nov 2026 09:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6A8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RI7ImanN
Received: from pengutronix.de (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B41D1205AF9;
	Mon, 30 Nov 2026 10:20:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WOZq7Lih2c0AK8Gtemo7PjN7gajB82CQp+GnotlLkuk=;
	b=RI7ImanNOkEvBowJPclBxvdL+lc3x65WI/nta3ya+wUtpcFafQbhJgVh6JxBrcVAqmR9ld
	HjPesBLvT9FD5DIww4LJj7BUW1ljm1yHBzfwng1cFyAM2xTZmKawa3yNaha/euMv6deNhZ
	jbIfkPUUdAQcCKQSAytRexYqiVS4OJTf68rELfvGh0sas0CGi6bqfePVTlJtMfJ7YxUoRZ
	Q+z4Jva3Z+u5tHV6fdExXjO2OrVQg5wXaoIbwacbb2txn72QaG0A8SJLE/WRhUzKeehSNf
	On90EkNMrCeTYTdCdlW/Fcz/HBfUnfFWT7D00Ni/zmc2Ur8PKT68Cgsw6sopPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796030405;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WOZq7Lih2c0AK8Gtemo7PjN7gajB82CQp+GnotlLkuk=;
	b=GgIMGVx2UyYpB3eTeHHDCkcsHf5GnjPlF5MYfIa2QN18El/kvenQV3HT0evLTXll2vkRwv
	97c/oCsfmWB6ucuxofZl2pffLa8VmNTpIEvILKxpMPb1u5PxDk8a3ifpxOsHEpl8wvDMzv
	oA38l0F3KCVUBji4JkE69gPKgbU7CZOohE3AD7nKZVBw56Ogq2qX7geC/mnqgtymQrTAF9
	JqUuEIFx1nY6V/6upJJ+3ZjVQZc09Ex+S0hU615C/vg6FHLiEROJEClM5SN7UMfaDbYbWC
	Oo+N4vCfqVntuZlqz2oQ3/szdHdPEyYHUNOWkDYhVfFW82NMsRB0B2aA2zNgHg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796030405; a=rsa-sha256;
	cv=none;
	b=ULcBeYmFFwEwSFopfveM0jHWvFjj6f/JBSzcA0jx4VrZfY8z8oJvLHy68ahz6I9sCY/OPd
	1ZHbexyW48VOlyLobgQGgYRoeOp+aIXd9YNlw4RibTc+g77x2SCsaAnJksvQr3vnDZeqc8
	CXxqmUtcWO7snxHxewdeB8uryf7OtDifCU4Er274s0RznnByIdEg8q5yAqGEk0fx81Vn3N
	2M/McMdfsYmFrzk7baZUTPBjBisHbSybE12dwOrf84kLlSqrIr/QyuP1iEn7/gXe+x/DSy
	Vejsx3zBzfXV84RR4J3f2CBth/zv7DfvOvE3treVUYzBKlrq9xRmfBcnov1AQA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	stable@vger.kernel.org
Subject: [PATCH net-next 3/9] can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
Date: Mon, 30 Nov 2026 10:15:29 +0100
Message-ID: <20261130092003.1946901-4-mkl@pengutronix.de>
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

If the allocation of an SKB fails in gs_usb_receive_bulk_callback(), the
function neither updates the statistics nor checks whether an overflow flag
is set in the host frame.

Instead of directly resubmitting the URB, first update the dropped RX
statistics then check if an overflow flag is set.

Closes: https://sashiko.dev/#/bug/linux-7b3fe6a0-4628-4d0e-aec0-69f4bf8ad5d4
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Fixes: 26949ac935e3 ("can: gs_usb: add CAN-FD support")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130-gs_usb-fixes-v12-3-9ba1f84c179a@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 996029853235..6571ee0dd90f 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -674,8 +674,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {
 			skb = alloc_canfd_skb(netdev, &cfd);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cfd->can_id = le32_to_cpu(hf->can_id);
 			cfd->len = data_length;
@@ -691,8 +694,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 				gs_update_state(dev, hf, data_length);
 
 			skb = alloc_can_skb(netdev, &cf);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cf->can_id = le32_to_cpu(hf->can_id);
 			can_frame_set_cc_len(cf, hf->can_dlc, dev->can.ctrlmode);
@@ -729,6 +735,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		netif_wake_queue(netdev);
 	}
 
+check_overflow:
 	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
 		stats->rx_over_errors++;
 		stats->rx_errors++;
-- 
2.53.0

