Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257872;
	b=ypVMc+ar3jeydLiQKQElYZTtcvY/SfwMsugbKNieIAQrFXv7mjKnEE/sDpCv5w4gkXe7
	 C0V7dko8DOF3G+NjPeLa0F0tMUgxXMeVc+mODH0NsygaacEXm5ftZxqOxkzZuE3NhhR40
	 LqKg2dzRxo+Szk73fJA5w2KKCUuKqlzUY8RuPBAJr/tgTZ2Zkvo65I0AHyoDwZx2snpxN
	 NnT9ZOyj7OGuES3Pq2w2JAjDe7xSir1ltwCws46hPZ4HFHPrh4Pigy6uhYKgyRTAiRsB5
	 H5fKgUln0qvq020W7sXs6ORjsDlfTkA4SOh0JiZ/IxytQ3RVrTqeBQkQbA0U3rq5cOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257872;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
	b=Vo8b3YV5gBS0vAwJO2e30nKozs8bo6BituhCkJredxGcv9WPZP1+dH1ORyl2GtgzZl0t
	 Go9udj1vlTj9hl++lGeYkFe3Kr4+6ILkhdIVxfHSZXh7zuc0EqWEUddibQ63vSEsmhLYk
	 LhD2S5J+o/NWZeojWHGCRnyW6E0ziAjkj57gbEhnAOYJ2IKrgsASVNBR9nAAZ/CCQAjp4
	 g7PPatYtRaWnwH0XPdoE31QScR1SQGd8U/PMUOXoe9HS6eL7Zi7I+yFkCWVipXb+Wl4Ur
	 yvyjWsjI//B3gm1N/aALXKyAQLY6+rbvvcmVe8U6vpkrOEwAUO4fmQWGpxa5JE5zEqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=l6FuMXO+;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6322606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6322606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=l6FuMXO+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257870; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
 b=l6FuMXO+Ai4vvdDeIcxA6Vdzjw0aHJe7LzdaVb0UZzvwIAxYRY6Ljimxky+yuhxm1RoxD
 KV9Dd7uQenN/6Rv5GKxXJEJ0SAyaGi0YflUvRfIdUhX3Og27ICS90EeXD0Lp0q691cMSJRw
 SzpJxw4Ti9ZhAMQLW0lBmw0g58qFz+zJ3/3mw6ZA9f8/WZW5ovLa8AIb7KNIIIC4cBHxwAE
 mFIql/x3NFB+FqT5vaKSt/iQAg9/EKxzxbLqYBu6rEfwC2Nu/QaIs9Kwxet8mAdA+H5h/Lv
 kaeQd30dSYQc/kzBums1cJX1Sz3q2seO79W6Q5DTdyzjrf8pyRBNZdPPdmjQ==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6s4-FnQW0hPwwWN-aHM2;
	Mon, 14 Dec 2026 14:17:44 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.12.y 3/3] usb: usbip: fix OOB read/write in usbip_pad_iso()
Date: Mon, 14 Dec 2026 23:12:12 +0900
Message-ID: <20261214141212.1233-4-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214141212.1233-1-contact@marulee.dev>
References: <20261214141212.1233-1-contact@marulee.dev>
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
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1321796m:1321796ahC1hyf:1321796strF8XdduW
X-smtpcorp-track: MVqQ09BQ7A8M.XfRgxI3UGrps.8gOq8A6TmXT

From: Kelvin Mbogo <addcontent08@gmail.com>

commit 74a2287209a858470d15e2996ead2337bd293ff4 upstream.

usbip_pad_iso() repositions ISO frame data within the transfer buffer
via memmove().  Neither the source offset (actualoffset, derived by
subtracting wire-supplied actual_length values) nor the destination
offset (iso_frame_desc[i].offset, taken directly from the wire) is
bounds-checked.

If a crafted actual_length wraps actualoffset negative through the
subtraction (see patch 2/3 for the root cause), the memmove source
points before the allocation - slab OOB read, data returned to
userspace.

Independently, iso_frame_desc[i].offset is never validated against
transfer_buffer_length.  Setting offset past the end of the buffer
gives a fully controlled OOB write into whatever sits next in the
slab - confirmed with offset=400 on a 392-byte buffer, 64-byte write.

Add bounds checks for both the source and destination ranges before
each memmove call.  Use unsigned comparisons after the sign check on
actualoffset to avoid signed/unsigned conversion surprises.

Signed-off-by: Kelvin Mbogo <addcontent08@gmail.com>
Link: https://patch.msgid.link/20260325103640.8090-3-addcontent08@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 drivers/usb/usbip/usbip_common.c | 36 ++++++++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index f8d1d1167..a5837c0fe 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -782,6 +782,42 @@ void usbip_pad_iso(struct usbip_device *ud, struct urb *urb)
 	 */
 	for (i = np-1; i > 0; i--) {
 		actualoffset -= urb->iso_frame_desc[i].actual_length;
+
+		/*
+		 * Validate source range: actualoffset can go negative
+		 * via crafted actual_length values from the wire.
+		 */
+		if (actualoffset < 0 ||
+		    (unsigned int)actualoffset >
+				(unsigned int)urb->transfer_buffer_length ||
+		    urb->iso_frame_desc[i].actual_length >
+				(unsigned int)urb->transfer_buffer_length -
+				(unsigned int)actualoffset) {
+			dev_err(&urb->dev->dev,
+				"pad_iso: bad src off=%d len=%u bufsz=%d\n",
+				actualoffset,
+				urb->iso_frame_desc[i].actual_length,
+				urb->transfer_buffer_length);
+			return;
+		}
+
+		/*
+		 * Validate destination range: iso_frame_desc[i].offset
+		 * is wire-supplied and must not exceed the buffer.
+		 */
+		if (urb->iso_frame_desc[i].offset >
+				(unsigned int)urb->transfer_buffer_length ||
+		    urb->iso_frame_desc[i].actual_length >
+				(unsigned int)urb->transfer_buffer_length -
+				urb->iso_frame_desc[i].offset) {
+			dev_err(&urb->dev->dev,
+				"pad_iso: bad dst off=%u len=%u bufsz=%d\n",
+				urb->iso_frame_desc[i].offset,
+				urb->iso_frame_desc[i].actual_length,
+				urb->transfer_buffer_length);
+			return;
+		}
+
 		memmove(urb->transfer_buffer + urb->iso_frame_desc[i].offset,
 			urb->transfer_buffer + actualoffset,
 			urb->iso_frame_desc[i].actual_length);
-- 
2.43.0

