Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796199384;
	b=HicM1+g1fEYxL/JYUXKz63AZFPXqEr+HduocyRfmFlIqqZmH8btrI77M9w9oqB4pKoDz
	 kBxXDVpVCSEVCYshBqx3wj/2nWFVtVNSkiMCSwTMJ3icdgLvNpkZ6mJ8JswTkLjU2k+K3
	 yrD8QukUcCAtLsnFXc11ITc6IDW4m8Jv/M8RUuGqF/VKMT3vedNqsXh67/ke9ziORxFSD
	 gNvk38adBD+KNqWh3EJa5mRUocGqzeNM1AgtWeMUWU0X1Useys0BxvfkMtyu2SRJOCsik
	 I0GDF5hSMrjpdz6KUnxEqD18oZU+WKg7B5VsJx/AZ3ebWCYINa+zD8gnzbaojUsaLCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199384;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=KmLbcIMdOWE0OdjLCqy3+I50TcoAvTOAU92JZhnPnDJuOenZU0hgxPeoDNWQH71MJmNm
	 u3qZz+xXm2rkLf9b6EulBtdoggwjf4+6NHRgfkJ+XXyz93aT7z9PMFVYcVpDzlQSzH4k3
	 AY7SXdkZb711aDCtoHVAl8w2l4vxm09oak+6mR2D4p76wir+XdXDag194Hj3JEaWo0XVH
	 TxbsLntdZ5Bh0qJhesCJrzA4RwHTcyCrbhxD80Xfe9dn2D8jNi/EJu4hpvaFXWIrcRPrC
	 vAPIJKxydecznZ7YnFyZ1/sufzlQeI0Mvz4sW4jFaaV84F9xw2xB3vwEbt3PW74eheA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iv8LZGPw;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D57FB606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 08:16:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D57FB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iv8LZGPw;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=e1mbb+CE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796199382;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
	b=iv8LZGPw0S2/aI2TQY/EIceBy86e32btC/GowfoHOKCMUZYA8HM4t7FC3xwIjCerZgHKyH
	1mz6x5KRqJMmyEOkEgN0AcEVidjozlJrTaNWM7mWlNkBJCGvHpVjSxt8wa7Uvi7cVLcKpg
	nIdRFI1ZRoQpD0MAazRYJvHt3Pz/jlU=
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com
 [209.85.128.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-386-weFIACZQMcGaljZkDHmQQQ-1; Wed, 2 Dec 2026 08:16:21 +0000
X-MC-Unique: weFIACZQMcGaljZkDHmQQQ-1
X-Mimecast-MFC-AGG-ID: weFIACZQMcGaljZkDHmQQQ_1796199380
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4f7d6b98eso195788877b3.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 00:16:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796199380; cv=none;
        d=google.com; s=arc-20260327;
        b=AhmLygi3tr1rkwGTmxolYZVKrB6MmFJRHxhVFYh+WBjfi2yMlzmk7hzLT7tUXCDYGh
         sTbWrqcd/Iw3+9S1bOr7caLUZ/8iXkvk7A7TxDcuuLpdVw3kI/IzsuTofsGEuwDsau+b
         Vi6cJHxpQCIRB0lbwylSHhk9KmNsyy7IJ30mrgTWwc3mIkc3wbcdanX+WGtlPszehaGv
         CW5/1gSuo/Sq0L0uNnE/v10mEURCo6Opeqn1vL6h1U8bIddRX77XJroC+8R5GTNC0gcd
         /hFyOLmgLK5L/Ls8TXhjN58qVNh5rCaIWR36WlKgZi4qC34cHkUU4ZMnHwW97Dw5tBQe
         lJ/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        fh=hBMibGUvLzMDJYr/79b4YDYcsJsUGY19+2jnCPDwats=;
        b=pZDUR3xQdUcAdOI3cyE8+dm35BoHmThk/iLXl7LNNOCZr/Te0FrvNRB/cHD/n54c7c
         /vKVv6RUzWXGS53VXNlbVfq/fMrId62DehtYEez8upcBOjsYKxu/tUhVYo6zyjeW6oOC
         WcgnH9sxcpXVRtPb1R1D/7Njq0GJk8D4LaG3mFe5Q97bV+UMMh4cwj1SMJEdIe4JX9er
         nRLqoymXWfsCMYxgIkMuNS99RF+JSsB4lz1J6cPBKpS1T/JWNQcjmXn4aZRNBIr/Dsdg
         boursTugQWS39vEIpTbmbLtkpl72hGz5WXMTjiCVfDYGK8DjwyKHPJM+cbomOfjxZYFX
         QJBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796199380; x=1796804180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=e1mbb+CE7iL2cJibHpekL5p6JhFEyjO/yuzZs2R3spKbRBAUBXO888XMk+/rC9RRmw
         U0tK1k7h3o/qCRxlELQVQh+eOHXaK6qQ+jPhCWrv7a564T4+Rsbbi/L+DjWseqkTO910
         n6ehPzl7aRTBQfiJJQFM2dj98CEZFUJkWA0UryQi4qlxV8PsV5WLNNFTPcMkZNkEQar9
         kGJsblD6UD0ZJz6LsJepyXfbyWD4AijULefZCBq9KKdCtut77NqtoaVrQZNQqcuFkgVu
         HUrxLAHxfwwqGuIVqocqIFTsqRvHoL2R6LPvvfam6w9s7yEa4QFppuj81//dK5K6aKgu
         Tgzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199380; x=1796804180;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2L+8RT+Z0ITQDuk0eDzr8LXBwfhKURwxaHys0K9F4I=;
        b=nZ891hwq2w/3YAinA0Z6hVOuDtIyT84s3Vp6cW40+UqorjgsXx7QKxQi1TS5QxlStl
         GI1jCkwD30zh4ZKQEsYJzQ/ujfxZVX/PSmrC5Hxjia8aGoRc7Ul72syop0/QkuGfMxWN
         Ug0Gu+6Ox5IFGsP1kbRkHIUrdjXFk6YWK8pWRrynL43xzYXjbCj39DeU3XVPPsur/rsh
         244055fkwumjrpe6n8LFElpytemj/T1nV9h3Ywo1Swj55zoW9UrTP8tpAvbGaMYaIDuj
         re3lQ4Huezy6pfHQ8EfhzJxssl/VPsMs19muCnY1CSEqL0XyCgVonez47YYzZxVV1CFq
         5b/A==
X-Forwarded-Encrypted: i=1; AL+hErHeY+2fVwsJiCmQQcCIiDNJkg8oUJ5sfBoCCw+i6xixj+aMV7ts5GGYHEMfNm2IgLR5KB060S8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1NBJ55hVN0EbPorVulVGzKvYUFrGJLXYP9jy+KulnUIjaVBiy
	ov3kqjEx8W8CYTrq4rZJsvi/Y9Xm7YjqTVmo/k8XBpLzkEdhRW3eH4hEbHkyYw2stdsSIpSn35R
	C4SktEwQB5JA/Txw7CDE2HEors15Hp3ew05NLOYhQHUnvHIV5Cs6fA1kAzauHcENjY3WaoutqyP
	6HGQyoR3eD1Xu3LA/9gQWqlz808JsKs1lu
X-Gm-Gg: AZFdTZeBjhwKYQka3FzU0wP6ZLHsNYsJpjqQNAq465JFBbgEzptgH6CQYzuOF8iBnZY
	8jeTJX9fWpTcFBdt+vzcunQjC5ZXWJKOuXQGu4tZM0lRH15DwncigYLKRPf8jUUQGX4o9eZiTCN
	TPQXndWzjzF5Gh3pK++ycJZ8jELJBRKFA0otPM3PEZmrReClPAemrku3olF4LR2EfUX3Hqivxd0
	KXYxbzbvqm66rmyxfNIuLB47ZDj0uWWLzHvVm6pq8hcUMEjC5/9i4JSLao=
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id 956f58d0204a3-67df4407a4fmr12279892d50.16.1796199380355;
        Wed, 02 Dec 2026 00:16:20 -0800 (PST)
X-Received: by 2002:a05:690e:d5a:b0:67d:bcde:a161 with SMTP id
 956f58d0204a3-67df4407a4fmr12279882d50.16.1796199379745; Wed, 02 Dec 2026
 00:16:19 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
In-Reply-To: <66327153423e98bd10778bac1f29c26ba633e02a.1796163071.git.mst@redhat.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Wed, 2 Dec 2026 09:15:43 +0100
X-Gm-Features: Aa3M54odycDvkOWTZ7RJ_Fntoov0bkonKFVNZdjFCEsvn5GiqpDNAhiAUaA2-TM
Message-ID: <CAJaqyWd2ZaZAie1-=-CFc0_L2LTehKvgV=cMA3cq9KiJ9qxxsQ@mail.gmail.com>
Subject: Re: [PATCH] vhost: reject used ring batches larger than the ring
To: "Michael S. Tsirkin" <mst@redhat.com>
Cc: linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	Seohyeon Maeng <bioloidgp@gmail.com>, minki@morningstarsec.dev, YanXin Li <fadouse@pm.me>, 
	Jason Wang <jasowangio@gmail.com>, "David S. Miller" <davem@davemloft.net>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, kvm@vger.kernel.org, 
	virtualization@lists.linux.dev, netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:19=E2=80=AFPM Michael S. Tsirkin <mst@redhat.com>=
 wrote:
>
> A compliant driver never has more than vq->num buffers in flight at
> once, so a batch accumulated before used->idx advances never exceeds
> vq->num.
>
> Reject used count > vq->num in
> vhost_add_used_n()/vhost_add_used_n_in_order().
>
> Cc: stable@vger.kernel.org
> Reported-by: Seohyeon Maeng <bioloidgp@gmail.com>
> Reported-by: minki@morningstarsec.dev
> Reported-by: YanXin Li <fadouse@pm.me>
> Fixes: e2b3b35eb989 ("vhost_net: batch used ring update in rx")
> Fixes: 4afb52c2af44 ("vhost_net: batch update used ring for datacopy TX")
> Fixes: bfcde6b64769 ("vhost: fix dirty logging for in-order used ring ent=
ries")
> Cc: Jason Wang <jasowangio@gmail.com>
> Cc: Eugenio P=C3=A9rez <eperezma@redhat.com>
> Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
> ---
>  drivers/vhost/vhost.c | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
>
> diff --git a/drivers/vhost/vhost.c b/drivers/vhost/vhost.c
> index d1831f4e09981..a00151932e4e5 100644
> --- a/drivers/vhost/vhost.c
> +++ b/drivers/vhost/vhost.c
> @@ -3181,6 +3181,7 @@ static int vhost_add_used_n_in_order(struct vhost_v=
irtqueue *vq,
>  {
>         vring_used_elem_t __user *used;
>         u16 old, new =3D vq->last_used_idx;
> +       unsigned int total =3D 0;
>         int start, i;
>
>         if (!nheads)
> @@ -3189,6 +3190,12 @@ static int vhost_add_used_n_in_order(struct vhost_=
virtqueue *vq,
>         start =3D vq->last_used_idx & (vq->num - 1);
>
>         for (i =3D 0; i < count; i++) {
> +               total +=3D nheads[i];
> +               if (unlikely(total > vq->num)) {
> +                       vq_err(vq, "Added %u > %u used heads\n",
> +                              total, vq->num);
> +                       return -EINVAL;
> +               }

Putting the check here returns -EINVAL, but some buffers have
effectively been sent if the for loop ran any iterations. But the
caller cannot know how many buffers have been sent. Perhaps the check
should occur before the for loop, ensuring an all-or-nothing
operation?

The caller is already broken if it performs this operation so this is
a little nitpick, but recovery is easier that way.


>                 if (vhost_put_used(vq, &heads[i], start, 1)) {
>                         vq_err(vq, "Failed to write used");
>                         return -EFAULT;
> @@ -3245,6 +3252,11 @@ int vhost_add_used_n(struct vhost_virtqueue *vq, s=
truct vring_used_elem *heads,
>         bool in_order =3D vhost_has_feature(vq, VIRTIO_F_IN_ORDER);
>         int r;
>
> +       if (unlikely(count > vq->num)) {
> +               vq_err(vq, "Added %u > %u used entries\n", count, vq->num=
);
> +               return -EINVAL;
> +       }
> +
>         if (!in_order || !nheads)
>                 r =3D vhost_add_used_n_ooo(vq, heads, count);
>         else
> --
> MST
>
