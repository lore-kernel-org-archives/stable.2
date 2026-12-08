Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796772782;
	b=M5O3lNd3N2s4wsdC6yjdMUvb3XzTbeIfiVvgS45MSERaUzKxCG29De4w4L/lqU15ptcM
	 /Q+fzFbMjdV8xFG/Jjo81yP3TWlI6zRis/0WUVhpHdGcLynM6+H5t6YJt8qiCtqLtMEgF
	 rEJByHUH5TmtjJjMCk+ZpohEmshRYBMVASFAjo5WpH+6WzV9waGj5zPxtczyjJR/hkTnK
	 j2Dh3SEo5GwZ4XlYagiUDZzVxyWhAPxB2iBQghGeRjGsnSyNB/YXR7XmVK1pwVQsaScWu
	 9/tmQCn411Et07cmcffdTROuREMYTinNWgD8KHV+41OuWdVV8VcDzYGn3yecJjpDReA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796772782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
	b=sulxx1PFXXHgeWRUXo5A56KBKBIsnTH1TsDvlbSdz9VS3T/4DzmN1fjwYQgeaH2KAgbh
	 thO0XT4W1Adez09TmjDWrWJpkj4qEe96bhqM9VqIYUHxPHxrfuu234zSTtihNVOUpngew
	 79S06q4ZM6UFUeK8e8cuo+df6DF1jaesIEbk04+0IQyNyH6ErtsUwcUDqe8gq1Mwh7cN4
	 8r6m8jvEnNc/g7BUzpmJqYWjGjg6m6U1zdKQwxzTVAHDbMUQ/9wxUaNU/xOmJGgD9j+l/
	 hPbwb4thJTgkaaf93PNqMP1xl9yP97MPYHd+Yu8f/6yx5MuR73LD1JX5bEUiKhQ7bLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxMzJqHA;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB018606A684
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB018606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VxMzJqHA
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387568f8f14so429803eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:33:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796772781; x=1797377581; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
        b=VxMzJqHA1t7V1ADC9ciRkiTtTdiY+NUjPOQwW8FkHKY5YzFdL/pvYmF0JGTzKDjftM
         mtT1JYapy1oZRbc95XVa0hAGF/5DyQBzlEDHMBUL5Oi1jUxN3dg3F8ukv5855zRafoo4
         JaWBVeO7jtIe/fsFPOWjVt0feGp7JaVsENFgoWqF9sR/YaszyLZHUvr4YU4nUnozAL60
         NOTOJ6j16zbd4bIch+RsG6dk9JiMhv4QhIZg8cwPbOwJkMjXZCXFrjO15dGcS63rHuFd
         GhLMRAhJUUyCr5H/phn9Sm10lFMocncA4jem4W3n1IEyM8Y7+xMOdUMNi4GEcg21CpvL
         YDeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796772781; x=1797377581;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOoFFqplCn+AOl5faTm6wrYxeHYdIaqM3pY9kS/jMFE=;
        b=Yo2T3xuiPg4chtQLZnJrumKXSGTD7nKqggY+C1RALzw3/nADhF0dQDD/mRxJmsPYfd
         d1UTU4pAUFE0n7sEa7p79ag+l2DN2FUYmAu22uWD3HAfzU66/AxmIZ/RJEHBKVqnRrOz
         ulg4dBA9Id2AXp5QAunyHXHX/4o/Q5esGZQzBKtnCdrZx2CyacrhP1U9QFIW0wVt8nxy
         PykGobeGlg+4cEuo3ZaQOiOTYzl84JssJzBGgsTjTZnrCzUqVSBDvk7Ehway1xoRlmBw
         rOziBYCnzDQi9KI+A+yZsc35kYOalnRxfxVLXhyFEALiO0SDf5Ph/Od8fgvA+/6llkQK
         bNdg==
X-Forwarded-Encrypted: i=1; AL+hErEyymY+/x+QMRmhljQzrt6xL7UR88KlKqfIFj1VDRgGwZF4xL4KI97jJMyU+7db15w1hbdbxRc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZON5eDHlgcFxsAXay10JvGzZk1kkz+Id47YgNZl8aHxpm99XK
	pQuIegHXTbiWfsVy2h3akUiNKsCfTjM2DAWxnXrufZA0ZRDjnK8isWQNXTTGWY0k+WcaqXlCxM1
	bkw==
X-Received: from dybmn5.prod.google.com ([2002:a05:7300:d205:b0:387:484b:dc7d])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ea16:b0:386:5adb:ac29
 with SMTP id 5a478bee46e88-389bc360596mr934074eec.7.1796772780637; Tue, 08
 Dec 2026 15:33:00 -0800 (PST)
Date: Tue,  8 Dec 2026 23:32:54 +0000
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
Message-ID: <20261208233254.1891985-3-elkin@google.com>
Subject: [PATCH v2 2/2] media: s2255: advance marker pointer and use unaligned
 reads in save_frame
From: Elkin Cruz <elkin@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, irogers@google.com, Elkin Cruz <elkin@google.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In save_frame(), pdword was initialized once from transfer_buffer before
the marker-search loop and never updated as jj incremented, repeatedly
inspecting offset 0 instead of scanning through the transfer buffer.

Derive pdata from pipe_info->transfer_buffer + jj on each iteration and
read the 32-bit little-endian marker and header fields via get_unaligned()
and get_unaligned_le32() since jj advances one byte at a time.

Fixes: 3fa0060526ea ("V4L/DVB: s2255drv: fixes for big endian arch")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/media/usb/s2255/s2255drv.c | 32 ++++++++++++++++--------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/media/usb/s2255/s2255drv.c b/drivers/media/usb/s2255/s2255drv.c
index 9efe368b7015..f191cf35d66f 100644
--- a/drivers/media/usb/s2255/s2255drv.c
+++ b/drivers/media/usb/s2255/s2255drv.c
@@ -31,6 +31,7 @@
 #include <linux/videodev2.h>
 #include <linux/mm.h>
 #include <linux/vmalloc.h>
+#include <linux/unaligned.h>
 #include <linux/usb.h>
 #include <media/videobuf2-v4l2.h>
 #include <media/videobuf2-vmalloc.h>
@@ -1721,7 +1722,6 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 	if (frm->state == S2255_READ_IDLE) {
 		u32 jj, max_jj;
 		unsigned int cc;
-		__le32 *pdword; /*data from dsp is little endian */
 		u32 payload;
 
 		if (pipe_info->cur_transfer_size < S2255_MARKER_HDR_SIZE)
@@ -1729,16 +1729,18 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 
 		max_jj = pipe_info->cur_transfer_size - S2255_MARKER_HDR_SIZE;
 		/* search for marker codes */
-		pdata = pipe_info->transfer_buffer;
-		pdword = (__le32 *)pdata;
 		for (jj = 0; jj <= max_jj; jj++) {
-			switch (*pdword) {
+			__le32 marker, resp;
+
+			pdata = pipe_info->transfer_buffer + jj;
+			marker = get_unaligned((__le32 *)pdata);
+			switch (marker) {
 			case S2255_MARKER_FRAME:
 				dprintk(dev, 4, "marker @ offset: %u [%x %x]\n",
 					jj, pdata[0], pdata[1]);
 				offset = jj + PREFIX_SIZE;
 				bframe = 1;
-				cc = le32_to_cpu(pdword[1]);
+				cc = get_unaligned_le32(pdata + 4);
 				if (cc >= MAX_CHANNELS) {
 					dprintk(dev, 0,
 						"bad channel\n");
@@ -1747,7 +1749,7 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 				/* reverse it */
 				dev->cc = G_chnmap[cc];
 				vc = &dev->vc[dev->cc];
-				payload = le32_to_cpu(pdword[3]);
+				payload = get_unaligned_le32(pdata + 12);
 				if (payload < PREFIX_SIZE ||
 				    payload > vc->req_image_size) {
 					vc->bad_payload++;
@@ -1755,21 +1757,22 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 					return -EINVAL;
 				}
 				vc->pkt_size = payload;
-				vc->jpg_size = le32_to_cpu(pdword[4]);
+				vc->jpg_size = get_unaligned_le32(pdata + 16);
 				break;
 			case S2255_MARKER_RESPONSE:
 				if (max_jj - jj < DEF_USB_BLOCK)
 					jj = max_jj;
 				else
 					jj += DEF_USB_BLOCK;
-				pdata = pipe_info->transfer_buffer + jj;
-				if (le32_to_cpu(pdword[1]) >= MAX_CHANNELS)
+				cc = get_unaligned_le32(pdata + 4);
+				if (cc >= MAX_CHANNELS)
 					break;
-				cc = G_chnmap[le32_to_cpu(pdword[1])];
+				cc = G_chnmap[cc];
 				if (cc >= MAX_CHANNELS)
 					break;
 				vc = &dev->vc[cc];
-				switch (pdword[2]) {
+				resp = get_unaligned((__le32 *)(pdata + 8));
+				switch (resp) {
 				case S2255_RESPONSE_SETMODE:
 					/* check if channel valid */
 					/* set mode ready */
@@ -1788,19 +1791,18 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
 					wake_up(&dev->fw_data->wait_fw);
 					break;
 				case S2255_RESPONSE_STATUS:
-					vc->vidstatus = le32_to_cpu(pdword[3]);
+					vc->vidstatus =
+						get_unaligned_le32(pdata + 12);
 					vc->vidstatus_ready = 1;
 					wake_up(&vc->wait_vidstatus);
 					dprintk(dev, 5, "vstat %x chan %d\n",
-						le32_to_cpu(pdword[3]), cc);
+						vc->vidstatus, cc);
 					break;
 				default:
 					pr_info("s2255 unknown resp\n");
 				}
-				pdata++;
 				break;
 			default:
-				pdata++;
 				break;
 			}
 			if (bframe)
-- 
2.56.1.987.g2ec0ab4260-goog

