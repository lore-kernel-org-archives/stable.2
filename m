Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795992449;
	b=pXkYdtfqxscit9QwzcPpql4U1eCkixuKDnTXHdghONcbvwVqRV5VFc6wSRpOrQJzbo1T
	 1RlbFfldc5Y+gaQkeLo2bRPnxOJwMsaVl+x8PPtdW+z3JeW+KQWC1l/u6LmCOhaTI37qQ
	 qW5+aOIzrvJxyMN9x424cTYiSAGQn1bnpyA895RNGBYYkVtENLS93ILHCvoOBQ03ze7C5
	 HNDb4J0n2oPJnUw2zWNOrJDacYuM6bHt9le7SmYju2nGc91DQDu3R+KFLQ45ffyKc4WII
	 1WZi0/vmjDjrQRStBw96F1P4q7V81vvorubdfWaCeV0CKgpoS6sJqPBCm5OIzJEGPqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992449;
	h=DMARC-Filter:DKIM-Signature:Received:DKIM-Signature:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-Source:X-Source-Args:
	 X-Source-Dir:X-SGantispam-id:X-AntiAbuse:AntiSpam-DLS:AntiSpam-DLSP:
	 AntiSpam-DLSRS:AntiSpam-TS:CFBL-Address:CFBL-Feedback-ID;
	bh=Ma6Biicj9IJZIvCgcx/0gRnfBIOlxIl/C2156QtwFUQ=;
	b=pEtbiz7y2ULrcfP2nlwUpF9KCvZZ500lyDERR3s11mEHrxwC4ypCUcyhwDwIr7+eH6GF
	 hVCPsaZHJROB1SKDyQb/evsGHeKozWQFzg70r/NA7zlYxivK5EKXvwTdlh+wxXS3mulIO
	 887Pi/pssN+0/h66odeSSTY9qLNYoE6K5zRB/oS9ry10jhamarsTuPvglGLEFomvzJSzq
	 6eDr+U9P2Zra24orPWB8NXYp3RlJdvu4b9cFf/qgDQC5iJb6ETed56Oco1toCXpg6/ITN
	 z7Xbmb7nN0dBu9liZ/VGP2CP0WrxNl5eWqY+YZzBiYYac65l/1SGcJIv4QhVOAuKorQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=valla.it;
	spf=pass smtp.mailfrom=valla.it;
	dkim=pass header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b="i/pUjHra";
	dkim=pass header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=Le4caakx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.56.87.0
Received: from delivery.antispam.mailspamprotection.com (delivery.antispam.mailspamprotection.com [185.56.87.0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 088A0606A327;
	Sun, 29 Nov 2026 22:47:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 088A0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=valla.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=valla.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=antispam.mailspamprotection.com header.i=@antispam.mailspamprotection.com header.a=rsa-sha256 header.s=default header.b=i/pUjHra;
	dkim=pass (1024-bit key, unprotected) header.d=valla.it header.i=@valla.it header.a=rsa-sha256 header.s=default header.b=Le4caakx
ARC-Seal: i=1; cv=none; a=rsa-sha256; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1795992447;
	 b=UoU/eVcwlBSNe/uFgqMo9DQnnWRiBDbMG4jxUtc94nueae2at/T2sxpsSPN3z1f8m92ingfvkd
	  E5Kgj1405SchZQoBszAoYx2kUr420wNlyf5TKyliKqlSDgXEcmKZn9U4OEUU+4T8eGI4V7WP0a
	  rbir2ulioNoQrTivZOiWpXizQFS2My1jSo6kRzWfJwB88spUosw5ioEQdTMOZzIZB+agv8ASrW
	  RxMn4mlRMdlXFT4B4OokfqsFpMKKiE0Ii4TUl4O7m3ywcQIpg3VEHaakh1mBVeDZTiSpZ4mRki
	  vb8qvvz9gBCnlvXuRRLDkIJ68oyPJMDyF1t3/gSN75gPFQ==;
ARC-Authentication-Results: i=1; outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; smtp.remote-ip=35.214.173.214;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed; d=outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com; s=arckey; t=1795992447;
	bh=cAJ+wolpGGldLTi7IncUqV25BlEdMeaPjJAzJWoao8k=;
	h=Message-ID:Date:References:In-Reply-To:Cc:To:From:Subject:
	  Content-Transfer-Encoding:Content-Type:MIME-Version:DKIM-Signature:
	  DKIM-Signature;
	b=ooraMGKQ+QO8u4Z92MHZe57Tj+6yTTPWKsIYU4qqVpu10CIcKVV/6K/9v3FcillhSvZ7uXw9pJ
	  6p0jc/OKQ0tlwla9UU6Zv91zUS7g/jsdevdcEYEZsDQmWFPfHB/vi0GblMemECoylM0QwVNtqd
	  0A22XyyGNJfFIUCwzHk8o2/8hCjlT5IAspdeVKktZhi3BcV7qeeeD7e34wlz/bS1+8yvsZUasA
	  MZRoX1LLsel6CZWk0/+Cf0iAQRCTbW5Im3GOjN5H1Q3kBBB8zEo4wQ+1mY6ZLm67C+352rsZJC
	  hBHIxOIBFGqye+qawEjK48az+G7BYFK1EkSPwIHo/ZJNZA==;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=antispam.mailspamprotection.com; s=default; h=CFBL-Feedback-ID:CFBL-Address
	:Message-Id:Date:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:List-Unsubscribe;
	bh=Ma6Biicj9IJZIvCgcx/0gRnfBIOlxIl/C2156QtwFUQ=; b=i/pUjHraTlPRSW6xiYjlRCggwc
	hMhMGQwYiQIjKGI6YRQ3l/0q18Tvl1bE01RVBG+GGDyGnSALEU2ezizOkkCn9mjVlANHUt47v8K4Y
	wI8FSUokGApu4/s0YKg+K8Mp1DEoEnULZca2/ouiiH59jlZVjKgC9Sr2OZ5cW87vl90M=;
Received: from 214.173.214.35.bc.googleusercontent.com ([35.214.173.214] helo=esm19.siteground.biz)
	by instance-europe-west4-h034.prod.antispam.mailspamprotection.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXnfz-0000000Gu6C-40nN;
	Sun, 29 Nov 2026 22:47:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=valla.it;
	s=default; h=Date:Cc:To:From:Subject:list-help:list-unsubscribe:
	list-subscribe:list-post:list-owner:list-archive;
	bh=Ma6Biicj9IJZIvCgcx/0gRnfBIOlxIl/C2156QtwFUQ=; b=Le4caakx8kBAemNLvUW0BY64HD
	Cw86zkZVR9TDs1VRP/KgDuQtfBmYYwx1/1Fvj0K04GJ/q8XQQEdlFPCH4vLPC+GdHSHz1M0YaTiGS
	IFz+ae3BSuf8VZ7Kzd6dH5ZjyUs4MbgeXIzDBSc+VMcsrO7roLp1z1RDbTag5mpgGZ+E=;
Received: from [79.28.115.6] (port=60864 helo=[192.168.178.175])
	by esm19.siteground.biz with essmtpa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <francesco@valla.it>)
	id 1xXnfv-0000000045x-04hk;
	Sun, 29 Nov 2026 22:47:15 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] virtio: Release the OF node when unregistering the
 device
From: Francesco Valla <francesco@valla.it>
To: Yige Jiang <yigejiang86@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, 
 Jason Wang <jasowangio@gmail.com>, 
 =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
 Xuan Zhuo <xuanzhuo@linux.alibaba.com>, virtualization@lists.linux.dev, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Francesco Valla <francesco@valla.it>, sashiko-bot <sashiko-bot@kernel.org>
In-Reply-To: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>
References: <20261119085343.virtio-of-node-a02bd3cf522b@gmail.com>
Date: Sun, 29 Nov 2026 23:46:54 +0100
Message-Id: <179599241419.3832046.16888999919458773994.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2041; i=francesco@valla.it;
 h=from:subject:message-id; bh=cAJ+wolpGGldLTi7IncUqV25BlEdMeaPjJAzJWoao8k=;
 b=owGbwMvMwCX2aH1OUIzHTgbG02pJDNk8q3M72qwV3/5Jk6pIllr4X8v4msfCH48YfK4wxfLIq
 tXFp2R2lLIwiHExyIopsoSsu3Fvz1zzb2kbGB/BzGFlAhnCwMUpABPZvInhv4/Bl8VuBw8I891T
 Zp+XVHGeT2oqT+6uDxl8t80WONR7aDAyzGGZrH3xYO55D7sTM163SZe1+baecT729vWFggWO/rt
 U+AA=
X-Developer-Key: i=francesco@valla.it; a=openpgp;
 fpr=CC70CBC9AA13257C6CCED8669601767CA07CA0EA
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - esm19.siteground.biz
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - valla.it
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-SGantispam-id: 5114acd06fb97da5eaac5246c9dc2750
X-AntiAbuse: ID - 5114acd06fb97da5eaac5246c9dc2750
AntiSpam-DLS: false
AntiSpam-DLSP: 
AntiSpam-DLSRS: 
AntiSpam-TS: 1.0
CFBL-Address: feedback@antispam.mailspamprotection.com; report=arf
CFBL-Feedback-ID: 1xXnfz-0000000Gu6C-40nN-feedback@antispam.mailspamprotection.com
Authentication-Results: outgoing.instance-europe-west4-h034.prod.antispam.mailspamprotection.com;
	iprev=pass (214.173.214.35.bc.googleusercontent.com) smtp.remote-ip=35.214.173.214;
	auth=pass (LOGIN) smtp.auth=esm19.siteground.biz;
	dkim=pass header.d=valla.it header.s=default header.a=rsa-sha256;
	arc=none

> virtio_device_of_init() acquires the OF node reference once during device
> registration. virtio_dev_remove() currently puts it on each driver unbind,
> although rebinding the driver does not acquire a new reference. Repeated
> unbinds can therefore consume references not owned by the virtio device.
> Conversely, unregistering a device that never bound to a driver leaves
> the reference held.
> 
> Move the put to unregister_virtio_device() so it is paired with device
> registration. Save the node pointer before device_unregister(), which
> can free the virtio device, and put it after unregister has completed the
> driver removal.
> 
> Fixes: 694a1116b405 ("virtio: Bind virtio device to device-tree node")
> Reported-by: sashiko-bot <sashiko-bot@kernel.org>
> Link: https://lore.kernel.org/all/sashiko-outbox-203883@kernel.org/
> Cc: stable@vger.kernel.org
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
>
> diff --git a/drivers/virtio/virtio.c b/drivers/virtio/virtio.c
> index a8588d7ad109..c8be1a3f479d 100644
> --- a/drivers/virtio/virtio.c
> +++ b/drivers/virtio/virtio.c
> @@ -381,8 +381,6 @@ static void virtio_dev_remove(struct device *_d)
>  
>  	/* Acknowledge the device's existence again. */
>  	virtio_add_status(dev, VIRTIO_CONFIG_S_ACKNOWLEDGE);
> -
> -	of_node_put(dev->dev.of_node);
>  }
>  
>  /*
> @@ -604,10 +602,12 @@ EXPORT_SYMBOL_GPL(is_virtio_device);
>  
>  void unregister_virtio_device(struct virtio_device *dev)
>  {
> +	struct device_node *np = dev->dev.of_node;
>  	int index = dev->index; /* save for after device release */
>  
>  	virtio_debug_device_exit(dev);
>  	device_unregister(&dev->dev);
> +	of_node_put(np);
>  	ida_free(&virtio_index_ida, index);
>  }
>  EXPORT_SYMBOL_GPL(unregister_virtio_device);

Bug reproduced and fix tested on QEMU (aarch64) with virtio-mmio.

Reviewed-by: Francesco Valla <francesco@valla.it>
Tested-by: Francesco Valla <francesco@valla.it>

Regards,
Francesco

-- 
Francesco Valla <francesco@valla.it>
