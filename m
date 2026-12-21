Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868993;
	b=UMUJ36wIzU8SqS+FfuJlmgYVmExSJW0uincl9AtVWpLEupO9jFvutgo75kKm8VlZaZ36
	 Qy6Sds94bNRyPH2XFZSfBEQRwfXW4WqeOOx4lG93siUY0+sfl3ElF7H/0R8I1n9VLRaHE
	 o7Ct7yHKmMdp+ij0G0qseK9sDgBD0KWsGYDhpgBZymsV5adDR789XVShAqA6ngONYHEHz
	 Yhmwr+18i1XQdD2A/rDf8GvMLjg8wTOVz1NRN7eBrg7zOQRqsq/zBIaLalV1Ss+Y2Cas9
	 LSty/afxFxHMeiHo46if2wmwsbbbDupmyU68DAs5YTGUstGzMeXBuzcYv0xaiMd8q4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868993;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=IOjBHOf4NIGEDIO1kXW/e5bD47SIZpQpqG3pN9Y7pU4/z1tfmC+XPbCHDBJMVjNZLDtR
	 +IaMlO4lMRi1MCglHGwUBxvriljJp7sFfeR1SFzoO3EcXBLNs0ej0hTKrsYeaviGae5Gs
	 tO5dVv+aYuHW7GjHXFLHe/6nE8TUwUAkHM484QCkB9lWA+S5xoa1cPE5jN9RfaznB1gVm
	 kDTWkY2g5H3iZzcH/m3VXbj39GLo2H0mlKex7q4EP96MkZnJ4zwO+7Y7/zd2VFKIAr7lw
	 XyPMDeSm3uPbY8WCKZtejJQTMMf/lnEPp23Mhn/ZOcNDpt32EiSz3qKTw6tLa1NegBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PIcNF7FN;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sBbcmS6n;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D6A8606A68F
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 16:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D6A8606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=PIcNF7FN;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=sBbcmS6n
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797868991;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
	b=PIcNF7FNNGOgZEeVIYKAhflN8dF92+eDgQMZQdkCkE9oPMUQKis+Ypt3QP8Utq4sXSW5Qe
	Wzz19iWlHEq7lPA5Z9vT9WFtPEDenlsenCl+4lBd5z+QoIIxQgIecmxD75YGLW9nR835Cn
	uBfqlXsPttX7ZmIK3eoDQNWqvpgDx8c=
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com
 [209.85.128.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-101-su64REiiN-y4RQSyFBl0Wg-1; Mon, 21 Dec 2026 16:03:07 +0000
X-MC-Unique: su64REiiN-y4RQSyFBl0Wg-1
X-Mimecast-MFC-AGG-ID: su64REiiN-y4RQSyFBl0Wg_1797868986
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4bb818d8dcfso29224865e9.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 08:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797868986; x=1798473786; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=sBbcmS6n7vPnuv8+F1E/2fxMgWCyQwR19wqT8//U8tzgC3jKJYl75xYHRfBXcA7V1t
         7UQCDiWUnezGbzwQ9xjv4UOkGAbUb+JL2j8Kus0DvblxSlq8hSawxOcd1xg2ho209vdl
         YJdNYVjBw0Fxli3lFXt6oDCSsr2y8Muqe+Kmey6ZcZb5MN67F8aNZBKFZ8hddJXkTq/i
         EZDEju0pPIDdSWGWr5Kv0vySAoYFuAQxEzHz8inL7HiZ1ScDzKloO95/iiS14J+1JJhy
         pMxtz5Wdu+gUD2V4VAuzW2AcocOrKFGW6pnYgV+2Z3/2x096/SaRxRQfUzc2P8KrXUYN
         AcGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868986; x=1798473786;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fuWK+6Tbm97Nqh/2NSWX3U4ZCnN8B4uceugbjG9qd+Y=;
        b=r/GJrPa4Q0MygYesgsyzDlRNQhfA5SR5g48sska7cbblXvE3kXmRznlvmE0MEHD9x7
         MgI6HpShrWTCNZsx0+RxOZKuIp+r6VTh1Nwjmxo4LMSuTHzYRupQyvpVco7KsNNZlIJ7
         CpUQWFuAec2dX6X3323jWov5SZ3m9WaY/bWRDPNZNfay4uDC7fj0yK32l7Sozly+W7tn
         g56mBmGVCs/nzs0o7700ZyhsU3gfw/K7lamnZlShwsKsizc+PrQIxRjLirVNLdZGO32P
         tDLSpMlLyqy3v7I+8Xy2n6xjDHnpv9QJxXPxZYzPWsD9L4n2wVFSZ6yB+gbd1kn++BaT
         q1Mw==
X-Forwarded-Encrypted: i=1; AL+hErFCkyIeuaRm9kKLyBfVbBXV1xq8XJhAiyB+HR19aFkqeZtjorAwwwJ50CKIEVUjcg7h8M/FfuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH278g4Jczo/PFX4wiE5My35OiMK4x7Kg7wpglaVgzysrOO6x0X
	Wyyof2gJfneBU0ZWUbU+dbi28jRd3Ya9wxBewaZj4svB/2yclFTomAYeG7Z9vVsN2Eu4RFS51K0
	TlJG8U329JCJ/kAEqOs/JRVpuM8ya11bERSHhO4fOoRIn3MtqZRiZkmkG+g==
X-Gm-Gg: AZFdTZePmbKv+2zIdpmWRoIlX/Ur+5QIJbaOXTMI44J30Piu8EjIAlDGsAJgl87QgW8
	woLERgOAhzQ1/x1hrA1gY9dJR0LkcG08t4r7bOpY48FbvffiLp38bkfXRJ43nRJckblWwhJmpLf
	L5wZg7JCjv0VoWIaPlwWB6j2sd9V/x69vSjR4zKPhwwFg5uADR+gcGu3PNBI/bC48Nd6HIBd0HX
	ii+RHk0X90e2ViGHqmd0TVdEWpsoeXL9xCTFVceL7Pftb1LKB/PGYXA3au8UcCwzdEpNI6+D9yC
	Ij6gM+oP6t5oUxvEOcOMcPbPlC21mdjdahQ+5qreGfXphbsmS7SI2K6iw6T2DLKhyiC84N9Qmic
	9OFm5ndirDzBBetki0314XgOFdu9bDMaaOJPmlukqUtFefe8Jpd8Pow==
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125111255e9.30.1797868985934;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
X-Received: by 2002:a05:600c:4e52:b0:4bc:39f8:eae4 with SMTP id 5b1f17b1804b1-4bdb28ccf43mr125110465e9.30.1797868985237;
        Mon, 21 Dec 2026 08:03:05 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1503:5600:8d78:c0aa:572c:214a])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e033bsm17839468f8f.36.2026.12.21.08.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:03:04 -0800 (PST)
Date: Mon, 21 Dec 2026 11:03:01 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: James Widner <jameswidner2@gmail.com>
Cc: Jason Wang <jasowangio@gmail.com>,
	Eugenio =?iso-8859-1?Q?P=E9rez?= <eperezma@redhat.com>,
	Yishai Hadas <yishaih@nvidia.com>,
	Alex Williamson <alex@shazbot.org>,
	Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Shameer Kolothum <skolothumtho@nvidia.com>,
	Kevin Tian <kevin.tian@intel.com>, virtualization@lists.linux.dev,
	kvm@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
Message-ID: <20261221105824-mutt-send-email-mst@kernel.org>
References: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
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
In-Reply-To: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>

On Mon, Dec 21, 2026 at 10:51:39AM -0500, James Widner wrote:
> The device reports the length of a DEV_PARTS_GET result. It can report
> bytes that it did not write. The VFIO migration save file can then
> return old page data or data from an earlier PRE_COPY result.

So what? Sashiko seems to say uninited data leaks to userspace?
But I simply do not get it. If the device is lying to you about
how much it wrote then what are you going to do about it?

> Clear each new buffer before the command. Clear a reused buffer after
> a complete read. After each clear, map and unmap the buffer for
> DMA_TO_DEVICE. This step puts the zeros in memory before a
> DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
> pages. Free final buffers after the read because they cannot be reused.
> 
> The submitted scatterlist can be larger than the size in the metadata.
> Accept a result if it fits the submitted scatterlist. This lets a VF
> grow its state during PRE_COPY. Keep the pointer to the marked last
> entry while the driver counts the scatterlist capacity.



Can we get a summary with motivation in cover lettter and commit
logs and not blind repetition of what the code does?


> The Sashiko review identified the old page data.

Battle of the bots.

> I built an x86_64
> kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
> passed. A device result that exceeded the submitted buffer returned
> EIO. When the device wrote 16 bytes and reported 6000 bytes, the
> remaining 5984 bytes were zero. I did not test physical virtio hardware
> or a noncoherent system.

So what?

> Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
> Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
> migration functionality")
> Cc: stable@vger.kernel.org # 6.13+
> Signed-off-by: James Widner <jameswidner2@gmail.com>
> 
> ---
> Changes in v2:
> - Clear new and reused buffers before the device writes a result.
> - Sync zeros for DMA and yield between cleared pages.
> - Free final buffers after the read.
> - Accept results that fit the submitted scatterlist.
> - Keep the marked last entry for the end-mark restore.
> ---
>  drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
>  1 file changed, 53 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/vfio/pci/virtio/migrate.c
> b/drivers/vfio/pci/virtio/migrate.c
> index 5e47f3495..cbe44df73 100644
> --- a/drivers/vfio/pci/virtio/migrate.c
> +++ b/drivers/vfio/pci/virtio/migrate.c
> @@ -4,6 +4,8 @@
>   */
> 
>  #include <linux/device.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/highmem.h>
>  #include <linux/module.h>
>  #include <linux/mutex.h>
>  #include <linux/pci.h>
> @@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         return ERR_PTR(ret);
>  }
> 
> +/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
> invalidates caches. */
> +static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
> +{
> +       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
> +       struct sg_page_iter sg_iter;
> +       int ret;
> +
> +       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
> +               clear_highpage(sg_page_iter_page(&sg_iter));
> +               cond_resched();
> +       }
> +
> +       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
> +       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       if (ret)
> +               return ret;
> +       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
> +       return 0;
> +}
> +
>  static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
>  {
> +       if (virtiovf_clear_data_buffer(buf)) {
> +               virtiovf_free_data_buffer(buf);
> +               return;
> +       }
> +
>         guard(mutex)(&buf->migf->list_lock);
>         list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
>  }
> @@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
> virtiovf_migration_file *migf, size_t length)
>         }
>         mutex_unlock(&migf->list_lock);
>         buf = virtiovf_alloc_data_buffer(migf, length);
> +       if (!IS_ERR(buf)) {
> +               int ret = virtiovf_clear_data_buffer(buf);
> +
> +               if (ret) {
> +                       virtiovf_free_data_buffer(buf);
> +                       buf = ERR_PTR(ret);
> +               }
> +       }
> 
>  found:
>         while ((temp_buf = list_first_entry_or_null(&free_list,
> @@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
> virtiovf_data_buffer *vhca_buf,
>         }
> 
>         if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
> -               guard(mutex)(&vhca_buf->migf->list_lock);
> -               list_del_init(&vhca_buf->buf_elm);
> -               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
> +               scoped_guard(mutex, &vhca_buf->migf->list_lock)
> +                       list_del_init(&vhca_buf->buf_elm);
> +               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
> +                       virtiovf_free_data_buffer(vhca_buf);
> +               else
> +                       virtiovf_put_data_buffer(vhca_buf);
>         }
> 
>         return done;
> @@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>         struct virtiovf_data_buffer *header_buf;
>         struct virtiovf_data_buffer *buf;
>         bool unmark_end = false;
> +       struct scatterlist *last_sg;
>         struct scatterlist *sg;
> +       u64 capacity = 0;
>         unsigned int i;
>         u32 res_size;
>         int nent;
> @@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
> virtiovf_migration_file *migf,
>          */
>         for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
>                 ;
> +       last_sg = sg;
> 
>         if (!sg_is_last(sg)) {
>                 unmark_end = true;
>                 sg_mark_end(sg);
>         }
> 
> +       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
> +               capacity += sg->length;
> +
>         ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
>                                              VIRTIO_RESOURCE_OBJ_DEV_PARTS,
>                                              migf->obj_id,
> 
> VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
>                                              buf->table.sgt.sgl, &res_size);
> +
>         /* Restore the original SG mark end */
>         if (unmark_end)
> -               sg_unmark_end(sg);
> +               sg_unmark_end(last_sg);
>         if (ret)
>                 goto out;
> +       if (res_size > capacity) {
> +               ret = -EIO;
> +               goto out;
> +       }
> 
>         buf->length = res_size;
>         header_buf = virtiovf_get_data_buffer(migf,
> --
> 2.43.0
