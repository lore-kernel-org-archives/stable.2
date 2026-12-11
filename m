Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796985404;
	b=NZzEN4ux/DHCKGapjyPD0b0Tn1dMnZQkOMCexugsrragG7h1LknUdBxL//7XmY0lW3v5
	 pULiC4pIyorzfieAm1Tv0E8VwvExbxn3uwQeO6/dGi8mwasua2Qczmv+5ok1G+nG3Rq7v
	 BsZZNF0v2aGWypXa35X7Zf6hUlKgOMb0jr6tiM1EnskHVx/Gh/h6phanTITtjyCOiHYwJ
	 SNNBUsn6ZgRVtcjr53eJu95DAU0pezl3NXFS2ex/I1xYkPXLO6Ri3IJiVwV7ophswk1R1
	 V+nDbD0JQ7IFrsjJ+hAuOasd67j396TjSH9B9q9G13y+ByAZltzy2z/AAFHka5uw3Yg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985404;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=q4lHaKtZUrIRxZznT/+/o9qazSPai0thDhfXJxWYA0xpWq1WW6KcbZSESaXVnzP7LQAn
	 STfp4M+qCoFPGYuT+cyGzna+RyvA1VDs+UdBdy8xY1lzhhWMVXsDCWfWo71+Sx/8Mndma
	 w63WiLD7xXcHEtiJMa+zOc9KmWsgHdIj30Lch46VZjrwDm9OjEK2T0b4OCjkmyYlDgzsw
	 mBtskNsxkMTPKvnglUig/t2EVfxiyR7yaOAFtV/Yye9O4Oc07YCfMdAeMG36bDVeIkD2u
	 MpT+mSz8YE1GXEjxe9PfOeouNCAow4RGryjAic0RbpMQFBCZ/VVT3Nu3vPEBMczbj7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC8jX4Gk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADD66606A339
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 10:36:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADD66606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ilIiXf5n;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NC8jX4Gk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796985402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
	b=ilIiXf5ndA93gjQ8TPyu21FI1b2CYDrxF+Wy7yrFi/0GBfFlyCD/Lg8d6SyhfDVZatfFLI
	JAtGZ13755qojOSIpw2UVidUIgrB5LLMpOj78vDny5sBkKWLbM35QHN8m5UfP9eSrgoZ4i
	EfDxQBDMvVeaCnzDnSO7dS8byCl/lUc=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-364-1BUNcJ3APN6QuGQH66nweQ-1; Fri, 11 Dec 2026 10:36:41 +0000
X-MC-Unique: 1BUNcJ3APN6QuGQH66nweQ-1
X-Mimecast-MFC-AGG-ID: 1BUNcJ3APN6QuGQH66nweQ_1796985400
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67c0efb7b97so1393859d50.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:36:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796985400; cv=none;
        d=google.com; s=arc-20260327;
        b=gOwdV5wjtdpIOmWRGDTO9+op00ZahdjT2IxGse+/rQOMR0yX3NAZQNC2eISMFIUq0Q
         UFwJJw+h3OPELoc9ub16akMl1jBoe8aK2kVqM3QQvTg5xbTdl0985+/eGsq5KaKj1zh6
         DNZw2JfsbUBRgG0u0pUtZmPwHsOKgKaoRS1mRucoFlcxITNYcrSvzbyaLw52rmpTGcf5
         QRCKVo56HjjFiB8K5lhn0IwveLJ65RhfgLNG8KRha8eWlW9355F5ovHA38LsAmdUBFXC
         hvzTWITXZl0vndf7+7WFkCdf21JVj2J0+zI91oMXJnvkWN8rqfpSD4ewP49AlPsJyDKb
         FpKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        fh=eCyM41L1HiNJyX42gxCUq7uRHvyXeAj95UOP1BHaV1M=;
        b=culNU42aoN1IB+/AxSgzcf9CkH+h4HlvooH2vk3VMM07PeW8fiwrQYw6DKGzmpPz17
         4VeUIi/Gbga+iw5ku/Ep/U5NzHXOD33xYWpKa6tknEAr0M0l5FgmAqkDQ3gVvyn0H/Y9
         QluNg4JxemEE0Rh1o1Ou2qZt1In2AutskASw6AiOOFr+zTkyD8RzZie9OnCfpFC2ULK4
         l1NpahQWmCx4bHTwbC5pkRgTzsqLGWgAbGCxtFta6Bp3H06ge0LQtN72o7pt0tHqMaX0
         gU+wYbVf0CtWfAElpUp+/FGfnChldp/ic/AfR8TftunpGDzpz/sNrGlHmWsVOzLWoDLG
         CH6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796985400; x=1797590200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=NC8jX4GkCKrp/aeLl+yqgG+PfRykz4srjUbuoxq88NWg92IH5BIcEAcZQx9cHLuJp+
         MMI9Z/BvHvA+FRfo4VFMMAdvhVD8rS6ZuSfMFVXIks6z8/YxKUrRLnUqu8v1Ldsg4PDK
         l6/HcR8vheMOrlEFs6RbolyAeesfXKxQT6VeZvw+ckydsRVbrevelB9IdzXMl2Y+SVaj
         WNXtRXKtJOoA7xFN8HQFS7GMzGxiPFUCSYCDApUQsmuATjvZpWNr4c7gXVIaukuzq0SV
         1qGihNvSwdWmTj1daqVrpX9mk+vEDzN7TN2c+vTgVo8VqSRHMhqA0YD1vBahP9ftyHaz
         h4PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985400; x=1797590200;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EQULw37NnRfkQHHlDeM9uCKHoBaARP911OJTIdbZv0o=;
        b=Vbi00fNbN7Ow1gp5PGKI9GZ+Ynktsg+9biHSwN0EqkMNIXklRt6Ubn6+oDHe07gw1Q
         Eu/KlpvJB7I49h0SWSGDQx+LVfclzcdry2lcPddQj3ZM9lPdBKdyw6QyxIZzo52Al223
         LGNwNu+O2U4X0wrQ6oiXXpaKLtX4jp+yOBK1mi2DJxQUpQFYjUkJW/yjC1VWIiNiAkBY
         n3nRmDSA4pulom4OMwbWAblHDTXkS06nH8AYrFHvt5vPEfPASv60sh1bVb67+7Jtn5IX
         6aXwzkHY0CkVWZwCR8bR1h6/S3qiuJaTlIN83TmZLi3eLvdjvtk4DFipRYcFksBAEytP
         AVPw==
X-Forwarded-Encrypted: i=1; AL+hErFk6SukTc15n8UtAYLhGc+QVGc42/gy96DLHgCE+O/uNgcn2LWtCEy+339FKy5CC5+6/RyGMKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z8IudqyNbp5Us7AF9ypnw3RK7lx1OzUiSP2qI+jTOp2K8MNLPJt
	/zL8maq8N1SPGVwzYEGJbjBU8qcrMUTs84uxxak2ew32dO+wYQR7jOZjpsrMQ1fHDZQddVZ4Wic
	NpI8bwEa9ScwcpQPP1FhJCpMITMO9vJujm5Q9okCPkO+beabHj4/dtVRr62l7+l8/W3O9YtnySf
	MRTR8K0OT4LRvyYawwXT8Ro7wFRDBOGx82
X-Gm-Gg: AZFdTZe/SVmZgwiZwk0YNMxfAfNx5q9qTsLkEqiBimgjb/n9S5El3XORZp83UziSN1V
	m9rCGb5y7sQMFxv9A5GSLV0X6AXcwEbaHX2XTkFe8JXLSJG4MvYbBNI58fABI5xGBd1YhpHpSi6
	iObmFcEOZlDEB6HnhQYouOASMOzy6o+2SIG+XkTKRgWmsH/qPdAB4rQw2YOGBtNiZ14kDBF/hS8
	S0logPtpCSWzvueTwWdvFE4xCUQnB5+rHaH0V5+Zeh7csJBqZUC5et53T0=
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id 956f58d0204a3-68050037fbbmr1380906d50.49.1796985400239;
        Fri, 11 Dec 2026 02:36:40 -0800 (PST)
X-Received: by 2002:a05:690e:1447:b0:66e:54a0:cdca with SMTP id
 956f58d0204a3-68050037fbbmr1380887d50.49.1796985399712; Fri, 11 Dec 2026
 02:36:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-2-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 11:36:03 +0100
X-Gm-Features: Aa3M54oKZOX9BJ2dK3X6SWvYWZDlt1tQ7LqlbieldmSGogce4ZZuRBUFBTTIMfs
Message-ID: <CAJaqyWdgZqKedD6kLmUS=3f5JRdTAgcSNBK19psyjvXOb=U5hA@mail.gmail.com>
Subject: Re: [PATCH net 1/2] virtio_net: restore the MAC address on resume
To: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: netdev@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	virtualization@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 6:00=E2=80=AFAM Haishuang Yan
<yanhaishuang@cmss.chinamobile.com> wrote:
>
> Suspend resets the device, which puts its MAC address back to the
> default. virtnet_restore() doesn't send the address set by the user
> again, so the device filters on the wrong one and drops unicast packets
> for the interface.
>
> Since commit 123470748205 ("virtio_net: atomically disable rx mode
> work") this shows up right after resume. Before, a device that comes out
> of reset in promiscuous mode, like QEMU's, hid it until the next rx mode
> update.
>
> Send the address again before the queues are enabled. Move the code that
> does this out of virtnet_set_mac_address() so that both can use it.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 address 02:11:22:33:44:55
>   ip link set eth0 up
>   rtcwake -m freeze -s 3
>
> After resume, unicast ARP requests to the new address got no reply and
> query-rx-filter showed the default MAC. With the fix all are answered.
> Also tested with S3 and hibernation, and with legacy devices with and
> without VIRTIO_NET_F_CTRL_MAC_ADDR. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 65 ++++++++++++++++++++++++----------------
>  1 file changed, 39 insertions(+), 26 deletions(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index 1cd64f9e12e7..da6dd52c58ed 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -3667,45 +3667,55 @@ static bool virtnet_send_command(struct virtnet_i=
nfo *vi, u8 class, u8 cmd,
>         return virtnet_send_command_reply(vi, class, cmd, out, NULL);
>  }
>
> -static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +/* addr must be suitable for DMA */
> +static int virtnet_send_mac_address(struct virtnet_info *vi, const u8 *a=
ddr)
>  {
> -       struct virtnet_info *vi =3D netdev_priv(dev);
>         struct virtio_device *vdev =3D vi->vdev;
> -       int ret;
> -       struct sockaddr *addr;
>         struct scatterlist sg;
>
> -       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> -               return -EOPNOTSUPP;
> -
> -       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> -       if (!addr)
> -               return -ENOMEM;
> -
> -       ret =3D eth_prepare_mac_addr_change(dev, addr);
> -       if (ret)
> -               goto out;
> -
>         if (virtio_has_feature(vdev, VIRTIO_NET_F_CTRL_MAC_ADDR)) {
> -               sg_init_one(&sg, addr->sa_data, dev->addr_len);
> +               sg_init_one(&sg, addr, ETH_ALEN);
>                 if (!virtnet_send_command(vi, VIRTIO_NET_CTRL_MAC,
>                                           VIRTIO_NET_CTRL_MAC_ADDR_SET, &=
sg)) {
>                         dev_warn(&vdev->dev,
>                                  "Failed to set mac address by vq command=
.\n");
> -                       ret =3D -EINVAL;
> -                       goto out;
> +                       return -EINVAL;
>                 }
>         } else if (virtio_has_feature(vdev, VIRTIO_NET_F_MAC) &&
>                    !virtio_has_feature(vdev, VIRTIO_F_VERSION_1)) {
>                 unsigned int i;
>
>                 /* Naturally, this has an atomicity problem. */
> -               for (i =3D 0; i < dev->addr_len; i++)
> +               for (i =3D 0; i < ETH_ALEN; i++)
>                         virtio_cwrite8(vdev,
>                                        offsetof(struct virtio_net_config,=
 mac) +
> -                                      i, addr->sa_data[i]);
> +                                      i, addr[i]);
>         }
>
> +       return 0;
> +}
> +
> +static int virtnet_set_mac_address(struct net_device *dev, void *p)
> +{
> +       struct virtnet_info *vi =3D netdev_priv(dev);
> +       int ret;
> +       struct sockaddr *addr;
> +
> +       if (virtio_has_feature(vi->vdev, VIRTIO_NET_F_STANDBY))
> +               return -EOPNOTSUPP;
> +
> +       addr =3D kmemdup(p, sizeof(*addr), GFP_KERNEL);
> +       if (!addr)
> +               return -ENOMEM;
> +
> +       ret =3D eth_prepare_mac_addr_change(dev, addr);
> +       if (ret)
> +               goto out;
> +
> +       ret =3D virtnet_send_mac_address(vi, addr->sa_data);
> +       if (ret)
> +               goto out;
> +
>         eth_commit_mac_addr_change(dev, p);
>         ret =3D 0;
>
> @@ -5813,13 +5823,16 @@ static int virtnet_restore_up(struct virtio_devic=
e *vdev)
>
>         virtio_device_ready(vdev);
>
> -       if (netif_running(vi->dev)) {
> -               rtnl_lock();
> +       rtnl_lock();
> +
> +       /* The reset reverted the MAC address to the device's default. */
> +       virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +

I also think the comments do not add a lot in this patch.

Apart from that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

> +       if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> -               rtnl_unlock();
> -               if (err)
> -                       goto err_destroy_pools;
> -       }
> +       rtnl_unlock();
> +       if (err)
> +               goto err_destroy_pools;
>
>         netif_tx_lock_bh(vi->dev);
>         netif_device_attach(vi->dev);
> --
> 2.43.0
>
>
>
