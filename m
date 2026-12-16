Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444079;
	b=MFZ+vTw6YIqORSmmEyZM17YEAcKkGPRhL5NrihxNeLM8WseJFS+pxKOlGEzQr4WwFMOO
	 jJlSvTEzI4Xi31wT2b6bdKiXqKixagp/5SnpOad8ssr6e9AeRJfkhTbC8QfjPw+0XItnx
	 v2/OF4DfTTTMHIqQvmvp/L86CMc8Rn7okDyE0cVQNcQ6+tuDakLXAL4OaHj5hJQ3oXmqD
	 s/ik/z4wG1eXm1mWgxs8YnQ5Ou+nJb9ABMILzZPiRrsch6qlkODAJU4dnrEqwxxNAzZcg
	 5AttMd4owZFRv17R3NwZi4PAVbNdnuJ2ixmvgunw0u4xfYAl1mYmR5nqR0uNKvkTctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444079;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=qIvq/0m96LNEMhNlj7LAkS1SVvn4hHIOWAt/pog1H7AeIQ4dl5QYtLk95OOXV1hTtsvH
	 yt9Mehr9xhEjiSWwtuemxGB59wh8Qe2+T5L5bga5KmsxhmnJjcpLe3OS0NT0dnZS61eka
	 a7eeaA/f1f91YgW6utW0GOaKEjItBvqfBmQy2E30SIngj10+FjCOXQ30RCjsyUAhn0ESV
	 efTZnm7zeogapuIMMTxicElIkctimE0GEVukVz4VroY97kM0F+5uJ8kMKI1j4hfrrnnZd
	 7LBGvpcgMBD/OmO1hXSPNygHTnQif/T/vLuI+Wscv6hzLG+TGgWWMOYN4ENzMpM/yOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G3e+k1S5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LFRA4TId;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48319606A33A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48319606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=G3e+k1S5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=LFRA4TId
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797444077;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
	b=G3e+k1S5s3oqf1CA5UAhyuSPpMDKmnLGR6spo5rsctvfbjTTU+OuHX32FD5+HFDCq0r+LY
	ioqAh8k4q2xCP7BiOB5PSYkIetTYVED5Vl7GkbDkxanWXRiRISHDwXE8P2XmeSGViAN4Cb
	Q0V7mXC4/sq07TAwTMe1o6OoYYpXSvo=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-135--D872l26Nw6fF72J9ES15w-1; Wed, 16 Dec 2026 18:01:14 +0000
X-MC-Unique: -D872l26Nw6fF72J9ES15w-1
X-Mimecast-MFC-AGG-ID: -D872l26Nw6fF72J9ES15w_1797444073
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4915ba023d4so1657098f8f.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797444073; x=1798048873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=LFRA4TIdAnvf5U5BZDzcff5URORFA1uhN+Rd3j8cYS/dwIFYxlVeZM1uaOsmu/0XN4
         ZD88LC6eP3DmpuBj/QWUASQl3dBU9h9OKTdN9bGCwBcJKHvWNw1zudPJwhiMBQkNoIpk
         1U4EDknHn73O3IyeRKr9jLMljsTru1otj17NtDIxPZmXMep2OfjTbjTc9cLpEeeNhfL4
         JAu3YKafXVzftVkUjQbkmjSDHdwki/NSkKX4QNK5AkHqskYYTA1stt2XPGYFp8HV399O
         QON2K58r0IJ7ovVcpYl2Q4HGp4+0oOR51zA0GIqrSp6iR0+gDeniqxNMiYop8Q0ndHMm
         H4dQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444073; x=1798048873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qVQ2bJNDUfMi6B+Uqhh9hy9hLa31JcZdMdyL40T+57U=;
        b=LEeNi6+2EqZLFZO3ZM7Xmfdiz91ERf1vBEsofKvNyrBJ/ZPJhNP1ik8NkxmUstsHEN
         81loIVabsDiglR3/CEE+rlj41CLBQaD3+VkJH7MCNVIIL0icvqzO60mi/OHAlOJu32+N
         GmAJpKYFTM0AK+LA6SFgy6/Z4wcgKAA0iUZw3KU5pZ3Q3lLnsScPqigypemMoesBtxsQ
         4x60UQyD4zFI8VOWsy6eJMGRoM/pT4MIbC+Aby+wo7ZTy+DTqhd7pXrBj/vxkr4KSd8q
         eJg7nxbgsGIFCf7QkBpUGbD7l5YIaUoxbMkMXpOs2U0LU0qYzpkncsULObkwYrZZqyHv
         YdUg==
X-Forwarded-Encrypted: i=1; AL+hErE7BVyCDWFhUphRwi56TCdd8IY6WHG3uvRD8oLBVd72XSWHFVz3vvWgx4tVcP+SgWDD24MdVSg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr+gdvQWKGLiHghF1o4OQRijmkcM0RJpNDkdRMqf1DgdoIjY2r
	ap/CivYv/MLARFTUPNDLhuszlUi04LJVYcEFpeDdx74QoqwJfKHgmVX+Pxq5cbPq0RJcpWNNUSH
	8L+I/my0gajeQaa2M4/w5mCa8Rsj0/ZC9eJ72UkQDTccOsIMQWOENXf60bA==
X-Gm-Gg: AZFdTZdgt0kz8sXtuYH+Snt4UZ2JEv/nMpknXObx0wWdi+yIbtO8ZyvbLoIpIvGy7IS
	4vGk32EV1lDOnrSUlE7pq99BYIx3Qb146t3VdUThRA40tYQpJ4qqzXURrnC8Dv+MVVlcelkIz6f
	6f42DcVDDHLEmtYlyKDLehTbfdFAkk7r0ln9q2unNIP+K8rPb1IeginaAymLJier3G3WieXr+eC
	Np9NoDUJFZvDQfEZ9HY32Fx/qV2jilXP/FauvrlLUCOA98WND1dcfQFvxHkFfTOZGT7M8SGx4q0
	qaEfEHTx9Pe5nAzPiEBBJuOo5e8SpoptHqfBrW3AHhK9xHyu33wMHszmMFax84058R0l740p4r7
	T/TGcb5kVS4ptMAy61OxfnbQPNGelN2vrVmyIcEI9Xute1wqvS+1b
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974941f8f.1.1797444072822;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
X-Received: by 2002:a5d:584b:0:b0:4e1:af87:644e with SMTP id ffacd0b85a97d-4ea58d32872mr6974830f8f.1.1797444072116;
        Wed, 16 Dec 2026 10:01:12 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm6990469f8f.31.2026.12.16.10.01.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:01:11 -0800 (PST)
Date: Wed, 16 Dec 2026 13:01:08 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Elkin Cruz <elkin@google.com>
Cc: Harald Mommer <harald.mommer@oss.qualcomm.com>,
	Matias Ezequiel Vara Larsen <mvaralar@redhat.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	virtualization@lists.linux.dev, linux-can@vger.kernel.org,
	llvm@lists.linux.dev, irogers@google.com,
	linux-kernel@vger.kernel.org, kuba@kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] can: virtio: clear vqs[] on error and reset device in
 del_vq()
Message-ID: <20261216125638-mutt-send-email-mst@kernel.org>
References: <20261216175511.99239-1-elkin@google.com>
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
In-Reply-To: <20261216175511.99239-1-elkin@google.com>

On Wed, Dec 16, 2026 at 05:55:10PM +0000, Elkin Cruz wrote:
> virtio_find_vqs() makes no guarantees about the contents of the vqs[]
> array when it fails: transports such as virtio_pci can leave an
> ERR_PTR() or freed virtqueue pointer in priv->vqs[] on partial setup
> failure.
> 
> If virtio_can_find_vqs() fails during virtio_can_restore(), the device
> remains bound while priv->vqs[VIRTIO_CAN_QUEUE_TX] is non-NULL. A
> subsequent virtio_can_remove() or virtio_can_freeze() calls
> virtio_can_del_vq(), bypasses its `if (!vq)` guard, and passes the
> ERR_PTR() or dangling virtqueue pointer to virtqueue_detach_unused_buf().
> 
> Clear priv->vqs[] when virtio_find_vqs() fails, matching the cleanup in
> virtio_can_del_vq(). Also move virtio_reset_device(vdev) ahead of the
> `if (!vq)` return in virtio_can_del_vq() so a subsequent unbind after
> any failed restore (whether in virtio_can_find_vqs(), devm_krealloc(),
> or virtio_can_open(), after virtio_device_restore_priv() sets
> VIRTIO_CONFIG_S_FAILED) still resets the device before
> virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)).



Please rewrite commit log yourself. I just can't read this style
extremely verbose and skipping important detail.
Format to follow:

	Currently ABC this is a problem if DEF because GHI but JKL as a result
	MNO. To fix this do PQR as a result STU.


> Fixes: 083082a4e6d8 ("can: virtio: Add virtio CAN driver")
> Cc: stable@vger.kernel.org
> Suggested-by: Michael S. Tsirkin <mst@redhat.com>
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---
> 
> Changes in v2:
> - Move virtio_reset_device(vdev) ahead of the `if (!vq)` check in
>   virtio_can_del_vq() so unbinding after a failed restore (find_vqs,
>   devm_krealloc, or virtio_can_open) resets the device before
>   virtio_dev_remove() checks WARN_ON_ONCE(dev->config->get_status(dev)),
>   per netdev Sashiko+Claude review.
> - Rebase onto next-20261215.
> 
> v1: https://lore.kernel.org/r/20261214224801.2508494-1-elkin@google.com
> 
> I am trying out new Clang static analysis checks for kernel bug
> classes, and they flagged this code as possibly buggy. The findings
> were triaged/fixed and commit descriptions were drafted with help of AI,
> then checked against linux-next (not runtime-tested on hardware).
> 
> Thanks,
> Elkin
> 
>  drivers/net/can/virtio_can.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/net/can/virtio_can.c b/drivers/net/can/virtio_can.c
> index f67d0bf09681..2326b9bf4813 100644
> --- a/drivers/net/can/virtio_can.c
> +++ b/drivers/net/can/virtio_can.c
> @@ -778,10 +778,15 @@ static int virtio_can_find_vqs(struct virtio_can_priv *priv)
>  		{ "can-rx", virtio_can_rx_intr },
>  		{ "can-state-ctrl", virtio_can_control_intr },
>  	};
> +	int err;
>  
>  	/* Find the queues. */
> -	return virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> -			       vqs_info, NULL);
> +	err = virtio_find_vqs(priv->vdev, VIRTIO_CAN_QUEUE_COUNT, priv->vqs,
> +			      vqs_info, NULL);

so init directly with the declaration?

> +	if (err)
> +		memset(priv->vqs, 0, sizeof(priv->vqs));
> +
> +	return err;
>  }
>  
>  /* Function must not be called before virtio_can_find_vqs() has been run */
> @@ -792,12 +797,12 @@ static void virtio_can_del_vq(struct virtio_device *vdev)
>  	struct virtio_can_tx *can_tx_msg;
>  	int q;
>  
> -	if (!vq)
> -		return;
> -
>  	/* Reset the device */
>  	virtio_reset_device(vdev);
>  
> +	if (!vq)
> +		return;
> +
>  	/* From here we have dead silence from the device side so no locks
>  	 * are needed to protect against device side events.
>  	 */
> -- 
> 2.98.0.rc1.299.g237ac43ce3-goog
> 
