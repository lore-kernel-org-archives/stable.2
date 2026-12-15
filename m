Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346427;
	b=ZT6ENu/7O7ptZCpylpW75DHZkZNnpXeWgM7b22aOtma0H2FXBqPdsDowxAMZu0CWtHSJ
	 jAKQOc5jJsp6qVXPl7sJEqhNdmlsbOE0tbfg3PeWZLbNMSHlAVsItNc/IQqEOOhJB9Yex
	 x4XEww/vXKT34QLkeVzzIWN1z5dNRqD18LWHLnp9OvhSf7bPqfBlcwY6QxN04RmpzAmit
	 1nhn/jXltYrC1NC9J/hZdlvjXG3JXlwCxAueosP68OHjFZJZAj6anKxQotn1TSLneHg8s
	 Ea8mR/gNe597j9m1oG0isJlq8KYyN//YAMRZ5e0zZMUkjiiqe6Z/ACORHP00Z3a3ynQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346427;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=OV9liL4zI4fL/GoaFC2Tmmzm0HSb5UUtxJlDATm7KSQ=;
	b=dNU8gf/bswWHR8dJtlBPqNpDTN/VPDsc6A/uvfxrEgSGetJVPwawo7Ljek/AnsqpZoms
	 MGp9b8LgLms5qkcJSVYcdfscovEmNvSPfKh01Vhub5SvrJqZ5faabGKTZ430c2qOxSTQn
	 4sMkDmHLvMf3tE1ydJqGFZIwR/rr5ZIEE/3HMh6NtnwKRhFSuKDemP549A6G3KAh7KXkZ
	 QhwPciTs2PSEOrNjkRIIFcUTnUnQXpF9QYA9NZC4+V0FxgRfoC5iAl2vnXqgXMKn6Iw8n
	 CA/n8tkOpi2Pc5k/J8FtnpEEK8Ncns6WuFRhsDKcofwe5lKGuZXTrz6AVMaVVHe6//g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfMI8Dne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D75E9606A6AA;
	Tue, 15 Dec 2026 14:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfMI8Dne
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797346427;
	b=oD7gPUKRbE6mtwBC02/fb6f3Q+Sv/6IR02DEcoZuEu7LTfIOr8XeRJi9TfuyZVqDpmYb
	 e8mdpHdL7Jlyy9qmF9I2/WRXsFRSTRgPh6sOkYNq2Xi540CQ3O079NUkx39EBqnrGAaT1
	 iXHElY1yEd66vmRSXuVvz4s0/zPLxuyrVi1SR6v4SO/gZ45yVIuy7PVPMvoCVGBBCvabS
	 18jtXWHivtUcmvkwI3KakkS2WVnbV2a4pu07yxwCzMWOZH4vEockt/+IUXM30OnPOl54I
	 oqkaOqh2vRXoNCIO2nynbzz1TEJejsopzyPA6+zuAK2yTMWA1bB647MihF+9SYQJ2Lg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797346427;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=OV9liL4zI4fL/GoaFC2Tmmzm0HSb5UUtxJlDATm7KSQ=;
	b=jtVgYdIPIBZ7NFyFeQxi4zufrLi7GyeyqTGEI9CTiHE+raPxJ9lgwl0BOrVWJhdSTHrZ
	 +jF27gdQUwQJfsWAvA3jYpWPRNcmyDMa6sWbEW+U3hHZBjqLduvabtnVa7Z6ovPpW0BK4
	 2JjH/h+3RiulpWGwtHLjPXLmvl36oBwUO/0/0SkAY0ZeifPXTU+UE6vdG2YHjoQLaY3F2
	 /zb1njutH+2HlURZvfn2ieOKQrYZgOjt6srO9x4IwMpi8UwvuAG+d9weLkvRnINnwMGlg
	 0xAk9pL23o+HPxKu9gGHuhnIrGuJUFc4jCopyo/eddJXomvXygqWwt3JaQ/zBp5voxQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0F5471F01566;
	Tue, 15 Dec 2026 14:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346427;
	bh=OV9liL4zI4fL/GoaFC2Tmmzm0HSb5UUtxJlDATm7KSQ=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=cfMI8DneDIT/z5b3hYsUYho7x6ENyOEZqStWuA9/sbun3K2EH16AgjDyRr0BDMfKt
	 JrpGtESDcbguC5hNdDbc0BcU6RRTcCo3a98i2zuoFGMPhORRrd17DBWi4uW+J6T7D9
	 Rc2Qh9xnaveCreFwnPXPQP788ftlK9/0AF3GhgrtvET7YLka7sMnPmKhwaUfqbYZLh
	 oJFoHl7hq8NsOj9kGb6YrVL3R2KE6hdt8Y2g2bTUafZS7V2hLm9cX7upYpsvC9thvX
	 vzPqf3EnrtZMh6AjJP11nRBgXBKEBzKTlF4r4MW69vMsMcAOi7MbcQX5YUSIHaLiAL
	 LzajKWp7/tMqA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 67A08541D5;
	Tue, 15 Dec 2026 14:53:46 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Subject: [PATCH v2 0/2] drm/xe: Fix dma-buf import of large system-memory
 BOs behind an IOMMU
Date: Tue, 15 Dec 2026 14:53:45 +0000
Message-Id: <20261215-xe-dmabuf-segsize-v2-0-bfeb50d8494d@bagus.my.id>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHlUIWsC/32Oyw6CMBREf4V0bUkfQtSV/2FY9HGBa8IjvUBA0
 n+34N7lSWbOzM4IAgKxR7azAAsSDn0CdcmYa03fAEefmCmhSqnEja/AfWfsXHOChvCT8O6d0TW
 4UmqWemOAGtfT+ap+TLN9g5sO0ZFokaYhbOfoIo/cP/8iueCgnPbFVQhpi6c1zUx5t+XpWxVj/
 AKhmJ8dxgAAAA==
X-Change-ID: 20261208-xe-dmabuf-segsize-d9dca3fec613
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797346426; l=3383;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=oqDGB2Z8O/D+lndnCPUGkuG7bK8jSQal1klPrt5rOLE=;
 b=5xBWGKE+/rxBmRITsI+UG556tEsxyzQFrNqZ9ipwPEd9lzTFnhuBS2UrTTWbOQlV+tJZXBdVw
 mPJ4oIo+136A2ksp01TPEi6Nq79PSNDlpl6b8SuaaysOi/eqERQ8aO8
X-Developer-Key: i=hanindhito@bagus.my.id; a=ed25519;
 pk=0+Cz2ZVMrTO0M0BA4K5O3pTzRtODR/t9e15u1KX/sz4=
X-Endpoint-Received: by B4 Relay for hanindhito@bagus.my.id/20261208 with
 auth_id=1807
X-Original-From: Bagus Hanindhito <hanindhito@bagus.my.id>
Reply-To: hanindhito@bagus.my.id

With two Arc Pro B70 GPUs and the Intel IOMMU in DMA translation mode,
an 8 GiB host USM allocation in a Level Zero context that spans both
GPUs cannot be used from the second GPU. The first GPU exports the BO
and the second imports it; xe_dma_buf_map() builds the sg table with
drm_prime_pages_to_sg(), whose segments can come close to 4 GiB, and the
boundary padding in iommu_dma_map_sg() overflows sg->length.

On 6.17 this leaks IOMMU PTEs and floods the log with "DMA PTE ...
already set" (the IOMMU side is fixed by commit 1c8f6308e557
("iommu/dma: Catch scatterlist length overflows"), which turns it into
-EINVAL). xe then returns -EBUSY from VM_BIND, which the compute runtime
retries forever. On drm-tip (7.4.0-rc5) there is no leak, but the
process still spins in VM_BIND -> xe_dma_buf_map() until it is killed
(56 minutes in one run).

Patch 1 caps the segment size with xe_sg_segment_size() of the
importer, as xe already does for its own TT sg tables, rounded down to
a multiple of 2 MiB. Patch 2 returns
the real mapping error instead of -EBUSY, so that a mapping failure is
reported instead of retried.

Bug report: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944

The fix is in xe only. An alternative is to cap the segment size in
drm_prime_pages_to_sg() for all drivers, but that function only knows
the exporting device, while the boundary that matters is the
importer's.

Tested on drm-tip 7.4.0-rc5 (64148b3cf): with v1 of the series, host
buffers of 1 GiB to 24 GiB (17 runs, including 3 rounds of
8/12/16/24 GiB) copy correctly to and from the second GPU with no DMAR
errors or warnings, and host<->GPU bandwidth is unchanged from 1 to
12 GiB on both GPUs. Without it, the second 8 GiB run after boot hung
as above. Patch 1 was also tested backported to Ubuntu 6.17.0-41. The
series builds on drm-xe-next with W=1 and CONFIG_DRM_XE_WERROR.

The v2 change to patch 1 (the 2 MiB rounding) was tested backported to
Ubuntu 6.17.0-41: host buffers of 4 GiB + 4 MiB, 8 GiB and 12 GiB copy
correctly to and from the second GPU, and in all 12 traced sg tables of
4 GiB or more, the DMA address minus the BO offset stays constant
modulo 2 MiB.

---
Changes in v2:
- Patch 1: round the segment size limit down to a multiple of 2 MiB.
  The boundary padding after segments of 2 GiB - 4 KiB can be a
  non-multiple of 2 MiB, which shifts the DMA addresses of the rest of
  the BO off their 2 MiB phase and rules out 2 MiB GPU pages there
  (pointed out by Sashiko).
- Patch 1: explain in the commit message why drm_prime_pages_to_sg()
  does not use the limit that xe sets with dma_set_max_seg_size():
  it reads dma_max_mapping_size(), not max_segment_size (Matt).
- Patch 2: add Matt's Reviewed-by.
- Rebase on current drm-xe-next.
- Link to v1: https://patch.msgid.link/20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id

---
Bagus Hanindhito (2):
      drm/xe: Limit the sg segment size of dma-buf mappings of TT BOs
      drm/xe: Return the mapping error from xe_dma_buf_map()

 drivers/gpu/drm/xe/xe_dma_buf.c | 43 ++++++++++++++++++++++++++++++++---------
 1 file changed, 34 insertions(+), 9 deletions(-)
---
base-commit: 9d9f429ed638b953f817678dda9d258e2283eab7
change-id: 20261208-xe-dmabuf-segsize-d9dca3fec613

Best regards,
--  
Bagus Hanindhito <hanindhito@bagus.my.id>


