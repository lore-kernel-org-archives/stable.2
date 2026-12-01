Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117699;
	b=vYE1U8cDeA+73yHvJLLxhrwr9dauIu2qd2xIkiNcfTiQIBAHlICMvObXJ0ytQWY0jqnr
	 s/Iu71TrAlnBlMkaRBbRge/ehuQB12EKFpjcKbzS/ozfey+DxlVCnjCnfzFGseAr7mHir
	 oZKXXW0Q0MhjcfjpJqK8UxkYup7IC56Ag0FEZv+yaPIzcFx3aK620Owo6tDYKYDme5TTt
	 hXyx1ljqpk0zKgCUytySaicjjRdXThMe3a+BcRMote1j2a+B/6eOGdI2OXJOP6LsiE1py
	 rZZHwQn1GMjF2RdIrrszrkJgYqWjIERuREds4XJBmiCgRW0a2dDtVbH5dJfuo5p0t5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117699;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=tinjVqJDLg7H5R7QgPnbxCvV9vfEJTlgz9r1sECiBZo=;
	b=SJnE8oUFgU3MBOSuaqG3S/EEpwqeknKfBnm3iMw7/N8qN/ePFAAvkX7mPEHVNCzjSwtS
	 01xvEhrY+M+q8kg6YvqEKuSXEJktqGCvh/BXQYk6znVNbRl3OBJ9DG2MOk4PeIjfcEQdW
	 HtOePTwWvzqwsQ4c5IeoJDe8oXP7Hs+1yMPjbI2rvIsegUKwBvrBBviaI2XQadn0atbPq
	 0ZaoTJc2mqbW0pF4c5ApffgsuS2T+WSl4FtPaPNKr9pEh1mX7scdx6eUocnynJGbXCWFr
	 FWtYMCrDc2Gmx/b5Fp3Uy1AR/+nu6VyZ8OhJ+riJmJgVB8rQXACU7UomhCePLjLfNXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpaeVZfg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6FA606A31A;
	Tue,  1 Dec 2026 09:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpaeVZfg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 867EC1F0089A;
	Tue,  1 Dec 2026 09:34:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796117698;
	bh=tinjVqJDLg7H5R7QgPnbxCvV9vfEJTlgz9r1sECiBZo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FpaeVZfgy5dc0QkzOMWk67Kne47IPSp9bin5e2NAih/eRx7Rbpfod/Kxc3Qwli9bn
	 MOpjMvgHqBWYiyg173Yyn60tSJA1kqNb3X+k5v0UHcx3pPPubL8GEyML84vcfkd4bj
	 K3W5BcorACcI5krYB3vc4Av45lA73IplC8ayOQDT5bq6Yxrymz3qxjl6FEl0NHtl+j
	 9/oFP5yP0JRz+klwatromWbmGwz+N0d1B7yGn5pGFo8thqXwb6U7lvn9InKQbR9Oqz
	 nKRoDGLAu4jTQaLP6jEu4KM6HyrW+aK2ZE/GkMZshMlHYCQ12ul4JQskIIUew+UT57
	 DVXVWMo4n0KfQ==
Message-ID: <ef888a1d-4efc-4424-b940-ede3254309f5@kernel.org>
Date: Tue, 1 Dec 2026 10:34:55 +0100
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
Subject: Re: [PATCH 1/2] media: s2255: validate transfer size, payload, and
 offset in save_frame
To: Elkin Cruz <elkin@google.com>, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 llvm@lists.linux.dev, irogers@google.com, stable@vger.kernel.org
References: <20261125222102.1430675-1-elkin@google.com>
 <20261125222102.1430675-2-elkin@google.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261125222102.1430675-2-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 25/11/2026 23:21, Elkin Cruz wrote:
> In read_pipe_completion(), pipe_info->cur_transfer_size is never
> updated from purb->actual_length, so short USB bulk transfers leave
> save_frame() scanning and copying up to 16384 bytes of stale data.
> In save_frame(), marker scanning in S2255_READ_IDLE reads 20 bytes
> (up to pdword[4]), but the loop bound only subtracts 12 from
> cur_transfer_size without first checking cur_transfer_size >= 20.
> In addition, skipping by DEF_USB_BLOCK can advance past the buffer,
> payloads smaller than PREFIX_SIZE underflow vc->pkt_size - PREFIX_SIZE,
> and frame offsets past cur_transfer_size underflow copy_size.
> 
> Record purb->actual_length (bounded by max_transfer_size) in
> pipe_info->cur_transfer_size on completion while submitting URBs with
> max_transfer_size, require cur_transfer_size >= 20, bound the loop by
> cur_transfer_size - 20, cap DEF_USB_BLOCK skips against remaining
> bytes, reject payloads smaller than PREFIX_SIZE, and validate offset
> and frm->lpvbits before transitioning frm->state to S2255_READ_FRAME.
> 
> Fixes: 38f993ad8b1f ("V4L/DVB (8125): This driver adds support for the Sensoray 2255 devices.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
>  drivers/media/usb/s2255/s2255drv.c | 51 ++++++++++++++++++++----------
>  1 file changed, 35 insertions(+), 16 deletions(-)
> 
> diff --git a/drivers/media/usb/s2255/s2255drv.c b/drivers/media/usb/s2255/s2255drv.c
> index ba717cdf31ad..9ddc13c99a81 100644
> --- a/drivers/media/usb/s2255/s2255drv.c
> +++ b/drivers/media/usb/s2255/s2255drv.c
> @@ -1714,17 +1714,21 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
>  	idx = vc->cur_frame;
>  	frm = &vc->buffer.frame[idx];
>  	if (frm->state == S2255_READ_IDLE) {
> -		int jj;
> +		u32 jj;
>  		unsigned int cc;
>  		__le32 *pdword; /*data from dsp is little endian */
>  		int payload;
> +
> +		if (pipe_info->cur_transfer_size < 20)
> +			return -EINVAL;
> +
>  		/* search for marker codes */
> -		pdata = (unsigned char *)pipe_info->transfer_buffer;
> +		pdata = pipe_info->transfer_buffer;
>  		pdword = (__le32 *)pdata;
> -		for (jj = 0; jj < (pipe_info->cur_transfer_size - 12); jj++) {
> +		for (jj = 0; jj <= (pipe_info->cur_transfer_size - 20); jj++) {

Make a define for this magic value '20'. And explain in the comment what that value
20 is derived from.

This patch series also makes a lot of changes, so I want to test it first on my s2255.

Regards,

	Hans

>  			switch (*pdword) {
>  			case S2255_MARKER_FRAME:
> -				dprintk(dev, 4, "marker @ offset: %d [%x %x]\n",
> +				dprintk(dev, 4, "marker @ offset: %u [%x %x]\n",
>  					jj, pdata[0], pdata[1]);
>  				offset = jj + PREFIX_SIZE;
>  				bframe = 1;
> @@ -1737,8 +1741,9 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
>  				/* reverse it */
>  				dev->cc = G_chnmap[cc];
>  				vc = &dev->vc[dev->cc];
> -				payload =  le32_to_cpu(pdword[3]);
> -				if (payload > vc->req_image_size) {
> +				payload = le32_to_cpu(pdword[3]);
> +				if (payload < PREFIX_SIZE ||
> +				    payload > vc->req_image_size) {
>  					vc->bad_payload++;
>  					/* discard the bad frame */
>  					return -EINVAL;
> @@ -1747,9 +1752,12 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
>  				vc->jpg_size = le32_to_cpu(pdword[4]);
>  				break;
>  			case S2255_MARKER_RESPONSE:
> -
> -				pdata += DEF_USB_BLOCK;
> -				jj += DEF_USB_BLOCK;
> +				if (pipe_info->cur_transfer_size - jj - 20 <
> +				    DEF_USB_BLOCK)
> +					jj = pipe_info->cur_transfer_size - 20;
> +				else
> +					jj += DEF_USB_BLOCK;
> +				pdata = pipe_info->transfer_buffer + jj;
>  				if (le32_to_cpu(pdword[1]) >= MAX_CHANNELS)
>  					break;
>  				cc = G_chnmap[le32_to_cpu(pdword[1])];
> @@ -1806,20 +1814,28 @@ static int save_frame(struct s2255_dev *dev, struct s2255_pipeinfo *pipe_info)
>  		return -EINVAL;
>  	}
>  
> -	if (frm->state == S2255_READ_IDLE) {
> -		frm->state = S2255_READ_FRAME;
> +	if (offset > pipe_info->cur_transfer_size) {
> +		frm->state = S2255_READ_IDLE;
>  		frm->cur_size = 0;
> +		return -EINVAL;
>  	}
>  
> -	/* skip the marker 512 bytes (and offset if out of sync) */
> -	psrc = (u8 *)pipe_info->transfer_buffer + offset;
> -
>  	if (!frm->lpvbits) {
>  		dprintk(dev, 1, "s2255 frame buffer == NULL.%p %p %d %d",
>  			frm, dev, dev->cc, idx);
> +		frm->state = S2255_READ_IDLE;
> +		frm->cur_size = 0;
>  		return -ENOMEM;
>  	}
>  
> +	if (frm->state == S2255_READ_IDLE) {
> +		frm->state = S2255_READ_FRAME;
> +		frm->cur_size = 0;
> +	}
> +
> +	/* skip the marker 512 bytes (and offset if out of sync) */
> +	psrc = pipe_info->transfer_buffer + offset;
> +
>  	pdest = frm->lpvbits + frm->cur_size;
>  
>  	copy_size = (pipe_info->cur_transfer_size - offset);
> @@ -2072,6 +2088,9 @@ static void read_pipe_completion(struct urb *purb)
>  	}
>  
>  	if (status == 0) {
> +		pipe_info->cur_transfer_size =
> +			min_t(u32, purb->actual_length,
> +			      pipe_info->max_transfer_size);
>  		s2255_read_video_callback(dev, pipe_info);
>  	} else {
>  		pipe_info->err_count++;
> @@ -2083,7 +2102,7 @@ static void read_pipe_completion(struct urb *purb)
>  	usb_fill_bulk_urb(pipe_info->stream_urb, dev->udev,
>  			  pipe,
>  			  pipe_info->transfer_buffer,
> -			  pipe_info->cur_transfer_size,
> +			  pipe_info->max_transfer_size,
>  			  read_pipe_completion, pipe_info);
>  
>  	if (pipe_info->state != 0) {
> @@ -2111,7 +2130,7 @@ static int s2255_start_readpipe(struct s2255_dev *dev)
>  	usb_fill_bulk_urb(pipe_info->stream_urb, dev->udev,
>  			  pipe,
>  			  pipe_info->transfer_buffer,
> -			  pipe_info->cur_transfer_size,
> +			  pipe_info->max_transfer_size,
>  			  read_pipe_completion, pipe_info);
>  	retval = usb_submit_urb(pipe_info->stream_urb, GFP_KERNEL);
>  	if (retval) {

