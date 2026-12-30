Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798641700;
	b=uUazAk7toUy5pjYpDzT/ltR5DFWBuiwODuF3z3OPuVAFbw3bEuwNUaPb3VdG3ZJxW9u1
	 ILpOjbTkneq70rrO2LPP7aX/0KYzAyf7sqgsngZwSptcuOTvMpurJX6jmyTgngoQgGvfP
	 KiV6CPVJd3su2/Eb34V80+HcFS9IZD2uJc1gh1lBWftS0SN7X0TZOhthxdfQRwBxAt4dp
	 MYDEFKnyECRtd8v7tBfs0LStEPema52BHfrm2FXxrdWIcilPex8iMNPwhCbvoyi8dzZhI
	 8MLAQ25rNqa2m467GfzunUrq+52Yw+gUStgikI1LqTdc0MJPqsVvY15TOVdKW3sMdpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798641700;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:MIME-Version:
	 Content-Type:Content-Disposition:X-Mutt-Fcc;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=l0CRIRiFdku7zC+nyN5/26pSyOZcl5B1wiwytJZbf2wpt3x35ziynVrCk5yevi5SErxb
	 OeQrcQ+fpMu65/SsMMFMBWXdAklgaKgieU4mdTVGma8dh9UQ6S+Oo2h1xfwOQA1qMRqEm
	 52ZBveoS1+5T99FLeg27p0jWavxkWwuvc10d8k8YyKI7mrJJjs5GKATUbGL+pEMcEXB5Y
	 TU/vb8UhjW/JJYdkcmDPgcNEV22XGCp24K6cyqtSQCEekg8V3nB1onb2H3l3bqExQWF2N
	 Q8wQsWjGY9cJElgWrgMIlVPek+fL4606dt3ynXhNxhIbX+HsaegfQUHLyCkclEdja+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XZrIpUVE;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="nTTT+Wu/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868E1606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 14:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868E1606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=XZrIpUVE;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=nTTT+Wu/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798641698;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
	b=XZrIpUVEhq+U9l98onNrR6V55ydA0ncTGSRbH+pPPFTmJbaEzD35gnlKT+swfwqyesp6ei
	dtAvX9NLinfGBIIwpToyeaIpMl2qvBH2SANEBzgXIMMTLwSRigfJJTnKfImgkKoLSYfTJF
	TUg8OMVgtSY6SRX2zyzPjPPrT2SlJrg=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-543-hU36Mba0NlyvtyTfPxl-5w-1; Wed, 30 Dec 2026 14:41:36 +0000
X-MC-Unique: hU36Mba0NlyvtyTfPxl-5w-1
X-Mimecast-MFC-AGG-ID: hU36Mba0NlyvtyTfPxl-5w_1798641695
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4f16b07fa2fso2116204f8f.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 06:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798641695; x=1799246495; darn=vger.kernel.org;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=nTTT+Wu/DkE/3XdPdI2JGa4na5n+o/l9f6jm5ZuNYOj3bN1J8xt5wyFhz4pguNYpYM
         Lx8R71Nj1NJNA4Je6pRlOmTwOomb1tL+G69uVP7ndSXRe3gSp5yvNAChUyZcIolFXgLJ
         t8atPKDxf5n32Oh0Be/0HdbvLatmKWgCtGrJhbIMk8hNtdBzobSSe4zL1TGk1HNjaCHb
         kVy8nonZi1nh/1zIDEppXluAlN0tMtir68HX7jf4trgiS+wVqtxspLWNtfqaDvnFd/cE
         6Npnqv9k9BLuhdwSD7Bt63RgMzsfgNFmHZnk4uDAvugXo7DHhIxAt1ir4Q4tWv8LWBzV
         5EZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641695; x=1799246495;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QIZT3SekrWHe3pGR0rXEBmBBaZaAzVxO4WOzckdQJcQ=;
        b=FYRx50GbUIgMs+m4pd7rstHN3smYgRKFVrZ8K+7LvFnBKPGZv0eYtn7u3bwWL2AOH/
         thUH6qGXJX+QrC8fFLSoe4VEW2lDu3Ih5rwvZFtW10gpXegRQoS2yEIkhtQ1H0lDvOXC
         J4MWOT+lu/xEXoAY0fkfG9Y1P68H/lUoaisSuQuV5sSM2eApcmzUdMJR38QFUDm68G+F
         ovKaOia/LuK9jvnbcSI296I7ObqpB+boUvIlCsQH7uYz+FMF0CPU5IBBDW1rkjI8MVrS
         kFGFv17+JJ+xpWyzI9aOVvg6uwDLUiNdfukCKCUKE4dH7933kDLfd1B9qj6kOQEKT0nE
         Izrg==
X-Forwarded-Encrypted: i=1; AL+hErFsMeBQexAoE+lvswwdBQER7rYW9JjsQrpTSvRsAHXSTaLkQq6LCQrjtyuTP7WgnYzA2NptTXA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrfU0aqg3c6anAaHyqVG/xan4CWroGXoVZCEEi4KfS2HVJvft5
	rSJoGk6zdCMLLSzXYmib3FWTevif3Ybab8mqe4CuI15jho64k/ue36La2goo4cIktusDCcqaTsm
	BTWrfNBsT/YnZ83L2q0gzMm0GXPx6xi2hk9CjMo9zUwnZtIhXbixaEe0Q7A==
X-Gm-Gg: AZFdTZfq2X8qXL25Id7ZT5/xUT6asQlX7SNM9ATVsjQO9RC35ZJBdOWM3q9i1s1P6p7
	rIeg1V4bBqEbpBdVnIAb5gAzl5Hq0AD1dtyqLgReC7Fo4nktYdMHwDl5HMf07YxR9jkjEhtMs0X
	ISkFe6c9w7YxEr2BR+eVUDZ/at7tDA0gadX7+CWjF8lwYJy8xFlMcqRT/Y8VsNK2/Wg5a5wYSJX
	olKl5lQZZifKq5qMvJnkVvCIrhALEMFpdkWrXPUKXHdTkLyyxVELk6xXJFg2qE8bXIAqXUGMQd7
	hK2q8roGmJmZXqIVl6e8iObU+65VMWSRZ7jSP2c8ZNlvmBYVbuHCa4tKLAL9GmrSibrUMv+M1gU
	NmFtjXs2JW+RtGA1KJ5ggDNPAeS2r49/vG9qeoPo/Cxdo1I4DwydH
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723624f8f.17.1798641694839;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
X-Received: by 2002:a05:6000:200f:b0:4ec:a5aa:87f2 with SMTP id ffacd0b85a97d-4f14f74de26mr32723585f8f.17.1798641694248;
        Wed, 30 Dec 2026 06:41:34 -0800 (PST)
Received: from redhat.com ([2a0d:6fc0:1401:eb00:f6ac:f9d1:6f57:bfe])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm50185853f8f.32.2026.12.30.06.41.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:41:33 -0800 (PST)
Date: Wed, 30 Dec 2026 09:41:31 -0500
From: "Michael S. Tsirkin" <mst@redhat.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: kvm@vger.kernel.org, virtualization@lists.linux-foundation.org,
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
	bobbyeshleman@meta.com, cuitao@kylinos.cn, flyingpenghao@gmail.com,
	flyingpeng@tencent.com, mst@redhat.com, oss.patchbox@gmail.com,
	physicalmtea@gmail.com, pulpannie@gmail.com, stable@vger.kernel.org,
	stjepan.poljak@gmail.com, yangguikun19@qq.com,
	yhlee@isslab.korea.ac.kr
Subject: [GIT PULL] vhost,virtio: fixes, memcg accounting
Message-ID: <20261230094131-mutt-send-email-mst@kernel.org>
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

The following changes since commit 87b69755cfd30f028f8f8822a7f1ea88036f7d88:

  Linux 7.4 (2026-12-20 12:38:16 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost.git tags/for_linus

for you to fetch changes up to 0951f79f835e75d03762da1576904f139428b098:

  virtio_blk: validate zone append sector from device (2026-12-28 05:27:12 -0500)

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
 drivers/vhost/net.c           | 35 +++++++++++++++++------
 drivers/vhost/scsi.c          | 32 ++++++++++-----------
 drivers/vhost/vdpa.c          | 14 ++++++----
 drivers/virtio/virtio.c       |  5 ++--
 7 files changed, 151 insertions(+), 63 deletions(-)
