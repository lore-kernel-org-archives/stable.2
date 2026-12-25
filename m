Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798193377;
	b=3flLlqIhcewnedRQkhwi2AhcT2KKqaSea1s2EiJqHSwWdu4PtjbJf5i/+0c7SCqVTv8X
	 ZYM9wYhX4W7yhMO0g/FTW/81xXrYEHZlhk9vEeRDAVFHFCQcqyCbtY9JyfbqKrHsa95ay
	 YlmboZ6EnFQVkfiIASslZzBLZkZStZidbUJfcUkjEPBl8tCrxezGZOf+QDbzH9FQ5/83I
	 NDuXn8PcvNFWNZCr1YnXryaSlRUu06mYS7XrSF/nkyp+iZz4WFxw3wirvXKZB8c++iWgL
	 foZnZQmrnEitMW1AxOLCpFX2PqlOmlZV7jAXg7CyZUy5m0W58R49ILxu7XwQklQ7qRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798193377;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
	b=uNcg5rI0RXnoiXO/SD20YdBFPiDxSbkwgNupsXY4BhYkiDHWXRfsvuxJ518Y4u9taBcG
	 MTLCTNO9rUbMVpQsbLlf7Hh4Dmo600rZEzFG3mfisqrHFEHmlcREiTtu8zANBkwUl5AJO
	 6JcPiBT6eeVGYGLU+g75DBnTt2Q8hsCuOL9a6VZe+z3gl+XPFgSeB3FPYizR+urjkCw1E
	 r2n0HNCR+YusDBYgYMuTknJjAx6yTazgR3KVzyASDTpP9KUykI4AbytctYCSucHoLT0Ye
	 JmvhVgCyIhKx25ZG+KDQZaok2I6CmIHkVkncO7Tg969tlLKkpUmCkq3JTGl09s8Zv+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JGwHN7jE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ww+AQpBe;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76E1606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 10:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B76E1606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JGwHN7jE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Ww+AQpBe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798193375;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
	b=JGwHN7jE2JYMkTZbG1xxM5phV7+jxXr+3G/hvu3snpFJ3c+Kh1bquyYU33mYAtHVsG4foB
	uyJmZ4WexYsHz08jl/O9xD5ZpyrchSnyg6l+OWj818QnRK+10mlN8zicry0VLmRdKaQb8z
	JqQ/7g7knbjTiePAKN1ZaVyJMykAzU0=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-34-hnikJy0HMCau72NK4h7oFQ-1; Fri, 25 Dec 2026 10:09:33 +0000
X-MC-Unique: hnikJy0HMCau72NK4h7oFQ-1
X-Mimecast-MFC-AGG-ID: hnikJy0HMCau72NK4h7oFQ_1798193373
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bde266c90aso13372415e9.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:09:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798193372; x=1798798172; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
        b=Ww+AQpBe1bB1oBBm+/IjaSCYfPAyT1d9JK6MTkbJqtqTN+iRG9X+rJRV+ML0YTdYba
         NJLNk4e9Yesk0aY6dDI9JtBqBdRAYsWIvGnt1DAyaN2fl89/4FUzPt5nWq6tl0JtG2e8
         XMXMQ64QiG+crP2O4r5UmYAVP4dvvVjhXB0ZLE3hcN/n9tjngng5BlA19u1VRRLXwTRj
         T2q/1NBmlx9Cnko0EIkbvbVu2eFuRl+/0KzOmXhtO9/raa7xqFcCeV9sCIUDGpy1al1I
         AH3PzRuz4w93xqV2SHhLTiH3puElNMH3uf7V5mkWAUWfo5NaLnlGnSBVDiNig+b6Lpd1
         L4fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798193372; x=1798798172;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jhYCwTSW9Nn2Di7Ii50Mpd9aVYd5UU5ROW/7ak9/gVo=;
        b=q62XIU0B/zaZolHGSD7SAKzYprO0dBmoccxWfJkALelKp6xrN0UTMETCDGLH5yvgRm
         fGl+hDin4CmRueORtUanJEisw8H2QuytGY2kABNgdg7fhM8s+pjHD6C9LzhLb3TKu499
         TEEf6hwQVKEawFhXEIJgMjBF8C+mNOFhiGRIT2TkhE0PfHdFOy6FEmOuI++5XsbHRRM6
         LINa998t7T97Xc49Te2HCKFkjGfxwRVj0YI9OjlctdTVYqc2Ox2FMdqYaBQIW5Tbs0FW
         L2h7bciB67rYrIheh6eRXtJuhkyVpCy6VNKWX7GMCjUS0vzuRaMYc8/EhpgHfIcU3+gz
         VNHw==
X-Forwarded-Encrypted: i=1; AL+hErHvdttzsuoFaJCi/yegVwVjjrcdkbIgxLoXkFX4yrVuOEmYhEP0yMybqa4f3EiLCMGt4nXU/ZU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1nveL8CoYuaGaxM3r8G3ZncNSGhLmdDRMpLyvGse+g24piixu
	oMJGb7r0097IJZPuDomNw22M557BaFI8+m9q1QqnKiIosuLBf100YTAG+vhH1vAsmPfiqqGXxe9
	76hp8U3cJcLpy6dmk4tLW/1XnUgnT9Cd6KUYCVzvxcpEDf1Y3NAKIgFMFPQ==
X-Gm-Gg: AZFdTZcUXd31eYuXQItno5FVc44QuoXMuRofsIpVdqqkE0M2KbLF3GoSEE4poU7aw4b
	oJ7xKuund9Z43KQcSIVLa+PahY2/qgQZqNX5rI/MwlhTS44vzpy0Zrol3Pm2O0mXdy0xP9XrXM0
	D0bXAFb67HadjxgJXA3G8eUfYIOPPr8DOFdoZMav0u3RHPxWsOlkTtNrCxLd81cEbruZdzDmJWT
	P5IznQ8Wq5JqvNrVmMYAp423I5iiPldMjh64Gq8Lug5gbuXWxnAEANAUpUBtMCAs4CMaNSBouXV
	cPFrIxT31RuOw9URWMSMACX4AkkKv8xsQy+TjOTSYIZnri/lg3dPUm3MYSJyEyRWYbj1K49yE8h
	tKJrt40WVJ+pwRoNyz6J1IpRHXJk8QwdzPlZOHm4eDVz0Dkx0xRBu9A==
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr160186155e9.4.1798193372555;
        Fri, 25 Dec 2026 02:09:32 -0800 (PST)
X-Received: by 2002:a05:600c:8b84:b0:4bd:d20f:7999 with SMTP id 5b1f17b1804b1-4bdd20f7cf6mr160185715e9.4.1798193371969;
        Fri, 25 Dec 2026 02:09:31 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32ab1sm538745025e9.3.2026.12.25.02.09.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 02:09:30 -0800 (PST)
Date: Fri, 25 Dec 2026 05:09:28 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Mingshu Liu <17868388227@163.com>
Cc: jasowangio@gmail.com, eperezma@redhat.com, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, xuanzhuo@linux.alibaba.com,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org,
	byu@xidian.edu.cn, Mingshu Liu <26031212613@stu.xidian.edu.cn>
Subject: Re: [PATCH v2] virtio-net: ignore announce requests without
 GUEST_ANNOUNCE
Message-ID: <20261225050900-mutt-send-email-mst@kernel.org>
References: <20261224154417.75606-1-17868388227@163.com>
 <20261225031413.95196-1-17868388227@163.com>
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
In-Reply-To: <20261225031413.95196-1-17868388227@163.com>

On Fri, Dec 25, 2026 at 11:14:13AM +0800, Mingshu Liu wrote:
> From: Mingshu Liu <26031212613@stu.xidian.edu.cn>
> 
> virtnet_config_changed_work() acts on VIRTIO_NET_S_ANNOUNCE whenever
> VIRTIO_NET_F_STATUS is negotiated. It does not check whether
> VIRTIO_NET_F_GUEST_ANNOUNCE was negotiated.
> 
> A device may use this status bit for announcement only after
> GUEST_ANNOUNCE has been negotiated. Checking the bit unconditionally
> means the device cannot use it for any other purpose.
> 
> Ignore the bit unless GUEST_ANNOUNCE was negotiated. Link status
> handling is unchanged.
> 
> The issue was found while testing virtio-net feature and config
> combinations.
> 
> Fixes: 586d17c5a01b ("virtio-net: send gratuitous packets when needed")
> Cc: Bin Yu <byu@xidian.edu.cn>
> Cc: stable@vger.kernel.org
> Signed-off-by: Mingshu Liu <26031212613@stu.xidian.edu.cn>

Acked-by: Michael S. Tsirkin <mst@redhat.com>


But this needs PATCH net


> ---
> v2:
>   - rewrite the commit log
>   - describe the status bit handling instead of the observed
>     feature set and status value
> v1: https://lore.kernel.org/netdev/20261224154417.75606-1-17868388227@163.com/
> 
>  drivers/net/virtio_net.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 5eef2c3..0e4e9f4 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -6369,7 +6369,8 @@ static void virtnet_config_changed_work(struct work_struct *work)
>  				 struct virtio_net_config, status, &v) < 0)
>  		return;
>  
> -	if (v & VIRTIO_NET_S_ANNOUNCE) {
> +	if ((v & VIRTIO_NET_S_ANNOUNCE) &&
> +	    virtio_has_feature(vi->vdev, VIRTIO_NET_F_GUEST_ANNOUNCE)) {
>  		netdev_notify_peers(vi->dev);
>  		virtnet_ack_link_announce(vi);
>  	}
> -- 
> 2.34.1
