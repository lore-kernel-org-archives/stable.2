Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797516067;
	b=ri0n5g8/gqQjgIadaFWWEZ56hss9WJ8pDcgGHFjNtDIV759isOSE9z60PvpjClNHYz78
	 12DoNgZCDNbF7RyHzByEN6pEBKHbqc/QFscXk8YZZRUGOc60exwKjQuUDGKB2bUqZ2SEV
	 qwZLrnk6rqVzFqscAhHOZAxbjBXNv/a+nJ94c3u9FmsT+yQVphKSc4lteSAVqJaCPqzzh
	 cYrB3+jdatRA339XkfhNTm6kEwNdG/4UkSHzg9qrxHeBbbPTMMOfA3Y9Vilz4jtQfojes
	 ESKf3/ybJsTT26AzZDI4oGLOlXZTynw+lEW0reiY5M31mi8+nzNpWu5EFZlfnGlBeBA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516067;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ra3HirgZNq1aEgAXNZ9WfAaXmyEMkSfh/I3nh+nctLc=;
	b=J2V4ObE4+AxjPJ+IyF3ohoNqGvZi56qtJPnipGNThm6SOf9RDhaLAJwxajRc9lKX+5Bb
	 s40y3WoDv8AzP3UthdZ+Ctj4RKNDHwgprtjGeWC6g9/fcshld+UgX5RWb6XljTmLl4ltP
	 X7eH6cUlhX8zgYH3KX7R3afVoz7Aj7OKl384Mq/d65AzGTtCK+VYGZKBlRninbv+7oH+k
	 BKPU3Fj6Szyo3QVMKj64FPD1WDmho5kNiwgPDtpEDodGG8DWfvQzeTDXCCrPsayvWn0zl
	 Dzz0O+SsKKB9UJ1jwghjQ034hrVkhbrHf1tF5xWx7Al8pmOCJ7Zus9dgr1O1RT0+m0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjIDud7Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 575C5606A68E;
	Thu, 17 Dec 2026 14:01:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjIDud7Y
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797516067;
	b=OZTf+MeBveSQVngM96rQqIqAcVXiFglBQX8tvAlXHQLgWWoqtF2piGtoy+HMj+TpjEqN
	 6XZZEZs8TN2ymjEpTcE3NknRaBc+EDkGyvvdSyUALXlp9ZQah14NhVLpuaE0VvOy+Jj+i
	 46VA2vNLBV7zRU9woOSzH0lmcDpiY0Ut3mWjM8TGOqWkohnNL4FsI7TdK8hSMQIpL2XZy
	 t9fXJdg1Xkq4nH32fEcEw1WMlytTjCscZyGTJZBIrdmiGT/mNOeDA0V8JO/1cFOax/IsR
	 tm8a4F3b6f4a7dQip4uewBRq+/4cPnc++JyDig5E1ALZwR5iZay0j+WyObfz6Q1A0Aw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797516067;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Ra3HirgZNq1aEgAXNZ9WfAaXmyEMkSfh/I3nh+nctLc=;
	b=VBImdtAWaOfw6Km1yWZguoVFUh92Zm/etjfP7Qxx38Q+ndawzPcubmEnMFh4Nmj+BwiC
	 A+f3lTyOnXOX3uSmQaQeViZC8X6nI7GNxIKvVzhHzPxxmZwPAvChwzZsbv/Dz6tzvzxHP
	 9bUtNjq8YUWboGi2TwudjtUNJrMDO5RfbN8giYU6+fSW0nbDEtiIDCmdyjUyDIxqyC+Tl
	 JCY7p0RhlLwh7sDJ0aacX4dgA/u5QAiwGPqmeZsiSE+EQaSOwuwZYFI4A8nXKOY6VC+TO
	 +WEb+GWjNmz7YD9Jez9bnAlD193R5HSlewELmRj+cmmqpCCDctYjjrMhW81p6sZNBJQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A44191F01568;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516067;
	bh=Ra3HirgZNq1aEgAXNZ9WfAaXmyEMkSfh/I3nh+nctLc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=FjIDud7Y4zbXQUTrjnKVzQev84VZ6wPUHZUxQsoI66HrIrUut2syp5o0nvDrCT4q2
	 AUM/kjscMilzh8/jA/GHIRDo6B+dwFRpLkWcvqk4I/Fkx4WOdApXmUa/j3uNapdjW4
	 36VSjw2ei5tPnstWZBsE9mZG189L6Uo1cSzHTlFHqrHJPWdyWqDSmHkjZCEYOnMwSY
	 aINe1sRw+JC7rKB+j2xtDsr+tnDh3GbFfoLEx5ACCBhuO1OHT40K1tTH2DCV8b+5uq
	 yVN8r3txluPI6cviAfAgC9PIE8tmQDP/+CL9CONj/zKyrhkklHqLySEvXVsIGFuaeY
	 5/u7oGVCO9ydg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 315B154D2C;
	Thu, 17 Dec 2026 14:01:05 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Thu, 17 Dec 2026 15:00:56 +0100
Subject: [PATCH v12 10/15] can: peak_usb: don't read past the message in
 PCAN-USB Pro decoders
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
Message-Id: <20261217-canfd_check_channel_idx-v12-10-adc1da3ca7b8@peak-system.fr>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797516061; l=3350;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=YNmhb3IqDZbM/0C3juPkobRbBjQZayUwKeVA56d3HZc=;
 b=E1+BcBfKun3IvWU1qU7dbF1hOcSmUWBjmkZweWYqCLcqcYnQrnRbgjPjb23DrNdTd/KtfJtED
 tQ6AKbKE8HfAlMrvCV89+8rOg3vvmNHPxUZ5hVIdlfjmf+1/Ca08uHC
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

The messages received from a PCAN-USB Pro device start with a record
count, followed by records whose size depends on their type, given by
their first byte. Both pcan_usb_pro_decode_buf() and
pcan_usb_pro_wait_rsp() trust this count:

- pcan_usb_pro_decode_buf() reads the type of the next record before
  checking that this record starts inside the URB. When the device
  claims more records than the URB holds, it reads the byte following
  the URB data, which is beyond the 1024-byte RX buffer when the URB
  fills it;
- pcan_usb_pro_wait_rsp() doesn't check the records against the
  received length at all. A truncated response is then accepted, and
  pcan_usb_pro_get_can_channel_id() returns stale bytes of its own
  request as the channel id. With the current callers, the walk only
  stays within the command buffer because its unused tail is zeroed.

Stop decoding a message at its end in both functions, and in
pcan_usb_pro_wait_rsp() also reject a record that doesn't fit in the
message.

Found by Sashiko AI review.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Cc: stable@vger.kernel.org
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index 11b80eaf7f63..378c349f155e 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -244,9 +244,9 @@ static int pcan_usb_pro_wait_rsp(struct peak_usb_device *dev,
 	for (i = 0; !err && i < PCAN_USBPRO_RSP_SUBMIT_MAX; i++) {
 		struct pcan_usb_pro_msg rsp;
 		union pcan_usb_pro_rec *pr;
+		u8 *pc, *rsp_end;
 		u32 r, rec_cnt;
 		u16 rec_len;
-		u8 *pc;
 
 		err = usb_bulk_msg(dev->udev,
 			usb_rcvbulkpipe(dev->udev, PCAN_USBPRO_EP_CMDIN),
@@ -271,13 +271,18 @@ static int pcan_usb_pro_wait_rsp(struct peak_usb_device *dev,
 		pc = pcan_msg_init(&rsp, pum->u.rec_buffer,
 			actual_length);
 
+		rsp_end = pum->u.rec_buffer + actual_length;
 		rec_cnt = le32_to_cpu(*rsp.u.rec_cnt);
 
 		/* loop on records stored into message */
 		for (r = 0; r < rec_cnt; r++) {
+			/* rec_cnt comes from the device: stay in the message */
+			if (pc >= rsp_end)
+				break;
+
 			pr = (union pcan_usb_pro_rec *)pc;
 			rec_len = pcan_usb_pro_sizeof_rec[pr->data_type];
-			if (!rec_len) {
+			if (!rec_len || pc + rec_len > rsp_end) {
 				netdev_err(dev->netdev,
 					   "got unprocessed record in msg\n");
 				pcan_dump_mem("rcvd rsp msg", pum->u.rec_buffer,
@@ -757,8 +762,15 @@ static int pcan_usb_pro_decode_buf(struct peak_usb_device *dev, struct urb *urb)
 	rec_cnt = le16_to_cpu(*usb_msg.u.rec_cnt_rd);
 	for (; rec_cnt > 0; rec_cnt--) {
 		union pcan_usb_pro_rec *pr = (union pcan_usb_pro_rec *)rec_ptr;
-		u16 sizeof_rec = pcan_usb_pro_sizeof_rec[pr->data_type];
+		u16 sizeof_rec;
+
+		/* rec_cnt comes from the device: don't read past the message */
+		if (rec_ptr >= msg_end) {
+			err = -EBADMSG;
+			break;
+		}
 
+		sizeof_rec = pcan_usb_pro_sizeof_rec[pr->data_type];
 		if (!sizeof_rec) {
 			netdev_err(netdev,
 				   "got unsupported rec in usb msg:\n");

-- 
2.53.0


