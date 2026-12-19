Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797705109;
	b=TROU054UAFNBSkdEVtq8f5Jbh62Rh5p9SYUjg+856lKzJXx60hWMvgBqyUKfDZvwiPyN
	 OOftJI4qYdgvgwAgMZbZ76LX3coAejDqFlGhRAystEsfMvZ1ZMCtxPUaF1ltdsxKHhRy7
	 bXU6dt1VEHvqKHxJ7Rcg5EBvvY1gonjHZ8f/lEeajw8eqQI/igXFwNRvsvsVi5eGATX5l
	 GEX9HQUM2vRWeSIC93wC8xhqQh2WXIBtjIWju2ZVeNs0w6iqI/If6TFefgh56gUQQau/p
	 onnZeG7msrH1Zcac5F68GZ5jAZSHK7vi/UXBTswf/WfpyvLAkbeyZ9Ufdxw8BorNjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797705109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jx1sZ+cf2crL52JVOJcKZyRi0o7Tuz4vr6Iw7S5nOEs=;
	b=fzxZeUbu1j3oCw6PNLJgBziFDM1d6aW/eJj53VmSY3lLjlvUc4ylGaOTIlzPmjKm4sqd
	 tyb5SF252G3eJJmMkIXK8LX0jPFD7uy6cW306+hy3ZaHroKGreCzXW4zlaZ6wQIVizhah
	 leu7BmLjz1vJChj12EC9CYpgJv5AmByK9M67vJN3MlGYal00vEntjADPG8KfERFahrYRq
	 S0p0yEsw2lZNUkQYqEFF4I1CczuvkDC708jPOULeZ0lM+oeeJfp8rNnnqlGG6dmn/Xy9Q
	 94VCBvv4edW1SubEDldZG+T3puxkiiJZvnJB0htpsV/vpusnSfWBJPcu4QDECrQaOAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g171xej+;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 900B8606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 900B8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g171xej+
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so1390610a91.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:31:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797705109; x=1798309909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jx1sZ+cf2crL52JVOJcKZyRi0o7Tuz4vr6Iw7S5nOEs=;
        b=g171xej+oCqjKD5xeBVRpUQFUSpyyklhd7fXHl52nO5fobOVOmBpfEhOjaW29/eHhz
         /QA0MRnIjbII5S+jXpO6ObgKpKZXTnbmbLtH8WwoffjsANSbfouMkfZP/T/SbT6qgI3Q
         KhD7LfjhfxQiIaU1hfjv82xjNDnVh3B18z22n8yP7nadw8qTl78tJQ4x4v9EOJ8RJpub
         0ORaOakr874Ryi8tyB6Fu+wAnu0NtlcLxqsz6gIFuMmYLmEftOhKV7IJ+p8Qog/YF8uG
         XXbu3wZVlzUBbgdoqiMlXhLZFkjZyg5coo5dHKhanrRCLMQCb0EqJuyia0VKdz7YgzUs
         tCPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797705109; x=1798309909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jx1sZ+cf2crL52JVOJcKZyRi0o7Tuz4vr6Iw7S5nOEs=;
        b=Q3K2RS6m0gR56bITU6zQSJstlmH4iDtjqsJS6Ig/k+pLybApYwM6s0uxX5xaT/XQej
         7q+9F9mwwpzAM85lKvtaFRoMGPeuzsm6TAp6QcpkYlP8s69DuhthAW5GqzZt4vBVChTl
         weg8633yM2yPDTTgxyizCvoJEJl8EBl8o7IOZAg0qxenkNCqy6FvfBoHjwB5yZHQH6kZ
         krKPzpqkUXemRDSdFCS43IlAEb8K3+u+4g7eXjfiU9mBsKwmeCeU70r6GzraZ20A6hLV
         RCRFAQKjnTj0WibgaTxoIQ5XBZJ8RizcoaF8eeRvTCxb6FzSawlLuC5cfQJmDU/jOGM7
         mN2Q==
X-Forwarded-Encrypted: i=1; AL+hErGu2rte5z2Qo4pRznG0ye+gAkOENYBZslmnlW4+amYAwAls76enWMykrq222ir3a7sAedBcaXk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuURB6Fatq9bQckGs8T3aggqMVbynHMxlBOU0AyfeogoL6WqmT
	4F8n5xbZHWxoe5mXNsdnt5RxyuH+B+i4Euk1oP2gZ8MLzsO23nSuXIT2KqACB9Af
X-Gm-Gg: AZFdTZdcyHDtdlOHrwK7LVY5rpBVCG8dGqwb/aLPg2wBmwoubf5/Ea7VDiz3pFEf6kf
	iIWatCrvr0NbM/hXi7NPCQ8XbmcVleP5H9sMwSbsQ66S4VHsxnnX19b87xy8aw7v8O0LtCi3uTt
	Ljp1HCLDUyw74/Hb96OApIaX3sagpvDvLi3clZ9ussaf6YdvRu/bDRZi3DRh1UASxYNkoq6eZHR
	/Zlmx8HuYRaOQJD9wc1e5MUtSEtWYJtYOihivjD3z+KZD8zhBwPh4yCVgDO8mQglmmcM9bi4kTH
	D0vN8ZYtQuDethIUUROMySmCX+BkhJlgHRGTezErior1Q0FRp8366JPYepyt8wLXuOlMOz417GH
	AVLIjaZ2E4w/XHSCkhDbyd33vL5xknCZImd8wTn+DjzAy7jjBYGCUTjhozEvbjpZ2Sla3DKBFtN
	Nn0bl0w8PBsi3i9vdor+EqCpzST8Qds3UFryXRxRYvdkETJ/itniiYbdOf4FcqKJGF36D8bnNtd
	9S+dbvTzOTjzblzwsqZkroa67vdtKr403DaLickzITfxbOkSTORWbZuK9t1iBOFFWcLTF0W2Npe
	MXjJMb0TNu3F7zecJIwiG7wuH+KJ84cowy8Uix6Ks+D5Ufg8ZdR2TQSWYMyUB0MKD0giTF9QvA=
	=
X-Received: by 2002:a17:90b:52d0:b0:3b3:b414:9aaf with SMTP id 98e67ed59e1d1-3b9b41c84efmr1361952a91.27.1797705108730;
        Sat, 19 Dec 2026 10:31:48 -0800 (PST)
Received: from IdeaPad.tailceb3a3.ts.net ([2401:4900:1c52:7e2d:ae38:cc9:dee9:6aea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9bd24664csm1524579a91.2.2026.12.19.10.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:31:48 -0800 (PST)
From: Daksh Sahni <swizzguy76@gmail.com>
To: karol.wachowski@linux.intel.com,
	andrzej.kacprowski@linux.intel.com,
	ogabbay@kernel.org
Cc: lizhi.hou@amd.com,
	dri-devel@lists.freedesktop.org,
	linux-api@vger.kernel.org,
	Daksh Sahni <swizzguy76@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] accel/ivpu: Fix WARN on mmap of userptr BOs
Date: Sun, 20 Dec 2026 00:00:13 +0530
Message-ID: <20261219183015.155097-2-swizzguy76@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219183015.155097-1-swizzguy76@gmail.com>
References: <20261219183015.155097-1-swizzguy76@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

ivpu_bo_create_from_userptr() wraps the user pages in a dma-buf and
imports it with ivpu_gem_prime_import(). That path sets
obj->import_attach but not obj->dma_buf, which is only set by
drm_gem_prime_fd_to_handle(). The BO still gets an mmap offset from
the shmem helpers, and DRM_IOCTL_IVPU_BO_INFO returns it.

mmap() at that offset reaches drm_gem_shmem_mmap(), which treats the BO
as imported and calls dma_buf_mmap(obj->dma_buf, ...) with a NULL
dma-buf. An unprivileged user with access to the device can trigger:

  WARNING: drivers/dma-buf/dma-buf.c:1565 at dma_buf_mmap+0x117/0x150
  Call Trace:
   drm_gem_shmem_object_mmap+0x9/0x20 [intel_vpu]
   drm_gem_mmap_obj+0x72/0x1a0
   drm_gem_mmap+0x49/0xe0
   __mmap_new_vma+0x119/0x420
   do_mmap+0x4a8/0x680
   vm_mmap_pgoff+0x129/0x210

The mmap then fails with -EINVAL, but on systems with panic_on_warn
set the WARN takes the machine down.

Refuse mmap of imported BOs without a dma-buf before reaching the shmem
helper, and report mmap_offset 0 for them, which the uapi documents for
BOs that are not mappable. Userptr memory is already mapped in the
caller's address space, so nothing loses access.

Fixes: 57557964b582 ("accel/ivpu: Add support for userptr buffer objects")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Daksh Sahni <swizzguy76@gmail.com>
---
 drivers/accel/ivpu/ivpu_gem.c | 27 +++++++++++++++++++++++++--
 1 file changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/ivpu/ivpu_gem.c b/drivers/accel/ivpu/ivpu_gem.c
index c521a53f89bb..b62c9dd00504 100644
--- a/drivers/accel/ivpu/ivpu_gem.c
+++ b/drivers/accel/ivpu/ivpu_gem.c
@@ -344,6 +344,26 @@ static enum drm_gem_object_status ivpu_gem_status(struct drm_gem_object *obj)
 	return status;
 }
 
+static bool ivpu_gem_is_mmappable(struct drm_gem_object *obj)
+{
+	/*
+	 * Imported BOs are mapped through obj->dma_buf. Userptr BOs are imported
+	 * without one, so there is nothing to forward the mapping to.
+	 */
+	if (drm_gem_is_imported(obj))
+		return obj->dma_buf;
+
+	return true;
+}
+
+static int ivpu_gem_mmap(struct drm_gem_object *obj, struct vm_area_struct *vma)
+{
+	if (!ivpu_gem_is_mmappable(obj))
+		return -EINVAL;
+
+	return drm_gem_shmem_object_mmap(obj, vma);
+}
+
 static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.free = ivpu_gem_bo_free,
 	.open = ivpu_gem_bo_open,
@@ -353,7 +373,7 @@ static const struct drm_gem_object_funcs ivpu_gem_funcs = {
 	.get_sg_table = drm_gem_shmem_object_get_sg_table,
 	.vmap = drm_gem_shmem_object_vmap,
 	.vunmap = drm_gem_shmem_object_vunmap,
-	.mmap = drm_gem_shmem_object_mmap,
+	.mmap = ivpu_gem_mmap,
 	.status = ivpu_gem_status,
 	.vm_ops = &drm_gem_shmem_vm_ops,
 };
@@ -500,7 +520,10 @@ int ivpu_bo_info_ioctl(struct drm_device *dev, void *data, struct drm_file *file
 
 	ivpu_bo_lock(bo);
 	args->flags = bo->flags;
-	args->mmap_offset = drm_vma_node_offset_addr(&obj->vma_node);
+	if (ivpu_gem_is_mmappable(obj))
+		args->mmap_offset = drm_vma_node_offset_addr(&obj->vma_node);
+	else
+		args->mmap_offset = 0;
 	args->vpu_addr = bo->vpu_addr;
 	args->size = obj->size;
 	ivpu_bo_unlock(bo);
-- 
2.53.0

