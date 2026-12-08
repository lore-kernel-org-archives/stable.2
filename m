Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796759733;
	b=Ss01bKl8CPO2qMXmH0GtzrhxYJoPW9LZS9coSX5JmQ3OYInerBwqexo8Zo9bJODY1R3T
	 +rHdT5J0IspohN5kU+C5FClNqbYMVG1+lrSSvdlJ9y8peT1dKDmLLH6ekjq4zoZi8TXE+
	 +zfz+wtcwY0qhKWns/Kp9ZvnNrn8AEzo78tS3E0RjMfdfmTU9r/FwOBHxH9gw8sDOfyp4
	 5RJzcpDfI18YAkP7B1tepvxe7tHohD5bkvxAiw8JJg6XfxFGdY8a0s1xZdPZicE9i/bJ1
	 Ms4MrvDGlZrm3+D6oam4y5E5n/KMv88nnHLcaMvPHpD/o6bYFvdyPBfITqrwgWR/mRw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759733;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pRXdyT52wwV3OJRxA48B/g5IFsPThURJSpyA4r35e9g=;
	b=hfRFbTj/5lneLYCpYulkJEv4TIoo/OAld/KTDLEbIsx61b+a0HEZF/mGg9n/dKFLsx9G
	 DQbtJRB2hi4gk1Ssoc+YZJtlKHwlFrvk9SsORkeRBBPUT1Ce8P4c2O4ZUn0Z7gnnqzY3T
	 3CR9Tb3vnU7Qpcsi6RUjp01kudoAieWyj0VvOyeEzkAHPyeGgrlpuM3CTF+NeS+NNm0fp
	 sZfGjOyOpZzcB7SJJKtHJ/6LBphgI3NCcbOGQgXpbzDzSl66BD/UVl0XLlJsBt3E9YJWf
	 XpIp55vcU0TRpaIEjGc1qgZ2z2krRoB1IcGWxsyzzOeEPf3udT20t9aGm1KehiD/FXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQT5UqZQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD13A606A31D;
	Tue,  8 Dec 2026 19:55:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YQT5UqZQ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796759733;
	b=WA1RMkXc22Cpewqo2QCOrR1sZ/4T4z1tKZthUkf5+Mldca4wMuet63Esq13xqTCi5noJ
	 /A+Au5lv9ubxffZr6P3gvKP36kFXt9Kn6vgL0CPrfwOhDelRhRuOv9zGGDZGiXSJyKT84
	 DgiIJz1Iwj6D0NaGYnmHwQJZrBeAjg5xqmABYE55PAUUnJzl4woYOkb83du1lMHUR07BY
	 DRN1ki6SMfLtUogViuUmJAxFtXnhAUlI40u3DqFhP8j20+CCFznsVgK1o0PBrJgPsdaTv
	 nSEkRZOQ7XmfsxYdk98xuRDC/ohrXB63TNDZik+Ask7xyxquOZKVrAdokyVR6o7xp9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796759733;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pRXdyT52wwV3OJRxA48B/g5IFsPThURJSpyA4r35e9g=;
	b=MDLA3ImHeMWF2GXRRZRC19Y5NZDBsCRYoSL3cmi4yZz1MuZZ4KWoQi3/vH0rZx98mHq8
	 vgBg01ecp4/n2NKGwUbz7Fu3kSBKbDIX8f+hfizWXAMszrFtBBAFWCCMMzXgOcm9z2PxF
	 oNPceuMa4Ueucn7l8qtLGAsAe+aIlhdAhpHu/PM68BH/3d+lymI6sthIo31kDAaFGQGUf
	 Rfh4gzmHCFNOUqsC4zD90Ddjb/UlV/ggDNzSklYhrtqraC5HDlOkHfAAlfsVV5YGQ60Jb
	 P4MGPJbE20Onx58Iy2lBrJe0cROVEAFEyKC37Wl7q8goB13RNSRBwSLRL0slQ/6QAbg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B53791F0092B;
	Tue,  8 Dec 2026 19:55:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759733;
	bh=pRXdyT52wwV3OJRxA48B/g5IFsPThURJSpyA4r35e9g=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=YQT5UqZQoTXAKnMb/4s4TrUshmNRFZOWfdNf/YxmFk1LJ7bHhbfmhldMBGqYFjDeQ
	 otbe1k/FnsfvJMhURv1+0MbHTd3keLyjevMIQBusPf00122L34JsnDP2GP4BM8/6XC
	 /AKG3y5gOTCss2ArC0oKWrRYvkI3b7hUbvGQF2XyyZ7gF9NgPbRFIwfpjsi7TK1zWY
	 wmifkuEXs9KTMp8sYN8mfjZ4ODesCt/u9UI7fRll05ncV5jOv2yuKohmcWR/juNiAR
	 wqrlmw4RaKPniP9hgX82xZT3SG8c+V7UKhpmFXoOkXQIkX4TFD7Z4+DeOmxR5ou8Wi
	 2grysGVoLEh1g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3F62351521;
	Tue,  8 Dec 2026 19:55:32 +0000 (UTC)
From: Bagus Hanindhito via B4 Relay <devnull+hanindhito.bagus.my.id@kernel.org>
Subject: [PATCH 0/2] drm/xe: Fix dma-buf import of large system-memory BOs
 behind an IOMMU
Date: Tue, 08 Dec 2026 19:55:23 +0000
Message-Id: <20261208-xe-dmabuf-segsize-v1-0-e2c3d54001b5@bagus.my.id>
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
X-B4-Tracking: v=1; b=H4sIAKtgGGsC/yXMSwqDMBRG4a3IHRswEUS7Fekgjz96C7UlV0UU9
 95Yh9/gnIMEiSH0KA5KWFn4M2XosiA/2mmA4pBNpjKNNlWrNqjwtm6JSjAI75ld8LaO8I2uKXf
 fhMjb/9k/b8viXvDzNaLz/AEPTIVedQAAAA==
X-Change-ID: 20261208-xe-dmabuf-segsize-d9dca3fec613
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>
Cc: intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Bagus Hanindhito <hanindhito@bagus.my.id>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796759732; l=2333;
 i=hanindhito@bagus.my.id; s=20261208; h=from:subject:message-id;
 bh=0BU9DCzRJOOjDOH5aQKmLTr29/vX5gON1HhUgh5D/Gc=;
 b=s5TDJHkWXUdlNhuYbWWuArK08NIQGeO1g4q8GMRyYC6wD/CKb/2O2TA8qkTMemnEZ0dbyYXfV
 aGRrhacsHefDCEnp6V2bcwCKrRiaU4YQEb0m9xAi+dwvMnIU5dWX02c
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
importer, as xe already does for its own TT sg tables. Patch 2 returns
the real mapping error instead of -EBUSY, so that a mapping failure is
reported instead of retried.

Bug report: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9944

The fix is in xe only. An alternative is to cap the segment size in
drm_prime_pages_to_sg() for all drivers, but that function only knows
the exporting device, while the boundary that matters is the
importer's.

Tested on drm-tip 7.4.0-rc5 (64148b3cf): with the series, host buffers
of 1 GiB to 24 GiB (17 runs, including 3 rounds of 8/12/16/24 GiB)
copy correctly to and from the second GPU with no DMAR errors or
warnings, and host<->GPU bandwidth is unchanged from 1 to 12 GiB on
both GPUs. Without it, the second 8 GiB run after boot hung as above.
Patch 1 was also tested backported to Ubuntu 6.17.0-41. The series
builds on drm-xe-next with W=1 and CONFIG_DRM_XE_WERROR.

---
Bagus Hanindhito (2):
      drm/xe: Limit the sg segment size of dma-buf mappings of TT BOs
      drm/xe: Return the mapping error from xe_dma_buf_map()

 drivers/gpu/drm/xe/xe_dma_buf.c | 33 ++++++++++++++++++++++++---------
 1 file changed, 24 insertions(+), 9 deletions(-)
---
base-commit: 56925d330c59897ce5b2e17d1b958f6dcedd4e23
change-id: 20261208-xe-dmabuf-segsize-d9dca3fec613

Best regards,
--  
Bagus Hanindhito <hanindhito@bagus.my.id>


