Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250857;
	b=YEcULgFkO+IktERP388NYtmAYdCmqcE5UB124qhfzxrbPLHYKwLgv8Rmdp2fZMe/NETD
	 p9xiT5kk8cLCoT3wizLAwuVUmRn6mQSYrcQNLSbPXJoZsAsg+mQgNTTlJeD3fjdqkJF55
	 vhKb0B/pLErp9njnYBUza+7Fml4RlxlDJvU5Gr0nTUTwHJNpmx/cnLAbNXsX4woMt4Oy/
	 KeAfZOLTHkBY1G2TpoI8ly4W3qutOmJfEgz07QApAKNQf3lsz6dVrHr+YsNr5L+hIzjZq
	 Ec2BW+N8IH+HGeKZ0pkmfymsdC25XZfrvZ+SaRciqyuXNlJEBg6m1fGW1dqV/M6lgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250857;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=TjHVQwcorahUvFs9aXEzDVrk+RGkD6k5RxVYXw6CVYI=;
	b=H8wtDv+aNEdAx5UXLfeKHIbQuxOKeVDPXxxcYJL8Z2JPj43mcV/gisIale24rCbjyuq9
	 13WIYyUcsRvv904FEN/Mp1nWMtmgjpeq6m54OYzfx0hu97vk3T4jCxGatTt13zX09YbXH
	 8C5Y8w4hyQQ7laM8aRomH4vNNY+d9RVYhu7XroQbTaQX0IB4gjpRj2hQUVGeuvmn1nqjC
	 0sWKnLWd+mPm/4b+rTW1+2Z7WnRfDW4Z7YIjf+dfc6ABR/2laNti/7Vi0IzouC6XnEgRP
	 Z4Z8DZ3rZ9u54fMNopazOVA9YtVbAfen5+SQMIZcNmGT3sKzkg7omQpLVeSUaR079BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbxBdt1I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81458606A31D;
	Mon, 14 Dec 2026 12:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YbxBdt1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A547C1F00936;
	Mon, 14 Dec 2026 12:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797250857;
	bh=TjHVQwcorahUvFs9aXEzDVrk+RGkD6k5RxVYXw6CVYI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=YbxBdt1IqNNqqtssSq3qfD+kZw0ZtMsPraE/B+r9fmDjVEXDwdyxSsP1lKdPd4f+g
	 gPfv2B/antoTwmjWIAYp0AWVJ9Sxbs0JNE347Jdgsed7wQWplEyEiaUzMc/WezazKl
	 PeKmskpbLw7B0iOq2/jQ78uL0COkZDImL9kqsRm9agBuKGMcscaPOQKm6BUbtXBHaU
	 CkUE1SMC4apxKoVwudTBJUJSf1LMj8lzH6imScHwxP37y9PYZqsC2SYmk5KEAEVGHs
	 Cp0+owT2bcqkRdiWLuLKH9sjx7e/xXsEC4sKxxPQvHDZiV7G9oua/suv63HtI3qJsj
	 uOZDRoOAt62TQ==
Message-ID: <065c3088-50ed-4b3d-89d2-08ca83faa625@kernel.org>
Date: Mon, 14 Dec 2026 13:20:53 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/2] media: uvcvideo: Fix race condition for meta
 buffer list
To: Ricardo Ribalda <ribalda@chromium.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Guennadi Liakhovetski <guennadi.liakhovetski@intel.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 Georg Neis <neis@google.com>, stable@vger.kernel.org
References: <20261124-uvc-racemeta-v3-0-f82822cbadb3@chromium.org>
 <20261124-uvc-racemeta-v3-1-f82822cbadb3@chromium.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261124-uvc-racemeta-v3-1-f82822cbadb3@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 24-Nov-26 13:06, Ricardo Ribalda wrote:
> queue->irqqueue contains a list of the buffers owned by the driver. The
> list is protected by queue->irqlock. uvc_queue_get_current_buffer()
> returns a pointer to the current buffer in that list, but does not
> remove the buffer from it. This can lead to race conditions.
> 
> Inspecting the code, it seems that the candidate for such race is
> uvc_queue_return_buffers(). For the capture queue, that function is
> called with the device streamoff, so no race can occur. On the other
> hand, the metadata queue could trigger a race condition, because
> stop_streaming can be called with the device in any streaming state.
> 
> We can solve this issue by introducing two flags, stream->meta.streaming
> and stream->meta.in_flight, protected by a spinlock. in_flight tells us
> if the buffer is in use by the irq handler and streaming lets the irq
> handler know if the metadata queue is streaming.
> 
> Reported-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> Closes: https://lore.kernel.org/linux-media/20250630141707.GG20333@pendragon.ideasonboard.com/
> Reported-by: Georg Neis <neis@google.com>
> Cc: stable@vger.kernel.org
> Fixes: 088ead255245 ("media: uvcvideo: Add a metadata device node")
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans



> ---
>  drivers/media/usb/uvc/uvc_queue.c | 30 +++++++++++++++++++++++++++---
>  drivers/media/usb/uvc/uvc_video.c | 30 +++++++++++++++++++++++++++++-
>  drivers/media/usb/uvc/uvcvideo.h  |  3 +++
>  3 files changed, 59 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_queue.c b/drivers/media/usb/uvc/uvc_queue.c
> index 3c002c8f442f..844e9baa8066 100644
> --- a/drivers/media/usb/uvc/uvc_queue.c
> +++ b/drivers/media/usb/uvc/uvc_queue.c
> @@ -206,12 +206,36 @@ static void uvc_stop_streaming_video(struct vb2_queue *vq)
>  	uvc_queue_return_buffers(queue, UVC_BUF_STATE_ERROR);
>  }
>  
> +static int uvc_start_streaming_meta(struct vb2_queue *vq, unsigned int count)
> +{
> +	struct uvc_video_queue *queue = vb2_get_drv_priv(vq);
> +	struct uvc_streaming *stream = queue->stream;
> +
> +	lockdep_assert_irqs_enabled();
> +
> +	guard(spinlock_irq)(&stream->meta.irqlock);
> +
> +	stream->meta.streaming = true;
> +
> +	return 0;
> +}
> +
>  static void uvc_stop_streaming_meta(struct vb2_queue *vq)
>  {
>  	struct uvc_video_queue *queue = vb2_get_drv_priv(vq);
> +	struct uvc_streaming *stream = queue->stream;
>  
>  	lockdep_assert_irqs_enabled();
>  
> +	spin_lock_irq(&stream->meta.irqlock);
> +	stream->meta.streaming = false;
> +	while (stream->meta.in_flight) {
> +		spin_unlock_irq(&stream->meta.irqlock);
> +		schedule();
> +		spin_lock_irq(&stream->meta.irqlock);
> +	}
> +	spin_unlock_irq(&stream->meta.irqlock);
> +
>  	uvc_queue_return_buffers(queue, UVC_BUF_STATE_ERROR);
>  }
>  
> @@ -229,10 +253,10 @@ static const struct vb2_ops uvc_meta_queue_qops = {
>  	.buf_prepare = uvc_buffer_prepare,
>  	.buf_queue = uvc_buffer_queue,
>  	/*
> -	 * .start_streaming is not provided here. Metadata relies on video
> -	 * streaming being active. If video isn't streaming, then no metadata
> -	 * will arrive either.
> +	 * Metadata relies on video streaming being active. If video isn't
> +	 * streaming, then no metadata will arrive either.
>  	 */
> +	.start_streaming = uvc_start_streaming_meta,
>  	.stop_streaming = uvc_stop_streaming_meta,
>  };
>  
> diff --git a/drivers/media/usb/uvc/uvc_video.c b/drivers/media/usb/uvc/uvc_video.c
> index a92a986ab714..5de7f215ee28 100644
> --- a/drivers/media/usb/uvc/uvc_video.c
> +++ b/drivers/media/usb/uvc/uvc_video.c
> @@ -1732,6 +1732,26 @@ static void uvc_video_encode_bulk(struct uvc_urb *uvc_urb,
>  	urb->transfer_buffer_length = stream->urb_size - len;
>  }
>  
> +static struct uvc_buffer *
> +uvc_video_get_current_meta_buffer(struct uvc_streaming *stream)
> +{
> +	struct uvc_video_queue *queue = &stream->meta.queue;
> +	struct uvc_buffer *buf;
> +
> +	guard(spinlock_irqsave)(&stream->meta.irqlock);
> +
> +	if (!stream->meta.streaming)
> +		return NULL;
> +
> +	buf = uvc_queue_get_current_buffer(queue);
> +	if (!buf)
> +		return NULL;
> +
> +	stream->meta.in_flight = true;
> +
> +	return buf;
> +}
> +
>  static void uvc_video_complete(struct urb *urb)
>  {
>  	struct uvc_urb *uvc_urb = urb->context;
> @@ -1767,7 +1787,7 @@ static void uvc_video_complete(struct urb *urb)
>  	buf = uvc_queue_get_current_buffer(queue);
>  
>  	if (vb2_qmeta)
> -		buf_meta = uvc_queue_get_current_buffer(qmeta);
> +		buf_meta = uvc_video_get_current_meta_buffer(stream);
>  
>  	/* Re-initialise the URB async work. */
>  	uvc_urb->async_operations = 0;
> @@ -1778,6 +1798,12 @@ static void uvc_video_complete(struct urb *urb)
>  	 */
>  	stream->decode(uvc_urb, buf, buf_meta);
>  
> +	if (buf_meta) {
> +		scoped_guard(spinlock_irqsave, &stream->meta.irqlock) {
> +			stream->meta.in_flight = false;
> +		}
> +	}
> +
>  	/* If no async work is needed, resubmit the URB immediately. */
>  	if (!uvc_urb->async_operations) {
>  		ret = usb_submit_urb(uvc_urb->urb, GFP_ATOMIC);
> @@ -2328,6 +2354,8 @@ int uvc_video_init(struct uvc_streaming *stream)
>  	for_each_uvc_urb(uvc_urb, stream)
>  		INIT_WORK(&uvc_urb->work, uvc_video_copy_data_work);
>  
> +	spin_lock_init(&stream->meta.irqlock);
> +
>  	return 0;
>  }
>  
> diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
> index af8cef94ffff..26d4461f2774 100644
> --- a/drivers/media/usb/uvc/uvcvideo.h
> +++ b/drivers/media/usb/uvc/uvcvideo.h
> @@ -483,6 +483,9 @@ struct uvc_streaming {
>  		struct uvc_video_queue queue;
>  		u32 format;
>  		u32 buffersize;
> +		bool in_flight;
> +		bool streaming;
> +		spinlock_t irqlock; /* Protects in_flight and streaming. */
>  	} meta;
>  
>  	/* Context data used by the bulk completion handler. */
> 

