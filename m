Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827720;
	b=fBErVtufBdu2IQZlEPKtv8HkrrWdg+BILv3z9KQONJrUs9WPMx5WwDv2gHf1ow1zhgoJ
	 IAXxtupfIbGigeY+kmvliHo3Vkx7wDRb+NMYHlYH+F35bYlm1YVfDwc1leK5VmdukZL7H
	 IfPAVcA1J763FgsoNwDhtJ9aeTi5Ws+NWkiXF9f6YCiM1N8knWG1cOsOd1rrippD6VgMr
	 Qu8/lwV3+IjR5/1mBDRrT1PBzsc67z3l26kio73/z+2Z0OP8i+uecYGrkFIvYABVhMKBx
	 +8mpOCnwVsAnok66DqFDOVIwTOtiQMGe3WfANbfRoBGYtUZlf7GBcP6m4bshZVED2wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827720;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
	b=cYmLgTv4fX0J4TFGbHMNnlI8l0BtrmjGCb1HZAi66u8bkB9jhRtQaTbmugMWlEMQM/x+
	 quh6GIsfPfS9s+d5X66Pzq0i4Zzvl0icUzGoOaYeYGvMCYtK8RqW4w1RRLWfPE/JoLF6G
	 B/YAzposRk9frWwMqRBNZlLvX0xp4gQJZT/JLXNFDCnH2W96huDd75qv+oGYjXeNye/es
	 StG0x6uc4wpBtt4A0yRQXURcDys58arWFmvxdVmZX/p2aFrpoDqhl3u3PmuJmk68+k1E8
	 5X1QL704oCMwcXbYD02a2HpmT/ongZHkgBMh8rTufeUH3KniECyDUSyRVwW61JL7INA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OLZOqmjN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jkLQIq9G;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6090B606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6090B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OLZOqmjN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=jkLQIq9G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796827719;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
	b=OLZOqmjNqVByMyUggV34EZ7ZN/YSYCxxVpDRwCTUp13eZ7F0t9fihASXQ3Gx06w4ktbOKB
	jQAHhrrEjNNOM2OQsxmaoe5HGrC+g5m+oCs5ncBOFzs+E8NKMvEu0pLxleJk7LAmUayZ0c
	slHhYRI+BeMN0hMp6fpDpXnoEcQC6UU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-346--YribvdkOg25tPiVIk09Ew-1; Wed, 9 Dec 2026 14:48:37 +0000
X-MC-Unique: -YribvdkOg25tPiVIk09Ew-1
X-Mimecast-MFC-AGG-ID: -YribvdkOg25tPiVIk09Ew_1796827715
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb67b2c00cso15052795e9.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796827715; x=1797432515; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
        b=jkLQIq9GD1Tu+Md+rsJb//h2FRB9ZBVxdv82ZmKEx00qJ8vNqmegZH6xQBIIHz6vnk
         N0M/7YwrQJrgQDH8A/eRl/ituGDdjjTuEIsM/gCoZ4jXMvCxAHtdBkIPjKyAavGf1atV
         A+eO04BjBtaKTgR1NspvD3oAmwGMf1GtdDW/EJONhH6v/chO2T+MVEOxggVrwlLgw9es
         X6zeExy5rYwX72C9j/tqnq5/ViUnN5oZ4YdRIJ0WPbkepgmusr/lcCL8MzqaxTHq5P8c
         W6COpriVDDs/q03o2G2HbdmddsjRK9QsU4C6brem77obr2OafXf7eQYZuAThD7bEmFp2
         Xktw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827715; x=1797432515;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UZ5RvGbjUM6PxYAR+q5uAuF6e3VkWHnjUNXxD8bqask=;
        b=uj/U4GoUU0+np5mQ2kn68BaI0cYW7cNc8j1krwPlklVVCHK/1npBEfgyqSEq0rjJXm
         0UJghjn2g3C2BXaXo2kc6oNdVY09UJNDCSl504O7u2G4IlncW8hA7pSAaMOPDg059M5L
         JOp/AnXoEgzJunEfEQeueEz5cc96CTjl6SVpmdiZXwnymjk8wKXzqNcIWNXQ5d83O4Jp
         OM+bH5yvit9VAFK3gkOQB+z3ypUtBqfXtM2n22u88E7MDVcg9qgixjU9LWdoo1FuBXy0
         jaocQH0G6B5A6LVTRscvI0bUoySZeCfFysrpzlgczRUUyxudgD4oKhBDUT656FlJgqfM
         qeXA==
X-Forwarded-Encrypted: i=1; AL+hErEmKvUmukiDo/RCl2c++9XstACREqgWD7rUH7Zipv3Dwx2tPzjy6x66b8lYXq+JcnKYzohbF7s=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kMXtxgYoHr2o8ImC3hB+gSTV0XyIYR4jaBVNZORi9eoFwLosM
	myai61iuvkT8X9hYEYM0WfkgivM2FKTVn1oDTO781VE2S7wEtJTROr8em+8GTmk/ob1GMcA4eVe
	+/J7nTYWuvhEIew+21X9mRiM8SuLPDJxqpKWy+xwEFQ3jbmGSzlkD7cjaZA==
X-Gm-Gg: AZFdTZcn2cLdKTP0YW/E6g7OohEPezyrgs2ccxDtRqjoGZ/2Z7bwLFF1xmhOkiyisZx
	lRJvNyQxIiHwFCAAUxpMHlzCIUBoE/UOWyt68X5gfiBWi4udZqzkO5Y7ORSb+DVm1HwRKDjLQDH
	MfWs+1a19a7Wf3UFAczBhhtrZwckyOA90z44yhpyEqQD0ZLLOxjY3ITc6qaDcg58ptF8CB85beF
	ITGPH8L+/odW6tcgaEKRrMJ1MsYzvCO32+PKhoYEXLK3DD/TMmdFfrPQHd38tOAMxcylIBU4Ne7
	d9aHRIUCP2JtUqEps/g8X5Ve8PjLU3XjQPnE7Hyo5aVYnZTux8YLKD6MIxRixZ8AAbY2Th6oyVy
	UzT/pSg3ia9jbQturcECx+xR8L+KtshsbJAluE0Uh
X-Received: by 2002:a05:600c:354c:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc0ed1c1d4mr58569275e9.8.1796827715392;
        Wed, 09 Dec 2026 06:48:35 -0800 (PST)
X-Received: by 2002:a05:600c:354c:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc0ed1c1d4mr58568815e9.8.1796827714738;
        Wed, 09 Dec 2026 06:48:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11c83dacsm35585895e9.2.2026.12.09.06.48.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:48:34 -0800 (PST)
Date: Wed, 9 Dec 2026 09:48:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>
Cc: amit@kernel.org, arnd@arndb.de, gregkh@linuxfoundation.org,
	rusty@rustcorp.com.au, virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] virtio_console: don't leave dangling virtqueues after a
 failed restore
Message-ID: <20261209094812-mutt-send-email-mst@kernel.org>
References: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>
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
In-Reply-To: <20261209071029.1626-1-zhaimingbing@cmss.chinamobile.com>

On Wed, Dec 09, 2026 at 03:10:29PM +0800, Mingbing Zhai wrote:
> virtcons_freeze() tears down the virtqueues with remove_vqs(), but the
> ports and the portdev keep their queue pointers.  When
> virtcons_restore() then fails in init_vqs(), the driver stays bound and
> the pointers keep referencing the freed queues: closing a port sends a
> control message through portdev->c_ovq, unbinding the device drains the
> queues again through get_inbuf() and reclaim_consumed_buffers(), and
> remove_vqs() itself is called a second time, freeing portdev->in_vqs and
> portdev->out_vqs again.
> 
> Clear the queue pointers along with the teardown, make remove_vqs() a
> no-op once the queues are gone, and let the buffer paths return empty
> instead of touching a freed queue.
> 
> Fixes: 2b8f41d84699 ("virtio: console: Add freeze and restore handlers to support S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingbing Zhai <zhaimingbing@cmss.chinamobile.com>

Quite intrusive.  A simpler way to handle this?

> ---
>  drivers/char/virtio_console.c | 32 +++++++++++++++++++++++++++-----
>  1 file changed, 27 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/char/virtio_console.c b/drivers/char/virtio_console.c
> index b1b1aaf43e07e..4c3aba0b82b3b 100644
> --- a/drivers/char/virtio_console.c
> +++ b/drivers/char/virtio_console.c
> @@ -478,6 +478,8 @@ static struct port_buffer *get_inbuf(struct port *port)
>  	if (port->inbuf)
>  		return port->inbuf;
>  
> +	if (!port->in_vq)
> +		return NULL;
>  	buf = virtqueue_get_buf(port->in_vq, &len);
>  	if (buf) {
>  		buf->len = min_t(size_t, len, buf->size);
> @@ -559,6 +561,9 @@ static ssize_t __send_control_msg(struct ports_device *portdev, u32 port_id,
>  	if (!use_multiport(portdev))
>  		return 0;
>  
> +	if (!portdev->c_ovq)
> +		return 0;
> +
>  	vq = portdev->c_ovq;
>  
>  	spin_lock(&portdev->c_ovq_lock);
> @@ -600,6 +605,8 @@ static void reclaim_consumed_buffers(struct port *port)
>  		/* Device has been unplugged.  vqs are already gone. */
>  		return;
>  	}
> +	if (!port->out_vq)
> +		return;
>  	while ((buf = virtqueue_get_buf(port->out_vq, &len))) {
>  		free_buf(buf, false);
>  		port->outvq_full = false;
> @@ -1193,7 +1200,8 @@ static ssize_t get_chars(u32 vtermno, u8 *buf, size_t count)
>  		return -EPIPE;
>  
>  	/* If we don't have an input queue yet, we can't get input. */
> -	BUG_ON(!port->in_vq);
> +	if (!port->in_vq)
> +		return -EPIPE;
>  
>  	return fill_readbuf(port, (__force u8 __user *)buf, count, false);
>  }
> @@ -1955,6 +1963,9 @@ static void remove_vqs(struct ports_device *portdev)
>  	struct virtqueue *vq;
>  	bool multiport = use_multiport(portdev);
>  
> +	if (!portdev->in_vqs)
> +		return;
> +
>  	virtio_device_for_each_vq(portdev->vdev, vq) {
>  		struct port_buffer *buf;
>  		unsigned int len;
> @@ -1980,6 +1991,8 @@ static void remove_vqs(struct ports_device *portdev)
>  	portdev->vdev->config->del_vqs(portdev->vdev);
>  	kfree(portdev->in_vqs);
>  	kfree(portdev->out_vqs);
> +	portdev->in_vqs = NULL;
> +	portdev->out_vqs = NULL;
>  }
>  
>  static void virtcons_remove(struct virtio_device *vdev)
> @@ -2203,7 +2216,7 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  
>  	virtio_reset_device(vdev);
>  
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>  	cancel_work_sync(&portdev->control_work);
>  	cancel_work_sync(&portdev->config_work);
> @@ -2211,12 +2224,14 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  	 * Once more: if control_work_handler() was running, it would
>  	 * enable the cb as the last step.
>  	 */
> -	if (use_multiport(portdev))
> +	if (portdev->c_ivq && use_multiport(portdev))
>  		virtqueue_disable_cb(portdev->c_ivq);
>  
>  	list_for_each_entry(port, &portdev->ports, list) {
> -		virtqueue_disable_cb(port->in_vq);
> -		virtqueue_disable_cb(port->out_vq);
> +		if (port->in_vq) {
> +			virtqueue_disable_cb(port->in_vq);
> +			virtqueue_disable_cb(port->out_vq);
> +		}
>  		/*
>  		 * We'll ask the host later if the new invocation has
>  		 * the port opened or closed.
> @@ -2226,6 +2241,13 @@ static int virtcons_freeze(struct virtio_device *vdev)
>  	}
>  	remove_vqs(portdev);
>  
> +	list_for_each_entry(port, &portdev->ports, list) {
> +		port->in_vq = NULL;
> +		port->out_vq = NULL;
> +	}
> +	portdev->c_ivq = NULL;
> +	portdev->c_ovq = NULL;
> +
>  	return 0;
>  }
>  
> -- 
> 2.43.0
> 
> 
