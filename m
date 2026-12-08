Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772781;
	b=v06+8pOXDwnwCjPw/38a9y9Czmyqu7k2HEmhVz7keXMfPwVRlN57EkTu9H5KfHiivs2m
	 ZEx9UN83dO3MXYeLC83TrR76E1uazJJs/As7vbC2k/TEIEuMna/DKemHl5Efjq7NCs45u
	 dQsdt04o5p90Jz4Ny3dkPeJXT/UKMoRWcrt/HAWhEZv/m42LEqz++hq+ENua2sBpf1mbw
	 Pon1DPNON+8LNcHSQghIgP+fdodfM6TuluLEkMdYL3kcFvm+VneuAmw5la9746fvw8Csn
	 CWUUoeuAIFtexWT7+kZxj7tuu7QZPwGxuYYGOrz2CavHM3gI+ESrp3Z2TM0/yvd2Gvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=py5i6Fdr777LMo80DugjDrDQ/qbWDGqkXJowe2IfSDk=;
	b=WNzLLzDqVJlKYCzCFsy/Zdkyso3P/+fhl7MBWPyM7Z+PZ3s4Lvt3SQBD00J3gUsfV7tv
	 +rNMt91xzntFgIZB3Qv/MDfWeJAf72HxLumGWq6LYwoYYRtq4QCBN8ydK6pVggksYMf16
	 eMyk9Ms9d7gz/liRP7v7+xS69mnR7GoRVfyS4imjKWN05UXmdUs/GWwGK/Xu6GOHEcg6a
	 RrNgTkDxQCXQ3VTZJwamsrZQjoCe4Wb633ZELvbP8T9ovG4fWGpqHDXxBCzVB1xqGm5gK
	 RyJIeoIMVFeH5/jT4WqUTv6p4czw7CCo9uB/+xo5uts8NkhLzPhG9Tlx7VQmgFvHhDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hXNQYxsO;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5131F606A681
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5131F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hXNQYxsO
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386a0f79047so505736eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:33:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772779; x=1797377579; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=py5i6Fdr777LMo80DugjDrDQ/qbWDGqkXJowe2IfSDk=;
        b=hXNQYxsOwW3MTqC+FH1HQNtimL+C/i6sibzf6JZ8GR2niEZQdfUmdRlvtr1+tEjcsN
         n/xYQxF7eoTpPJW+nWlrkZGNKjp5N5f2O6QR5XJQPcXuJzyDSjwsBD7uIlCMmazH7KSy
         wPdU86GbXf0gUZPcI75Qxqw5PA1rENaDw3Yesmp/NkmQKeysZG0yzlJLGyeEKyzs43Yv
         ZYJ+LAv5Nye6axNeAMYRRcraStP/mrVnYOzrSNSiyHLQNfOvP6pJ67xC4ow+P5gsb1k6
         6HqFamxV2LonyRwfVozrajQM2D9IP3hw+VQhFleRF1ixGYm/zOZ/1yyIuBpcLql/VP4f
         UGXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772779; x=1797377579;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=py5i6Fdr777LMo80DugjDrDQ/qbWDGqkXJowe2IfSDk=;
        b=Q5/iKCTdxOv6XfOc5uOE1Xdjlc4UPzVU3EU4jaN5oeXr0pMqZjJzBWkM1WOYaEWrK0
         U6Edt4HngOwtIk1dKP7I4JCdOAm3lqR1SRzuk37J/u0yxPbw5+arJjhMZ4E9md8XLBzo
         bypdDtKPYH6deauRPa3Ba13b5QHblKp0KqKYZYuY6NE7bmMMrKslBZKLLonBcpSFkKXx
         1xVLLLQvt6XzqYryMLoYfH4z4uMQVqWxbnOB6XtKKEf6zlQbIv+HH2JowLGtHKBzRFtZ
         jbrA/8NY0oq8oF5UrtkA9UEwIx0zN/U3VXA+BdS8dhDA/TMN/UtWZOINGDbskbPjdr01
         K9Sg==
X-Forwarded-Encrypted: i=1; AL+hErEEoNs36xyZmSPzbms7DFsUdlvun8kbwWQQfu5OXxdL6+qruoF+Ei0bxwvYBjkQA9TvjY+Emew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZiwErIDZPevsLOVapO8Ut2bda0F8szM9e+ix8Q6ZJOosjd2Bj
	4wnuzlop5djww7i3yWjBEmOc2kGnpnllDuAKewrLklpH2sGQdixBY6TqWTVpKoyFfk9XYWIHCcl
	7TA==
X-Received: from dybvz14.prod.google.com ([2002:a05:7301:7a0e:b0:387:4d44:7a5b])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c39e:b0:386:cffd:bda6
 with SMTP id 5a478bee46e88-389bc4229e1mr935197eec.5.1796772778719; Tue, 08
 Dec 2026 15:32:58 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:53 +0000
In-Reply-To: <20261208233254.1891985-1-elkin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208233254.1891985-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208233254.1891985-2-elkin@google.com>
Subject: [PATCH v2 1/2] media: s2255: validate transfer size, payload, and
 offset in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In read_pipe_completion(), pipe_info->cur_transfer_size is never
updated from purb->actual_length, so short USB bulk transfers leave
save_frame() scanning and copying up to 16384 bytes of stale data.
In save_frame(), marker scanning in S2255_READ_IDLE reads 5 little-endian
32-bit words (up to pdword[4]), but the loop bound only subtracts 12
from cur_transfer_size without first checking that a full header fits.
In addition, skipping by DEF_USB_BLOCK can advance past the buffer,
payloads smaller than PREFIX_SIZE underflow vc->pkt_size - PREFIX_SIZE,
and frame offsets past cur_transfer_size underflow copy_size.

Define S2255_MARKER_HDR_SIZE (5 * sizeof(__le32)), record
purb->actual_length (bounded by max_transfer_size) in
pipe_info->cur_transfer_size on completion while submitting URBs with
max_transfer_size, require cur_transfer_size >= S2255_MARKER_HDR_SIZE,
bound the loop by cur_transfer_size - S2255_MARKER_HDR_SIZE, cap
DEF_USB_BLOCK skips against remaining bytes, reject payloads smaller
than PREFIX_SIZE, and validate offset and frm->lpvbits before
transitioning frm->state to S2255_READ_FRAME.

Fixes: 38f993ad8b1f ("V4L/DVB (8125): This driver adds support for the Sensoray 2255 devices.")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/usb/s2255/s2255drv.c | 58 +++++++++++++++++++++---------
 1 file changed, 41 insertions(+), 17 deletions(-)

diff --git a/drivers/media/usb/s2255/s2255drv.c b/drivers/media/usb/s2255/s2255drv.c
index ba717cdf31ad..9efe368b7015 100644
--- a/drivers/media/usb/s2255/s2255drv.c
+++ b/drivers/media/usb/s2255/s2255drv.c
@@ -62,6 +62,11 @@
 #define S2255_VIDSTATUS_TIMEOUT 350
 #define S2255_MARKER_FRAME	cpu_to_le32(0x2255DA4AL)
 #define S2255_MARKER_RESPONSE	cpu_to_le32(0x2255ACACL)
+/*
+ * Marker header parsed by save_frame(): 5 little-endian 32-bit words
+ * (marker, channel, response/field, payload/vidstatus, jpg_size).
+ */
+#define S2255_MARKER_HDR_SIZE	(5 * sizeof(__le32))
 #define S2255_RESPONSE_SETMODE  cpu_to_le32(0x01)
 #define S2255_RESPONSE_FW       cpu_to_le32(0x10)
 #define S2255_RESPONSE_STATUS   cpu_to_le32(0x20)
@@ -1714,17 +1719,22 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 	idx = vc->cur_frame;
 	frm = &vc->buffer.frame[idx];
 	if (frm->state == S2255_READ_IDLE) {
-		int jj;
+		u32 jj, max_jj;
 		unsigned int cc;
 		__le32 *pdword; /*data from dsp is little endian */
-		int payload;
+		u32 payload;
+
+		if (pipe_info->cur_transfer_size < S2255_MARKER_HDR_SIZE)
+			return -EINVAL;
+
+		max_jj = pipe_info->cur_transfer_size - S2255_MARKER_HDR_SIZE;
 		/* search for marker codes */
-		pdata = (unsigned char *)pipe_info->transfer_buffer;
+		pdata = pipe_info->transfer_buffer;
 		pdword = (__le32 *)pdata;
-		for (jj = 0; jj < (pipe_info->cur_transfer_size - 12); jj++) {
+		for (jj = 0; jj <= max_jj; jj++) {
 			switch (*pdword) {
 			case S2255_MARKER_FRAME:
-				dprintk(dev, 4, "marker @ offset: %d [%x %x]\n",
+				dprintk(dev, 4, "marker @ offset: %u [%x %x]\n",
 					jj, pdata[0], pdata[1]);
 				offset = jj + PREFIX_SIZE;
 				bframe = 1;
@@ -1737,8 +1747,9 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 				/* reverse it */
 				dev->cc = G_chnmap[cc];
 				vc = &dev->vc[dev->cc];
-				payload =  le32_to_cpu(pdword[3]);
-				if (payload > vc->req_image_size) {
+				payload = le32_to_cpu(pdword[3]);
+				if (payload < PREFIX_SIZE ||
+				    payload > vc->req_image_size) {
 					vc->bad_payload++;
 					/* discard the bad frame */
 					return -EINVAL;
@@ -1747,9 +1758,11 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 				vc->jpg_size = le32_to_cpu(pdword[4]);
 				break;
 			case S2255_MARKER_RESPONSE:
-
-				pdata += DEF_USB_BLOCK;
-				jj += DEF_USB_BLOCK;
+				if (max_jj - jj < DEF_USB_BLOCK)
+					jj = max_jj;
+				else
+					jj += DEF_USB_BLOCK;
+				pdata = pipe_info->transfer_buffer + jj;
 				if (le32_to_cpu(pdword[1]) >= MAX_CHANNELS)
 					break;
 				cc = G_chnmap[le32_to_cpu(pdword[1])];
@@ -1806,20 +1819,28 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 		return -EINVAL;
 	}
 
-	if (frm->state == S2255_READ_IDLE) {
-		frm->state = S2255_READ_FRAME;
+	if (offset > pipe_info->cur_transfer_size) {
+		frm->state = S2255_READ_IDLE;
 		frm->cur_size = 0;
+		return -EINVAL;
 	}
 
-	/* skip the marker 512 bytes (and offset if out of sync) */
-	psrc = (u8 *)pipe_info->transfer_buffer + offset;
-
 	if (!frm->lpvbits) {
 		dprintk(dev, 1, "s2255 frame buffer == NULL.%p %p %d %d",
 			frm, dev, dev->cc, idx);
+		frm->state = S2255_READ_IDLE;
+		frm->cur_size = 0;
 		return -ENOMEM;
 	}
 
+	if (frm->state == S2255_READ_IDLE) {
+		frm->state = S2255_READ_FRAME;
+		frm->cur_size = 0;
+	}
+
+	/* skip the marker 512 bytes (and offset if out of sync) */
+	psrc = pipe_info->transfer_buffer + offset;
+
 	pdest = frm->lpvbits + frm->cur_size;
 
 	copy_size = (pipe_info->cur_transfer_size - offset);
@@ -2072,6 +2093,9 @@ static void read_pipe_completion(struct urb *purb)
 	}
 
 	if (status == 0) {
+		pipe_info->cur_transfer_size =
+			min_t(u32, purb->actual_length,
+			      pipe_info->max_transfer_size);
 		s2255_read_video_callback(dev, pipe_info);
 	} else {
 		pipe_info->err_count++;
@@ -2083,7 +2107,7 @@ static void read_pipe_completion(struct urb *purb)
 	usb_fill_bulk_urb(pipe_info->stream_urb, dev->udev,
 			  pipe,
 			  pipe_info->transfer_buffer,
-			  pipe_info->cur_transfer_size,
+			  pipe_info->max_transfer_size,
 			  read_pipe_completion, pipe_info);
 
 	if (pipe_info->state != 0) {
@@ -2111,7 +2135,7 @@ static int s2255_start_readpipe(struct s2255_dev *dev)
 	usb_fill_bulk_urb(pipe_info->stream_urb, dev->udev,
 			  pipe,
 			  pipe_info->transfer_buffer,
-			  pipe_info->cur_transfer_size,
+			  pipe_info->max_transfer_size,
 			  read_pipe_completion, pipe_info);
 	retval = usb_submit_urb(pipe_info->stream_urb, GFP_KERNEL);
 	if (retval) {
-- 
2.56.1.987.g2ec0ab4260-goog

