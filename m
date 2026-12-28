Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472433;
	b=OdBv6KjACT+1ps0NQDpd7WwJVfwo28A3Wa965V1CWMU4eqPjMpNu7zIkL5UGzJ8QEH3+
	 uACzci2g3kDykimRy8iAljyJzTLms4xIxZ9wQvFkYca6g9VNE49jW+oFl36XNaam1/L28
	 OyMKlcFARaXigLMguC6eX8X+S9zAZn4t6AWXpXEXCaXuxXE470j26PQR6ozQIXUjF8kNy
	 s7vjRbMF6OMHMi4THyFM6YkW3lkGiMjZr1fRMCMJb/fMFP36EqOkJDlKoHR0wo2UHyfDP
	 T5p+h/ioIKRoob9zg1tDeNigaGXKMXbdfRd3Dop7CdMBCJJwQN6K69uuSqy00A5mjvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472433;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=EIyIvCFkIT1UQMNiQ8BPWilgtG91ooXBub24H/8s5LyjegyBe8HuDrK0F45PTcsLDh9r
	 veRUiLtLwsmqt0ALHfhu5H8sGMzJWTUVe68qSvBHnAIzUzcnR2qQ3AQGELZRmXr98c6vO
	 CTed9qdMdK9qNvF6mkb1sgSiBLFPa8t2e1Tk1s/djUOfRPi35/2YQw0fxIz7WZ/9W0QLE
	 ACilC/Fh9hAFjV8boLX1G6BDxyXfck+++rrUq52j1hpz81oThJGx2LX2MCCEANlqhIJzn
	 CPu7TyvFO7nrLVyeMmIemSgMHQr2q3hYXtcGinZbVX4KDp5fFgpaEt+Ev51FhEN4/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GgI7SYxM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hf4xFOM2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A29D6606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 15:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A29D6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=GgI7SYxM;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Hf4xFOM2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798472431;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
	b=GgI7SYxMw36D0xHZ8DOmECb4Rep99wTQwBJzum7Ke36epfcfn8q349RCrHWcjU0MTodljX
	LOwHHwwSXXddf0borxUrS3M4UHj3vi0Fi11mqncIfPTBF5neDrqNX5HiAfEL1bfddAmBOJ
	bBQURYLLPqrOBS/+i9KYql5f7yyGstY=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-604-OoyKHB2-M6KNY6S9mTU-eA-1; Mon, 28 Dec 2026 15:40:29 +0000
X-MC-Unique: OoyKHB2-M6KNY6S9mTU-eA-1
X-Mimecast-MFC-AGG-ID: OoyKHB2-M6KNY6S9mTU-eA_1798472428
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4efeee02543so3402330f8f.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798472428; x=1799077228; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=Hf4xFOM2bjokZECHnOxOpxkwE/hN1X3QKNYxybDhx7RNg3fdBDsVEegHcrNoQ81vYe
         cTw7MVzDxGLM9woUs2bZRyqqWuZgt8ZAy83upufL+3KDoaX7r/l3QfzSQ0nnTq84Ea+z
         7RGOB1BlYoASRu8TTw5MI4fFPuGEBEDEaslCi+o0o2mz4hxZp0uGpRDFRTmQCUBs/DyY
         J8PzC9MAwsBoGrclLR9QGDAedRTGpMoUfbxtRSDLV3+WNSDzAqi+p6COMtvXJ/EBtG0h
         pskBnGK77N9DpMJ3hjHq/HZYI6muhYrjKv0samMSr5ffrPC+CQueMrszaOYJI6JRGAua
         5zgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798472428; x=1799077228;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cEcMtzZT41BKnGvcG0vowEWUHz0SMmHhGjBNcMgYr7Q=;
        b=QuqI5EjX9tZqcEr4XsG6IEbQc/19ggH4jOQQ5CoW19mIEJOeobqlBZXEofZLVk42/X
         DN6eo9ZFjOQg7bSyW5xkWEz28/y+hz6wvP+FH1q4+5Wby5cp9nZlp2neGEyETNchFsPz
         bBdqSIgVh8k5dEA6cdE+WqvDIXkBTdGjp+ADqUt75KR1zEV6nFQCUs+uqvKkrDcSUSPN
         b7cqNR/89qtGiGCPICjr7zxnLKwS3R5npQcSLRPoD7V8sZeCgvSwrWfpQyK1ppYpb3fs
         caQ0oSEfPeg4hj2gHUidh6IsdQzWIKKrzqSubJXUdwO9NKPK2nOUJ89D0SaqvNIrVZpE
         kH2g==
X-Forwarded-Encrypted: i=1; AL+hErErSEIjmnOnd8p19T0NN/uPPnknkKdipVm/j6uQBxXMtwYQk5kABlqjc7LLUBnCJVjKvO17B1E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFYG8NqlbSP3mBuinRfYACdQ1CKzHy6jjqtCukA3IZ+JW3HHQO
	lG4jpRFBBpPVdgrb6y323bE5/5GZMxng6R7LhnTYPa1z/a3rwoJuv/50nVK9/25XVHEiqy0fg0f
	5Ou1LDR1NnOGghY1e/x0CITb4GpztP7SrMHLexVcCS5OhMKSs2SWMq0NazQ==
X-Gm-Gg: AZFdTZeCuGgzncrBGBSyOUBhIr468yAY0QO1KIB8UanyKhZCoHIo/Hc5j+TSFFrlDgg
	WsX1XcX1VFqvs/z/rjWynbx0F3JnroTREDFv1Oo6VKmRqzelNYffs4bdn3t6J9UROmKJewNVBLo
	bxbjgw3kzj5LKyCh6CMQBOIlNfAeO0gNlJnyA+mJ7CFWT7m1hJeox42SD5Cfp6pO/3qRp8sJvt8
	lIfcWUzlM+spZHJFLrY9s0tgL9JYfV/UYdEuxCWv5jC/ITfJAcxjqgVypyNg/KmiihpwykvJiXt
	aq6vixgEZ2q2Ulwt4aSQgQzyt7nXQNvUXXUIEF2v4X4ij+6TP6oPP+yH4Zd0RB3gEJlo7yevrVl
	oBqRSOk0SsjfcO4dlbxTYGVGSAA2g3aY6ivPXI/Tjp0lixxlGTfdlbWqI
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648424f8f.23.1798472428492;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
X-Received: by 2002:a5d:6608:0:b0:4e8:f317:f845 with SMTP id ffacd0b85a97d-4f00dc04037mr26648393f8f.23.1798472428090;
        Mon, 28 Dec 2026 07:40:28 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16fd8fdc8sm2415209f8f.12.2026.12.28.07.40.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 07:40:27 -0800 (PST)
Date: Mon, 28 Dec 2026 16:40:18 +0100
From: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <azKC4sNaUUXhVsKT@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261120-virtio-can-ready-v2-2-0defda2af8cb@naver.com>

Thanks for this!

On Fri, Nov 20, 2026 at 03:56:04PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_probe() and virtio_can_restore() fill the RX virtqueue and
> kick it before the device is set DRIVER_OK. The virtio specification
> does not allow the driver to notify the device before DRIVER_OK.
> 
> In restore, if the interface was up, virtio_can_open() then sends a
> START control message and waits for the reply. DRIVER_OK is only set
> by the virtio core after restore returns, so the device may never
> handle the request and the wait never completes, which hangs system
> resume:
> 
>   task:kworker/u4:5 state:D
>   Workqueue: async async_run_entry_fn
>   Call Trace:
>    __wait_for_common
>    virtio_can_send_ctrl_msg
>    virtio_can_open
>    virtio_can_restore
>    virtio_device_restore_priv
>    dpm_run_callback
>    device_resume
> 
> In probe, an ndo_open() right after register_candev() can likewise
> send the START message before DRIVER_OK.
> 
> Call virtio_device_ready() before the first virtqueue use in both
> probe and restore, as virtio-net does. Config change callbacks are
> still deferred by the virtio core until probe or restore returns, and
> virtqueue callbacks that arrive before NAPI is enabled are handled in
> virtio_can_napi_enable().
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>

>  drivers/net/can/virtio_can.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index 9055d7e43235..549e8d789d74 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -925,6 +925,9 @@ static int virtio_can_probe(struct virtio_device *vdev)
>  		err = -ENOMEM;
>  		goto on_failure;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	err = register_virtio_can_dev(dev);
> @@ -979,6 +982,9 @@ static int __maybe_unused virtio_can_restore(struct virtio_device *vdev)
>  		virtio_can_del_vq(vdev);
>  		return -ENOMEM;
>  	}
> +
> +	virtio_device_ready(vdev);
> +
>  	virtio_can_populate_rx_vq(vdev);
>  
>  	if (netif_running(ndev)) {
> 
> -- 
> 2.43.0
> 
> 
