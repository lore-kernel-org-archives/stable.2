Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053269;
	b=4IzMcZIgujg30m3z1OJnY6pia9k6wQJfMJNYAxxyKXvJTa7RZC47Ee4rbOoRts1xnmED
	 KjK/5IvO54qWArUNjbcHgx4Z/OdZmjrGfklohxWI1/LupTkH85VVdpyngCj0MzjMBk1lN
	 Ymw7Ar9GquHm/X0Cffto3XnoNRF4sWF0VI3F4JwAZkclX5h5dZiPLTHvYgsXyunbWuGmu
	 4WZ7Ek5swDtFM4fz7wrBcWoIziXY+FSvX/Dun4HeypJ2Vjn/dpnjbvQDUNkaGvcSKsUEy
	 TBY7e+uAcEB2O0vXLF2pMiKddwsJ7zTkvT/CShDUm68iXeDnDyzUAXHM2bpaHKleU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053269;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Cf9I+bXIT8PItKgZ7QmlUXjj9Jph8Zu1cuLKh5EN3/U=;
	b=kFnnISvKdIi1dSUloLgXhRydwpwKi+Z0XVKXIsYl0fLg4qSOiN944u8UbBddNqdBtghp
	 2zWWnAUEDnLIn04O3IFnhIns7fB/eRetkIgg8SGx3fLdAEUrtqj+3TWiDETa9CwDI7lqe
	 TcpQXA0MYGJGYb2lGsx1p0GOqx/RK8I+rpIbEQnWQSwTreXNRJL30vnFcaSSEaT7H1R8N
	 rWrfk/daq1WZvdYMdQbxsIqRN3Gmp167lDpV0AxuF6JoRSCW+QJkd0cNV3ZTQywYFUJ9J
	 lWW3t1ecdzYUZ31UOfnIxTLigtK3E/dRsW+JXB7dCGEmUq8ezPkmkJCLdvchYDZFieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJvx0XRw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D20C2606A32A;
	Mon, 30 Nov 2026 15:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NJvx0XRw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9DF81F0092F;
	Mon, 30 Nov 2026 15:41:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053269;
	bh=Cf9I+bXIT8PItKgZ7QmlUXjj9Jph8Zu1cuLKh5EN3/U=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NJvx0XRwpvUa19ofXSb8Mjnz9qgFlO6GpnC3yvXz0D2Qq9CpuByMzibKnO2pPmSfY
	 8/gFPKZAuIW/RQaeqi3mmeECxuVE0OsDRW2vc/2i46B7+tfkWDX0YAHz+gAn/8YkeJ
	 ZmHUMYNmC91rJwNrfP6k07O118v0XzwcUV78Ka34M2WKELrb7Bec+AskhphnGJn77a
	 lPJfcPGFqjhiF5lrLp3sp+ZJmhHBDTF83R70G+03WJAHZK8pJ2XFKk04oWhbL+NYTG
	 d14RehpoDJEA7jTw4tE8VfKqAbmxBOfnefS4LLnaptaNU19276h6jCGzBDHgeGGDVm
	 49vuEG2KSlLiQ==
Message-ID: <b970dd2d-3706-4365-9c84-c9474686a34a@kernel.org>
Date: Mon, 30 Nov 2026 16:41:06 +0100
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
Subject: Re: [PATCH v2 1/2] media: uvcvideo: Introduce scattered field for
 uvc_control_mapping
To: Ricardo Ribalda <ribalda@chromium.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Guennadi Liakhovetski <guennadi.liakhovetski@intel.com>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261002-uvc-status-11-v2-0-a98a135df0eb@chromium.org>
 <20261002-uvc-status-11-v2-1-a98a135df0eb@chromium.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261002-uvc-status-11-v2-1-a98a135df0eb@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 2-Oct-26 13:21, Ricardo Ribalda wrote:
> Most of the mappings are contiguous, but the one for
> V4L2_CID_ZOOM_CONTINUOUS is not. Instead it uses bytes 0 and 2 but
> not 1.
> 
> To force reading the byte 1 every time we set the control we used a
> fake size of 0, but that was far from nice.
> 
> Instead make a new field for this kind of controls.
> 
> Cc: stable@vger.kernel.org
> Fixes: e5225c820c05 ("media: uvcvideo: Send a control event when a Control Change interrupt arrives")
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  drivers/media/usb/uvc/uvc_ctrl.c | 6 ++++--
>  drivers/media/usb/uvc/uvcvideo.h | 6 ++++++
>  2 files changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/usb/uvc/uvc_ctrl.c b/drivers/media/usb/uvc/uvc_ctrl.c
> index d2f722bc3459..6224ecf28ec6 100644
> --- a/drivers/media/usb/uvc/uvc_ctrl.c
> +++ b/drivers/media/usb/uvc/uvc_ctrl.c
> @@ -998,7 +998,9 @@ static const struct uvc_control_mapping uvc_ctrl_mappings[] = {
>  		.id		= V4L2_CID_ZOOM_CONTINUOUS,
>  		.entity		= UVC_GUID_UVC_CAMERA,
>  		.selector	= UVC_CT_ZOOM_RELATIVE_CONTROL,
> -		.size		= 0,
> +		.size		= 24,
> +		/* Byte 1 (bDigitalZoom) is not part of the mapping. */
> +		.scattered	= true,
>  		.offset		= 0,
>  		.v4l2_type	= V4L2_CTRL_TYPE_INTEGER,
>  		.data_type	= UVC_CTRL_DATA_TYPE_SIGNED,
> @@ -2815,7 +2817,7 @@ int uvc_ctrl_set(struct uvc_fh *handle, struct v4l2_ext_control *xctrl)
>  	 * needs to be loaded from the device to perform the read-modify-write
>  	 * operation.
>  	 */
> -	if ((ctrl->info.size * 8) != mapping->size) {
> +	if ((ctrl->info.size * 8) != mapping->size || mapping->scattered) {
>  		ret = __uvc_ctrl_load_cur(chain, ctrl);
>  		if (ret < 0)
>  			return ret;
> diff --git a/drivers/media/usb/uvc/uvcvideo.h b/drivers/media/usb/uvc/uvcvideo.h
> index af8cef94ffff..69ee3d0c971d 100644
> --- a/drivers/media/usb/uvc/uvcvideo.h
> +++ b/drivers/media/usb/uvc/uvcvideo.h
> @@ -126,6 +126,12 @@ struct uvc_control_mapping {
>  	 */
>  	u8 size;
>  
> +	/*
> +	 * True if the mapping does not cover all bits between offset and
> +	 * offset + size.
> +	 */
> +	bool scattered;
> +
>  	u8 offset;
>  	enum v4l2_ctrl_type v4l2_type;
>  	u32 data_type;
> 

