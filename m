Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647154;
	b=27jTPZs6e5IUSRy4CenGa9r4dIMDLlqRiYXAOVY+Hd/g06iMdK26C1Ek6tNAdrvbEUuE
	 Enepp8haUxIJ2fKMDk0IXYaFvobunZiiJ8AcJyvheiK5SS+Qn3RyuNrJmdEhb7P8wCir4
	 tN59wbnjjcR28FYJFdQ1Dq6C1Wi4tNSqIGtH2Xiw1eObpgZgEBgJVFZMxZMQiu/S8W1DH
	 l8N6syTg6YUbjn5G5fkaPns1aeta7nN+5KvHdX/iZXojJYM6It1MfIxVV+jJJxek40TeS
	 dmwolP9fydoCbroqGtBPyTXEWsXBYhrwD+bTG+5347e5oWtA3A+sNWKQXJi9dujFp3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BIfRx7kfcrl7QakqEEXr7ihwDbEI7XaUS3iOcJMhQ9U=;
	b=4qJhGJ92TrYhrvF5m6Pt5e9G5Tu48jzsQ17tsRnrkRGg+aP9CE89izfjhohPkONBMau8
	 P1t/o3ZQyshBGRIV7+D3ba7pp01sCoMdR1y82AdkaxIRBFjo+6QxsaZvgP+geOBKK8Qos
	 7S1M21SMqmFs/CxuY1cWG8pQ5vSG2cDoQEyY17TC9ncsUmHPqdvClrU1plcXaT3oqfX+v
	 2w2MWvNZJStBzInf4D0c4PGhmIzZzT7dWkZ7klpGbiz9hkUg0IHO2Mdii+6SAgRQ/jheP
	 xlzjZG/YYI0Zfbi6P9CNCLC+ddhAXODTZfFf/Ulr3GjZpn22TFjsOw88DsU0BkmUGbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW+ahhHO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5753B606A31F;
	Wed, 30 Dec 2026 16:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XW+ahhHO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C242F1F000D9;
	Wed, 30 Dec 2026 16:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647153;
	bh=BIfRx7kfcrl7QakqEEXr7ihwDbEI7XaUS3iOcJMhQ9U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XW+ahhHOk88FHNVhltgCbSMkBo1XZyC1cQq3wIiqs55WLSUAAFtTeTNpmZuv5AXFj
	 nDdZ9yeXp6JBte1oHmZQtTXAfpASzdT/3m0Mc+tOT33FXRjX2jigd8+uoZsnO1exCB
	 xGetJ/CzTDy4nJqZxZxBcUCH0f12/pQQryAfiFtSt9R7rJYpLs45WGUEJP6d0D9rBK
	 Hgbx5Ba7Q88azTvgDIlr9AytBuNUNl0CxxwCSTgewUsA6rraJGYh7gwoUsEk0+tlJU
	 gencTC13knyLBaOpWTdZSYgWaQBP+bSvH+pGm/xLxpGCKnLvw6GfH46Wy+RIrrkhoo
	 OMARBCY2BccDw==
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
Subject: [PATCH 3/4] usb: dwc3: gadget: fix the return value when an isoc start fails
Date: Wed, 30 Dec 2026 11:12:26 -0500
Message-ID: <20261230161227.2525169-4-sashal@kernel.org>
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

When usb_ep_queue() starts an isochronous transfer, it returns the error
of __dwc3_gadget_start_isoc(). But dwc3 has taken the request by then. It
is still on a list of the endpoint or, if the Start Transfer command
failed, it may have been given back already, with -ECONNRESET.

The error tells the function driver that the request was not queued. It
then frees a request or a buffer that dwc3 still has, or handles a request
twice. With failures of the DMA mapping injected, a UVC stream ends with

  BUG: KASAN: slab-use-after-free in dwc3_gadget_giveback+0x3ca/0x5d0
  Call Trace:
   dwc3_gadget_giveback
   dwc3_remove_requests
   __dwc3_gadget_ep_disable
   dwc3_gadget_ep_disable
   usb_ep_disable
   uvc_function_setup_continue
   uvc_v4l2_streamoff

Once the UVC function no longer holds req_lock around usb_ep_queue(), both
its completion and its error path would add a request to req_free that was
given back with an error returned.

Return 0, as for the other endpoint types. Still report a failed DMA
mapping, as a synchronous FunctionFS write would otherwise wait for a
request that nothing starts, but take the request off the list then. It is
still there: the requests are mapped in order, this one is the last, and
nothing is given back when a mapping fails.

Found while analysing a report from slockdep, a static lock-order checker.

Fixes: 8d99087c2db8 ("usb: dwc3: gadget: Properly handle failed kick_transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/dwc3/gadget.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/dwc3/gadget.c b/drivers/usb/dwc3/gadget.c
index 9164698fffd8a..d82d7d2103c7f 100644
--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -2071,8 +2071,21 @@ static int __dwc3_gadget_ep_queue(struct dwc3_ep *dep, struct dwc3_request *req)
 	 */
 	if (usb_endpoint_xfer_isoc(dep->endpoint.desc)) {
 		if (!(dep->flags & DWC3_EP_TRANSFER_STARTED)) {
+			int ret = 0;
+
 			if ((dep->flags & DWC3_EP_PENDING_REQUEST))
-				return __dwc3_gadget_start_isoc(dep);
+				ret = __dwc3_gadget_start_isoc(dep);
+
+			/*
+			 * dwc3 has taken @req, and may have given it back if
+			 * the start failed. After a failed DMA mapping it is
+			 * still pending: take it back and report the error.
+			 */
+			if (ret == -EFAULT) {
+				dwc3_gadget_del_and_unmap_request(dep, req, ret);
+				req->status = DWC3_REQUEST_STATUS_COMPLETED;
+				return ret;
+			}
 
 			return 0;
 		}
-- 
2.53.0

