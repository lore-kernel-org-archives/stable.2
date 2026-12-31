Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706044;
	b=NdABN7uOCPCKsjwqgCarH1edQAyalG+hmNalugkXYBs0uvLHXc8Nw13B0sl4WEJr7+J+
	 2w1l0tKKG1sxCRCwjM87fDoL02W6uBD8FjbOiAw2nGHB4eBVcdoutJyZhF5qsBNrHCpii
	 wykgjCz57Zf1dNpySNsG66TyCpedI7bYLZGT9LlOb6TjS2+ZoGwtT6T/CfjAnfEjJrJBv
	 QNleAy4hEguNuTvUN2a9qo+eL5Gfz6FiUWmUV2QzPuGVM/1PWcmvOuG91f3Il9ZolsQkF
	 QW18h92eyE4noXcFLkCj+o9tKmLvHuX4D/0zvYxCp/12EZq6arDVonfYgkxUbyHmVVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706044;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
	b=sWYwmC6vE3fqIqteMAGKNANl3dmXxXI9W21K2Z4BLlBZXTowSwzGV4pCnpYFb0yEg+Ba
	 T80rVUG8Zpk3uleni0nMMVHkqCyvVzogkg2SMiPhST9aofmCSO+uwMlMYvViCsWeDUXvT
	 QXAhq0CUgz3ck+tXMPQGKfAbMFMUbY9jIxpDR2dKoHi8ZknX3NCtOTwmDFbnx5aqx1UTr
	 s3D0CkPBmAZcszz8u/dDI2ksjChk1wNHPR++Y3cyFS2ABVVTTeqSEMcpcZikwx9kX9e07
	 Xsnb47Zx4UmvALsGMKmNGaC4zsmjXv45kJWcnhHKbuXlpHVkXM7ug2Op1NwTS4H8vFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="Vj3qwM/q";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HdQmHMsz;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1372606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 08:34:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1372606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Vj3qwM/q;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=HdQmHMsz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798706043;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
	b=Vj3qwM/qwkrRqri3fYlkEmBkWvK6MZJoN+v843QNPYl2W1gsP3/vL8Msvjsph19C1gBN6E
	8fXKI8XafwwCfiaoTdcv0RgHRi/ISlQBGTtAK/1raNRF9tbhwnoB+GTOH4N3KbKFQRpEJ2
	cEdYFAlei8L5dQ/9anOIiEy/MYwCIwI=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-572-ApJ-sQkpMw242q6csVX6CA-1; Thu, 31 Dec 2026 08:34:00 +0000
X-MC-Unique: ApJ-sQkpMw242q6csVX6CA-1
X-Mimecast-MFC-AGG-ID: ApJ-sQkpMw242q6csVX6CA_1798706039
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bde266c90aso44613095e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798706039; x=1799310839; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
        b=HdQmHMszTYG9aIfu4f56qnl1DgcS3nZqN/mK+xH4SeidIS93CRIgPMf2+hDvlV6EPT
         ih2KQLR15Z+ng8lVm2sLusMKWIpbdR+NyvuyWpGUfIaWhUXOEYi9MQu3rk3+cKEeicSu
         sTErcUrLVF+MHWlCzxD9ITuMhoORaorT1GUo4pt7nKqorr8QhTtDUkop5w23VsbNzTeb
         tJbXosvxNoAO6Y+tXh1dYuWitZ54wjz3OkXseIwJw2aDQqZTVnckK8sI3D9TJBDu8KtL
         7EGLt9+9g9NMfjQ7OrlDCcNDCqLKMQUvol0bPZZxeqDv+oudQTeukvQBKYfDB59+U5Nf
         EgZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798706039; x=1799310839;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cVjbc4m8ipGKL1f+GVItlrKX9fvVWPS6DJbOy6H29YI=;
        b=yT2na7NkpmIwRJB3/idsmBZtZ+fCKEm5mhK1KR4TIgABN3fT4ERzrl49ZtjCm1FFX2
         XAzJFLMozhLbvygSgo3VTPFxkGTA3wXkK7ukKDIwpMcnYubZ5xdc5pQ6f3j/uIvObulx
         fhcg48yQKMtVibb8dZf8I40dOccx4O02CyPbYpaZz/NhW00klEFGpJIU/ZxcWroUoE60
         kDKWj+UlGCckPjcSRoD1f8uzBuFGJVEnUYYixhvceLVdo1BWHrxgLEKusznjMuP7NGBk
         1sq8gR+4+zBYjwCg75HQYVp6zMFGw1f4beQ242pClaG37SN73v0TIRy+xNpW9dTH4doC
         XhFQ==
X-Forwarded-Encrypted: i=1; AL+hErEEqh9CGlXxCoeaWtceRBMABycWldaAUplY4uwbnhyJQ7RqmAXxZjf2LLi8dz6XoDF2s+wiiHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwoevhinhnjT5JcRZT5vJM5WQGTnHu79vqXXnzz0WoCBppsYY4
	UfXQFSOSYod9TPu5XiWH81N622lc0B4TM536QQRFBWBrMpzTutt1Ic9aSic6A136dSjfirGi/1l
	LHPt6sr/2JVBXyDXYiGHVwbNJZNTeeTW1VDykh2M39vg46miBEl+2GlJA5Q==
X-Gm-Gg: AZFdTZeN5Pk3KejLce2yUYqB2G77PgfQ9CesowMnLIhDyghSWf6MpAKMmHv5ieVmZyo
	Wjjjablu7qQHIaRfx37ua3ajt7rsalPfXZ6JPjYspci+xZ72p2Q6LL3URn2jX1TrFpmezMCYS+D
	51tVvFlA5tbJxoUWjA4dXkuVb7xG8mois3AFbwkVA2fFtRRIXJDEk0K+mikKq+hILuOMcgxd25F
	zCgD/MIbygs8AI/te9mlrCsKB/GiF4a4TVpKAvA7WSjx/g7Ha9grHdtf8C1o/TiD4XQU6pYR4d5
	1NrDYkkcSv6QD1ts7263RlDDz0KfKqwLfGzmm/yIt52/kGv6GNsZ+uHAShTnLCMKWnbPUsBPjZ+
	wfm1raDIKBBsSFU/UuKe+qh+X17BptsT+P+wTczbcy832+TTU4QY8
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr445060585e9.28.1798706039329;
        Thu, 31 Dec 2026 00:33:59 -0800 (PST)
X-Received: by 2002:a05:600c:8716:b0:4bd:bf26:70e1 with SMTP id 5b1f17b1804b1-4bdcf8ddc4fmr445060155e9.28.1798706038776;
        Thu, 31 Dec 2026 00:33:58 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm922088845e9.5.2026.12.31.00.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:33:58 -0800 (PST)
Date: Thu, 31 Dec 2026 03:33:55 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH net] virtio-net: require CTRL_VQ for DEVICE_STATS and
 CTRL_GUEST_OFFLOADS
Message-ID: <20261231030828-mutt-send-email-mst@kernel.org>
References: <20261228065653.506891-1-17868388227@163.com>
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
In-Reply-To: <20261228065653.506891-1-17868388227@163.com>

On Mon, Dec 28, 2026 at 02:56:53PM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_validate_features() requires VIRTIO_NET_F_CTRL_VQ when a
> feature that uses the control virtqueue is offered. The check does
> not include VIRTIO_NET_F_DEVICE_STATS or
> VIRTIO_NET_F_CTRL_GUEST_OFFLOADS.
> 
> Both features send control virtqueue commands. Without CTRL_VQ,
> those commands hit BUG_ON(!VIRTIO_NET_F_CTRL_VQ).
> 
> Reject devices that offer either feature without CTRL_VQ.
> 
> The issue was found while testing virtio-net feature combinations.

This device is out of spec anyway...

If you are bothering with this, maybe, instead of failing probe, let us
begin to disable the features to downgrade gracefully?  You can still
print the error.


> Fixes: 3f93522ffab2 ("virtio-net: switch off offloads on demand if possible on XDP set")
> Fixes: 941168f8b40e ("virtio_net: support device stats")
> Cc: stable@vger.kernel.org
> Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
> Cc: Bin Yu <byu@xidian.edu.cn>
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> ---
>  drivers/net/virtio_net.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6739,7 +6739,11 @@ static bool virtnet_validate_features(struct virtio_device *vdev)
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_HASH_REPORT,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_NOTF_COAL,
>  			     "VIRTIO_NET_F_CTRL_VQ") ||
>  	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_VQ_NOTF_COAL,
> -			     "VIRTIO_NET_F_CTRL_VQ"))) {
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_DEVICE_STATS,
> +			     "VIRTIO_NET_F_CTRL_VQ") ||
> +	     VIRTNET_FAIL_ON(vdev, VIRTIO_NET_F_CTRL_GUEST_OFFLOADS,
> +			     "VIRTIO_NET_F_CTRL_VQ"))) {
>  		return false;
>  	}
>  
> -- 
> 2.34.1
