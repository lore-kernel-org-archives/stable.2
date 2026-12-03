Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287696;
	b=vBsilCPoQ9esOI76hm1YcLyZrCYRkP5H0DMMaih3gvx1xCaIeDBOGb2UlPLfQk5/BMIr
	 gymcbMKz6vipzg1wW9ThWCi1Zm6ArwosUpc4BYhlrek1/o/szgsyyIvMXtcb42TsE7WED
	 S/r1diTQzwYkwkN8g5TNteKv+SMp/zInOJWtyhhdCTUN9RRdicwabm2KopemPXEzKAaFx
	 Y5sRfmgZP/x5yr8Jw45vDHaajmxsI1KTU5aDAxk3pPWPZoBLDWxRCy90leAe8lcQPUW86
	 d4xiIBbyeoR9fvVm7ne0NdYi91ZBJ8rbHBAyHAOj4eStr/cg256yoc17vUPX7lSbxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287696;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
	b=0M5JTQXIZoxVp6pJNnGcPsei2kJOPpe2l2RR3TCYw0d3TVo7H5CVTZ8odh6fkwDlvULV
	 eVU3W+GEH4jROgwC6PUWVl9uTAy8H5nkXDLEsmOapBba91H5YppwlkRBJF7RxY2d+HZCD
	 qnjXeHCALje7RmJBnHqfQN0sV7QCtyTnquPOqs+CnOGHa/tHbytmqFioKoOpBYb/f9ced
	 gjaCTmSdXqQ2OCZe/t990eCWzjH6UX+sG3y+53Y8vHlxJ7lfvdIZyXJ1Ap55+Ia1L1ma5
	 u++PuUKzHYMPiKhIER4Kp6apsu75mUz8RpDsLQiLpuUY5Uf1Xo91ppt07OGzVyfZ5hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="c/jgd/wZ";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BVev8Wex;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC49C606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 08:48:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC49C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c/jgd/wZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=BVev8Wex
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796287694;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
	b=c/jgd/wZqZXe4HY/bD3CHU9ixxAuwSNNBQEdF9W+Si4VIn59airkaPcGs10nBePEjbOoQv
	PY9o1qWM2eY5r3SbIAdVvLNP0orAtFL8VgQOFEeskEe7md/9tfDqRu5xDTcmjVzV3h3Aty
	tDscUnIWUO7Pu4z3JxjZ6TM0OMM3Kr4=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-311-4_9TeSgHPL2oA15f7YGGGw-1; Thu, 3 Dec 2026 08:48:13 +0000
X-MC-Unique: 4_9TeSgHPL2oA15f7YGGGw-1
X-Mimecast-MFC-AGG-ID: 4_9TeSgHPL2oA15f7YGGGw_1796287692
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4994d67d0e3so88487435e9.2
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 00:48:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796287692; x=1796892492; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
        b=BVev8Wex/w4xQ2bz5Fg7S2hdR0qNuYHdjOJtmvKhWoEB1xekFm+eIBj/AarPlQ24Du
         Anedtad9rKXNntLOQt9UBg1WbL5HlMW0HkqI587OCE3wuUR+L7fMjYtLKsiQqS+xtH9p
         CMLjnLxfwoH6d6wUuD0ERU1IJ1lAYIMnwdVawTdcauv3N7yUGxwb79Y883kWwk0N+cvc
         15FkIHZ1HCnM0r7Z9PfsnpxM+82WAqKF1RAL468FJivix+PhIjx88lgiVm4bXFG+UzHq
         8kZiDBPSvIioBp6Lc+udNUePJJKDBKH/Tu4E9LoEAsLx359dO+CW9UNYMA+Pv7DCQFb/
         /mHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287692; x=1796892492;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z/3I5BzNlMe6DfT3rFBIADki47Re3waPREVo+9CV0ek=;
        b=RKbKmNF/8U43RezMKz1vngWQeVghS1b0tLJpEsfZGWpuGLLhu78dp2lwoXh1hDp3XN
         SISMvEEbJhBOc8GkopS6deH4Q+EkDroSxJjpsSGCbBLWULLnkFuf1N97GwgQ79CbaswX
         BdMxb1jTv+JhPWGCf2ClS472D3suwtt+Opne8Zb7glDwSVpUq3oAMDsouX7fa1EYd00B
         EkmYf5KSUWX5h+UHG/+2RRcw56NMkSUc7ml0ZOastwZkzN/rV4x3bKc8nrAGPtOPhxNw
         CFoYH9cgc98ak1B30lpxRE6WOAjNeLDv5gwNqthfhbfb68fC1T8VyHzoZaI94cpxZfSe
         JdyA==
X-Forwarded-Encrypted: i=1; AL+hErGWE5JLyAuY3ZTxQ892XFVKPMksGmzGMH0uU2PbH3wl7Mh5tcNBhpD0Gdeo8+sQFnq16sIg7EM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GqPXZlkdl+UN02kVqHE58giU01F35xGe+ynS4hPxt0TCDwmCi
	7V8bTfPABL7SdeRnnJH4I9mFQEvDdQqsuyamwuqLmXMNNC4djK31YaBgi+Q1ZYKVTbKDo8rdZcZ
	4zJ+gntZLRPx16WDb5NAF9xBeqtv3/guS2okTN3PxoKKUYz82Ip4cbCLkHg==
X-Gm-Gg: AZFdTZczgB43xkUSyFOjLup1ug9kZ7vMEBTzzB5NXsHblCB8+T+AonfhESzzSjVJjDj
	Fc2GTKx7xI0aPd6bUAECuFhv0W8FTXeikqb4ewEjREvTT+iDfgLVvwHUdjTqx+vq7R6eVFiBV+d
	5ooMa3TNxoNdiZ+pCE0871yNLrMhQRyD1s8VNxJ2uZmTfNLLgzJSqX7Fy8v3BPvpRHXi8Z3oIAW
	wJFhgKMxsGAzPYvknJqOhZwlhwstZfMhVzMZwYVtnReEi04G+qWYAkuwJuTn95GeZTfWdaxgMCg
	flOf2X6Jq5opoiF76Z/N91luTUejD4v2+MZpIdkrv7FXeRFriIlMMRHrJbqsqSCAZHcziK+CAtz
	vrlgu9TBU5O30o6af3DPw3VfsqU1YikKLkmYIxcXlpw==
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr804708865e9.17.1796287692163;
        Thu, 03 Dec 2026 00:48:12 -0800 (PST)
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr804708225e9.17.1796287691613;
        Thu, 03 Dec 2026 00:48:11 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:153a:4c00:6468:7acf:febf:a046])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906635c7sm805296885e9.2.2026.12.03.00.48.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:48:10 -0800 (PST)
Date: Thu, 3 Dec 2026 03:48:07 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: forfortuna@naver.com
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Mikhail Golubev-Ciuchea <mikhail.golubev-ciuchea@oss.qualcomm.com>,
	Francesco Valla <francesco@valla.it>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	linux-kernel@vger.kernel.org, Jason Wang <jasowangio@gmail.com>,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] can: virtio: fix virtqueue use before DRIVER_OK
Message-ID: <20261203033538-mutt-send-email-mst@kernel.org>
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


But this means device is now enabled on register failure.
You have to reset it on failure then.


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
