Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975880;
	b=Kt9up2LWTqzsJr0OTsrKcHGDtris9syGlBfpEfSofro96muBPjEwOsquW2bSgHSOvoDq
	 sru4cGdd3oXj7JRwkoMDuW252YPFnI6kkm6rxikoqtiXOAhPQ3Q1x+s+R4uU+LW4Mz6QC
	 t1hcno1FPKpQu40eVP1Yb+g31YHmzaAC8flmrlvnUgyCJr1Rkn214p6WYQsZjvdcg+tLr
	 LmbhVxE+XdoI6aSAvtp/OOPgYdrpv/XMzQbIpbq7oo+WJASAW/7P+uK/ONhCVIiuhKkhU
	 8VPf05ea+7qKWEpFDiWtpLGj/rgTxEfFlI2ICnpawDZWfKRA1s+cfOsk40pofhsVwRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975880;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=OdOd0kUMrsW4f/a1b/+RDKL+2IMcCpKLbB1CdjiVDIK2Y/yypqoeV2f+n2YP4eJbE8/t
	 YOLicR92NzW+Sb0ovAcQ178slG4x6CyQyARxzzjSrmAWDaanRJvC5KxUJ4uXN0d5cpFjf
	 MEeHj1/4BGH8/HB7+X5RIeINF1FlJazK/ihBCz6fFrIQiQQHKMklvCqSaGuqbTR8EIV1A
	 q5skkKuyRoBG6rvRK+oWZB/6exFLstCXZqIl4KClmmDo3S9nFP9/FJcP1QyNOinreKApf
	 Lfps35sgzTz/qGkaGdngllXZGxRy5qziJLH5qseIX3iwTw5x1PTlKDfLmglMnTPJjmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i2SSlX6n;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8FD606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8FD606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=VDREtMYZ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=i2SSlX6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796975878;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
	b=VDREtMYZOjyONqHeeLBGrfBL9gbiThUDmo5KTnWT8CjeoUTgA8aiZUwFaY5Mdx+tZXCloS
	gMxmgcbBzzMAjYCJD/jFspgThpf77sEjZGDE0PG4x37N41rMDQhUDWoC2lsdU2huCnYa9j
	bwLacf3wCdHAyu8HZ04T2dhJA5V7iIk=
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com
 [209.85.128.198]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-662-StUq6X5oOOqMKhIPU8ZsIg-1; Fri, 11 Dec 2026 07:57:56 +0000
X-MC-Unique: StUq6X5oOOqMKhIPU8ZsIg-1
X-Mimecast-MFC-AGG-ID: StUq6X5oOOqMKhIPU8ZsIg_1796975876
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b4cc42ac12so6365617b3.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:57:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975876; cv=none;
        d=google.com; s=arc-20260327;
        b=SiL8nbFAg632H4wlp+NdLUWCyYtWgdDX3DrZy1z51/NPp5koBshL1Z2VW1hMcmoER3
         uT1cWi6JkXE2E5PFbCD9yqujmbp0xg6KAD3UfSvZ/ApwmufehXqsV9xTV2HJqwnGx4OU
         3ahwyfQmh349zukKvVTx4KQIDLdWqRCXgouVcmFwyrzCgPlF9hasikNzuGdkGZxNva42
         BU/MwjN/QcxkalevWSFqohMfQzg6e/zRDqmI9/dBmI2u2bNBwLysJbK6CKNQnqxYWoAd
         OPQlrYP42DQPPMcTuLiAXVWrTQ3/eNWLXtG0vVBqVsOwVGgqXjTUos74+IyWPnB5Zkqx
         Cv3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        fh=ydOVkfNMr56nkioOoQPZS2HXFqR0lyNuZljmJI468wo=;
        b=i4SbPZkXXjA9dgu1NNDch3Z5V8qNxHtNg838kSpvbXXKNiXXSvYXeNhEB3Yh5/mYbq
         W4fwGlgO616jucwiIRL46pfQG6jYvfmebop3q5/wNIIZSeQZjJKU1C2WOqtUpW6E/W4l
         gnns+UhbZfp12Sp2mA/vsMIV0o6ac07sE+8IbKI+XH8xhkb4OSb2Bk93+8j9Tl1l1qPj
         Yv4CUTKY4PtkvbKKKMgCp0Mkn5BClIaZYOJ71s1TlF4ftBZd3g1uGkuuD2r9NMJBii33
         NWIPa46ATMSMajI7bKODIyMF7pNHKeGP6WOBA9WK+PGKJdJ6tisdKm78OvcfPQbZd4MA
         E9ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796975876; x=1797580676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=i2SSlX6nasR9mM6IJheyNFk+b1HXnHFxedOsLkWk8G5K+DhLBFM05Wyok+TUq40rp2
         uIOid697ZtD50S+1vrRuKRtMuUY3Hamvm+9ExsLo/IqvS7vYm8k0A4HrtQDf9xReo7H7
         s+3XsRQ4SYNuEFF0mKfQnxOhKZikHK7+nb3HpkQTlr0CHFV5GxUHCGEXnRa9ZRQwEo8I
         KucHFF+g+GaPqpJv/F8GX0Yn/QrKiaBEz6mj6VFFFInWxxC7J5iZ7EhPrJ81W2xb8Zz6
         ORalLdFKrRjtWkldK45+1UZGieZqOPROZkbObZsHS3kMCOUcAOWNafegvZFmGAFcw1Ee
         bRhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975876; x=1797580676;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AKc74QCn1LjJ1l1BAEB+yXXO3AtA/UTaBaGI31TGpF4=;
        b=W+1wyroMp1EeRrhJPUhXElLDstNjFSdX0YE9Y32skNCxLJgmEIvNebBZ2q0xXypmx9
         Z7CqpGApB3MbOyK2EbwI0sgA8KqYNXdthEe8BBk0l2opAo0gmZpThh7vgQ0xmlGDGHLH
         IuutEGDCbjlA8DpkTEkK8LLoQBK178wJWITwoxz7zs9RhWHE3XWAQgW1qHrXKMuP6g4b
         aSdyHiJg2CqOHhKTt6LACuREsLHC0vYkgH5h6NCqIJqy+8QQJvFhuWT6Mp9pMpEOyVtX
         qkaPdiUsiF47LtraFByy1hE83cqwNxIsqII3c4shxko3xHInZEmYjh1/tbemQbvS4gRO
         GGtg==
X-Forwarded-Encrypted: i=1; AL+hErGtVMxtwLtLKI/zAaBlhq0EscdjV6QDQTsmau78RO8VRIgXrdyWB0UOe2CeMObjDQpgUq9P1mI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8BVdTiJ+GdfAXLvK0ESX5/ikqQ4jF8vRx1gZStGH8Fz8D6R2qc
	zY+bu2vXxtChNm1gdCHTv1Wk+bl30YD753Q6CHYu7AfZfuBmBdOPz50AqePbOVEub8fHYItoaaJ
	zNCzhrB3PXZMDLlQH4ErpP2N4hjVgjUTksX/RZnDzQGLlVVUFdDOlHWQzjk4XzSgkePORPK7qBf
	hI92H7YuqMT4oGnNKwQ9h2MFynH9X3WA7X
X-Gm-Gg: AZFdTZehJyxSHM/Bu32w7ma+AORDqO0WKDxjYYyaTHIf3r4QLUPHLAjcdIbJoNIkgww
	8RGOVyy5V/Ti7KCH9Bq6f8CJ7McW3w0ebKK55J0VexsBZcNCrTVyKW1gaemy5RkU4fmk23iutno
	qQaXhIq1mnvlHAK/tqb4sZtSOPONP+iLvoSe4NrG2rDVuG7fbgiAF8Cip5KHTpf4j/Vzee/zGp2
	kTjL3TDeTlxZlMWocBbAR3fiB6M9fnqJg3MEtFZ7zKc3ASVTQpayV3ixxk=
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id 00721157ae682-8b75ea7306dmr11508757b3.8.1796975876031;
        Thu, 10 Dec 2026 23:57:56 -0800 (PST)
X-Received: by 2002:a05:690c:6608:b0:8b0:f116:122c with SMTP id
 00721157ae682-8b75ea7306dmr11508397b3.8.1796975875421; Thu, 10 Dec 2026
 23:57:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211045934.3948-1-yanhaishuang@cmss.chinamobile.com> <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
In-Reply-To: <20261211045934.3948-3-yanhaishuang@cmss.chinamobile.com>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Fri, 11 Dec 2026 08:57:19 +0100
X-Gm-Features: Aa3M54rim-0j3okRWaIBiAXc9LbaebOOEignWqjDEzLWsn1dfboBClBLQw2YFb8
Message-ID: <CAJaqyWcGyM5kdX+CMGRTc8LLABMy7g=aSHupYc8nmrCNMyyKQQ@mail.gmail.com>
Subject: Re: [PATCH net 2/2] virtio_net: restore the VLAN filter table on resume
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
> Suspend resets the device, which empties its VLAN filter table.
> virtnet_restore() doesn't add the VLAN IDs again, so once promiscuous
> mode is off the device drops all tagged packets.
>
> Add the VLAN IDs again with vlan_for_each() before the queues are
> enabled.
>
> Found by code review and reproduced in QEMU without kernel changes:
>
>   ip link set eth0 up
>   ip link add link eth0 name eth0.100 type vlan id 100
>   ip link set eth0.100 up
>   rtcwake -m freeze -s 3
>
> After resume, ARP requests on VLAN 100 got no reply and query-rx-filter
> showed an empty table. With the fix all are answered and the table is
> the same as before suspend, also when eth0 is down during suspend. Also
> tested with S3 and hibernation. The virtio_net selftest passes.
>
> Fixes: 0741bcb5584f ("virtio: net: Add freeze, restore handlers to suppor=
t S4")
> Cc: stable@vger.kernel.org
> Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
> ---
>  drivers/net/virtio_net.c | 13 ++++++++++++-
>  1 file changed, 12 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
> index da6dd52c58ed..332d2b6a0bbd 100644
> --- a/drivers/net/virtio_net.c
> +++ b/drivers/net/virtio_net.c
> @@ -4020,6 +4020,13 @@ static int virtnet_vlan_rx_kill_vid(struct net_dev=
ice *dev,
>         return 0;
>  }
>
> +static int virtnet_restore_vid(struct net_device *vdev, int vid, void *a=
rg)
> +{
> +       struct virtnet_info *vi =3D arg;
> +
> +       return virtnet_vlan_rx_add_vid(vi->dev, htons(ETH_P_8021Q), vid);
> +}
> +

Why not call virtnet_vlan_rx_add_vid directly in virtnet_restore_up?

>  static void virtnet_clean_affinity(struct virtnet_info *vi)
>  {
>         int i;
> @@ -5825,8 +5832,12 @@ static int virtnet_restore_up(struct virtio_device=
 *vdev)
>
>         rtnl_lock();
>
> -       /* The reset reverted the MAC address to the device's default. */
> +       /* The reset reverted the MAC address to the device's default and
> +        * emptied the VLAN filter table.
> +        */

The code explains itself, I'd remove this comment.

With that,

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

Thanks!

>         virtnet_send_mac_address(vi, vi->dev->dev_addr);
> +       if (vi->dev->features & NETIF_F_HW_VLAN_CTAG_FILTER)
> +               vlan_for_each(vi->dev, virtnet_restore_vid, vi);
>
>         if (netif_running(vi->dev))
>                 err =3D virtnet_open(vi->dev);
> --
> 2.43.0
>
>
>
