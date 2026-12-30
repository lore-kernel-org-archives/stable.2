Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638268;
	b=5fzPItBsxbjAdK8XsZXtEfE1FG/dVoydIoVoIKUHl0O5xoJUwGhpbzfz2bm9BJ1ZUDJs
	 FdB5GP5jdh2Oxf1dPA3V6x466dsZvdlc7H51rDr0mkcVYoRpoetbGV8Y3sofIU3gtHw0d
	 XI4NpZFMhel6rWv97QgFmtb3iF6ec61JAuTiCcbgjcT4JmJUeLT9RyXMkKYWqYxRJUulO
	 vQ/B7wpZHdrVA7szk8OEsteHXzRV5ubsnpXAKbQibEEPolO8aJp6HNKBQ/xeL7tnbs3sX
	 CTotjEUQhmkaDVX2tCar5k+wRnHPBpoh7QcCk0/NJOC6adcaJng+nOxMP7i8j2ngPCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dAZjs+sQcLE00ZXTzysyH9K8dO1AIc1j3y5Vc6ZLZcU=;
	b=Uv244TcF4UHFQyHzOrjOXssKxv5b/KjgtHBbq1YqWfbFAMovq9CLDnf54o2SC/Uezhnv
	 yO/Q8M2+q8ITElsPl6YIz8FbIl5jFgPPJSsiYgEr4+aUosmZNGfI6e5ZR70tQ8RJnRszO
	 Ti4ONAw6/NXg2z2wkt/o1nqacAiQyP4KvbjVCLQgwpY55bttKmhCeg+Kvw3+nmcV5+jkL
	 2FPng2K6bfyJPPhBSBguYBIWqgV1/g60Iv2V9Q7xVCFpFJTVwD7iMs/TP2zrli1aCegn3
	 /l5GyIagydKWbX4K4taOewfuTLREST+de0revYvDjd5KgJlsCSuYYoxScgXvhhu8X/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmzOsz3u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09BE2606A31F;
	Wed, 30 Dec 2026 13:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XmzOsz3u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA9D91F000D9;
	Wed, 30 Dec 2026 13:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638267;
	bh=dAZjs+sQcLE00ZXTzysyH9K8dO1AIc1j3y5Vc6ZLZcU=;
	h=From:To:Cc:Subject:Date;
	b=XmzOsz3uPaRFcsca62ELNmlXv9P3rFmJuyAq1wS00IT7+3FB70oNXvxGmHnsGoZDO
	 Ts04809V+wxvyVeBfsUI9OdLU42mwanbM9Sa+pAaPZ2mM5Y4sho86Q0j+G0rfDEJ7Z
	 h4Sqc6xauTUMm/cTuNoyITJC1Ld0L0WaiCiaa3zhnWMbP/gDP2ADAJmDwKDbj1aBjH
	 te3uNf9d6pJXMEujljp04r2CUJV6HQH3HwG9Y63AjfE63VxNOA5LrGToOEuP6ccMgl
	 Ssu9yov8dX1doIraAghEp3w9Rh79wx9tHy7fLSMynuUrZVcJ/rFJpEFJzgmeh7rOQc
	 9Kc2f/RJR9ZIg==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: udc: add a values argument to the request trace events
Date: Wed, 30 Dec 2026 08:44:24 -0500
Message-ID: <20261230134425.2400344-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The events of the class udc_log_req log the address of a request and
nine of its fields, and take both from the same pointer. That does not
work for a caller whose request may already be freed.

Add an argument for the pointer that the fields are read from. All
callers pass the request itself, so the events log the same as before.

Cc: stable@vger.kernel.org # 6.12.x: 98c8c3afca40: usb: udc: Make tracing aware that usb_ep_alloc_request() can return NULL
Cc: stable@vger.kernel.org # 6.12.x: d987db7e1792: usb: gadget: udc: avoid tracing failed request allocation
Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/core.c  | 10 +++----
 drivers/usb/gadget/udc/trace.h | 52 ++++++++++++++++++++--------------
 2 files changed, 36 insertions(+), 26 deletions(-)

diff --git a/drivers/usb/gadget/udc/core.c b/drivers/usb/gadget/udc/core.c
index e6bf83604e7f1..e6e8583077b29 100644
--- a/drivers/usb/gadget/udc/core.c
+++ b/drivers/usb/gadget/udc/core.c
@@ -201,7 +201,7 @@ struct usb_request *usb_ep_alloc_request(struct usb_ep *ep,
 		return NULL;
 
 	req->ep = ep;
-	trace_usb_ep_alloc_request(ep, req, 0);
+	trace_usb_ep_alloc_request(ep, req, 0, req);
 
 	return req;
 }
@@ -219,7 +219,7 @@ EXPORT_SYMBOL_GPL(usb_ep_alloc_request);
 void usb_ep_free_request(struct usb_ep *ep,
 				       struct usb_request *req)
 {
-	trace_usb_ep_free_request(ep, req, 0);
+	trace_usb_ep_free_request(ep, req, 0, req);
 	ep->ops->free_request(ep, req);
 }
 EXPORT_SYMBOL_GPL(usb_ep_free_request);
@@ -307,7 +307,7 @@ int usb_ep_queue(struct usb_ep *ep,
 	ret = ep->ops->queue(ep, req, gfp_flags);
 
 out:
-	trace_usb_ep_queue(ep, req, ret);
+	trace_usb_ep_queue(ep, req, ret, req);
 
 	return ret;
 }
@@ -335,7 +335,7 @@ int usb_ep_dequeue(struct usb_ep *ep, struct usb_request *req)
 	int ret;
 
 	ret = ep->ops->dequeue(ep, req);
-	trace_usb_ep_dequeue(ep, req, ret);
+	trace_usb_ep_dequeue(ep, req, ret, req);
 
 	return ret;
 }
@@ -1006,7 +1006,7 @@ void usb_gadget_giveback_request(struct usb_ep *ep,
 	if (likely(req->status == 0))
 		usb_led_activity(USB_LED_EVENT_GADGET);
 
-	trace_usb_gadget_giveback_request(ep, req, 0);
+	trace_usb_gadget_giveback_request(ep, req, 0, req);
 
 	req->complete(ep, req);
 }
diff --git a/drivers/usb/gadget/udc/trace.h b/drivers/usb/gadget/udc/trace.h
index 05533eb1bae0c..030bf614fe3f4 100644
--- a/drivers/usb/gadget/udc/trace.h
+++ b/drivers/usb/gadget/udc/trace.h
@@ -220,9 +220,14 @@ DEFINE_EVENT(udc_log_ep, usb_ep_fifo_flush,
 	TP_ARGS(ep, ret)
 );
 
+/*
+ * @req is only logged as an address. The fields come from @vals: the request
+ * itself, or a copy if the request may be gone already.
+ */
 DECLARE_EVENT_CLASS(udc_log_req,
-	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret),
-	TP_ARGS(ep, req, ret),
+	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret,
+		 const struct usb_request *vals),
+	TP_ARGS(ep, req, ret, vals),
 	TP_STRUCT__entry(
 		__string(name, ep->name)
 		__field(unsigned, length)
@@ -239,15 +244,15 @@ DECLARE_EVENT_CLASS(udc_log_req,
 	),
 	TP_fast_assign(
 		__assign_str(name);
-		__entry->length = req ? req->length : 0;
-		__entry->actual = req ? req->actual : 0;
-		__entry->num_sgs = req ? req->num_sgs : 0;
-		__entry->num_mapped_sgs = req ? req->num_mapped_sgs : 0;
-		__entry->stream_id = req ? req->stream_id : 0;
-		__entry->no_interrupt = req ? req->no_interrupt : 0;
-		__entry->zero = req ? req->zero : 0;
-		__entry->short_not_ok = req ? req->short_not_ok : 0;
-		__entry->status = req ? req->status : 0;
+		__entry->length = vals ? vals->length : 0;
+		__entry->actual = vals ? vals->actual : 0;
+		__entry->num_sgs = vals ? vals->num_sgs : 0;
+		__entry->num_mapped_sgs = vals ? vals->num_mapped_sgs : 0;
+		__entry->stream_id = vals ? vals->stream_id : 0;
+		__entry->no_interrupt = vals ? vals->no_interrupt : 0;
+		__entry->zero = vals ? vals->zero : 0;
+		__entry->short_not_ok = vals ? vals->short_not_ok : 0;
+		__entry->status = vals ? vals->status : 0;
 		__entry->ret = ret;
 		__entry->req = req;
 	),
@@ -262,28 +267,33 @@ DECLARE_EVENT_CLASS(udc_log_req,
 );
 
 DEFINE_EVENT(udc_log_req, usb_ep_alloc_request,
-	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret),
-	TP_ARGS(ep, req, ret)
+	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret,
+		 const struct usb_request *vals),
+	TP_ARGS(ep, req, ret, vals)
 );
 
 DEFINE_EVENT(udc_log_req, usb_ep_free_request,
-	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret),
-	TP_ARGS(ep, req, ret)
+	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret,
+		 const struct usb_request *vals),
+	TP_ARGS(ep, req, ret, vals)
 );
 
 DEFINE_EVENT(udc_log_req, usb_ep_queue,
-	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret),
-	TP_ARGS(ep, req, ret)
+	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret,
+		 const struct usb_request *vals),
+	TP_ARGS(ep, req, ret, vals)
 );
 
 DEFINE_EVENT(udc_log_req, usb_ep_dequeue,
-	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret),
-	TP_ARGS(ep, req, ret)
+	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret,
+		 const struct usb_request *vals),
+	TP_ARGS(ep, req, ret, vals)
 );
 
 DEFINE_EVENT(udc_log_req, usb_gadget_giveback_request,
-	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret),
-	TP_ARGS(ep, req, ret)
+	TP_PROTO(struct usb_ep *ep, struct usb_request *req, int ret,
+		 const struct usb_request *vals),
+	TP_ARGS(ep, req, ret, vals)
 );
 
 #endif /* __UDC_TRACE_H */

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

