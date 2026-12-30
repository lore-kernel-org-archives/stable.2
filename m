Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647155;
	b=goMAtFv/rzMjq60rrHgCLFORiGxOaTpAPlJiJedPaShQylc+kW2iF3iXwx7j2gIARCLS
	 KWFWfrUoRFbKbV4DtvdohAT4YKQAZh7RaO9lAD3wU9iKPT9WF7tcKJao3pRVHmQwnbDCa
	 j4iXVyGwRsQqhwcikiAwLqjD8j37/VAwlAIS3wOev/kpyx5PlVJa3zXDx90KxlBaUMZ4K
	 5+ThPfzXSLOt/ZHS6x5IUHnFNfAql45UzJ/F26+BbXZc8MqQvo43dLg/3zLpBYbHV/nye
	 1H83hHxIuDxFPzSxe6x0q3/RAgy7ypxs2ks//czjdYbd1y3cIVPLxrOJnST/f0yVkIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647155;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=V5/rdAzSiA+Rnby29GBBoOuUYy+mF6g3aqn9xomypzs=;
	b=z9uqHLyuvOaeTtJOOg0qDzIWLNEpm3dJ3WkD9MJPv64OfHoELj4jqCjK+11ZzasSfhsn
	 5nPgnng3HEYgt/ZEmzNadn9C7yLv8WnJ3bIzrRN/z9f6NCgJIxCjBPYd0yDcHdmJNmWbo
	 qjfMQazL/Xp986T+uCvqk95v8111us3iFizc46t4E59qFm41i4Z1XxVX1Vmah0KvyNv1j
	 aEE2C3R+8MeZEK0QV2TmLSjaabmv2jrPkFuJVTt+7kXwbCvskIpyeqttke4mafiGJv+lg
	 PH9p3AsC1fFC5LrK/1b+Lw6j5FcrEoNFaiAOLZP0+KtaWYq0X3cHu9x9RIZGlbtJA+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmVJLlhi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E2A606A684;
	Wed, 30 Dec 2026 16:12:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmVJLlhi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32A1C1F000DC;
	Wed, 30 Dec 2026 16:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647155;
	bh=V5/rdAzSiA+Rnby29GBBoOuUYy+mF6g3aqn9xomypzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EmVJLlhiDS+TT5xkeVSWm4fU1NtjKvUPW6lVE2q+x7PmWJM0LwmWji8a4we5vI090
	 K/ELrJrv5RstWoAogdxxBxKCwtSqYkbO3m90ISnDjRvLlyW7P4970svMY19kjRFBxr
	 KF4dToaq4G0FaKXAjJngq7zdCd+gwpw1jFJHeTeNbcuqbsBNcFNxkskPUF+JmfYGZs
	 HqzzKJ7MWw2sHr1Cm0E6T7eqgIxIWjZA4dnkJPcsEr1mHem2Ziz4EE5CVbeGNBLovI
	 b9w2eIGoL0Jn0yNjK2AXgs37M6mFDsUYx7mA2URRzCRRVOcW3d9j2zcnOb1G9c0dak
	 p+qifEREUKJFw==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: linux-usb@vger.kernel.org,
	Michael Grzeschik <mgr@kernel.org>,
	Jayant Chowdhary <jchowdhary@google.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Frank Li <Frank.Li@nxp.com>,
	Kuen-Han Tsai <khtsai@google.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 4/4] usb: gadget: uvc: drop req_lock around usb_ep_queue()
Date: Wed, 30 Dec 2026 11:12:27 -0500
Message-ID: <20261230161227.2525169-5-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230161227.2525169-1-sashal@kernel.org>
References: <20261230161227.2525169-1-sashal@kernel.org>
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

Starting a stream on a UDC that gives a request back from within
usb_ep_queue() deadlocks the UVCG kthread on video->req_lock, with
interrupts off, and that CPU is lost:

  WARNING: possible recursive locking detected
  UVCG/59 is trying to acquire lock:
  ffff00000400c818 (&video->req_lock){....}-{3:3}, at: uvc_video_complete+0xa0/0x7e4
  but task is already holding lock:
  ffff00000400c818 (&video->req_lock){....}-{3:3}, at: uvcg_video_hw_submit+0xc0/0x25c
  Call trace:
   uvc_video_complete+0xa0/0x7e4
   xudc_done+0x25c/0x280
   xudc_write_fifo+0x1b4/0x22c
   xudc_ep_queue+0x21c/0x248
   usb_ep_queue+0x98/0x20c
   uvcg_video_usb_req_queue+0x150/0x564
   uvcg_video_hw_submit+0x100/0x25c

This is udc-xilinx in a VM, with memory in place of its registers. The
kernel-doc of usb_ep_queue() rules such a completion out, but udc-xilinx,
at91_udc and renesas_usbhs can complete an IN request that fits one packet
inside their queue operation when the endpoint is idle, as it is for the
first request of a stream.

Drop the lock around usb_ep_queue(), as f_hid and u_serial do. The request
can then be given back, and freed, before the call returns, so count and
trace it before the call. The trace event of usb_ep_queue() itself needs
"usb: gadget: udc: fix use-after-free in the usb_ep_queue() trace event".

A request that could not be queued can still be put back on req_free when
the stream has been disabled meanwhile: uvcg_video_disable() waits for the
work before it frees the requests on the lists.

Found with slockdep, a static lock-order checker.

Fixes: 6acba0345b68 ("usb:gadget:uvc Do not use worker thread to pump isoc usb requests")
Cc: stable@vger.kernel.org # 6.18.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/function/uvc_video.c | 33 ++++++++++++++++++-------
 1 file changed, 24 insertions(+), 9 deletions(-)

diff --git a/drivers/usb/gadget/function/uvc_video.c b/drivers/usb/gadget/function/uvc_video.c
index 4c74b2f841af1..6379a0df343c1 100644
--- a/drivers/usb/gadget/function/uvc_video.c
+++ b/drivers/usb/gadget/function/uvc_video.c
@@ -261,6 +261,11 @@ static int uvcg_video_ep_queue(struct uvc_video *video, struct usb_request *req)
 {
 	int ret;
 
+	/* @req can be given back and freed before usb_ep_queue() returns. */
+	atomic_inc(&video->queued);
+
+	trace_uvcg_video_queue(req, atomic_read(&video->queued));
+
 	ret = usb_ep_queue(video->ep, req, GFP_ATOMIC);
 	if (ret < 0) {
 		uvcg_err(&video->uvc->func, "Failed to queue request (%d).\n",
@@ -274,19 +279,19 @@ static int uvcg_video_ep_queue(struct uvc_video *video, struct usb_request *req)
 		}
 	}
 
-	atomic_inc(&video->queued);
-
-	trace_uvcg_video_queue(req, atomic_read(&video->queued));
-
 	return ret;
 }
 
-/* This function must be called with video->req_lock held. */
+/*
+ * This function must be called with video->req_lock held. It drops the lock
+ * while it queues the request to the endpoint.
+ */
 static int uvcg_video_usb_req_queue(struct uvc_video *video,
 	struct usb_request *req, bool queue_to_ep)
 {
 	bool is_bulk = video->max_payload_size;
 	struct list_head *list = NULL;
+	int ret;
 
 	if (!video->is_enabled)
 		return -ENODEV;
@@ -320,7 +325,16 @@ static int uvcg_video_usb_req_queue(struct uvc_video *video,
 			req->no_interrupt = 1;
 		}
 		video->req_int_count++;
-		return uvcg_video_ep_queue(video, req);
+
+		/*
+		 * Some UDCs give a request back from within usb_ep_queue(),
+		 * and uvc_video_complete() takes req_lock.
+		 */
+		spin_unlock(&video->req_lock);
+		ret = uvcg_video_ep_queue(video, req);
+		spin_lock(&video->req_lock);
+
+		return ret;
 	}
 	/*
 	 * If we're not queuing to the ep, for isoc we're queuing
@@ -504,9 +518,10 @@ static void uvcg_video_hw_submit(struct kthread_work *work)
 		ret = uvcg_video_usb_req_queue(video, req, !is_bulk);
 		if (ret < 0) {
 			/*
-			 * Endpoint error, but the stream is still enabled.
-			 * Put request back in req_free for it to be cleaned
-			 * up later.
+			 * Endpoint error. Put request back in req_free for it
+			 * to be cleaned up later. If the stream has been
+			 * disabled meanwhile, uvcg_video_disable() waits for
+			 * this work before it frees the requests.
 			 */
 			list_add_tail(&req->list, &video->req_free);
 			/*
-- 
2.53.0

