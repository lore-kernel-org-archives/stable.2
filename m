Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797868313;
	b=QTOzd8CA/nfdW4P6+zojhsOP0+AQhmt5Y+gFBcOvd4yY7v6XhMvti2VdjtCs2Ubpq24x
	 tZw4jLtz69Q7U2DfdJyvpXP5aSESWmina6GrpAfII2EUc7meFv/cz+YCoZOFIul5d26IO
	 Xy8WIm3VC9cBiyQ9vWs404JhYlZbBEWO9bTkK2CuGliXxq/EIvh9fw7pnKKYgvECvU/N0
	 V/Puax1xU3q4ps5q3hGAEG9++BMguF4ltUzoNZGWh6OX5YfvHbH2oc1nLTW+tpcKGe+fB
	 TM83w2pP4lR7jiqKLrS4+lnrvLOl5HddXxmqGnvG+q6SEQ/3gmegRm1N26rN8AGIGOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868313;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
	b=Nk3r3NJtVVZC3DCIxIOzinWE6zIdFPcNyjaa5ae8wtWkXkmSO/izT8gowS03cIXZZq5x
	 hoir+HNs8h7Rlkk6sC5w/HI/eraWB/hOV4PRE3d7UpQzYVMim2WtfHYgfeSqWNuZhusyL
	 e1xnOVtdPrE1FIbMKv2GCZR0EqW6dgjJK48jaMD4sKzjIADD2DSvF3JyrrEWqNBZOmxrb
	 N80ZSsD0tCPudLS8tY4rZT7f191WPN8zVNFCvsGZRlgMTE48UvzoX+gWj7tYCMU/NxSbl
	 dbROXPeOKPkYeU0unbGjmUahKNsRCe8VMEOprEzVrhuLifXnftpHcqI4isJMkeNm5Ow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulT8vj1H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7A80606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:51:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7A80606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ulT8vj1H
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so46227131fa.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:51:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797868311; cv=none;
        d=google.com; s=arc-20260327;
        b=kPp3946dPcf0HPbEgZhQK6lgY797+zac6BS0b4dKmSeuu8yp1rF/J33I+hHeEbrO6C
         ltx+ZnA3bp8QTcJ2Yfk5QSm2MkUAYmm0NKz8d0I1k57tpuMH5Y4RrwHhnCSapS8oM6cw
         y2u8tMBm75UD1kzOaYZzbCHb9Dxd30Sl9aRxCKPTo7qYUu3FbMeBBEA38XKEfkk+JwyM
         Zl/E1Og78mFLWjSnVzdbYr8AmQJHgZdVn/wPc1rfQD67o+ibDR+Zv53adRbqxCYz3Wri
         Q8i/smAFrG34AX3C2ctSrAoRx6CnD76tqJQc7HR1iF4t5Woi2wjy3+erdKaQPan+hOfB
         WE3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        fh=lecGrQonfZdmBOeIwMUFox2OY4ga9RNB7VGhEzwbCec=;
        b=MBTTsAh7Mn3QW/wSCcwiummRRg7LJtuOpqypQZxSbg6oje2Uns5RqvFP7/dqc8DEIO
         7hlFc2GPrlwudb6/c53DMuV7QSXhOBn+h5SLYmCmDkey3Chbsa71uGfUM2JaZes6H+mh
         Y7XZgVl7st0N86n3UITTsbo46KrVRIWFAQZdBft+nrbmzCQVC/fdzcgneLrbhhmMRqEA
         nrbNvk00yIpiDRKrhOJsIL9qP9f5Y1RHJxIP3vTctKkl0EkfpXJQhk7hfbai8fpghtKe
         Y/UdauS22rSAPzdwWTQkShAY20USo8bocbKXJmn/FyAjObEMXHduvHxjZVVHOGTqjsfw
         sKgQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797868311; x=1798473111; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=ulT8vj1HqCd4l5f1+NwERTXQA2pTkVxC3h7DRrQFpH18XK/7K0SZcndME7s4YdHWrw
         r3HkQZIfy3YM2Rth3zpczPJjsNUT+9Ip3r/CafNa9L5Pxyg6yQEeL7XSEseSuhtfMNXF
         dlrN07RgtVRlzbeEto6jQgogUOEAkB7JytOrzMKSJ5hkRngnWOivn+jrqD4UPnuYL+/+
         czycvsyOZVDyEgc0QSVw+25atdU42UMoKEZFZHQ3+bRrdy5O+G75WjVXUJPfKwHDKgfT
         LJ/yqfVEt9rEwBE3sep5tk/tHO/U0ZHrDlgdFFTTqshBYhUBETGFyxG9/pakY/QDsuqq
         Br0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868311; x=1798473111;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2geYORg6nGALsq/e75/s39MaIN7fPxnDNExy23+sFAg=;
        b=Qbcc9+LF/k75fDU+bxbnMQIehZnqDwijt911xGXZXlOIarjSXlmvLiQFjeAsq33Kpy
         NjsFl0kP1umG2iB0mSxV/5eD3ucMLWH6hO0F14E3gEJcraRQVeFXf8zj1zHK1IBwQhkQ
         9SKS22NM8CG0XlHtYmAZ/A3KBANIp6N1Q5yNQVC+A41ELjwvVtePjrAs2NXIsia3lTMs
         fPe5Gb0lSeEiiXffScrH4jEcepLWn9olhdvq0dwHt+Ymb0rx1bS8o1qNIuJ2zv4o2/YB
         4Hr8/1NMwpdDTA71KGULEKdgT3XPQYAAVQTvLBkgh+htgugmqJY8kdBcyjxoSx3cXEJ7
         V/Uw==
X-Forwarded-Encrypted: i=1; AL+hErHYk4I2KwzH9CGiUZWhVsXxhoXhw1Pn8PCpavCsy2hwyS6/LVRSapqcs2x2vCY/SODXNTNAEl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEX95TQz4kCjlgAfQvQ8+GtCUkWpJXpIMwiOJXe5f30o46xZ5ad
	0UpJf6ouy3R+saGIkLfO/pqQAgNp/6kHu1fokcXVOjdLRK30tV76vtuPPClvKWh4lDhOSb+5sUa
	LWVgG4Rftcyhq25jDzSGTU21/pzdBbog=
X-Gm-Gg: AZFdTZdGZOwdQGEbvj9z/SE8Lx7NqqcKa+vDYEZk92tUECNmoxx5sU8Sqddfx0PAljl
	V14r/3IH++WSPy4yzKwZxyDmf+tiKufRD2NPm4SJ9Vh/AzQ1Tfn+o2OOCOXRjXDrfZwmO7RlkVh
	AbYJ8excAcY9UfQh77K4HyGXyJlWiAEZJmFFI8qzqeNHKq68njR47ThUeZLTvPo1RTEjojG/Aa3
	U2UJkG9ZSA9tBlBmOfkJ3PLfI6cXEE2Axh/20Caej6rMBJdJlf8bSkjpSZbhGZazr+1sWA3MMJj
	0FLWrvByRdZEqIW+XygnzTlUFLoXVg+8mDodczto6rx8VzQh+rLFAMy9TY+E/aewK2JboOOwEkH
	HLGubmYAK9WB0gsRzGDPA4zyKpVwX/qKB0bnJJ949LkvgraRkakBNRBcSvFGQ08Fu413Q6qN6xh
	oZXJhca5boHl6XNQ==
X-Received: by 2002:a05:651c:2128:b0:3b0:3707:1035 with SMTP id
 38308e7fff4ca-3be735d383cmr17085881fa.19.1797868310675; Mon, 21 Dec 2026
 07:51:50 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: James Widner <jameswidner2@gmail.com>
Date: Mon, 21 Dec 2026 10:51:39 -0500
X-Gm-Features: Aa3M54pyuPELdKFtSBSKB7mjlKxSMFnXQfn1haE0RhXE-HykFMttE_A8RwLyGOk
Message-ID: <CANY+HFeWL9NCaXnUeic9xu3BcTfqp4OfKhWXOcBznkdEgVXRNg@mail.gmail.com>
Subject: [PATCH v2 2/2] vfio/virtio: Clear device state buffers before DMA
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Yishai Hadas <yishaih@nvidia.com>, Alex Williamson <alex@shazbot.org>
Cc: Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Shameer Kolothum <skolothumtho@nvidia.com>, Kevin Tian <kevin.tian@intel.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The device reports the length of a DEV_PARTS_GET result. It can report
bytes that it did not write. The VFIO migration save file can then
return old page data or data from an earlier PRE_COPY result.

Clear each new buffer before the command. Clear a reused buffer after
a complete read. After each clear, map and unmap the buffer for
DMA_TO_DEVICE. This step puts the zeros in memory before a
DMA_FROM_DEVICE map can discard dirty CPU cache lines. Yield between
pages. Free final buffers after the read because they cannot be reused.

The submitted scatterlist can be larger than the size in the metadata.
Accept a result if it fits the submitted scatterlist. This lets a VF
grow its state during PRE_COPY. Keep the pointer to the marked last
entry while the driver counts the scatterlist capacity.

The Sashiko review identified the old page data. I built an x86_64
kernel and tested the VFIO save file in a QEMU/KVM guest. Five cases
passed. A device result that exceeded the submitted buffer returned
EIO. When the device wrote 16 bytes and reported 6000 bytes, the
remaining 5984 bytes were zero. I did not test physical virtio hardware
or a noncoherent system.

Link: https://lore.kernel.org/all/178835473723.3394541.8002424749068111766@kernel.org/
Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live
migration functionality")
Cc: stable@vger.kernel.org # 6.13+
Signed-off-by: James Widner <jameswidner2@gmail.com>

---
Changes in v2:
- Clear new and reused buffers before the device writes a result.
- Sync zeros for DMA and yield between cleared pages.
- Free final buffers after the read.
- Accept results that fit the submitted scatterlist.
- Keep the marked last entry for the end-mark restore.
---
 drivers/vfio/pci/virtio/migrate.c | 57 ++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 4 deletions(-)

diff --git a/drivers/vfio/pci/virtio/migrate.c
b/drivers/vfio/pci/virtio/migrate.c
index 5e47f3495..cbe44df73 100644
--- a/drivers/vfio/pci/virtio/migrate.c
+++ b/drivers/vfio/pci/virtio/migrate.c
@@ -4,6 +4,8 @@
  */

 #include <linux/device.h>
+#include <linux/dma-mapping.h>
+#include <linux/highmem.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/pci.h>
@@ -140,8 +142,33 @@ virtiovf_alloc_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        return ERR_PTR(ret);
 }

+/* Keep unwritten result bytes zero even after DMA_FROM_DEVICE
invalidates caches. */
+static int virtiovf_clear_data_buffer(struct virtiovf_data_buffer *buf)
+{
+       struct pci_dev *pf = pci_physfn(buf->migf->virtvdev->core_device.pdev);
+       struct sg_page_iter sg_iter;
+       int ret;
+
+       for_each_sgtable_page(&buf->table.sgt, &sg_iter, 0) {
+               clear_highpage(sg_page_iter_page(&sg_iter));
+               cond_resched();
+       }
+
+       /* A later DMA_FROM_DEVICE map may discard dirty CPU cache lines. */
+       ret = dma_map_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       if (ret)
+               return ret;
+       dma_unmap_sgtable(&pf->dev, &buf->table.sgt, DMA_TO_DEVICE, 0);
+       return 0;
+}
+
 static void virtiovf_put_data_buffer(struct virtiovf_data_buffer *buf)
 {
+       if (virtiovf_clear_data_buffer(buf)) {
+               virtiovf_free_data_buffer(buf);
+               return;
+       }
+
        guard(mutex)(&buf->migf->list_lock);
        list_add_tail(&buf->buf_elm, &buf->migf->avail_list);
 }
@@ -185,6 +212,14 @@ virtiovf_get_data_buffer(struct
virtiovf_migration_file *migf, size_t length)
        }
        mutex_unlock(&migf->list_lock);
        buf = virtiovf_alloc_data_buffer(migf, length);
+       if (!IS_ERR(buf)) {
+               int ret = virtiovf_clear_data_buffer(buf);
+
+               if (ret) {
+                       virtiovf_free_data_buffer(buf);
+                       buf = ERR_PTR(ret);
+               }
+       }

 found:
        while ((temp_buf = list_first_entry_or_null(&free_list,
@@ -363,9 +398,12 @@ static ssize_t virtiovf_buf_read(struct
virtiovf_data_buffer *vhca_buf,
        }

        if (*pos >= vhca_buf->start_pos + vhca_buf->length) {
-               guard(mutex)(&vhca_buf->migf->list_lock);
-               list_del_init(&vhca_buf->buf_elm);
-               list_add_tail(&vhca_buf->buf_elm, &vhca_buf->migf->avail_list);
+               scoped_guard(mutex, &vhca_buf->migf->list_lock)
+                       list_del_init(&vhca_buf->buf_elm);
+               if (vhca_buf->migf->state == VIRTIOVF_MIGF_STATE_COMPLETE)
+                       virtiovf_free_data_buffer(vhca_buf);
+               else
+                       virtiovf_put_data_buffer(vhca_buf);
        }

        return done;
@@ -545,7 +583,9 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
        struct virtiovf_data_buffer *header_buf;
        struct virtiovf_data_buffer *buf;
        bool unmark_end = false;
+       struct scatterlist *last_sg;
        struct scatterlist *sg;
+       u64 capacity = 0;
        unsigned int i;
        u32 res_size;
        int nent;
@@ -568,22 +608,31 @@ virtiovf_read_device_context_chunk(struct
virtiovf_migration_file *migf,
         */
        for_each_sg(buf->table.sgt.sgl, sg, nent - 1, i)
                ;
+       last_sg = sg;

        if (!sg_is_last(sg)) {
                unmark_end = true;
                sg_mark_end(sg);
        }

+       for_each_sg(buf->table.sgt.sgl, sg, nent, i)
+               capacity += sg->length;
+
        ret = virtio_pci_admin_dev_parts_get(migf->virtvdev->core_device.pdev,
                                             VIRTIO_RESOURCE_OBJ_DEV_PARTS,
                                             migf->obj_id,

VIRTIO_ADMIN_CMD_DEV_PARTS_GET_TYPE_ALL,
                                             buf->table.sgt.sgl, &res_size);
+
        /* Restore the original SG mark end */
        if (unmark_end)
-               sg_unmark_end(sg);
+               sg_unmark_end(last_sg);
        if (ret)
                goto out;
+       if (res_size > capacity) {
+               ret = -EIO;
+               goto out;
+       }

        buf->length = res_size;
        header_buf = virtiovf_get_data_buffer(migf,
--
2.43.0
