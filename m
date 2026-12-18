Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588488;
	b=JYimKmHDPqQbgeW2LPIBMj8qXOkt6DSkaGJmfyaDe0FHKoUHUaBKVRGIsZ3YYpqNd0/t
	 93cOrTrA2A7SGxmhw2i7NkSiK8IPEMx88yt6zISsArODCD9TQnggJJI7DJAsHPl8PbW5g
	 s6LuOqPSRgssesZv2aFTSK6LFVIqVkbzmPveNM4FFh7rIea8lmiXUN9XdY+FHcVPjkMr6
	 rIjVP9fCjHjiMkxu1mETsl9uTOs52l8zSJ/U8mfIxmuZqIw8wTQ9wTaP80G33OcTxIDsz
	 wFX+ZvNgwQd9GGhdU907MWbnU23w+dRxsZ0f3JKOU3jxeonBudCA/NVep1mMgnwz1jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588488;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=7uCey4QD43+AE9P/ubQbaSzqb8Tg3OdDPpU9nmzGxGM=;
	b=y0ALgw24qQ0OXTbGDHrXRa4W4o4+9SoOul4hh3dWsleincnzOIkwN1SvV/Kn2dADj0x5
	 HBbW2gUXCCn25qL4rrJBm/SIUju1GCzFcVUrOmdncvntzUR2Nty9JpGxS1hs3SoXhx5++
	 hVUNBX9AZAPWBeDA74QvPX1b1v+51+GzSgqFmybUfUv1EhKQszwWLr7Vy7g4n5rnynAYN
	 2rPKzBxbAnpUGK6Peb4bNRW9Tx6OlkmYmYLgnxMePMqQRcRJt0lZEaCULU1efMTYuMfwS
	 tHVkGgaMi8EJl1iheB39HZkn789WucaBZOVt7Mgn4lZRwrNzfl44ZHrj6IieyKKXpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NX7dnj//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC2AA606A32D;
	Fri, 18 Dec 2026 10:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NX7dnj//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135491F000D9;
	Fri, 18 Dec 2026 10:08:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588487;
	bh=7uCey4QD43+AE9P/ubQbaSzqb8Tg3OdDPpU9nmzGxGM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=NX7dnj//1jas5yovgjiK6bQvWoppswayckd6Z1r3sR1M8WaQHUcO9j1S9SrQEqVZm
	 lSQdja0sDla0LaGjKOc0wMLCKyA87xUZkf8kUDSyJGXmwSVynf2ofGTHpityvQX+pk
	 XBVpCxSyjTGxgQz5o0VL8LTrcZc6hgmRg+E9wAXIsxD4WwOXbFqi0P3q+GNDf2tK5l
	 D4hBsRUKfBVNsJvyXTCGhntyd2lGZsVYJgehs2XhSa92DX1DNnUV0LPar54Zcx6zWP
	 NITafBqwUGMjSVUA6SIfAZjucK9Ws0ua4Vrzm3arPDVE8Z5o6oXjfCSzlrsJs5WQdS
	 yqNb0ueS93glQ==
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
Subject: Re: [PATCH 03/10] tee: qcomtee: Validate QTEE message buffer
 offsets and sizes
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-4-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-4-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.11417875550231922274.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4231; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=3N/zbGDtKGa/SKJwaRUj90khh2nvPjgBkcq7F7G4YX4=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWX9vepu1etPEqxXxx3mCBPk3ud5w4Lm1sk5h8of7T
 VN9NHW7O0pZGMS4GGTFFFlSv36btk3oX22o1QkemDmsTCBDGLg4BWAiAhKMDFMmWem+OuZcHFxW
 1icl15U58emkx0+Vv79NO5zDs4Ll+kKG/3mx8evezz+byGJpzbd3/cWSv0I75is1ahzsTq99IX/
 Vmh8A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> qcomtee_update_args() copies output buffers using the offset and size
> returned in the QTEE message without checking that the size fits in the
> caller's destination buffer or that offset + size stays within
> oic->in_msg.size.  Similarly, qcomtee_prepare_args() parses callback
> arguments from oic->out_msg without validating the total argument count
> or checking that each buffer's offset + size fits within
> oic->out_msg.size.
> 
> Validate buffer sizes, offsets (using check_add_overflow()), and
> callback argument counts against the backing message and caller buffer
> bounds.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-d85a2dc7-1b6f-419e-9487-a52f763aeb3f
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
>
> diff --git a/drivers/tee/qcomtee/core.c b/drivers/tee/qcomtee/core.c
> index 2f85fbaad4f6..8567d2954a31 100644
> --- a/drivers/tee/qcomtee/core.c
> +++ b/drivers/tee/qcomtee/core.c
> @@ -495,11 +495,23 @@ static int qcomtee_update_args(struct qcomtee_arg *u,
>  
>  	ob = ib;
>  	qcomtee_arg_for_each_output_buffer(i, u) {
> +		size_t offset = msg->args[ob].b.offset;
> +		size_t size = msg->args[ob].b.size;
> +		size_t end;
>  		void *msgptr; /* Address of buffer payload: */
> +
> +		if (size > u[i].b.size ||
> +		    check_add_overflow(offset, size, &end) ||
> +		    end > oic->in_msg.size) {
> +			ret = -EINVAL;
> +			ob++;
> +			continue;
> +		}
> +
>  		/* QTEE can override the size to a smaller value. */
> -		u[i].b.size = msg->args[ob].b.size;
> +		u[i].b.size = size;
>  
> -		msgptr = qcomtee_msg_offset_to_ptr(msg, msg->args[ob].b.offset);
> +		msgptr = qcomtee_msg_offset_to_ptr(msg, offset);
>  		/* Userspace client or kernel client!? */
>  		if (!(u[i].flags & QCOMTEE_ARG_FLAGS_UADDR))
>  			memcpy(u[i].b.addr, msgptr, u[i].b.size);
> @@ -545,17 +557,43 @@ static int qcomtee_prepare_args(struct qcomtee_object_invoke_ctx *oic)
>  	/* Use the output message buffer in 'oic'. */
>  	msg = oic->out_msg.addr;
>  
> +	if (qcomtee_msg_args(msg) > QCOMTEE_ARGS_MAX ||

Is there any value add with this check? The counts are 4-bit fields, so
qcomtee_msg_args() can't go beyond 60 which is already below
QCOMTEE_ARGS_MAX. Similarly, struct_size() for 60 args is well within
the 4K outbound buffer (MAX_OUTBOUND_BUFFER_SIZE). I would rather drop it.

> +	    struct_size(msg, args, qcomtee_msg_args(msg)) > oic->out_msg.size) {
> +		oic->u[0].type = QCOMTEE_ARG_TYPE_INV;
> +		return -EINVAL;
> +	}
> +
>  	qcomtee_msg_for_each_input_buffer(i, msg) {
> -		oic->u[i].b.addr =
> -			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
> -		oic->u[i].b.size = msg->args[i].b.size;
> +		size_t offset = msg->args[i].b.offset;
> +		size_t size = msg->args[i].b.size;
> +		size_t end;
> +
> +		if (check_add_overflow(offset, size, &end) ||
> +		    end > oic->out_msg.size) {
> +			oic->u[i].b.addr = NULL;
> +			oic->u[i].b.size = 0;
> +			ret = -EINVAL;
> +		} else {
> +			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
> +			oic->u[i].b.size = size;
> +		}
>  		oic->u[i].type = QCOMTEE_ARG_TYPE_IB;
>  	}
>  
>  	qcomtee_msg_for_each_output_buffer(i, msg) {
> -		oic->u[i].b.addr =
> -			qcomtee_msg_offset_to_ptr(msg, msg->args[i].b.offset);
> -		oic->u[i].b.size = msg->args[i].b.size;
> +		size_t offset = msg->args[i].b.offset;
> +		size_t size = msg->args[i].b.size;
> +		size_t end;
> +
> +		if (check_add_overflow(offset, size, &end) ||
> +		    end > oic->out_msg.size) {
> +			oic->u[i].b.addr = NULL;
> +			oic->u[i].b.size = 0;
> +			ret = -EINVAL;
> +		} else {
> +			oic->u[i].b.addr = qcomtee_msg_offset_to_ptr(msg, offset);
> +			oic->u[i].b.size = size;
> +		}
>  		oic->u[i].type = QCOMTEE_ARG_TYPE_OB;

qcomtee_get_async_buffer() also computes the async buffer offset from the
same QTEE provided msg->args[i].b.size values without any bounds check,
so "oic->out_msg.size - offset" can wrap around. Similarly async_release()
trusts msg->counts. Shouldn't these be covered too?

Amirreza, can you take a look at this one?

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
