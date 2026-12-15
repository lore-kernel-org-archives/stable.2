Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797319451;
	b=n5+7BHmCVx6m7WM+fQ7+ooJid8SCV4vRC/I6+OD6pruzqa91x0eIwHnAjJV9tFecjieP
	 q4+cHNSnFYqA2QGfkEItnGWIE2z12SOYv12qpTxUMOhfNp2OsIndXw2gbYmO0tYrMBsew
	 t68eeNLWg6N9R6OwYsfgPhqA9eiUqhqfCL47l0tu5xYrqsMoWJz5K6BzsovgDe3sHB4WU
	 JNE8Ou0GzhFNpAv959Tem2O7+i7JfBmYjMC5xAwLACYWxcX0AxOIcvRxKhZjUkI0vwS3a
	 VqonTYdRyNV+vSVBMNlF5KmBVBp1UrA7NgWMhU1gy2LzP+ctMZafAC9nHCkzWAm39OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797319451;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
	b=WSQ8jsGW8oyxTlL6HREI7I6iJTh6DIJVCg4aNiCTksWZa/24VVY28mWn0GRfVi6UhkWZ
	 FfaP0n2W1LjPn07Vqcgr2T9dn58geHe5iOhM78hMoeYPuw4EcneFERpCswHI9GYh7TEVM
	 XLljR9WhlN72Ws1MvXYHcZ+B4xinlUCIhJ6W7485IsI4TPeAVEcop7mIonqbpfWAKRjSH
	 10DNY5nzX7hKb2MCoHp4uMYybF7RpaxqqAm+ZuE2/TNVxVPJLGBfYa2lOX965GgXiFhGW
	 5TG7KVKlBop+mrPSvW+8irs/p1C+hsJhZzIUatvBdmfaNBH58Irtk1WOT44WQHFTE+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Otv5GTsa;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wtx0rv3a;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24AD2606A331
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 07:24:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24AD2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Otv5GTsa;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Wtx0rv3a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797319450;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
	b=Otv5GTsatTG0dom0JV2b+uGAiKcVR8XNoOc7sgot3x7E1Q9YkU9CbNSa9IAbrbTj36y/Yb
	UXiBfJ0UNAqKDOwPKZqdHOxd4rAjvAYBdSxWaEJ2Mrgi0tMriq9MJKvHO+O8QvPUSHjdO1
	1E+jqu94146Xuvx5FK6mUFBdI3WTy/c=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-245-8K8J3zolM2GrO4fxbRDDDQ-1; Tue, 15 Dec 2026 07:24:08 +0000
X-MC-Unique: 8K8J3zolM2GrO4fxbRDDDQ-1
X-Mimecast-MFC-AGG-ID: 8K8J3zolM2GrO4fxbRDDDQ_1797319447
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc1a133e70so5584395e9.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:24:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797319447; x=1797924247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
        b=Wtx0rv3aTARHhOgGhEiry3hPWXgtXZ85TS4zTBMOj+2SGNXhtCp7wFfS46NJuzZtpU
         rlTGPL+ObEuEcmPw4k9UWUM92c6N8nmgow2d0LgWBkVnQNlm5CsE4AL5ksKRJinDFi7D
         PO4fXh5Mw82cHF/+u3DMMDq9+IMPkWpVHSEcqhvhPDLyJRRrT6NP5tvD+ZuLdEfzi6Ob
         QkzXZK6mbRRxWabxyH46EOM8KpZkdVNE5RXnZmP7fz0hOwE6iDxZmxFKaQwsHoCgsq3M
         t8KNTW37UxfT7wDcRFA1Y20Rim2IGtUmjRe0fetB+aQWmXMc17beI/PwQbeTncy00l/9
         TiWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797319447; x=1797924247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZQ3czM6C2JOxxxle3p12Ars3p8vObi7I5+541ztQfLc=;
        b=FWqQUXl3CPYQEFRQSc5gQG5jRhgnvRkf2c0wwUYU5TR2gs52ID/+M3AtOqu51XYUOG
         kh9msJcYmA93oIKx+YEKAyfg/Tv2oG1D7BNz8rv1VabVoyxMZSGsypcwRJPeOMYMbNOK
         pGrg5bavCm6BTRzeXIKDarRhWWtJWwGu0nHBzkqTuntJ2O5tn+zSQVLsM/OGvu+f5/8V
         y8mO6n1fve4u61J/1b564IGAAB5VkMcBcjNO7Jzu3M/2omhw7FnZqT5oOE36hsTiBp1D
         mgIlu4LrvrXWkNKS0CQxMBQFG++0Ea2yljxOX8v1PHMqD2bo73eHjQz2nz3fFFPehjvX
         u9Kg==
X-Forwarded-Encrypted: i=1; AL+hErGZymEjdzIwdOzAE9mkhM2FdpKU/vI7HwrDvuSdrp7TGzr3CESEJxc27ru1X7t7Q7UC9u7iXa4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+aSu004xoutDtga7qHyWDmaxAnHdj52T0Xie28bUc2C7aPmo+C
	xSfRNO6MCHHsfTmVj8+qIcmawndw9wTigOhCSgLTIhmNLhqNf7tQHPw5YfD0spQwsmeNW0inp6W
	T/xX1z4QGEPTAMCJXQhhjidXVUYa6zSmQPvx6BGG7kzbFeh7ZOLMSSlvNwQ==
X-Gm-Gg: AZFdTZdsOVwYI7GmtG+S7RnWwC6ciQBon6b0sSiLhd9cq8frlTDG8Sk/sa1SqiTteMh
	vGQjnH5Nm6PzwvWidmlYhTmEZd2uKuXr0Z+2JKkuCjyS78ykcm2lV3IXg4T/V7pSIwA3Zb5M5jt
	oXYsRssNqKhYLPiHaDyFd0ZKfyXxvTL4pouaomD58BowuCZ+RuhMKh1viJLl35YyK9fDPCsgPc3
	bn8KD1jQ5mASf30wyFtKx8xhtqAGA8r/bRRbwGEjv2KxMt6RVOIgJ+kga/+VjLs/vsPNuMR8hDq
	1PFolaREtEufubE8L8+wPLE5NZnIhlzpK3ttjIUN/sqCHGHKDKMYVgc5wOMUj+vy6cu/y+PU064
	opFB0afpS7KVpsKfh10CirnH/y3o62cv69fHvdF2Gkg==
X-Received: by 2002:a05:600c:4f04:b0:4bd:8802:bf39 with SMTP id 5b1f17b1804b1-4bd8b66dd48mr25768095e9.0.1797319447351;
        Mon, 14 Dec 2026 23:24:07 -0800 (PST)
X-Received: by 2002:a05:600c:4f04:b0:4bd:8802:bf39 with SMTP id 5b1f17b1804b1-4bd8b66dd48mr25767705e9.0.1797319446762;
        Mon, 14 Dec 2026 23:24:06 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8977c55dsm54772075e9.3.2026.12.14.23.24.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:24:06 -0800 (PST)
Date: Tue, 15 Dec 2026 02:24:03 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: Amit Shah <amit@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rusty Russell <rusty@rustcorp.com.au>,
	Jiaming Fan <fan.jiaming@hotmail.com>,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Jia Jia <physicalmtea@gmail.com>,
	Stjepan Poljak <stjepan.poljak@gmail.com>
Subject: Re: [PATCH v3] virtio_console: treat the ports as unplugged after a
Message-ID: <20261215022235-mutt-send-email-mst@kernel.org>
References: <20261214023313.477-1-zhaimingbing@cmss.chinamobile.com>
 <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>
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
In-Reply-To: <20261215030407.370-1-zhaimingbing@cmss.chinamobile.com>

On Tue, Dec 15, 2026 at 11:04:06AM +0800, Mingbing Zhai wrote:
> virtcons_freeze() frees the virtqueues, but the ports keep their
> in_vq/out_vq pointers.  If virtcons_restore() then fails in
> init_vqs(), the driver stays bound and those pointers dangle.
> 
> Mark the ports unplugged in the restore error path, like unplug_port()
> does: the buffer paths already bail out on !port->portdev.  Plug them
> back in on a later successful restore, make remove_vqs() idempotent,
> skip the freeze() teardown when it has already run, and guard the paths
> that dereference port->portdev unconditionally (unplug_port(),
> resize_console(), splice_write -- the latter even on a plain unplug).
> 
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

I am confused by all the warring patches here.

How is this related to the issues reported by Jia Jia
and Stjepan?

> ---
> The bot review of v2 found the holes this closes: unplug_port() and
> resize_console() dereference port->portdev unconditionally, and a
> later successful restore never plugged the ports back in (in_intr()
> NULL deref).  The unplugged store is now WRITE_ONCE, to match the
> READ_ONCE in __send_to_port().
> 
>  drivers/char/virtio_console.c | 29 +++++++++++++++++++++++++----
>  1 file changed, 25 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index 69046ae583ba..9cc7dd98165b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -935,6 +935,9 @@ static ssize_t port_fops_splice_write(struct pipe_inode_info *pipe,
>  	};
>  	unsigned int occupancy;
>  
> +	if (!port->portdev)
> +		return -ENODEV;
> +
>  	/*
>  	 * Rproc_serial does not yet support splice. To support splice
>  	 * pipe_to_sg() must allocate dma-buffers and copy content from
> @@ -1205,6 +1208,8 @@ static void resize_console(struct port *port)
>  	/* The port could have been hot-unplugged */
>  	if (!port || !is_console_port(port))
>  		return;
> +	if (!port->portdev)
> +		return;
>  
>  	vdev = port->portdev->vdev;
>  
> @@ -1522,9 +1527,11 @@ static void remove_port_data(struct port *port)
>   */
>  static void unplug_port(struct port *port)
>  {
> -	spin_lock_irq(&port->portdev->ports_lock);
> -	list_del(&port->list);
> -	spin_unlock_irq(&port->portdev->ports_lock);
> +	if (port->portdev) {
> +		spin_lock_irq(&port->portdev->ports_lock);
> +		list_del(&port->list);
> +		spin_unlock_irq(&port->portdev->ports_lock);
> +	}
>  
>  	spin_lock_irq(&port->inbuf_lock);
>  	if (port->guest_connected) {
> @@ -1962,6 +1969,9 @@ static void remove_vqs(struct ports_device *portdev)
>  	struct virtqueue *vq;
>  	bool multiport = use_multiport(portdev);
>  
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1987,6 +1997,8 @@ static void remove_vqs(struct ports_device *portdev)
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
>  	kfree(portdev->out_vqs);
> +	portdev->in_vqs = NULL;
> +	portdev->out_vqs = NULL;
>  }
>  
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2188,6 +2200,9 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  
>  	portdev = vdev->priv;
>  
> +	if (!portdev->in_vqs)
> +		return 0;
> +
>  	/*
>  	 * Block TX paths (put_chars, __send_to_port) before resetting the
>  	 * device and tearing down virtqueues.  This prevents races with
> @@ -2245,12 +2260,18 @@ static int virtcons_restore(struct virtio_device *vdev)
>  	portdev = vdev->priv;
>  
>  	ret = init_vqs(portdev);
> -	if (ret)
> +	if (ret) {
> +		list_for_each_entry(port, &portdev->ports, list)
> +			WRITE_ONCE(port->portdev, NULL);
> +		portdev->in_vqs = NULL;
> +		portdev->out_vqs = NULL;
>  		return ret;
> +	}
>  
>  	virtio_device_ready(portdev->vdev);
>  
>  	list_for_each_entry(port, &portdev->ports, list) {
> +		port->portdev = portdev;
>  		port->in_vq = portdev->in_vqs[port->id];
>  		port->out_vq = portdev->out_vqs[port->id];
>  
> -- 
> 2.53.0.windows.1
> 
> 
