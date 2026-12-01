Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796121635;
	b=AsQz6LVBF+Gy/seSDATtAasVnejl8sq4HPqho0Mxi9qU9SPZQ8des7j7yrcfMiCg8mf9
	 FJOOMGvmEKNrGy8+sPUm4vbPB1l/XzRrHg/a4qvBHjRcxvf4n13ZL9ay6O4DYdKkZiHtU
	 BCoECKYJsZSEGzLbfUt688nLaN8T2uVFoLxwbliMBr7rXMYli4DU3liQH1tM8Mt7gtxdA
	 Pmqh3dyPyaMi3GfTKcaXW/V+0kwv3IyvuwbmWKiohkotqDhbmlo/q615+XIzHz19TNngb
	 7d9aezQ9ig8Maz54S2XFmKZGNqCyRvh4ByE1GiJFoCVVpc+32PQSU85OXfv0Q75Okzg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121635;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding;
	bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
	b=VTDi2tysilXH4BlhLgso1B1p6CqINCicZZJILieKjpjQ6dK0PjhQrPlYosyGBFFmXPI7
	 APA5HdrgEJOC2zheBOC73vTWhTXXdcoHOAihPX0rL7G7d6rsk4hWPdXMvz+++4n37yV5G
	 teFT6Z86nRwX3qDoAXw7rzWh0n1i8dNiBB9u+kekiSHdfhMwN/Qjcgd3Kdao79gcEgC4n
	 VRU4fTTBuG4Xg+klTxkkiXp4sYDCJBhJjEAx4jKYhifRv0nP9ZmzVok1WbXGsPkooA6mv
	 zDCrHpzYkRDJ9hEjtj0ieOOoZgaOZxr0osd1gFTtMpVm2yPFdNBsE3S4ti79K8IW/PQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H70Tx19J;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ELLOxbtl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E3D7606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 10:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E3D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H70Tx19J;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ELLOxbtl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796121633;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
	b=H70Tx19Jo6RM7jBnAcIasAkvHHadikll0xrmhN/g4LlYp5dxg5Xz/FyGnvQeRPCWFQAtTL
	k71RAOPsXUs1uWNWkNTcDq282rabsZQAnDrZtLcBTQQp8kCtYT9YOLLyVFg6CO2ZA6NK0Z
	a9KVJwJw4eanLH6kmJO+js28PWjtE4s=
Received: from mail-yx1-f72.google.com (mail-yx1-f72.google.com
 [74.125.224.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-593-IUKsWxN-N_KIRp-m1wP_XQ-1; Tue, 1 Dec 2026 10:40:32 +0000
X-MC-Unique: IUKsWxN-N_KIRp-m1wP_XQ-1
X-Mimecast-MFC-AGG-ID: IUKsWxN-N_KIRp-m1wP_XQ_1796121632
Received: by mail-yx1-f72.google.com with SMTP id 956f58d0204a3-67e05bd44faso13006527d50.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 02:40:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796121631; cv=none;
        d=google.com; s=arc-20260327;
        b=qB3XxYRINXaEL0qjN7oMb2dBy5GEdCa9w7C26QtJI9ttrmxfwEro5cgnUmuzrMLk91
         QBP4mBIhv6e+KBIBLN5ELgFbToMD9pK5Osq7q4pGV8MIuAf3e9vXLRtreDpH9e4D2oHA
         fJIyqwIvfKuvGMf3Rn69WCVfl1EXykg/3RJh5jqgH/TngRCUpLPN390zWIzEIa2GVEXR
         mh2yCH5gWtSdcYPpJ0X4SarvfBlfDj2/+jy5WI2W1xQ7O9uHzS/mH6RKISY66WjTepwC
         7jERezpE5CuKmv8tj8MKPnVIPcy5+l8EI2fgvqLQ2+uVwiTddJpZ0Z73J7lRFN2KKTxa
         j/fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
        fh=T49+ZAsoumLP0gcqUJZaAzkZXZ59r8jQH7w5qtICh7Q=;
        b=rL6+DgHOE4dtVtslXTbCFIgbQdOWmV/lzLP8OXKJUYyZUCVLLfSKUqEie0e3CZDVyz
         4C6tT8xb53HWozXNHxS64Q+cSpFH6feOv4GNtnmDZiRRCA8J2LwS7qQTbDgmuKxEJorV
         L33H1lc6xQh2ECE/25fxAkJyYcYXwffQkQbAwOkfho4GDaQ1eq7fiSL42qzsMWF5VFkb
         6KyNAk/P/Va1SVHjKYfhf332OVs6jluHtUpqAmo8J2paTzSu8R/apW/BcN3Z47D6sKiH
         cCS8IUXFFs1RRH8PMdf+AZtoiXMtbNuTyQy/4nc2hCFFUGfhMPrm5170u8oWEyFPO6P8
         5F5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796121631; x=1796726431; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
        b=ELLOxbtlJWafIU3DDqoj6tL10wqkfps/D7FJTvBRZ3oJISKNOy250ERcPHENJlSr9H
         u9DpGExlz46f/Yp7rK5J+8FNaArnc/bCcKRghqntOhjWVhNMErPu7ssS2H6N0TK4Fxez
         X3mrhl5y9EpaeBvBI03+YnNY+iUlMHFMMX6ZY0MbiY3sdNApnWbSuY8oxu08IEcim3TM
         kEi3BDlK+PQwrX4eqIuiKEjZY9fWVQ2eFopRwp1gsHFNsK6u76ogzeUovLAO4KT27MNe
         3HdtP1GjuRzCD9kCAFKJW9MB98eq2QpwDB8mz82xM0dlf8gqo9CtrgBydu1km05FFYjA
         xR4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796121631; x=1796726431;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VCL/zPVS3PApJ0D6lT1naNa6B7g+YhOMozFbgffpWOw=;
        b=eS31CVbIzh1fNEwZGo+JKIflHZhjJ6PcJnNSBfSj9MKeWCoKUUJAhMLFnwihd8nqqk
         AwrlAJwmvVz7RafaAv6F3ss22NJjg/rBcPcPvOzTJNRZwTz36MFnBptOwjEIGW0JL1Bt
         ptecLRSo5/pQ19sloG3cFDjavHHyYJLBAI7b373Nu74tiLEkxF8+9eRfcFaR7Tn9n91V
         bSa9GktF9X5AxYPDns4ROiybbmPvPPZhNrfym7lxrGJdmKzefeF8O+RBhhwJnLD8NfSI
         o1+Zt8bbGDY/htH9DQRZdmET/w8Lb3AUs/4iUHV8cc4YIuF1NJcdr4M2nXkauFcQvyIm
         X5HA==
X-Gm-Message-State: APuU4Z9APzFDHxy6t0qldhjJ4LlHgJlcqIXmINTQ9tK1eKH3Y6dDRNpS
	atQ4mx73G6H+TlRRMikK6q5+9H/n5Q3B8Rh57oZfRLh6gK3dpFxo9kEDfSd0PkYwxk5LTGSwMPs
	OT8JRxyHAUpIaPpALO0BQc+0HC/ysCtSdQ9T8wwwwBEvAkyU09R6qTJ+HWcQ5heYrjaFbZHcN2j
	KLepXxsDb7th6Whcq7QD7lXVcIyEcTbm1O
X-Gm-Gg: AZFdTZd/cJJmlUBWsqQjH/rKMgtsDul9Ib+b31kvvyDQ0bFi4yFIs9ftm1b4x9uHqhM
	gANIjvC5+ttL92oZQZzUH6QkGizq5pqMSvwWPMXsr30ux9G06aQnpRwk5vKAdEzs2SMECDbPtLA
	cEAR+jPSSHhsqiA/xHHYK14UvYHiT2OIwiHjq7fCjs3CWs2KW5/y1bw8aBXC2gPakaD+yTH7DJh
	nGF/tCteiNuIXoTQUmfxGtzdrpyHYB36xOQLvdEd7iGRzH3sgcttV9PMzw=
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id 956f58d0204a3-67df4442fe0mr9996704d50.73.1796121631638;
        Tue, 01 Dec 2026 02:40:31 -0800 (PST)
X-Received: by 2002:a05:690e:484d:b0:67d:ea8d:e437 with SMTP id
 956f58d0204a3-67df4442fe0mr9996688d50.73.1796121631134; Tue, 01 Dec 2026
 02:40:31 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201062510.75707-1-leixiang@kylinos.cn>
In-Reply-To: <20261201062510.75707-1-leixiang@kylinos.cn>
From: Eugenio Perez Martin <eperezma@redhat.com>
Date: Tue, 1 Dec 2026 11:39:52 +0100
X-Gm-Features: Aa3M54om4DwDHvsDMo-Kj_pXvXfOS-H4qwrFvNyOqSrQDRFSZqfTvhlahSjTMAk
Message-ID: <CAJaqyWdEWpv1oDwP9mumG2OPOkzMgOKLQQX7pWa+DycGvg_fzA@mail.gmail.com>
Subject: Re: [PATCH] vduse: allocate anon inode file after domain initialization
To: Xiang Lei <leixiang@kylinos.cn>
Cc: stable@vger.kernel.org, "Michael S. Tsirkin" <mst@redhat.com>, 
	Jason Wang <jasowangio@gmail.com>, Xuan Zhuo <xuanzhuo@linux.alibaba.com>, 
	Xie Yongji <xieyongji@bytedance.com>, "chenglong.ma" <longpareto@gmail.com>, 
	Linfeng Sun <linfeng.sun.dev@gmail.com>, John Garry <john.garry@linux.dev>, 
	Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <jroedel@suse.de>, virtualization@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:31=E2=80=AFAM Xiang Lei <leixiang@kylinos.cn> wrot=
e:
>
> vduse_domain_create() creates the anon-inode file before initializing
> stream_iovad and consistent_iovad. If rcache initialization fails, the
> error path calls fput(file) and frees domain synchronously, while the
> deferred __fput() later runs vduse_domain_release() on the freed domain,
> causing a use-after-free and double-free.
>
> Move anon_inode_getfile() after both IOVA domains are initialized so
> failures clean up synchronously without calling fput().
>
> Fixes: 32e92d9f6f87 ("iommu/iova: Separate out rcache init")

Acked-by: Eugenio P=C3=A9rez <eperezma@redhat.com>

> Cc: stable@vger.kernel.org
> Signed-off-by: Xiang Lei <leixiang@kylinos.cn>
> ---
>  drivers/vdpa/vdpa_user/iova_domain.c | 17 +++++++++--------
>  1 file changed, 9 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/vdpa/vdpa_user/iova_domain.c b/drivers/vdpa/vdpa_use=
r/iova_domain.c
> index 28a977248a0d..f3f12a0b875f 100644
> --- a/drivers/vdpa/vdpa_user/iova_domain.c
> +++ b/drivers/vdpa/vdpa_user/iova_domain.c
> @@ -659,12 +659,6 @@ vduse_domain_create(unsigned long iova_limit, size_t=
 bounce_size)
>                 map =3D &domain->bounce_maps[pfn];
>                 map->orig_phys =3D INVALID_PHYS_ADDR;
>         }
> -       file =3D anon_inode_getfile("[vduse-domain]", &vduse_domain_fops,
> -                               domain, O_RDWR);
> -       if (IS_ERR(file))
> -               goto err_file;
> -
> -       domain->file =3D file;
>         rwlock_init(&domain->bounce_lock);
>         spin_lock_init(&domain->iotlb_lock);
>         init_iova_domain(&domain->stream_iovad,
> @@ -678,12 +672,19 @@ vduse_domain_create(unsigned long iova_limit, size_=
t bounce_size)
>         if (ret)
>                 goto err_iovad_consistent;
>
> +       file =3D anon_inode_getfile("[vduse-domain]", &vduse_domain_fops,
> +                                 domain, O_RDWR);
> +       if (IS_ERR(file))
> +               goto err_file;
> +
> +       domain->file =3D file;
> +
>         return domain;
> +err_file:
> +       put_iova_domain(&domain->consistent_iovad);
>  err_iovad_consistent:
>         put_iova_domain(&domain->stream_iovad);
>  err_iovad_stream:
> -       fput(file);
> -err_file:
>         vfree(domain->bounce_maps);
>  err_map:
>         vhost_iotlb_free(domain->iotlb);
> --
> 2.53.0
>
