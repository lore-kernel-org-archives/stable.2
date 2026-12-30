Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798638268;
	b=DJN9dtWIf8wJsbVMHTOpfH2YAXUMNDQL0n4u0rXO+Iu5PN/ZwfYvsKR//nJ2YX6EN6d4
	 JTtl5CLK316G6MEpZqF1gu0xXOIoWH23k8xAmH25Tsd+aS+lordeOnurxonkUND958qbo
	 w5IaJ+JEMJNhXgoVUA3J2dVKo4L99F2w3xhFJLzKb6Pmx+hvb084iSjQ9EK07wshSaFWL
	 YpFqPJ3p0uXUqTpB7IE1mw94+ADFnDq+A6qbkrCfum79noYAlyUAxopKu9i2ySIphRson
	 Z1e8HqPZxlrehwvaEnWJhj+ssW/e05CJWznfbPPmk8/L18BPhofErAhqcXm5I3DGeYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798638268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6TuleNOQaz0rw9ZI9pyGPISp+LeCCCUaxfv4ezvZzSA=;
	b=AoqNtEhWtj9qIgZ1VT1zoS0kZQjNVLvvIUVXR6t2ABB8lgPJhH/sqwCTEdhKMp7RggQg
	 fttXlswmh27VteNA0Uqnl+fMwW+3xyXIIFQ+bEa5spGfuy42U0ZieM9SBenIP+9F6Xl5S
	 tSntJI9useFWpQkUq6kKM7Xs52JhOYQOS3FyD5eLii2Z10GfzQQYsZCOY3sKoPYxMQkCQ
	 H6bIHX/wcshxUIw/Pc9z2Vn9VVU+571wqeiNlvNZTiy5y8gqPdZekigafOmAuJgP1AeLt
	 BL3hsbFgitXIFQKd4LlWkuAXHqAKsRjFdkXHKiupDoOayNmm7I/eaAD87dE9oLiTQlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cf+Pfj88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D577F606A689;
	Wed, 30 Dec 2026 13:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cf+Pfj88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4D1A1F000DA;
	Wed, 30 Dec 2026 13:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798638268;
	bh=6TuleNOQaz0rw9ZI9pyGPISp+LeCCCUaxfv4ezvZzSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cf+Pfj88o6PAe60MQchHCykSWGqNBVq8QalMM9mri9E4URrFPN+PJj/sgOsRbLLyy
	 AAgZ2zhSwIJ3YU6mTG3CoQrjQcoCAidIy2heegbwnr4t9/pwqbwmJFBj5C2F/4pbCE
	 z6k0g+zGpnvZGgeYdQGaJmD5N1NbJY/B12c8u/u1ICOYHcBlcZWLwkRvNODI08jg4j
	 hPpQl0rtFsKG5WdsguMDRRWtI7VIeHQ8ec+80ww2mWQhvYmoQM3DJbsfq5Gdh/5Ldi
	 Sa7I/6uU8h6eMkMLeM1xaR2E/L5NUx/pCOYe8QhdeCxhBMRWByjR6pwk7xAXmgaPpO
	 fOan7yFooKXZw==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: linux-usb@vger.kernel.org,
	Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: udc: fix use-after-free in the usb_ep_queue() trace event
Date: Wed, 30 Dec 2026 08:44:25 -0500
Message-ID: <20261230134425.2400344-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230134425.2400344-1-sashal@kernel.org>
References: <20261230134425.2400344-1-sashal@kernel.org>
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

usb_ep_queue() reads the request for its trace event after the UDC's
->queue() has returned. The request can have completed by then, and some
completion handlers free it, for example those of gadgetfs AIO and f_eem.
With the event gadget:usb_ep_queue enabled, AIO writes to a gadgetfs
endpoint on dummy_hcd give:

  BUG: KASAN: slab-use-after-free in trace_event_raw_event_udc_log_req+0x420/0x5a0
  Read of size 4 at addr ff1100011278ed20 by task python3/415
  Call Trace:
   trace_event_raw_event_udc_log_req+0x420/0x5a0
   usb_ep_queue+0x1fe/0x220
   ep_aio+0x34e/0x6b0
   ep_write_iter+0x29a/0x490
   aio_write+0x40d/0x5c0
  [...]
  Freed by task 0:
   kfree+0x165/0x500
   ep_aio_complete+0x389/0x4f0
   dummy_timer+0x1cc7/0x3e30

Here the timer of dummy_hcd completed the request. gadgetfs can hit this
since commit 4ea75eeaf4e5 ("USB: gadgetfs: Fix races and locking in
asynchronous I/O"), which stopped holding dev->lock across the call. f_eem
can hit it without that commit.

If the event is enabled, copy the request before it is queued and log the
copy. The event then shows the request as it was submitted: status and
actual can be left over from its last use, and num_mapped_sgs is from
before the UDC maps the request. The event of
usb_gadget_giveback_request() has the final status and actual.

usb_ep_dequeue() also logs after the UDC's operation. I found no
completion handler that frees the request there, except that of gadgetfs
AIO before the commit above. A copy made before the call would read the
request while the UDC can still write to it, and would not show that it
was cancelled, so leave it as it is.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 5e42d710a108 ("usb: gadget: add tracepoints to the gadget API")
Cc: stable@vger.kernel.org # 6.12.x
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/gadget/udc/core.c | 47 ++++++++++++++++++++++++-----------
 1 file changed, 33 insertions(+), 14 deletions(-)

diff --git a/drivers/usb/gadget/udc/core.c b/drivers/usb/gadget/udc/core.c
index e6e8583077b29..7e93b3947268f 100644
--- a/drivers/usb/gadget/udc/core.c
+++ b/drivers/usb/gadget/udc/core.c
@@ -224,6 +224,36 @@ void usb_ep_free_request(struct usb_ep *ep,
 }
 EXPORT_SYMBOL_GPL(usb_ep_free_request);
 
+static int __usb_ep_queue(struct usb_ep *ep, struct usb_request *req,
+			  gfp_t gfp_flags)
+{
+	if (!ep->enabled && ep->address) {
+		pr_debug("USB gadget: queue request to disabled ep 0x%x (%s)\n",
+			 ep->address, ep->name);
+		return -ESHUTDOWN;
+	}
+
+	return ep->ops->queue(ep, req, gfp_flags);
+}
+
+/*
+ * The completion handler can free the request before the trace event reads it,
+ * so log a copy. This is a separate function to keep the copy off the stack
+ * when the event is disabled.
+ */
+static noinline int usb_ep_queue_traced(struct usb_ep *ep,
+					struct usb_request *req,
+					gfp_t gfp_flags)
+{
+	struct usb_request copy = *req;
+	int ret;
+
+	ret = __usb_ep_queue(ep, req, gfp_flags);
+	trace_usb_ep_queue(ep, req, ret, &copy);
+
+	return ret;
+}
+
 /**
  * usb_ep_queue - queues (submits) an I/O request to an endpoint.
  * @ep:the endpoint associated with the request
@@ -295,21 +325,10 @@ EXPORT_SYMBOL_GPL(usb_ep_free_request);
 int usb_ep_queue(struct usb_ep *ep,
 			       struct usb_request *req, gfp_t gfp_flags)
 {
-	int ret = 0;
+	if (trace_usb_ep_queue_enabled() && req)
+		return usb_ep_queue_traced(ep, req, gfp_flags);
 
-	if (!ep->enabled && ep->address) {
-		pr_debug("USB gadget: queue request to disabled ep 0x%x (%s)\n",
-				 ep->address, ep->name);
-		ret = -ESHUTDOWN;
-		goto out;
-	}
-
-	ret = ep->ops->queue(ep, req, gfp_flags);
-
-out:
-	trace_usb_ep_queue(ep, req, ret, req);
-
-	return ret;
+	return __usb_ep_queue(ep, req, gfp_flags);
 }
 EXPORT_SYMBOL_GPL(usb_ep_queue);
 
-- 
2.53.0

