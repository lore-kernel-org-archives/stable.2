Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719146;
	b=gs4X+4rw7HQSfe/VqWk+X64y8PBaYkUZXXjOowk6+NkcvVW1+n+MLr2Up5NduvASGRNF
	 OdtNdWLZzTVRHvrrWgi9wuLQ4OE7D2nAgP+XlLluWG+1/utZO+JRbzghA/tdWr7G9kxyp
	 5d6kz9e6HJIGE93Orhgc2KTHE20aXmqoTE5JTQJiAqhSJRCE9CPcaOkPSLy9J0/qZRp1d
	 5u+wOL7oBrS8lcLf5RW4H0CYYu/bz5uWFCAIfcqDuX21mcfHEltBQQa8HNot6cXR37JnU
	 +neHePaMCRam28niGZCsYIZN6MCf5rVZgHYPUWnODrhm9WGO9+FD4758U1flRl42oOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719146;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
	b=4Mqw9BFPn3kJ/1jNDS5EZNSsZmsbP0zMjvSLjqNWmnXkVzdb2RzpLY9XSV1NogN3jH30
	 UWjYC2G52OQXBGF9M1+02jIVx0pTnrYzX1rqh83ZJ/ePyYa2nySm0K7XZj0TGeJSdj/ck
	 UzCEPlbVflrr0MuhQCdH3+U46JRSjXGMVHgyxHOiIo8quAe9uC8YU0mj4jC37v58m8vV2
	 mt5EGQWXxvUvUW47aWwdvu8S0qJMYxFtqMtMlTxDRWoRU4ETiiixBuhmWE0eZ6QjmV/eI
	 KHtiW0FnPOwVMarQvNSrZOqigtmKH6I+B/awV0p3z2A6jEDwKRBTl2wWf3ptSLYok8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Ro/PRMPP";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HqaHjBGX;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F851606A687
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 08:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F851606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Ro/PRMPP;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HqaHjBGX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796719144;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
	b=Ro/PRMPPP/JfSTAXnkI+FVanpKJtjqcFFlJCPQtHGunbkz3ucNgP6n3wO5GATubvW9hEeu
	9FANlMO4wWq9u6dNLoFxmev3H/9du2tW+Aztd6GAbCNHMFA7lhNQey39iMOCj3YtZinjeT
	l1xmSf0S4kjf/h4Qw4RiHqR3hvvcfZo=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-99-5j5_cjgMMJOEy2Bh_83S6g-1; Tue, 8 Dec 2026 08:39:02 +0000
X-MC-Unique: 5j5_cjgMMJOEy2Bh_83S6g-1
X-Mimecast-MFC-AGG-ID: 5j5_cjgMMJOEy2Bh_83S6g_1796719141
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bc0743d26bso4681205e9.3
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 00:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796719141; x=1797323941; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
        b=HqaHjBGXZlD1YvwWELf4S49iD0guOhUMCGUN9iUV5PlrTH6mI7d/QvYLP45+IWKUVC
         UtSNathIplFgcLSjMIyHlQx0o3ox/R49S7sKiNrR+gxwPT8X2rP1CHTbPgrkyl/UhNN+
         VmOyApbhMdmpwUwqGJc/kB01ejXp14gtMlodMwBWl3TwwxtncLo7JFdNh3GqYjHQwPVd
         GmlpgSHWPI1D2wxItYfRlf0Ei4ePTWvYGHWLnedg4/8hnLM7JBs+fH2kqlrpomN8u5nM
         gFBxnuKqhvY24qL0zTCRFdteykVZ8Q0aNXrDp1n6N8uJnQUS6y+cLeke8st4D4brLXn8
         DRog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796719141; x=1797323941;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tNp80HbEeoq8IVMTg1XBGwnYFyaU97Bu8DU+3i1cGI=;
        b=j7TXEaiJ7P20pAeuJe0X66Kpi8PtMA3BBiNqGxATersoSmiMQnIHgSSy5kTmtvK7K6
         MgooeWGXKa8Q9Ln5YfvMuUCTEOkAZ9HJl3g41T189t9ZsCLvRtIO8OgMkqOoKkV/fvu6
         YIpxe3p36lCgFI7iBUeK+RtxipBlvxo0X3phffg+rkJR1R+rh6H1wREsiaGGIPHBkOSF
         t+Ff13VxyHHAd8OB2yXoBiCxnvuRfNe5M8M5raLWWJi8K0gBDa8tYSWjvfhZYywFNbjj
         51bB2vB8wV//pgCaPqjj/NxjkdXRp5E11NP1ZcHcPWW74nKmh+HTh31MNM3NXTXAqmyL
         eefw==
X-Forwarded-Encrypted: i=1; AL+hErFCujYhqOh6ZwSCiSC8xytj9hEJpcE2ZyAgsBMj9hNwDNIjhk4CfntQkMa6KWUoGjqnkIKybyQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BmsRd5MP6NhSPnxV002qE3F5XLnTjPTJrwIHRIuWaYAUIPJFT
	V9n5D1UtG8v+pfyoh6/y2yq4pbpHz+fS312+O7bWZCZhy7TIpxulUdiNEJ/EIzhFQVJvMUdkl30
	YCB8c0507QJhKh/QRPLgMrU2krI9GZNp12b4dpibcyDgzEueV+nad+TJ5BJhsrlAloENM
X-Gm-Gg: AZFdTZc+mjG39k2ps/NMOJ5ypfQWrvA5kYTR9FIOsnbdhKk53GA1Zc5E26EV9HDISIk
	HuIoYdlkZ1FkUJrWVEAp1jWKWst0VP+vniHbBoaZ6nqoG796WYZVkYRvEmKlOoMUlJBw5m/sUJD
	ARSpQ01QIAY2Ph3TYTMcBDYON4WAg6sdtf2AKF7LlfasVqUh8gjQsXCM8K/vu/S0teGlB7Ivyq0
	L8XBv/eEqEjR+a1Cq9sUB3lq0lGIDgRRM8nVdZ4DeXPYD/KewMkNl0FIWiUn5ZPWgBUJe+coDkD
	Up5IvePJZrGetM6m1jKEF55VvHn7VwZh0VlFIr72geMY8jf8QA2QVruqJk78ctgtynUMpwbjpfq
	Eifb9S3Ka2AijNQg8/+fgC1CwTiHpZQTdV+rEwmyT
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr275822195e9.20.1796719141217;
        Tue, 08 Dec 2026 00:39:01 -0800 (PST)
X-Received: by 2002:a05:600c:5027:b0:4bb:6626:5a25 with SMTP id 5b1f17b1804b1-4bbeb8be480mr275821725e9.20.1796719140673;
        Tue, 08 Dec 2026 00:39:00 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c3adf7sm60134205e9.9.2026.12.08.00.38.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 00:38:59 -0800 (PST)
Date: Tue, 8 Dec 2026 03:38:57 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Zhang Yuwei <zhangyuwei20@huawei.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	virtualization@lists.linux.dev, stable@vger.kernel.org,
	chenjun102@huawei.com
Subject: Re: [PATCH 1/1] virtio-mmio: free the IRQ before tearing down the
 virtqueues
Message-ID: <20261208033829-mutt-send-email-mst@kernel.org>
References: <20261207104833.1048288-1-zhangyuwei20@huawei.com>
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
In-Reply-To: <20261207104833.1048288-1-zhangyuwei20@huawei.com>

On Mon, Dec 07, 2026 at 06:48:33PM +0800, Zhang Yuwei wrote:
> vm_interrupt() walks vdev->vqs without any locking to dispatch
> vring_interrupt() for every virtqueue of the device.  The virtqueues,
> however, are unlinked from that list and freed by
> vring_del_virtqueue(), which only takes vqs_list_lock against other
> users that also take it; the lockless interrupt handler is not
> serialized against them.
> 
> Since vm_del_vqs() frees the IRQ only after deleting all virtqueues,
> the interrupt line stays enabled for the whole teardown.  If the
> device raises an interrupt while another CPU is in vm_del_vq(), the
> handler can iterate over a list entry that is being unlinked, or
> dereference (and call the driver callback of) a virtqueue that is
> freed underneath it, resulting in a use-after-free:
> 
>   CPU0 (vm_del_vqs)              CPU1 (vm_interrupt)
>   vm_del_vq(vq)
>     vring_del_virtqueue(vq)
>       list_del(&vq->list)
>                                  list_for_each_entry(... vdev->vqs ...)
>       kfree(vq)
>                                  vring_interrupt(irq, vq)  // UAF
> 
> Before commit 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from
> mmio device") this traversal was protected by vm_dev->lock, taken by
> both the handler and the deletion path; the removal of the private
> virtqueue list dropped that protection.
> 
> Fix this by freeing the IRQ (and dropping the wake setting) at the
> top of vm_del_vqs(), before any virtqueue is deleted.  Once
> free_irq() returns, vm_interrupt() can no longer run, so the
> lockless traversal cannot race with the teardown anymore.
> synchronize_irq() alone would not be sufficient as the line would
> stay enabled and new interrupts could arrive right after it returns,
> and taking vqs_list_lock in the handler would deadlock against the
> non-irqsave spin_lock() users in the virtio core.
> 
> Fixes: 564a69ad90d1 ("virtio-mmio: Remove virtqueue list from mmio device")
> Cc: stable@vger.kernel.org

You cc stable but was the bug observed or theoretical? If observed
then how?

> Signed-off-by: Zhang Yuwei <zhangyuwei20@huawei.com>
> ---
>  drivers/virtio/virtio_mmio.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/virtio/virtio_mmio.c b/drivers/virtio/virtio_mmio.c
> index c403a025006e..def2f11b3b4f 100644
> --- a/drivers/virtio/virtio_mmio.c
> +++ b/drivers/virtio/virtio_mmio.c
> @@ -341,15 +341,22 @@ static void vm_del_vqs(struct virtio_device *vdev)
>  	struct virtqueue *vq, *n;
>  	int irq = platform_get_irq(vm_dev->pdev, 0);
>  
> -	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
> -		vm_del_vq(vq);
> -
>  	if (vm_dev->wake_irq_enabled) {
>  		disable_irq_wake(irq);
>  		vm_dev->wake_irq_enabled = false;
>  	}
>  
> +	/*
> +	 * vm_interrupt() traverses vdev->vqs without locking, while
> +	 * vring_del_virtqueue() unlinks a virtqueue from that list and
> +	 * frees it. Free the IRQ before tearing down the virtqueues so
> +	 * that the handler cannot observe (or be running against) a
> +	 * virtqueue being freed underneath it.
> +	 */
>  	free_irq(irq, vm_dev);
> +
> +	list_for_each_entry_safe(vq, n, &vdev->vqs, list)
> +		vm_del_vq(vq);
>  }
>  
>  static void vm_synchronize_cbs(struct virtio_device *vdev)
> -- 
> 2.22.0
