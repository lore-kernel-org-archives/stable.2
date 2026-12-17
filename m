Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543722;
	b=AVvKQiLrMaH/00NFH/pKheaTwlgcytK+uuRxXrKlsRWlJhBgXXcnCTSd3lOqIi5NRN6G
	 ddDdCk7UxXDodEqzN/y2LBzIWeIyJjBPuuhPMzdrP6TJAFFJg0wRG+SWiXd4KX+MQ1ZhD
	 /Y/JztHJwuCQYQvvV3MrsT6RC8bJg1kGD/pK731ZvnqaVIn5PNro78VIXr+v5z16jN+W/
	 TdwrcWa04b4z2kuJoVBsqA9RUOs7XzT/4ba30+ns3yXYxSFg1qv7fl822eqRumzL3WWx4
	 f1CzeS/2a5tI+ICaHFDkuqXS0q6LYTeI86vfjzrIXzQYFpdnS9oO0/HIvVWnffLObVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543722;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=aUpe7toGcFoFWEDVEAK1bb9I+zC9Wb3RNAch4jl4oK+LVYRkIhl/LD9xPv5eWWj9vuBA
	 Vi+M4oRNhs9LqFthqk/t7XsJifwic3Kkl5GRKS+U0dglpXfn1RXPeMnYoEjMXmyT/CFcD
	 FUl5RVb2/xvgZDiCvTPs+IXkz6clxrArGYcst9bgoZBq8aupQhoj/1MWdzvyb6cpPTIto
	 t3zg069PTMb7O1CwzepRaM0RLcZ09iGRUs7ozpas8RY5/zk/JKzAE2faz3U2P2cWbfrHZ
	 bp/1WX5Z33Rh5xKQvoMf3ui0vtOcYguMFSl8nOwNEuG857fh8JJ/irhPXS6Q8nYtgww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZBBxJjO7;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fxj6qJGE;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22190606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 21:42:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22190606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZBBxJjO7;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Fxj6qJGE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797543721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
	b=ZBBxJjO7tJAnYJsXZ3i/pibkABYh7+tw4bGpME46YdijoK4aRynZ/MvMPIYhcm+POJ8r+Y
	nrmqHUqGXQMJ3QgzxErfLVNAR1hr4v7RdQfRiJ30RmuPK/hJ/29rNPXKE2A368up8wwlYs
	Fso7BOfrx4/D3OZ8Jwkm9tPkAJYWPAE=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-455-Bz_K47-3OZSQTLomyxQ3aw-1; Thu, 17 Dec 2026 21:41:58 +0000
X-MC-Unique: Bz_K47-3OZSQTLomyxQ3aw-1
X-Mimecast-MFC-AGG-ID: Bz_K47-3OZSQTLomyxQ3aw_1797543718
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bc3706863dso9716195e9.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:41:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797543718; x=1798148518; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=Fxj6qJGERyydOFNue1GIUphGnbD0xPt9Kizk5LesAaHdxM+F62ttWxLAw6PbJbWs7s
         DguHKpyNdpqp8YUTazrFQajyQUWiU0+JH8ZlBOs2d1xtIgKcU6nRLzcrLjpa/mmrfqrq
         R5g2oj5+AJNBUZk1a2HAEeWMwsAyjiTSLY7cJiSRAwQ680htR86KS3JwYNbkuNeqN87+
         /k27xCqgmzmIHI8GySV5A0esAOrPrZz6il0KaBGUclK0s0os4YvfIYfNi7T1ChY8+NZV
         lyUHbON9z1JS/GEfOaLropkgpso2DYwl7bCV2dhyDQBhyLSRWF9bs06mgeii+vbMM72Z
         VWOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797543718; x=1798148518;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=74Ir7YBf0HWeg3VGzR8TFlHGf64hX8BPCHtHiigcmd0=;
        b=0HOZ30jCPzZzFroADJGlHPGqG3XZEqsc8aCKwzzDz++3LCcZ9eH/RnK9K8tErLLzkZ
         vVkMKcijRpi+RlQu1Kf/c0+Z9oEsXVKOlgDFvBh/IfV4X5jjuBpD4FX5DeRkW3Eyk9HW
         mrZ7W80bvqSRLqg1LWcJZPDshl7TFf79FOVrVwrlEejWfkCPWZvSn74i0pU1L3jGhURf
         IAJCPJoht6pIDhO9TqFBjSxN+8854GSZwry8XYD8XZx11fxb3ResT/kn0FlA3V646+y4
         NRiCA2mTsU/w4WlRtQUnJ+a9OzaNzbO43Dtk9lYtO+Tc4JIj84YHjYLmkRTi99kcjZGv
         wotA==
X-Forwarded-Encrypted: i=1; AL+hErFiubrVt0q250DkGarvDlZleeiSYG7uW89xBycuqLP7DKo+e09VC7DazfGp8Uw3PAKGzWGOoyc=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/WaZQpKm8goXAgPUhS4Wew0S1H/esB7dYknG5Xaocy1RNo+ig
	dHwJIUk3D/VriCXQj2Zf5zrAi/+FwhhnEeh3TibP/jh9Kd1BLP14HKC7WiMcN1/EjOCsE+5E+Yn
	uw3Eh0cwUeGynderByWqTF7DMT9eyY5APIT7vN4RubozAdLOuPiguThRNBA==
X-Gm-Gg: AZFdTZegmALgXBXEuZBIqKTVJT8uuYMePtMI3WK7hMGP2EG/tfnA6GkM0Km3seYgM5k
	XbRYnRbAEec8dYNGA8AyVpD04BgUFZ+Darl+5Kmq0S4jx2p7VW90JkgVxFUttK5zYHWKNRx+TVv
	25r/tDDSNuuWcRpax4dwkEXLLZOw4YJMVdB4yeSy+2BPgtYvGD7r/Oii+KJKQPaE37EeUWXAB4j
	zh6cvMBcUoifV2jjFkvab0IvHhcqwzMsoKTHPFYxph0tptvkKzDwEBnNwvloTy9s7UpfFlSTbsB
	UlhJUeusy2HqACvuFQYtIjCobkhRFmUCB1zVEgQn52wcLcgzbsJ34ywERXXCkIcEdGDZ62qKQ0B
	EDkyNXe2oXPIrtf2yvx4jfgn6y6Ob31upLQOLvTQEVaK0+DPzedd1
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766345e9.9.1797543717487;
        Thu, 17 Dec 2026 13:41:57 -0800 (PST)
X-Received: by 2002:a05:600c:5247:b0:4ba:493b:3401 with SMTP id 5b1f17b1804b1-4bd9e0ad8d4mr55766075e9.9.1797543716960;
        Thu, 17 Dec 2026 13:41:56 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm15668025f8f.8.2026.12.17.13.41.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 13:41:55 -0800 (PST)
Date: Thu, 17 Dec 2026 16:41:52 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Nikolai Dokutovich <ndokutovich@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	kvm@vger.kernel.org, virtualization@lists.linux.dev,
	netdev@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] vhost-vdpa: fix 32-bit truncation in vhost_vdpa_va_map()
Message-ID: <20261217164132-mutt-send-email-mst@kernel.org>
References: <20261217191106.18-1-ndokutovich@gmail.com>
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
In-Reply-To: <20261217191106.18-1-ndokutovich@gmail.com>

On Thu, Dec 17, 2026 at 10:11:06PM +0300, Nikolai Dokutovich wrote:
> vhost_vdpa_va_map() computes the file offset of a mapped virtual address
> as:
> 
>     offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> 
> The shift is performed in unsigned long before being widened to u64
> when added to uaddr.  On 32-bit kernels, a VMA mapped at a file offset
> at or above 4 GiB therefore produces a truncated map_file->offset.
> VDUSE exposes this offset through VDUSE_IOTLB_GET_FD and
> VDUSE_IOTLB_GET_FD2, and the vDPA backend uses it to locate the file
> mapping backing an IOVA; the caller can therefore access the wrong part
> of the file.

And? What happens then?

> Cast vma->vm_pgoff to u64 before shifting.
> 
> Fixes: d8945ec41120 ("vdpa: Support transferring virtual addressing during DMA mapping")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  drivers/vhost/vdpa.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
> index ac67e7eef7b1..ab35a3330bbb 100644
> --- a/drivers/vhost/vdpa.c
> +++ b/drivers/vhost/vdpa.c
> @@ -1167,7 +1167,8 @@ static int vhost_vdpa_va_map(struct vhost_vdpa *v,
>  			ret = -ENOMEM;
>  			break;
>  		}
> -		offset = (vma->vm_pgoff << PAGE_SHIFT) + uaddr - vma->vm_start;
> +		offset = ((u64)vma->vm_pgoff << PAGE_SHIFT) +
> +			 (uaddr - vma->vm_start);
>  		map_file->offset = offset;
>  		map_file->file = get_file(vma->vm_file);
>  		ret = vhost_vdpa_map(v, iotlb, map_iova, map_size, uaddr,
> -- 
> 2.43.0
> 
