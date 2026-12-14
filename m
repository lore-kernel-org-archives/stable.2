Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258802;
	b=gkyPIdnP10RNW9rOE2P0/la6XhAexraX+wTrZX2J97CcRsFP6jsJ8AnJ6pQ+spmQDkTt
	 F/RUM8LKJPKNOxvpCDLn7ZKDqpnX/cpJHo6nTRVnZlgWBNXwg4t3uXFV6uUmJq0XPYL75
	 mlFfLjURNUKoXFdKM8CUel75cbdIC7oOvIMaVXMq83+DXpKK0COd/epfmRztOo6NbhBPk
	 Sh1N51avLUCTo4UiBq05DCtb0Br9nl9OppZWqvmgmibLEoeLZhkHtrcKaZ0E2HKqDBwFU
	 kj5aF5udsEZzV0EJpnu1ddu0aOgwXTzYav1HD0KSzAbO3fL5Mfcp090/xX9lcGGyi0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258802;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
	b=A/Js3mypLrarENrh6l/ZoPrwFW/mInfgT5qhZatM8xlt2VBPrnQBY6CYxdrm87e6b+xG
	 mWnSKfZRw6ZZYgygp6V2YLrexSrC7bJpLpS1jMhqIws229/ae7wOKpg9106zhNxeP3y19
	 0xQHU5qTot+Zbsn3aILyCeTE0yn+tWpEx5jqCiH/V3B802+AJUs28N8DIH1PAT57GQpmi
	 q42Ve/FZoYwL8hlchapwwlKkvqbbV2PwgPmQ4UjiB6GDPUAhk8ETGwHblR3/IjY3H+vku
	 L0hgSEX104maxkjGFiyzefVZfY697ZysviFXVyHh3rrs+Fx+oBkUe/RR0yYxHpEG1Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=GCuSSdN8;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32916606A68E
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:33:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32916606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=GCuSSdN8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797258800; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=p8Vw5AHM6MO+fT28kRU79N+BxBqF+BOuJdqVAldC3Bk=;
 b=GCuSSdN85VLhMDg65eNJEay3yfKeSJw9E3pTTGXxW+GK+/bHViabSVO9BUHXLFye2qTsC
 TFLBUouq+z9/V8EpPJRkdtW8bkDWcGOVfZ8ABIDGyk0a0is+0JIWzt6vsPKL4Jrlk6IzUgt
 ylEdJnLjP85kQKcqaouk7ZXYyC9Bd550kGHUIM6AqDf2hOAuvTA+LgNBIujiuEIap+TED+b
 L8QI2IRR1GkzsvRiPiw2xSz7j5TYQ+gktnwy6tah3OaibnnipG+b/noBIlCTuMsi24By3by
 Mp3ubNCAmr0uBDdykFh7ZqKAyHFhp1p8VY5ZzvZoFpyvIVUj5vjpsE+6rObg==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd771-AIkwcC8kKs4-W3WZ;
	Mon, 14 Dec 2026 14:33:12 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.1.y 3/3] usb: usbip: fix OOB read/write in usbip_pad_iso()
Date: Mon, 14 Dec 2026 23:32:32 +0900
Message-ID: <20261214143232.521-4-contact@marulee.dev>
X-Mailer: git-send-email 2.47.1.windows.1
In-Reply-To: <20261214143232.521-1-contact@marulee.dev>
References: <20261214143232.521-1-contact@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sYRO0YmKjX
X-smtpcorp-track: ACIRVW9CQ6at.HB7v2FbIH9lv.P3JBOQyqxW6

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

