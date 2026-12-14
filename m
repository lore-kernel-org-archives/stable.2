Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246753;
	b=QxVRKLaWVqvYJuQOUEu7vbmJ/CCIecfgV4oRlb6oqAyOA/0v9L9YJneaNdKFlMB4Q0gA
	 Eed97fuT9AAIaIW5DL49ESJzHgGU8Q/QCY75fjv7UzYj32s+PzXm5cfndznv5a/eLuEtl
	 Z7r110+Hsj+rc+XaPwgu656dkVVraZeFW0w6TSoYZR48UKypSroCdmix21Xfo78pIBXB2
	 /AuiOIi4hj+UhNa5QpKeLbpeucpLK/s6bj2RBlAvS5/rYmzFuyMYDQgABUpctlMMFGLeG
	 MTOobvvBOxeGikF3LYmi5gysEwsmRgEEPvUaOJ+q4vhaploGoJCF8cToFm4555RP1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246753;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=oChJYPdVQoegQr1hD5v3osMDKPsQnO6CEG/7bAcFEbJTE4E1uv0EamZ8HQ2dVWsZl5t+
	 4h75B7Z1Q4+rdpwPDKL/bzy7KQ+7GnfZ1SrqxAyKGNHqJJY5+0WFSugYg2YurfnQ0Wphw
	 urPcsUhlvEuZ6lTfWJ5hZKDHNTRd2UbJShNSiT++GMTj+frGDgwJehVj8vjJiKGDgDd9C
	 6qxybHJWkSvDDs3YJ1UFngBGwYzj37edy529nK2GHyoHg9/UxetXqALdlxVD2QxD1GxNG
	 lGL++uPo87w/cWzG0V3S7h3LkWkJe37H2guemvJiMDwhJ+ElggrQhQzZcxu01qAV9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRyO5p5Q;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB8F606A6AB
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 11:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB8F606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=eRyO5p5Q;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=WFWSasFt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797246749;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
	b=eRyO5p5Qk/evYs2zrDuNVhdI8r9VqBDKPBAsRVnIu2EWgJgwZLWdH8XxmnmBS444QOJF9z
	2kUf+G8E4OstbZ5aZ0YF18G2VwyRDRGrx9MLsycGm6aObtxhQFIIrjMlSlG3VXNVZvn64H
	hwNhq/Uy999fJaKHfTiJXGk9ipr0gkM=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-367-VgZsXPi0OWOzKNV5HqdZOw-1; Mon, 14 Dec 2026 11:12:28 +0000
X-MC-Unique: VgZsXPi0OWOzKNV5HqdZOw-1
X-Mimecast-MFC-AGG-ID: VgZsXPi0OWOzKNV5HqdZOw_1797246747
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso2298068f8f.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 03:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797246747; x=1797851547; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=WFWSasFtdYN04E9bHZVlqYYZgfhwkFjhXmI4PiE0+GLzg5D9nbT4zPWD+xYF8FR729
         Kotoh8uvFGGwhCIexE8/+FamI/dOzM7gsVcUaNNaBIv6L7zzR4LD/yif9XP6YNtrL81D
         2PEO0rAKfmCg9lbFY3HxW7V56F7DE7QEPBUxIWsdDQ1FJ/FK3mT3KozPV0QSs2Pxp2pb
         HGCQRV9JxVw8haklhEC4Z87OSZHcPnE0gCRqE5ZKDI++JouoOK+2FxB7ggvDm6ntXElJ
         oLgARMshIHA9XPSwlNyjgG6wexRNwaWMkCmzCKRP5xI/a0B9lw0Q9A8yFkCFOJ8yj+sf
         2mVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246747; x=1797851547;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=buxXPyVEypWr+YaSHJsVm4vTPSBg1yMzzP8GNdQCNt4=;
        b=yCeetpxSN2jk5nDSQ4BhWI53z/+UvHZIzWRmnu3lwa4oPTs30n2Dp1wPsn7RjYQZCY
         MWPHkHnp4qATzv2oSuGj5pspL7Wfc4V8/6pddOTd5+rxHKdPAnYYTI70mEibw1dNnS7q
         EKy1Oe7/epXj7asx1kkutN0JwTUcoVrBzC0w4TlPxksaU3jdRP1xVwMbM0Iv/7XM8Atm
         5GZw0wj0/tVixq9Y5qbGGO/g7YsuMlvPpfqUDo4VXRZy2IWhoFJO7X4x1PsH4ZAL6LXV
         Qjquyr37vkS+uhZTJkDAV5QAt25q7Gxcz6AbrgzEHfXlDpSvRj1ubiBitfQw6PKiQIZl
         xxSg==
X-Forwarded-Encrypted: i=1; AL+hErHhetKTsV15p1e0mGtkXxEOFwgrFxcRHYj6K68VyMURUaYr3UL2hqIhvfuZAeazIN56sQ7awDw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ea9l9cg3BkO7m5Mn53FtZ7zhxUYWsRAebwTv1Pgc/0YcCGU7U
	ZEVVvup3PftRXIPy///mfSZBuC4kKL6JhSg6HDJT7GtPlLZJB3sKNwC8Y54rdrwUcsTtrwKDwpY
	5PbySuEqt7xVRJnYuWY9am9mr3ybD84nzLikD7uO/m77QNGJmICyjIaR6aw==
X-Gm-Gg: AZFdTZdi70wt6HwX2do+TU7JXZ0Iif8jC2hz/ZDv2aJKh+RMXalEyM3TR6ogxV9DciO
	fEI79KLTtjhzrY5IGAcDVd30CZxAJC06/1ofKWmnVF3kaGLsnK7jjP5H6QXU6nfD6y7Xbc1BzyH
	Fxvtqv/2WHtQsJS40pijfL6H7RHJFXCh1VtKKrngrYUkdE8Ee8i969easFjaUeC/xD26gehjHqW
	R2ou3eM69SMJursDZ8npehiBeBQSmomuxOGle9qBByTvLNAr8eTHDK1fOLnG4RmLzIbbWzrkUVw
	A073KQmjJnPVexDyvv+U5+OkU1u1KFbJpet+IVJZAYP4Alu3iqNbz22EMhL0zsGfOPI8dc2bGj8
	25IryJiWwjSW/CoO0s5VlA5OX94PR0MrVt7Kpdd8U3A==
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112516635e9.34.1797246746819;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
X-Received: by 2002:a05:600c:4692:b0:4ba:73f:ef5 with SMTP id 5b1f17b1804b1-4bc368d5174mr112515995e9.34.1797246746239;
        Mon, 14 Dec 2026 03:12:26 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:150f:6100:c23f:506:dd23:b586])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a781f4asm250420455e9.6.2026.12.14.03.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:25 -0800 (PST)
Date: Mon, 14 Dec 2026 06:12:23 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	alexander.h.duyck@linux.intel.com, dtatulea@nvidia.com,
	eperezma@redhat.com, fangxy@xiaopeng.com, hruben@meta.com,
	ljs@kernel.org, longpareto@gmail.com, mst@redhat.com,
	ndokutovich@gmail.com, nikolai@kalinidze.me, oss.patchbox@gmail.com,
	raoxu@uniontech.com, stable@vger.kernel.org, vladimir@dfb.sh,
	xiongweimin@kylinos.cn
Subject: [GIT PULL] vhost,vdpa,virtio: fixes
Message-ID: <20261214061223-mutt-send-email-mst@kernel.org>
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
X-Mutt-Fcc: =sent

The following changes since commit 700737df3b825a1b9d0724acfc62b177f1e723df:

  vhost: reject used ring batches larger than the ring (2026-12-02 19:48:05 -0500)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 4d74498026f88e542cee8d8f95d6dacd8815e03c:

  nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails (2026-12-04 10:41:36 -0500)

----------------------------------------------------------------
vhost,vdpa,virtio: fixes

A bunch of vdpa fixes, in particular for a regression that made it in
-rc. Pls a couple of fixes for very old vhost/virtio bugs, but
the fixes themselves seem rather obvious.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Dragos Tatulea (3):
      vdpa/mlx5: Fix error cleanup when VQ setup fails in .dev_add
      vdpa/mlx5: Increase the maximum virtqueue size
      vdpa/mlx5: Don't flush the workqueue under reslock

Fang Xieyan (1):
      vhost-vdpa: use vma_lookup() in vhost_vdpa_va_map()

Michael S. Tsirkin (2):
      virtio_ring: add virtqueue_enable_cb_delayed_max
      virtio_balloon: submit reported pages as individual buffers

Nikolai Dokutovich (1):
      vduse: drop the stale v1 member from vduse_iotlb_entry_v2's doc

Vladimir Petrzhikovskii (1):
      vdpa/mlx5: Bound the KLM count of the user MR

Xu Rao (1):
      vhost/net: Fix receive queue test in busy poll

Yuho Choi (1):
      nvdimm: virtio_pmem: reset the device if nvdimm_bus_register() fails

chenglong ma (2):
      vduse: reject imports backed by VDUSE domain files
      vduse: don't set VM_IO on the domain file mapping

xiongweimin (1):
      vhost-vdpa: reject zero-size unmap

 drivers/nvdimm/virtio_pmem.c         |   1 +
 drivers/vdpa/mlx5/core/mlx5_vdpa.h   |   2 +-
 drivers/vdpa/mlx5/core/mr.c          |  23 ++++++-
 drivers/vdpa/mlx5/net/mlx5_vnet.c    |  18 +++--
 drivers/vdpa/vdpa_user/iova_domain.c |   4 +-
 drivers/vhost/net.c                  |   2 +-
 drivers/vhost/vdpa.c                 |   5 +-
 drivers/virtio/virtio_balloon.c      |  59 ++++++++++++----
 drivers/virtio/virtio_ring.c         | 127 +++++++++++++++++++++++++++++++++++
 include/linux/virtio.h               |   2 +
 include/uapi/linux/vduse.h           |   6 +-
 11 files changed, 222 insertions(+), 27 deletions(-)
