Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.83.83
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257619;
	b=5S+9K2OjBuqnZQ0dsYztUU8+2rd9p3XT1rGhsSy2/jP8+flCxtMsDyYsIHEUIbaz9JAw
	 8nDa2WOoHw3cA3zuqzLz8xXrv68yD9L+Lx0LzmnziumEuFufV0zXy5C2kxKpLjZOUBRgq
	 P6wBzA8jaHhPjPto7ewXPGCfWcWZoEhCpFOZn4uKSyhBQR/3XyBB+KxaAdSoWYwcLTI62
	 r5pD88q44tGjx6vGUE9gRi8j5tmtu1+DdRNccJTSsmBAYA7xQvbbOgMPcX3TcJeUhwrwN
	 qxu6G663UQZj8Zhvd2MsC+yPUlDtjV72o+MM17YJ8nX9eTRixVZg5smaMPdD5JbWYPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257619;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track;
	bh=+vdYPqT1pnimTiYLtSgIp0glgsbQbJZNM6w7YaHTgwY=;
	b=42erkOt+euBHORr7CTdatOPYphIFoiNkdMRB4W97AWdgM+x+U0upulrNOm+6AO/dVI/h
	 byQMlVik9l9OWl7PSzd75aJdAgjrROQAfTLunWXc3C49GReOi3oa+5T4N9gTEvZujb/WU
	 z3Goux8NL1LYZUJV+QtDSWAM5qetc2B+RZJIwKrGOzB89ueWksvJf0nZts8J6DxveHgKf
	 MdHo0PpRS2r+czxXH5GKQGr/kAJ+ha3HD7hE+9g8PAOK+LDn3VXf3tCIbCFj48Djzpr8a
	 t/TkgSS7IJLpLDhiTCQB8bsF93ekQwgH7REuYLvwope7ITK0jjG1s2zeGisy/fkWDQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=marulee.dev;
	spf=pass smtp.mailfrom=em1321796.marulee.dev;
	dkim=pass header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=ib9oshhJ;
	arc=none smtp.remote-ip=158.120.83.83
Received: from a4i851.smtp2go.com (a4i851.smtp2go.com [158.120.83.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81E93606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81E93606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=marulee.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1321796.marulee.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=marulee.dev header.i=@marulee.dev header.a=rsa-sha256 header.s=s1321796 header.b=ib9oshhJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=marulee.dev;
 i=@marulee.dev; q=dns/txt; s=s1321796; t=1797257617; h=from : subject
 : to : message-id : date : list-unsubscribe : list-unsubscribe-post;
 bh=+vdYPqT1pnimTiYLtSgIp0glgsbQbJZNM6w7YaHTgwY=;
 b=ib9oshhJRcZp6DTWICIHJdXq2XZFyHHWsqCy0iwNvEd+vNWRiRAAnYJfBkEEyrLHrwWli
 EO1fELxziuqcAI4wJqZqys02si5Dm7ICUQ0Q41LRT3iGo5B4LLVr8/db0DdMpDcZutGPmPe
 p0Q2ray0bXHRaz63GwqaWg5x0kciZs9L7/MqbSJ7MSFNmh8Wb8LtoJcNwS0t9r59Ra0ECwo
 TXfDcSu6V/0OruRj85pRnJyBC338Zjb8TBcOYSTFji3Ad6VwRypqbsNjvxgWnrsQuHUrJyX
 bL1JgByrc9CcSSpEsfqoq/fEkAjenZSg4lF7cvGqclSCU8p4Nee9a8zZ4CEQ==
Received: from [10.158.251.100] (helo=localhost.localdomain)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.3)
	(envelope-from <contact@marulee.dev>)
	id 1xd6nw-FnQW0hPwwWN-avD0;
	Mon, 14 Dec 2026 14:13:29 +0000
From: Yongjin Lee <contact@marulee.dev>
To: stable@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	addcontent08@gmail.com,
	shuah@kernel.org,
	valentina.manea.m@gmail.com,
	i@zenithal.me,
	linux-usb@vger.kernel.org
Subject: [PATCH 6.12.y 2/3] usb: usbip: validate iso frame actual_length in usbip_recv_iso()
Date: Mon, 14 Dec 2026 23:12:11 +0900
Message-ID: <20261214141212.1233-3-contact@marulee.dev>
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
Feedback-ID: 1321796m:1321796ahC1hyf:1321796sGcKfhLVZn
X-smtpcorp-track: LtUGLsmcl5Mh.lWvrB26_dsBe.1cFo7gVjVs3

From: Kelvin Mbogo <addcontent08@gmail.com>

commit 591c1d972d8f19862ecd7279c7ef4df48b0a9b33 upstream.

usbip_recv_iso() sums each frame's actual_length into an int
accumulator without checking the individual values first:

    total_length += urb->iso_frame_desc[i].actual_length;

A malicious server can send actual_length = 0xFFFFFFFC for one frame
and a small value for the other, making the signed sum wrap around to
match urb->actual_length.  The sanity check passes, and usbip_pad_iso()
later computes a negative actualoffset, feeding it to memmove() as a
source pointer - reads before the allocation, leaked to userspace via
USBDEVFS_REAPURB.

Reject any frame whose actual_length exceeds transfer_buffer_length
(one frame can't carry more data than the whole buffer), and widen the
accumulator to u32 so that many moderately-large frames can't wrap it
either.

Signed-off-by: Kelvin Mbogo <addcontent08@gmail.com>
Link: https://patch.msgid.link/20260325103640.8090-2-addcontent08@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Yongjin Lee <contact@marulee.dev>
---
 drivers/usb/usbip/usbip_common.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/usbip/usbip_common.c b/drivers/usb/usbip/usbip_common.c
index 9e878b029..f8d1d1167 100644
--- a/drivers/usb/usbip/usbip_common.c
+++ b/drivers/usb/usbip/usbip_common.c
@@ -677,7 +677,7 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	int size;
 	int i;
 	int ret;
-	int total_length = 0;
+	u32 total_length = 0;
 
 	if (!usb_pipeisoc(urb->pipe))
 		return 0;
@@ -718,14 +718,23 @@ int usbip_recv_iso(struct usbip_device *ud, struct urb *urb)
 	for (i = 0; i < np; i++) {
 		usbip_iso_packet_correct_endian(&iso[i], 0);
 		usbip_pack_iso(&iso[i], &urb->iso_frame_desc[i], 0);
+		if (urb->iso_frame_desc[i].actual_length >
+				(unsigned int)urb->transfer_buffer_length) {
+			dev_err(&urb->dev->dev,
+				"recv iso: frame actual_length %u exceeds buffer %d\n",
+				urb->iso_frame_desc[i].actual_length,
+				urb->transfer_buffer_length);
+			kfree(buff);
+			return -EPROTO;
+		}
 		total_length += urb->iso_frame_desc[i].actual_length;
 	}
 
 	kfree(buff);
 
-	if (total_length != urb->actual_length) {
+	if (total_length != (u32)urb->actual_length) {
 		dev_err(&urb->dev->dev,
-			"total length of iso packets %d not equal to actual length of buffer %d\n",
+			"total length of iso packets %u not equal to actual length of buffer %d\n",
 			total_length, urb->actual_length);
 
 		if (ud->side == USBIP_STUB || ud->side == USBIP_VUDC)
-- 
2.43.0

