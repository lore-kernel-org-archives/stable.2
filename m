Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474789;
	b=YTXKY2YX65JJIN/pPoPz3wvmkVlfwxfqDknGr9ZGqrvrh57hLQQ4N/KrfVF207YxZB51
	 vai/AzF0/20BPSKSlUACYs0ql8lOluQpYg2BFS+yLTvI4dXqrHuCR1MZiGjlndyCPcsbl
	 yfkHTDgBVVgvYGKuJVHBzVIJLCgLCroaAU8rp6UWeHTCy4aSIZ2cjWs333O/3iWbfQJOK
	 zcwSynDvslU3t3AbAwudKASI0daJn7IA4DD3mepVca0W72jXKoTbpNYaAuaCNdyk3Gifn
	 CzUT/6sqGyip8/e9RJexA94jB6qwFIH368Yir88uvXnwKenKQC+IVysyJbRxtxIdHzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474789;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=W5X8wyZrPzFFleBqzvyVMotKJYYBc5Gwohizc19C5pK0fiR1MVW3365YKw3DgwCy/YFT
	 4ockjE2BhctrNjE875AgPoMjuEQydjs2LdQasjKbKB5NgasDja/p882A0QFVRwcNZPInQ
	 /8Vjagk6zsyzQxv/Hy6XyDyoZ1tzD9Tyig9nvRHg7hG+0/xT/QGyH2kHakmTrahlGMcpF
	 cOLJ7R2Vt2hPn/Zvvh29EVzz6Xo8RYc8r0H6E2MWmXdW4s4AZVFOdq8x8LgMeNI6m85Y3
	 18HSjHdU+bVuXhBE/V4jnhaBYyAKjq5i9CjLRkB08+2tcgpb2iWtJloswXPcPIYZ5Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="RdHGy/oh";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZztzN9fw;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC7B606A68A
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC7B606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=RdHGy/oh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ZztzN9fw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798474787;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
	b=RdHGy/ohzl2HIItUvraSFr3+uCPg1j3a6kfvrU16owgoG6JDqBmFIvXSNfmCBiYYReZj6b
	vNVLy/MPlAE7YJVc4uTUWzfFHQETc95JBCcECqkpNHMLIUE59H4VgMT8h/LdCrUdyIS2+l
	Wm4QYXPDgbI7VTNigEvpgqVbeYzF6/g=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-596-1trbbd-DPHWa9gHUOMjEkQ-1; Mon, 28 Dec 2026 16:19:44 +0000
X-MC-Unique: 1trbbd-DPHWa9gHUOMjEkQ-1
X-Mimecast-MFC-AGG-ID: 1trbbd-DPHWa9gHUOMjEkQ_1798474783
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4f16611b2f6so857261f8f.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798474783; x=1799079583; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=ZztzN9fwVnMXUWg6rNBdYAuTzQ5R2gW6IMY6oaMnUtwUnKypoC00ybOqY6DWEXrKQT
         W2Js07y81kAG8pT1nt7Xmj9x+DHYT8g3uZ6XkfHztmDgGrD+Zac1ddrdo9e1BGKs/CE+
         8d/kc3BqcqRFNqxCRtP/9dD0nIjVJ8PZJ1TkRu3zELptN6ohKjfZ2ZwrlnM7tLmumu7X
         JvgcqGLumIJ9wGXniZxLJsvloFbM41xXMUCdSGwacGP7ao/07vfBIJepa2VyGnpyMVXK
         lPvHDYhPFKh/oDF8Vkx9WESbRhr3ZbnjxVFyLdDZ1lfG41lyekTP2X2MC8xvxgV7zZxN
         bYug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474783; x=1799079583;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JVhipFqHBvqPKUupFrTQpNY+kbdf1V29ufJ+UpwwSvU=;
        b=p8C3gfZEoq46FRPfaS6RB5VKlDi0CsArw5soNtorpgnlfqANWkERHvOujywVSQJVPU
         Dq8O/7caoXHSsXohQJCdYXkKwuCSo7Y6Lhks9bjYJq99wX9PYTC/KWHSsredI/6ddW3U
         tIYszi8i0e8NmlluKo3DYF2IzDLvOrOsIZGV2KkRlefr2a7cxeqNg8O/uBytVu+wXaBD
         aSY88gdUwO6j+Rz3GCF4B33mXrGfQWzIwW/17q/aQrMMsrkiHuY9gWLrAponYGtYif/q
         rV8WW+faoz8w6PMVwxbkBU8/1Gj2NeyMm4yLPTNL545uns2Z8yWCYw5lmbUBdLbAy3kf
         ejzw==
X-Forwarded-Encrypted: i=1; AL+hErGCTczeIzNfRL4+Z9FVrULYctHgtX3RSg11nMbmNZ/8jDkSwsPefdS9fTSK6eOmli0vtywVqiA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF+abvYHlw7RxMBUuhr6l1nNsxxE3l/hX28L8KxKFfBgpR3s4o
	0WPn04Fw6I/9dI/IcpYmlnN8UMQzWiaBxNstuxCsFDwQK/m44fudUwagaioZmF0umhbZJ3RoVXe
	yMAkdoAsmzjWE61aOtoaQbQN83liksrhmuE6Yf7RFc6nBGO0mEcevVqYbqA==
X-Gm-Gg: AZFdTZcT+UfcFiME73v/WWoS2ja4I/ktpizhuFyk4+S0A9J/di4v448fhgxZdV4jC3p
	7T/ZeUunMLKelyRY+MSo846krDGyiXQzkj2S2r4pqvww+Xpez9jRv4Ir6yYyarD+wyM9HgvjkUL
	22w6d7pv3BxGb75Yu0UdNBBveE5gdFoRJ7kTfHmnUv/P1zZQcC2hL59Yj5T531VeXsYYKI8OhFg
	r7QuZdazZejU2rYnDa9jGKBQkGjc3581wgFGScROE97U/4KTQj5XA9nwExPZ3RcbqREAr+BTvSI
	Pn/3mEm6R0YDuVXzVCJpvNhIg73z+z9tP335h3PATeHECqgvs59IzA60Q4nTnHMRuT1miKdSAUR
	4Ocb0KBTBF1TIjrjtoSNRi01bxKvkZuk3qjDJjWIWOU1qt3P3FF8xR6k+
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551425e9.0.1798474783416;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr319551135e9.0.1798474783039;
        Mon, 28 Dec 2026 08:19:43 -0800 (PST)
Received: from redhat.com ([37.168.8.201])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcc57fe06sm565918685e9.1.2026.12.28.08.19.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:19:42 -0800 (PST)
Date: Mon, 28 Dec 2026 17:19:34 +0100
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
Subject: Re: [PATCH v2 1/2] can: virtio: fix RX/TX stall on interrupt before
 NAPI is enabled
Message-ID: <azKMFvd95rdGxv_u@redhat.com>
References: <20261120-virtio-can-ready-v2-0-0defda2af8cb@naver.com>
 <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>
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
In-Reply-To: <20261120-virtio-can-ready-v2-1-0defda2af8cb@naver.com>

On Fri, Nov 20, 2026 at 03:56:03PM +0900, Seonghyeon Lim via B4 Relay wrote:
> From: Seonghyeon Lim <forfortuna@naver.com>
> 
> virtio_can_open() sends the START command before it enables NAPI. Once
> the device has started, an RX or TX interrupt can arrive in between.
> The interrupt handler then disables the virtqueue callback and calls
> napi_schedule(), which does nothing because NAPI is still disabled.
> napi_enable() does not schedule a poll either, and only the poll
> function re-enables the callback, so the queue can stall until the
> device happens to send another interrupt.
> 
> Schedule NAPI once after napi_enable(), as virtio-net does in
> virtnet_napi_do_enable(). This processes buffers that are already used
> and re-enables the callback.
> 
> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Signed-off-by: Seonghyeon Lim <forfortuna@naver.com>
> ---

Reviewed-by: Matias Ezequiel Vara Larsen <mvaralar@redhat.com> 

>  drivers/net/can/virtio_can.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..9055d7e43235 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -116,6 +116,19 @@ static void virtio_can_napi_enable(struct virtio_can_priv *priv)
>  	if (!priv->napi_active) {
>  		napi_enable(&priv->napi);
>  		napi_enable(&priv->napi_tx);
> +
> +		/* An interrupt that arrived while NAPI was disabled has
> +		 * disabled the virtqueue callback but could not schedule
> +		 * NAPI, so no further interrupt may come. Schedule NAPI once
> +		 * to process pending buffers and re-enable the callback.
> +		 */
> +		local_bh_disable();
> +		virtqueue_napi_schedule(&priv->napi,
> +					priv->vqs[VIRTIO_CAN_QUEUE_RX]);
> +		virtqueue_napi_schedule(&priv->napi_tx,
> +					priv->vqs[VIRTIO_CAN_QUEUE_TX]);
> +		local_bh_enable();
> +
>  		priv->napi_active = true;
>  	}
>  }
> 
> -- 
> 2.43.0
> 
> 
