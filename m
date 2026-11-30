Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796053823;
	b=HFMykPiO5d9x6UrZ/VdCDoFecOjV/Jb0nlDaXow41FyCh9EMDMx8yVoZoa5K7DRNhfdK
	 UCj3WsmB4wUddeA8IzI/3RDoqS882I9tBh/6Hm5FJu9swSiHzieSBK7PNU0LZN3STf85q
	 d1GwxqwMKN0rzNQohkQkSn+JXqz0+pJvd7VY4otCAY5IdexYq6F99WnaJ96Ns/EBZpJ02
	 hJlhm0dqBR2mqGzEa/AEpJu9mA2kdMbHLDfULFpLX3qq1ay5IwRp1DH878pFHLq4vTy0m
	 ciSPWZinihNhwRQBfsf3pKZggYQAZgIzwaLiKTcsdEeYj5LPqCMouCBNp8oMsQ6x/iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053823;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ufBTUYhCAhlsKrdMoPdoQTjSxd+PnV6pYVkT5MqNn3A=;
	b=qgbLhUUl60BPBZjqJ3DQpSfiStClFCEx/zbjUMTvEAgMowXzfWbG7BehPpDmwUubwcgA
	 kGa5KSwfDX9zwOOQLkBru8IGhpoEiEfz+9LjzR0GPFDA5cZz3oZg+WoAjyuoqmmVqASXX
	 Ed3xt0nfaPsc1A5pMQLUBfbqifl+SAcvpbXN3QkK9PtaVlMKJ6yKs+T3CH1zqUwMQom7/
	 6Md3EN/+qdMmeDuBLIkb5ZwFXdhBkthHtUddb3s7PDamNgtm6ENNnGR2efPySaaENjOF/
	 CSNS9yEklv/EknOXmv4VkMq6dEF1iCo6ITKjcn5olqldrDCRfg1GZcyisSz4PkaFc9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMl0VHPn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6A6606A31C;
	Mon, 30 Nov 2026 15:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MMl0VHPn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D2411F000C1;
	Mon, 30 Nov 2026 15:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053823;
	bh=ufBTUYhCAhlsKrdMoPdoQTjSxd+PnV6pYVkT5MqNn3A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=MMl0VHPnvfjEjYAC+qvPHFS+coRY4XjiCeTreFHWqvlsmUdOyhABOTsfB0mmnweFa
	 fQ22cSME4KD1Aqqi8GcdTUbVFjOxTgLho6Zb533vyrw1Y/5AOmEyo9qcB/eTH3hkmV
	 ceQR8XJ7sbXfL1WJqkUnMOl+XLS4/QAYiBQY0vqH2lKvY8bx8W5ZCVgo1dytQesMZy
	 v7pzArdicEfaJF2rPVt3fXoyQIDIFHsBBGx/635rHH+KXpOiWy9Vsn1Qr/Rnric8P5
	 6vp32tbEmqcKL1QRHCLSeVYX0VLKqBKhrHOtJw+yian5RDrIY4TimCMs1bsYoFyG1H
	 s7owCEWluDmoQ==
Message-ID: <25bbacb7-86f3-46d4-a353-b03692102518@kernel.org>
Date: Mon, 30 Nov 2026 16:50:20 +0100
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
Subject: Re: [PATCH v2 0/2] media: uvcvideo: Do not read beyond the uvc_status
 urb
To: Ricardo Ribalda <ribalda@chromium.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Guennadi Liakhovetski <guennadi.liakhovetski@intel.com>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261002-uvc-status-11-v2-0-a98a135df0eb@chromium.org>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261002-uvc-status-11-v2-0-a98a135df0eb@chromium.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 2-Oct-26 13:21, Ricardo Ribalda wrote:
> When we receive an interrupt status with a control change, verify that
> the urb has enough data before we read it.
> 
> While fixing it we figured out that one of the mappings was using an
> invalid size. It was working fine because it used a custom map function,
> but now we rely on that value.
> 
> Signed-off-by: Ricardo Ribalda <ribalda@chromium.org>

Thank you for your patch.

I have merged this into:

https://gitlab.freedesktop.org/linux-media/users/uvc/-/commits/for-next/

Regards,

Hans



> ---
> Changes in v2:
> - Use wMaxPacketSize for the  urb size (Thanks Laurent).
> - New patch to set the proper size of V4L2_CID_ZOOM_CONTINUOUS.
> - Link to v1: https://lore.kernel.org/r/20260813-uvc-status-11-v1-1-2cf43e9590b0@chromium.org
> 
> ---
> Ricardo Ribalda (2):
>       media: uvcvideo: Introduce scattered field for uvc_control_mapping
>       media: uvcvideo: Do not read beyond the uvc_status_control memory
> 
>  drivers/media/usb/uvc/uvc_ctrl.c   | 18 +++++++++++++-----
>  drivers/media/usb/uvc/uvc_driver.c |  2 +-
>  drivers/media/usb/uvc/uvc_status.c | 18 +++++++++++++-----
>  drivers/media/usb/uvc/uvcvideo.h   | 15 ++++++++++++---
>  4 files changed, 39 insertions(+), 14 deletions(-)
> ---
> base-commit: 7fa44c2c123c17c4a3856ffac5e384409267cced
> change-id: 20260813-uvc-status-11-99b9e27a8ea9
> 
> Best regards,

