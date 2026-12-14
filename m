Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288127;
	b=XfB0e4dAyUcOuQ+mcEqxeTXzyGaqoI0TwqE0itk8HMAXa7TMlCtYadEAIWKuLfJ0nb7E
	 h5H1Pbkr45k69oYq7QzTsekPe38hi56OXPFIUL+et1o+ZdS1rDX8vsLr4eAWJcdExfZ7Y
	 JaNaDn4rbqOXNHtlFGuMyBaZL36bh6uk0lApK+G3jrQfdno6cbl7wWBPV7BvAJwEVi3Mn
	 RZmMkmSG8mtpHNRxb5KXLbuRLg08I7v57N9ARnc5NECPdPMw2N2/PHCDCv9GfNQ+RjI8p
	 uA33zi6Dg2d4dqi8QxYI+al3gDb8JC+N4pFrH4a8YVVp6Nd+TF13U3szry5cUxO24Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=80TpdvwMnHJW6efZTSWUyMKWAetynMD2frUZ0MYE3wk=;
	b=t5ZVtCKyQaGD39iL5eUgTzuRYOnfp884Zs37CXSr82oXXmFYBPA1dbbePNFqAVbxe4qT
	 DIJ/Q3yN43PiWnInDQeWNlFODzFBx/7LqM0mradmCcyRMDCW6ag8i/Chu2IycWsOusaG9
	 MqnKirYMgK16NaIQ1CrZBZsIUP8C5nBeayHGhqS6nB9qsenJK92TmrmvADqci7Px5Aewd
	 pB3B/1FDcwZw3vqlc2NVxRgD5rc5uSe4UiasYhHrSiM7aAy2r5NAaZG1FMgOhwM69w/2S
	 koz5dX5U0FTkyUwz4ac3p8bzj2tq2IDSLpiQOBVdpk/fL27/ouRwvgwX4RfHezyMP5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LroO6of0;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E0B7606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:42:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E0B7606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LroO6of0
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6df538053fcso175830eaf.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:42:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797288124; x=1797892924; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80TpdvwMnHJW6efZTSWUyMKWAetynMD2frUZ0MYE3wk=;
        b=LroO6of0XRilZVP1EOCXl6g7L5ou0O2yVtsRfrsrCeJH+EuWayDzm6rmmsCibxtnpZ
         4oPXOV45WdwtI+hi1BaAPfRxLeMDK+35hIWIls13I724BN+FP2qUIBiwcFYvuhhdia6s
         9WGTGA3TnCudFr5cZDP45xl5PDc1lKrjEt4ZRev5GEIAtrjF/1nKqXdkul0Q7TF11/3X
         OQaHTbTP3+WLZsEKpaXNPGnVyFHg0gI0rozl23hrd1VnABgrp0JK1L3itQVvy48DemD+
         gA3+U8+VMOGUxvP7KuDuRcybeJOKjelyqCUc6mK1r4XjBpgI0npWeVWv6oSM/VO3fz/K
         ERRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288124; x=1797892924;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80TpdvwMnHJW6efZTSWUyMKWAetynMD2frUZ0MYE3wk=;
        b=wLmZBrV8wLCaOqsIsV5QwLy4UxQUPkc61WHY37Sy9b9yk6LaqrT4KA4BgMiaekYZHa
         i4VH58nQYQ/OFE5tdEx9YgIGdXomHSZOgE29PQ5YiTbZT8vWluOSrRUJRQgqtU0duxvs
         +wp6ND8lv3QZkZXMIdH6rW2DNtgZFx415sganPnAuc1e4uTjupWW68jyIcCK/QeSTDjX
         ds0Ej9PoF5MUFEyWy+g8t7rP6ztN66/WUHkL4kZvlx+9QAAa/BqYqUWdAxGmhlh/ejoe
         GMp8NZxtVemjWmwdgKZbL/eqNTd0CKu2uRFglno3e6M5hniya6GWP4BfNodMfaxKs3Xf
         MNGw==
X-Forwarded-Encrypted: i=1; AL+hErHX6HooByvocskCTqYHmKHcgH+3OcSfJCaVnS6Fyq45wkJQklRDiduN1gkvdKCL6ox+s60sbZs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AMX5HA3O++6w8/x4WGN84OpmKhLFwFam8IbYWtOkEaEDDcakR
	rI+K1i6J/9uylUmWpyuj3lBB0vnLkVT5u3r81rQ43jljtgk13N3YzK7AyZO/wSha/l4dhjZ5PJ1
	tuw==
X-Received: from oobgt6.prod.google.com ([2002:a05:6820:5606:b0:71c:6a0c:944c])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c2c1:10b0:6da:9dae:a2a
 with SMTP id 006d021491bc7-71dfa1b1b77mr104245eaf.55.1797288124136; Mon, 14
 Dec 2026 14:42:04 -0800 (PST)
Date: Mon, 14 Dec 2026 22:41:58 +0000
In-Reply-To: <20261214224159.2498481-1-elkin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214224159.2498481-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214224159.2498481-2-elkin@google.com>
Subject: [PATCH v3 1/2] usb: chipidea: udc: clean up bounce buffer and DMA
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

When hw_ep_prime() fails on a control RX endpoint after OP_ENDPTPRIME
completes, USBMODE_SLOM prevents hardware from auto-flushing EP0 RX on
SETUP arrival. Flush the endpoint with hw_ep_flush() before freeing
allocated TD nodes, unmapping the DMA buffer, and calling
sglist_do_debounce(hwreq, false), and return 0 directly at the done
label.

Fixes: edfcc455c85c ("usb: chipidea: udc: create bounce buffer for problem sglist entries if possible")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/usb/chipidea/udc.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/chipidea/udc.c b/drivers/usb/chipidea/udc.c
index 98658b65b936..a99077434a29 100644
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
@@ -790,7 +790,25 @@ static int _hardware_enqueue(struct ci_hw_ep *hwep, struct ci_hw_req *hwreq)
 
 	ret = hw_ep_prime(ci, hwep->num, hwep->dir,
 			   hwep->type == USB_ENDPOINT_XFER_CONTROL);
+	if (ret) {
+		hw_ep_flush(ci, hwep->num, hwep->dir);
+		goto err_unmap;
+	}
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

