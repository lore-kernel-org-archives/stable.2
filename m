Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103755;
	b=YBfselUJdO/7hdSSeo9h/ciVDVrB4iPs4HmKGeGbK8t0Wle8/9Kvx7x6Mtx7vIBhZ/t2
	 qSdrvSPleVnWi3PtjoSeQ2p8lVPSiRrQ4QCxB/fs67B17LOGYOjHMorENG875ImkBoemN
	 X0bZOqwUr6vYEuBlOQ5RuVQRA7JI0ALUweFmCjrwxKPYTpNcYMgOToXqtO5cK42PIlHl+
	 8pAdbvA3pjB8MRm4t3kG04KTmCs+mRYPZ7MnbH0KUAiXZwvgL3WxftV+3/uaHSuT5UKk8
	 N36ikkd7Pc7Po8eeZOYxrpgrJuODr+yGT8hxbfYAzPz1yg9+CH/DATUfxvThHGGXueg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103755;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
	b=nnw1uCwVMsak13lkhvb3Y/zwAUJPuLJkUGElUbgzWh64KrT7ctbs7IjFGQsb9LN6ydDJ
	 rhvXx9OCrSm6p2GpZgPLBILCHEfx8aJ1OSJxX5T9+vtgGDlpaqB1vnr9lwfiHbGrsNIXO
	 cNAX1OqXBTLpfwxraPWsMH7aC4lzgHE3mWvL5lA1dawnOvwO2871fUwfoynSoaoYmsJVN
	 g5tfF5ly6JqLgon0aFcgnXzzv9y28QNol7jfpEIUJDnXkKfhXELNcGRF9n13GlgraaPhQ
	 rTc/wJy1KtV9s7PvOXYMSa+ETofZBrLcaW+EZaz68nW6QlfbEpfMeKc8BjpvVKhz6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=geYNhuw8;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mafa7XmK;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F31D4606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 09:15:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F31D4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=geYNhuw8;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Mafa7XmK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798103753;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
	b=geYNhuw8evkbw+Es5hFmuMXKsi/ogF4UwpEvLZIZkWl2kZ7wh6Vt1eHB6SbGIR3Bq/ODD6
	9SUE0K7FIaMdCgR0IqgijDqGf+Rkf3wTb+fss6aiwmTYQ/R79NgIo+WR02mtbIiT6W6WuV
	Wu5nvk4D0GjFPJJ+oD5z/UzDbU3TGBI=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-518--ctqWe6SMnagQW-Ac8sH4A-1; Thu, 24 Dec 2026 09:15:52 +0000
X-MC-Unique: -ctqWe6SMnagQW-Ac8sH4A-1
X-Mimecast-MFC-AGG-ID: -ctqWe6SMnagQW-Ac8sH4A_1798103751
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4efb08a84ffso1881922f8f.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 01:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798103751; x=1798708551; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
        b=Mafa7XmKZH/ao/4Fi9jr+cbom5eyxE+CBkmiPFyZSTPm4AJVKJESWILs9RZD6oUJeu
         qhAPMOpzTx5zQiEVeaipneMqn3gn02RORD4Ov68GaQwCx+zjkiLGCk8wXb2TJylcXWGq
         Vz946NNtr3z/KaybpKzuSVnCI6CcNcvV2ZNv9Q/mzP+twB8QMZy7na0I/GGjlFYbC7F3
         upeMeID6caYSn83fZ9ZAlAYMPFYCGy7/t6hd/TizvY9LqfhENWJQ4gU/w12FjZzwn+lv
         iAyXE0+WKoyIg1DNtRw1Fh8HwrwmRndoSxZjlDilbYScEV97BAqsULQplQgQ6GMyO45X
         cB8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103751; x=1798708551;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wPobQAxmpphkUX42/ggNygYPPJPIDc6g2FfF8U4O9NA=;
        b=j2uT1C14sEEPBKU+wu2OfG0zd7K0qRbbgNZ6XE8636iKMaqNe8jqDIPcTKA7U6auE9
         U6fc7IxO2y/8UDcuTbwYzmKS995yiA/wIA3jYYeCz9YhDkUSiarJit2gXKqRfsH9ryUU
         65YXVgofr50d5itr/Y7aPOIKLO5Asmw38LbfkKpBZDkBG3H2ig2TBc6a7hf5blstXGz9
         YMiD/iCwqtpPyV0SLwyZNHRXaP0wAX3u4fPALu22tDRrQW7IZew910UZ25oIfLWKz74+
         w5efV2VOB/0LRcQJplkyrMci3ZjCrQbL/ctAacDV3WXD6ybXKlV48J6eLWf6JPPU3UcQ
         x8vA==
X-Forwarded-Encrypted: i=1; AL+hErESNdPdlZhaoHQzLRf56jACDjiJ0sCs8KamKyqZIO4z8VSUsK1C61X7y4l4bkYAysR3aupouwg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4fmvc2ApfwBQqiWUw05G1cbwhj+rrM3ZLuBLbEu6ebsBhSJ62
	nSAiquDRC1HaMI6IoR1wGmah8IWWijaEo72gCJwRcGEA9fDxo6soF4OkVkEs4uID2M7NuvBK3/T
	4lhC2jUOpPPkOOx5veBAdsQrU4QRLjzr8zBM0zXKymy76147Kbhb+zZnx/g==
X-Gm-Gg: AZFdTZfeteoSj+y1LRHIVRskOTQKP6tEIgM5glyQpBeHlQF7FRl9DauBe1/2GiUROhy
	Pmf0cc9ZHpynt+GXoW1uDAfi42Oyx9UQJfKdiOPIfomdgsIpbNGdaNHU9/T5zBmjiUdcIRLW5+Z
	SaNOQUSJiL5ie7waP829ZyyANO+lRcQQDGddVx7szjXmL/YW04I41MZhOTnD7MHrcvWZeHyW+Ds
	40Lfw1ys/QULQr1kGHVlgVYJ9CvhGg+dCihI1D1w1Orrzrqqa8yhX2ctI4qSntvqs9o/wKDssg9
	wPDTatYVxdRTMgugHHAfnzApyS4jBO0BpvY8qgyKrt6IkU5zpOIC+ixl+hLzJQlJ5szv+Jor91X
	BMv7oYoxj3k5oJLGMVFDFJ8acMA/mRSwtGRAQEodkWyR48op4583GSg==
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr1360028f8f.14.1798103750623;
        Thu, 24 Dec 2026 01:15:50 -0800 (PST)
X-Received: by 2002:a05:6000:18a7:b0:4f1:51f8:c48e with SMTP id ffacd0b85a97d-4f151f8c75cmr1359975f8f.14.1798103750050;
        Thu, 24 Dec 2026 01:15:50 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm19402038f8f.48.2026.12.24.01.15.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:15:49 -0800 (PST)
Date: Thu, 24 Dec 2026 04:15:46 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Xiang Mei <xmei5@asu.edu>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>, netdev@vger.kernel.org,
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org,
	co+f9eeccae9ffdde11@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH net] net: virtio: fix out-of-bounds read in
 virtio_net_hdr_tnl_to_skb()
Message-ID: <20261224041346-mutt-send-email-mst@kernel.org>
References: <20261223190548.3010183-1-xmei5@asu.edu>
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
In-Reply-To: <20261223190548.3010183-1-xmei5@asu.edu>

On Wed, Dec 23, 2026 at 12:05:48PM -0700, Xiang Mei wrote:
> inner_nh is never bounded against the frame directly.  It is bounded
> through inner_th, which it must not exceed, and inner_th is csum_start,
> which __virtio_net_hdr_to_skb() -> skb_partial_csum_set() checks against
> skb_headlen().
> 
> That chain breaks because the two ends read csum_start in different byte
> orders: here with the caller's @little_endian, but the parsing below is
> called with a hard-coded little_endian = true.  On a big-endian tun
> device the two differ, nothing constrains inner_nh, and
> 
> 	iphdr = (struct iphdr *)(skb->data + inner_nh);
> 
> reads up to ~64K past skb->data.
> 
> The tunnel offsets beside csum_start in the same header are __le16, and
> the UDP tunnel GSO features are above bit 63, so a legacy mixed-endian
> virtio device cannot negotiate them in the first place.  Little endian is
> the only consistent reading here.
> 
>   BUG: KASAN: slab-out-of-bounds in virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>   Read of size 1 at addr ffff8880218a3ec0 by task exploit/198
>   CPU: 1 UID: 1000 PID: 198 Comm: exploit Not tainted 7.4.0-rc5 #32
>   Call Trace:
>    dump_stack_lvl (lib/dump_stack.c:94)
>    print_report (mm/kasan/report.c:378)
>    kasan_report (mm/kasan/report.c:595)
>    virtio_net_hdr_tnl_to_skb (include/linux/virtio_net.h:518)
>    tun_get_user (drivers/net/tun_vnet.h:203 drivers/net/tun.c:1972)
>    tun_chr_write_iter (drivers/net/tun.c:2143)
>    vfs_write (fs/read_write.c:667)
>    ksys_write (fs/read_write.c:719)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:89)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   The buggy address is located 7872 bytes to the right of
>    allocated 8192-byte region [ffff8880218a0000, ffff8880218a2000)
> 
> Cc: stable@vger.kernel.org
> Fixes: a2fb4bc4e2a6 ("net: implement virtio helpers to handle UDP GSO tunneling.")
> Reported-by: co+f9eeccae9ffdde11@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Right, this was in my patchset too but then I lost it.

I feel my commit log is more readable without claudisms
such as "that chain breaks", feel free to reuse
if you need to repost, but it's no biggie.


Acked-by: Michael S. Tsirkin <mst@redhat.com>

> ---
>  include/linux/virtio_net.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/virtio_net.h b/include/linux/virtio_net.h
> index fc9667176f23..3135dae031a4 100644
> --- a/include/linux/virtio_net.h
> +++ b/include/linux/virtio_net.h
> @@ -490,7 +490,7 @@ virtio_net_hdr_tnl_to_skb(struct sk_buff *skb,
>  	inner_l3min = virtio_l3min(inner_isv6);
>  	outer_l3min = ETH_HLEN + virtio_l3min(outer_isv6);
>  
> -	inner_th = __virtio16_to_cpu(little_endian, hdr->csum_start);
> +	inner_th = __virtio16_to_cpu(true, hdr->csum_start);
>  	inner_nh = le16_to_cpu(vhdr->inner_nh_offset);
>  	outer_th = le16_to_cpu(vhdr->outer_th_offset);
>  	if (outer_th < outer_l3min ||
> -- 
> 2.43.0
> 
