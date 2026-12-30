Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798667509;
	b=0FaOlEhEDJCHXS/Uy2NEYC5HOH2zuUGyXrb2kf79V7chGOoV1PdF2nSR/8EiwwxJIeaA
	 shHk/NU1F3A2bmwSxoF7KoODDDcUe25hrEXX99Kr45Djr8WQa0Xq2vHZVxg78sfUu4nRv
	 KbCT6wmEH45rVjHSzllkUf3TFwxoImotEoJyO7xU1R+7fkPgFwrQoxKBsIzF8H1CqmO1r
	 2+fvV3A7+N6UMC3K8EYLyyAVeAXizUaD60Tfgtge1xa6/ulky+iy7enU0OnavSP1xt9nS
	 XAXA1BaWo+1Js2d7wf74CTWYf17A8tE93yQFEGZ+GCk3annzuNcgf6AlyHS9uKOrncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798667509;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=dO4YwGnE7anirkDXsLRE3R89CGB+rMpVDzj4VU6Cm2c/xe4G5by/KCmxtCLneirINAXW
	 7oSrc5Jmvch9y3whdbHoQZ67iid0qUBNqgsFhK36s5zl0ukxWjXvpSB9kSMAr4xFtb3jg
	 qKC/QnmO/ZU4El/B5NillisSHAvJu3+sp3jWFT1DCA17mVQ2hYhTZwD6SfZ0yHVI6sgEQ
	 vGTAZctC2IXMTqKc/qhix+Qyb8/OGmZ7iCZOJQgFhaRbAVMPI74KfIW/YR/W0fJWs4gLx
	 o2hArrwYde3KT09V4lh5cx/CBoMDKmoa/QZva4rxTGA5QOe9Z6bc4z7KijST9qb5+Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EWx1gqZP;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EA6606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82EA6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=YxE4c7qQ;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EWx1gqZP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798667507;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
	b=YxE4c7qQs+DunKO8pwbjW7duF/XpO3Hg52uyOwS0Efhzf737xmTim8Y3NLQjho1Z2qF7Sk
	cP9ucnygXQAHYw2GtgtTh0La2kqT7Zrc/BYD92+RENmeCmBWp0+Opg9nk7RSaoLPVEmgNr
	B7QWGDh0a/vtRhol/5ppZkwgL87TEbU=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-479-IgZGQ0OyO0ixS3x2ejA0ZA-1; Wed, 30 Dec 2026 21:51:44 +0000
X-MC-Unique: IgZGQ0OyO0ixS3x2ejA0ZA-1
X-Mimecast-MFC-AGG-ID: IgZGQ0OyO0ixS3x2ejA0ZA_1798667504
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4f1420ef40dso3356874f8f.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:51:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798667503; x=1799272303; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=EWx1gqZPIywe35RtPeqiUIFe1StyMO7eEA5lea7NBmDwo5Os9iBQfYT5ANZELZPcFk
         YtgmsefjyV5eBFebO9n2nrwJujmbNReAKpx6bBfvOyeKbFEkIVxcHKXU9ApTW9nUZTIQ
         Qc6uOSqHsHTusIZ92UXpqYjGFkDE1T8A0uYWsM49xBLKkZkl+nmnlzCWHWeUVO36lVH0
         qlwz+2hODY5Ta0suigSDrNsVHPDOBhjDIbRwErwSGLFkmm3gwSDZBNnMnLvlbjPuygFN
         QPIyIKg+mDhpshIpvur6uUTU/9/kkee1tkLt9CyNAJi2yxO9wVl6O2QUtLTsmU5kADaG
         4Qsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798667503; x=1799272303;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9YJ6IzjDnXX4IEz+CCBlEWS4l3mEbNCJmT5G/9xc5cQ=;
        b=uubOtd0B+uA5gsmu8BbTxJwBT/vUxO7Y43CP2lsV0sse5O5rPrSJnTkQZNsWqAFe/R
         LQiby4OHUXPS8hG+kXpEoezDBopEVZOHUFHWyJ0CXNOonvXzvPZpd3CHwn7T9N7L7OxF
         Fb0FvWUxilTAjO5dG5YfTQAhd6d4HZioGVwn2xTH5TCVjM+N3npAuKRMpVzRTPcwWrK5
         Bbr7PZiD+iWxJ76NlKXihWzv0jLbVDVqkh3JF8R5HGgi1BNxVOMJx0S7XSK14NbnU3GD
         6GgeOiEBN2WroQrhfefpPB5Yg+gtYXB/9GkiMeb0+GQhyfLSApKgerWKEYi4jKzh+0l/
         B9QQ==
X-Forwarded-Encrypted: i=1; AL+hErEcWb25V2TX9u/97R3OUmw1fojScGiABFt+CAGEj8Sa6vPPaE1/DNV0jpa9eaUT+l26KlsfGDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRB/ScekF7ohuWf9aRtGSktkPczWi6rnu2grPodzguGSyzizU5
	mDhdoDpFHDy8giYoRwRSKg2t21rYTrZ5+CwovxwLC8xWP7jkAmcallhUy/faBftyL3t9vxGv5rG
	M9gQOeF0YPKZmL17k6LbYAgIx0DuuaVxCiDhBJ1R2VGhSYMkGzjSfe+RSzg==
X-Gm-Gg: AZFdTZd8beRuNbGVlf6aK0W7tSGc6JMdY9OUj1qZU/Vq1HaoCdYrGR7p3OLI7Vc8jvW
	umUq7OXTV/KsazStQ96bBnItaGWeyOBoR7B4xm+peOp8zwNUUMEr9mJ2UYtV1IGl8A4JMBShIDy
	oRg13pvQFCSCA46YGmjFq/b25D/Y8vD/5+NQokbLcSseaxPrFGK1LIp4v0j1InqjoID7H6b2/1z
	adGeCA6gOitYzlI4HB64gnr6lqITXckotOKlWJ2SPC6x3IxNrX9Yo/1fCsXtHOlTRc/cVNWaKXR
	sWsj1WvCFe4qOBKb4qJISJCiXK2dKIK5XYBZBl+IO5s4Z6FQBd+j8zpH6HtHG1pwMNabOm3RWhF
	IgEMnNITDrvUA6uHrNJF3PXWeG+rWLu/qYlL85TnrGKpJGuamMA2q
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304710f8f.57.1798667503490;
        Wed, 30 Dec 2026 13:51:43 -0800 (PST)
X-Received: by 2002:a5d:5f48:0:b0:4f1:4be1:887d with SMTP id ffacd0b85a97d-4f14be18a46mr33304681f8f.57.1798667502902;
        Wed, 30 Dec 2026 13:51:42 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm66941988f8f.27.2026.12.30.13.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 13:51:41 -0800 (PST)
Date: Wed, 30 Dec 2026 16:51:38 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL v2] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230165138-mutt-send-email-mst@kernel.org>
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

Fixed up the missing chunks in 
      vhost: account the per-device kernel allocations to memcg
as pointed out by Linus.

Otherwise the same as v1.


The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 17761b73b318d3d4b512ec6bc22dd7199bdfe1f2:

  virtio_blk: validate zone append sector from device (2026-12-30 16:33:21 -0500)

----------------------------------------------------------------
vhost,virtio: fixes, memcg accounting

We now correctly account the vhost kernel memory allocations to memcg,
which is the right thing to do, but of course there's always a
small risk of some misconfigured userspace somewhere breaking.

Besides, just a bunch of small fixes all over the place.  Nothing stands
out much.

Testing a bunch more.

Signed-off-by: Michael S. Tsirkin <mst@redhat.com>

----------------------------------------------------------------
Guikun Yang (1):
      vhost/net: initialize the whole negotiated RX vnet header

Hyokyung Kim (1):
      virtio_blk: validate zone append sector from device

Jia Jia (1):
      virtio: console: fix use-after-free after failed restore

Peng Hao (2):
      vhost-net: free the zerocopy ubufs reference when a vq is reset
      vhost-net: return the descriptors of a failed TX batch

Stjepan Poljak (1):
      virtio: Remove debugfs entries when device_add() fails

Tao Cui (1):
      vhost: account the per-device kernel allocations to memcg

Yehyeong Lee (1):
      iommu/virtio: bound the probe-property walk to the probe buffer

Yuho Choi (1):
      vhost-scsi: do not validate vrings during endpoint teardown

 drivers/block/virtio_blk.c    | 65 +++++++++++++++++++++++++++++++++----------
 drivers/char/virtio_console.c | 50 +++++++++++++++++++++++++++------
 drivers/iommu/virtio-iommu.c  | 13 +++++----
 drivers/vhost/net.c           | 49 ++++++++++++++++++++++----------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/vhost/vhost.c         | 17 +++++++----
 drivers/vhost/vsock.c         |  5 ++--
 drivers/virtio/virtio.c       |  5 ++--
 9 files changed, 173 insertions(+), 77 deletions(-)
