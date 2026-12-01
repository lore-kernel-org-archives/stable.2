Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123346;
	b=eePXT7Kyw+FyUqYpaHsPhNgxSVjT4OD8vzuINeQKstfgpnPFJgUyQ7swplGFc0TPgrsn
	 3EGE69KUEETrzr8/n81iQhDfoDK2YoE0zMSivotIyNZh6cbkPHTAVg8xhpeZTIB1j1wUN
	 IhNJbP6yVi3sCVrx8IEebqKmRBZjWgKzbC+4rGZ5LvgcsTMgv1MOYxslJUvN+49OMRTI5
	 7ZNTWS4r/afT3JZamZ/DKBEiabEFSJR0kbAvKyPOklk8RgNykS9en30/F0zwr2QFVEcaT
	 BjNzedSqWUTymZtXkfhefTG8s1M3uFriETnempeo0ctqXZR3UueepToQIYa6dkY4New==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123346;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dsYAE+D/EukdaL6TEueVmpiojxOd5I28WPqO1OOHx4k=;
	b=l2yo1JZeH+VTh/LHWnYMLqifi04J3bICYJAdgx3C1BU85ZZlxlAbt/a+z6rVQdQtjG8d
	 QNYqYRLqOe5FPYpYX0j/yWlYAHLBN7HftMCZTKWI/m3zNG8od2ihoKD33n9zSwpkvQb9b
	 R7+g/lbTo3dco8Klug2C5fO8+OIUeCQHSx4fF1qDoxacQkREsHsPG6g5v1TDysYnzG39N
	 eBjxHs2WGPtJncoV3zNX93dhkpJaOlH/XxxeZ/jEwT3dZgF1WrKe6RfYsM3p9GkmuVWnf
	 gDeDTBW969FMMCmy/2xZV2aMml3VbTQY53TSDW+Rm5wpmzmKyAGsklamXrKnPNX2CPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J2sfZbmm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F130606A329;
	Tue,  1 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F130606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J2sfZbmm
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A4067202851;
	Tue, 01 Dec 2026 12:09:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dsYAE+D/EukdaL6TEueVmpiojxOd5I28WPqO1OOHx4k=;
	b=J2sfZbmmqdpCAoBushmMLXasIDOlQt4ewqfsQFq76OnBO946zJz/no8lozuUv1xA+UFwxN
	FRwt8tBYV+h3WfM7wLzmu6KCXsKEsdtxbltXKuFFSYJAviVC19VPWuGjRbQJmMmVaFNqcj
	k/a8XIcMjpnv3BXJI5B21qQhq9x8iO3q+5EimISYbznSlZqs42lEnU1VvDUv0atMVMmBxq
	roUAfZWiN4U/Q9aj+qh7Bl02azDd8a793GXjbzVVxg/eEFBG145PFPTyCWivn93BQR1mGj
	1Q64OAXBT966tSKPh/MEpOvn+2Mt5JDAV+i+yCJ0br2yKwDqlGxxIuK1EMmtOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123344;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dsYAE+D/EukdaL6TEueVmpiojxOd5I28WPqO1OOHx4k=;
	b=EhEdDXWRrWoOESYFLF0avibrQ5/Akj2dDwugnsI71VfL1MdofzEYMCigWoGUxhdIQDVDMU
	TUKD26JyMflUuRXjffWnygDz2Haa5IL6aL+WLZp6+CMsWJi6sV35x85I0+1B9iqmvIRWOD
	C1WdXRn+l/u0PM+dMS7JqxcVYuubON6FLWKAta8CACyfv1lqjM0oCb0ZHZi35F0MHUxTZ2
	zozHLcA/876m92tfXgmjPkYlO1DlrIsEHVZ0UrvO8u4izTWWjg+5oA6KVOsoJ1PyLq2Wh8
	W3dfAn/ljhEBUhY85Q51tAJlM/iLzfxPqi6hJqLRJh5tcrGKthPRjsUdaQyu2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123344; a=rsa-sha256;
	cv=none;
	b=AYxZQocXVovYcwjwQYDSo8wAeZcMxbeQkwqNYawV6W5NDPTDbdlQIcQ0lfszoBAaV/YVNm
	z/7TAE6dy9e2TOjLRG9zwJulkkOOxdkRuwiI4VHuj65cYoOB1nqZKyfE75Iy7cQdva5j6m
	KlNdhcL/LNslQQFISj7n6bcJfTWNn2Ijv3Pw7zj0LZr5/n3zFyCkloN8WLeYThuFICIhxk
	22ztUkLOPkjD4GTpbyEm6LA1OLmRrQ1BZlf1eXaVFFPZlcs5vNYfA7FLAe3R00+g/QNMGG
	F1oB/BE1lTeJMBJkdMYGSfp20NabjO52v8KwKYg0BTrmV/jaLYkJqQpmSiZOZw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:48 +0100
Subject: [PATCH can-next v13 3/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation
 fails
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-gs_usb-fixes-v13-3-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1964; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=71iY3XcFhaORA4nrYXOxmhfpV0MUnrixmdXF0pDfhd4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3XMbPqihxJhbLJNrxfbizGw8m57LGvOnXfse/wGp
 rPTNH2rO0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARETeGv+LrWb/8XdTx/DrP
 I365CUflVed/VtsXoibXN7vTi/d3TRcjw9fPG72/xlkemGO+XtfC6PrTMO+g2Wuiz0QrzF8n+a5
 hOisA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the allocation of an SKB fails in gs_usb_receive_bulk_callback(), the
function neither updates the statistics nor checks whether an overflow flag
is set in the host frame.

Instead of directly resubmitting the URB, first update the dropped RX
statistics then check if an overflow flag is set.

Closes: https://sashiko.dev/#/bug/linux-7b3fe6a0-4628-4d0e-aec0-69f4bf8ad5d4
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Fixes: 26949ac935e3 ("can: gs_usb: add CAN-FD support")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index e2e425e5512b..9dceafb92352 100644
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

