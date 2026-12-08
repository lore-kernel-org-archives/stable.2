Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796771871;
	b=42F/aR9fdDND1m4PsJieFOAAoHayvQkMPRSbtRV0lvj0q4dCUJBavRa4xuXQjP0YeXEI
	 26bTtW9U2ugn032tG57puvB3S9+bIHSGFJjERdF5cUIPlnarGQoAttw99UXf0tAUBP0kW
	 v0nzJ84qBJufhzKJJ8iVd5HI6AXu4qGxPXAL9NbXDFXu9rZAIJW+USxiNNmMWv5OC7vSe
	 PqO4aDG1vnj2SObtboCcvQyLfegU2XANIvFxBgzzsadFiMCKDlEYVXQEXI5sQYnk5qF0q
	 e7TPLx86X8z8TB5vo4jDSL0obdkyoaw00J/rPqJHT7KjxTe+wZKyh6xpahkvVsBtOOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796771871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
	b=hZk1QdKuA781lfZeD6Ycs55fjfhmjmWdrKUehTFotmbIRU8AGhX7jlwUaNViC3euPGMf
	 /Oaq1XnmsQrv+CO2UjHfQBfQxyKNysqqI3FKfR8fdrqdlZckpLIcfMdlTWoQdYI67VPec
	 exiRrkgrDMGcmm6skX3pdkgPnuoaCH7bPFujsGG3OUhAVWddkN0MpOSqrVJl9R+lF2zgw
	 Qv5ZuPF8baF9JqCMDq6zpIYjI2KU+a8qZPKAs3LWXLrbcd2sl25WG0dqlqqytAUVBEak1
	 fBhaAs1T9HKrpB6q/x8c+JRYORVNkBmK8YSWTI2ZUYplt1KuNix2KuqlyW1l82bm9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OhT+HQFg;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36EF6606A681
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36EF6606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=OhT+HQFg
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so409991eec.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:17:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796771869; x=1797376669; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
        b=OhT+HQFgqkkQ2eQfAQtp01eWpNj9gauRq+MOO4qknTIgR66EtFdYpB+I9TQ3rxUqJK
         MEYhJY9RO1GChI/h4/RKcslDdD5PKlA8ZWpDXJ/POs9cwTUNarYeAbqZlX7OEdazUVS3
         p7KXEZGOe3QX3YRjiKp3NRatUo20Rh6ICLv1ceGAxXdDzFBrqvAZwi1xQKBNMOV1utKm
         SEe/yFwi/X7NkGZU5Y8vrscVURFEDl/Cgvffh0ZqU/ORo0W7387d9o0qUsRv+IMUs5Yf
         P/8ZeMSQhEQemyEghSlHuLl8OpZZ4vXp6giUV82f9Qlme0iVDeJXOOhjpChKFoeFXrN5
         YDug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771869; x=1797376669;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oCFfKz5RjNx5xr5s56tWH+H4WQHmyVr4I3ScEYolLNQ=;
        b=hDDIJhfs/yLlp09rlQJRr/qjByPhq65of5/XZQz50JHqlBiYqozpM9SOgba5BzwTyq
         0T1dpXiks9p9xuT9fsmB8LtUxbiDdme6fqTJ01EM2Cwt1y0nkozfGsIdkERyaeZq6kbV
         MbLz8S5D1+l3NG73CwA75xL6rDBQQrLJhx5NQUaIIob8j6KMPjVKZN5SfDUaiPImwsh+
         HBtnq6Y0Md5+gJSz7hYrwkHsedNDpU0XyaCz4afxQ01wcRlclJGu/YXCx7RMtUkPjgmH
         46qGF8PdoNToufEmmGq4X1PjBFvYr7gfhc/5HS3KFgSMBGlC+yWF4qjP6jjJtmbZ3jDF
         rQqw==
X-Forwarded-Encrypted: i=1; AL+hErH24Orz4teJAgCvhzpg8wPSFPNeiJq/ePtTAuuv/udL3WaYI1yQNUUriT/VpPsEngORFVy/KIs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWnjZNAj3LYZaZY87BtpjvUnKI0Exm1gKGmXtU5PJ0H8ZX4YEa
	z/X0JsZXBaRb3p/Hd0W4tkxNT0lpfsCT2LiYlJMQppt2Bk7uwBZgaCYSiXi9dSwrPEQ6D02ifGQ
	wCw==
X-Received: from dyboy14.prod.google.com ([2002:a05:7300:ed0e:b0:386:b9bf:ecab])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:69c5:b0:386:d2a2:135b
 with SMTP id 5a478bee46e88-389bc40ca7fmr857989eec.39.1796771868873; Tue, 08
 Dec 2026 15:17:48 -0800 (PST)
Date: Tue,  8 Dec 2026 23:17:40 +0000
In-Reply-To: <20261208231741.1857255-1-elkin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208231741.1857255-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208231741.1857255-2-elkin@google.com>
Subject: [PATCH v2 1/2] usb: chipidea: udc: clean up bounce buffer and DMA
 mapping on enqueue error
From: Elkin Cruz <elkin@google.com>
To: Xu Yang <xu.yang_2@nxp.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Xu Yang <xu.yang_2@oss.nxp.com>
Cc: Peter Chen <peter.chen@kernel.org>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, irogers@google.com, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In _hardware_enqueue(), sglist_do_bounce() allocates a bounce buffer and
scatterlist table in hwreq->sgt and swaps hwreq->req.sg and
hwreq->req.num_sgs to point at the bounce table. If
usb_gadget_map_request_by_dev(), prepare_td_for_sg() /
prepare_td_for_non_sg(), or hw_ep_prime() subsequently fails,
_hardware_enqueue() returned without unwinding the bounce table, DMA
mapping, or allocated TD nodes. Because failed requests are never added
to hwep->qh.queue, _hardware_dequeue() and _ep_nuke() never clean them
up, leaking the bounce buffer and leaving hwreq->req.sg corrupted.

Unwind allocated TD nodes, the DMA mapping, and the bounce table via
sglist_do_debounce(hwreq, false) on error, and return 0 directly at the
done label. No endpoint flush is needed when hw_ep_prime() fails: it
only returns -EAGAIN on a control RX endpoint when ENDPTSETUPSTAT is
set, and _ep_queue() already nukes any prior control request beforehand.

Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 20 ++++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 98658b65b936..91caaf83eea7 100644
--- a/drivers/usb/chipidea/udc.c
+++ b/drivers/usb/chipidea/udc.c
@@ -705,7 +705,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 	ret = usb_gadget_map_request_by_dev(ci->dev->parent,
 					    &hwreq->req, hwep->dir);
 	if (ret)
-		return ret;
+		goto err_debounce;
 
 	if (hwreq->sgt.sgl) {
 		/* We've mapped a bigger buffer, now recover the actual size */
@@ -719,7 +719,7 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 		ret = prepare_td_for_non_sg(hwep, hwreq);
 
 	if (ret)
-		return ret;
+		goto err_unmap;
 
 	lastnode = list_entry(hwreq->tds.prev,
 		struct td_node, td);
@@ -790,7 +790,23 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 
 	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
 			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
+	if (ret)
+		goto err_unmap;
 done:
+	return 0;
+
+err_unmap:
+	list_for_each_entry_safe(firstnode, lastnode, &hwreq->tds, td) {
+		dma_pool_free(hwep->td_pool, firstnode->ptr, firstnode->dma);
+		list_del_init(&firstnode->td);
+		firstnode->ptr = NULL;
+		kfree(firstnode);
+	}
+	usb_gadget_unmap_request_by_dev(ci->dev->parent,
+					&hwreq->req, hwep->dir);
+err_debounce:
+	if (hwreq->sgt.sgl)
+		sglist_do_debounce(hwreq, false);
 	return ret;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

