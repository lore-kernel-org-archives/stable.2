Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796292870;
	b=Qv+iENO6uY1/Ey3TCphT58E34lPjanjTwXj8dIWiGpN3WKf0xPo7cYKRTVen5irPT/wZ
	 70vuLyP1ZI1lJnlIA/mQRzJETzyyxd0b5P+mMcv68RcbhNvBS10Pqch1crme8iF22UXCY
	 hFz8T+aL3bX7FRkZi5P0hgARsLO7kUEPfX8kgePVfK9rTKUHrMFExyMqhwvIeIoPYjjf3
	 VwTDtN//MPrWRlRe4F+tEhuNfFp9KT/3KkX7+WCAbMp/2xSKIE701AkD/KbLnRUcEW7Ac
	 LnKdlpbf1DOr4AQQ4w4KL7z6g0L1uxh2nxmUutZiyh9FRoFLJIOo+z8hzBIQVcXz0oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796292870;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Pdve7kqK3Zqk9jFOGi1Qoat4FOkLfCpWsZURFRkO1Cc=;
	b=KoI/PokVNWuOvEv+n9SKfJMzsv1CGYjvGHmNInI5P0DLOFSN5VFU4Q1+RcjoRJb+BOcK
	 bEPskiIwSWogfmQaLizNNe60MQUAQn09jbTPShdF+zXssKe1sxDsAx5Y0QBDgdv336ssr
	 +ZE+89kIPY3hkNw2q8ffjgWDTvSY82l8irHNMQTjHG4s9tTknhegP28NEeaShbWjkaqkj
	 NsHLY/VploDAfmIzPo8jNGRDlhCaeKcUUlYP5LxTUkmDGIJDL1DRNj6sP7Eujf0KNWKZ0
	 vDRE1Dk05ED4V48Zcn3pI/F7K9mkjxFXHyWwxyUd3VFHY5qQ5UTkvBxT+Tv9p2aO3oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=jannau.net;
	spf=pass smtp.mailfrom=jannau.net;
	dkim=pass header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=hMQBKv2M;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=wPOTO6LP;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E43606A6A9
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 10:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E43606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=jannau.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jannau.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jannau.net header.i=@jannau.net header.a=rsa-sha256 header.s=fm2 header.b=hMQBKv2M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=wPOTO6LP
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 829901400192
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 05:14:28 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Thu, 03 Dec 2026 05:14:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jannau.net; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm2; t=1796292868; x=1796379268; bh=Pd
	ve7kqK3Zqk9jFOGi1Qoat4FOkLfCpWsZURFRkO1Cc=; b=hMQBKv2MBFgpDpuKsN
	2GCzRbUM8aa4wKSLMKUQfkpSq6xog72QmUtDdDeGyvH/X6VDNjC2O0JKWREfNTyb
	9MNZiGL71cUuhgUpgFsX1w/s0JITA8mN3DwReg9Gq8yizqMCm5t2Z7zE3I67+lcy
	+Hn2YKwSoN8AHCo3kJWAt9+XbHigLh7ElhYXrEcFPrXcbyBcV7Sqq0hE/iR+ZQly
	9mG1hgl7S1porzRWbdRtOuxhRlAW+mbrciU3MxyvkXg+BojTcMRvyN8ndUA4baG+
	MtFKK92nhno0AiMKHGlajvqABZjdykaLaRSMFDMROlaqykMcQsvahOrPafad5ngN
	yoVA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm3; t=1796292868; x=1796379268; bh=Pdve7kqK3Zqk9jFOGi1Qoat4FOkL
	fCpWsZURFRkO1Cc=; b=wPOTO6LPF49MWv2Ac1Bfc13NEZHB/q6MSqsSMk5L1hsI
	aPhwRlguZ+YyNoRfHI7BdWh3JHR2r+XiZ9pJa84DkwL/HwPf8VrCS0I4Q3N8ZuI1
	Sb+btrvDKv5kgvDgVFr/NBm7WJ41TMMJ/s/DMP87oaSxcwZKcA9Dws4FxEv4cLP5
	gEL8MPK8DpknzBBCQ0oN4dhvotdBjc2+6wdTfHdjalu66/OjdfZn0UAq0EZqmds1
	LmYo7/6DfTHoKBSGZ0xQBD7CPa+6SZO2KjuP0ku5T2wx7LiTuYlBsJKse/s0nwso
	6uCAJnRT7oj3U9wi7HcbJLZrHCmy/vcXem/UWlAvKA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=jannau.net a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796292868; d=jannau.net;
	mf=PGpAamFubmF1Lm5ldD4=; rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:t2IdTOz93q0Y4DPjuMYOPqi0yhF4LZe3bfChl0e/KlAD3SX
	Xt2IhP//1+kqOysTDFAEGiQL8Kbja+LyaxdNxsC3ADVyr4kZuF8bbO7AXY2A54Fc
	G8E1XYkuvXrkZb18st76MAKP+04fJIOkE9RJxk/bxJKzh6Q0ZAsXl6Vub+cZx4Ln
	T6Pn10/ySaZsU07iIytgvKwjUNiaZ3bQYkwb2xwM+7waM6DjgJFvsCGZkGoN/N/o
	Xuqy/cg+SZKW9A4nuyYZ8AC8ff8DAPSgzGyr1XuuLoUsg69PhWUeNzzXPfGdtrjg
	2iNmBza0FkF41McGSTl8qDoi9xzhx/gJKslK9BQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:b9CDHx1X73PHrgfQG+IXgiYlVo8p37D9vLj82s6wkGk=:vFB8E9YoHurhx7vzDAbn1eLflZIKGuDx4XGz8sQZ3LQ=;
X-ME-Sender: <xms:A0ERa2pFKt3K-b7fnUpW94o-AWnewz1vqNM7vDUl3nBl7wryvs2N2w>
    <xme:A0ERa10dOExHe1mljlNJXpAEkhVV1Xqz1TpXEv1HrbwLvq0z5QIUNAYE4iXQwp5v1
    sZtyDYdoaa95ifJ9VfXw07Hz4fHrAHnbZpYZM7KPWK_TTOIxMFIMUAU>
X-ME-Received: <xmr:A0ERa7r4vHpafxifrSdjroRIgUX1UViheptoJviZ0VXvpGePjOOB3yt_tOBPmfblJYwmykWTLkkjiAk0ytEV9oNQgG29oUiumU4lUg>
X-ME-Proxy-Cause: dmFkZTEaoX7j+fKRCaYpeYFrgytZHFTR1/SwYWXiK8CrHZfij9oSpjBjZ4o48OEGFZgJ2A
    GSjoIy8gnWSHl5FTn2LAv6RT6lZRIpx+d3lvP2dZrOAHSLP6PVxOQuFmxpo64ObT2e9xKM
    e/cfV8JwcL1Ak7KWJEEUY5vsLnuc5u7uge0JELnpU8+D9x9/te8zVyakeM6CrB4XViVx9h
    YNXEpBzpTSBcipznli/ICgR3eE93zs9lJCODfaBxsiVw9ma2BcPOUPQf3+sLq2yZDIDkVo
    qIYeoPBh1wQeChDOTSPhPU6jnbaei+hT/tbpjiJ9DNC0+5cCrdXdpFZEbvabTYJEobBdDi
    p2ddf/37+lwuBT6JJNyIm0fSL3oWm/B1xIDrF4C/RP5S3EaR6BC0ChMcFnc2/nW8PxRvyw
    LolM3czKcrPXMZ1dxb2T8ibXXM0leNrX4PJOz0Xz7gziYa0V0Qqx18PGfFviC2P4f6Wxcq
    pCpHYMKrFkIWC/ZdB6ZJmYAa+Qs+kcpZ0whJ4fvmO+KO0y7AxnYxD1g8z+/lD+7ESyFwTn
    Uwg0UwxL0TxDQxtaqSUr+0elV6577+UNpIP7Jko+mEtjJrBQgbPL+zHbJbOq3WDxYXHqZJ
    lT7AXoc5qklAiu8rhohRBa2tgYe82r6k1HEGxSkTxG5Y73YUwoQAfIzanOQw
X-ME-Proxy: <xmx:A0ERa_SGsB1jAp97EOX-QMmz5xr41TuZf9h_erGlBaJsPh9NUjamXQ>
    <xmx:A0ERa7oVvmq5nGk640te7uvBZTtzPUjK3JkiWpZXhovLkpC4NlnkjQ>
    <xmx:A0ERa1w89Ps_gzTUpWBPbjmzfcnmOOYW9H0SIYeVTFS3GaQrUauYeA>
    <xmx:A0ERa2C53hwMCLo4MMiebpDzR8sZgHLnmXWnlKXe3ohISdLsU8RnoQ>
    <xmx:BEERa8_47W7dbAy6Bls3m3PNyGodU2tW_UYlmXEB5oimrjLwbwpXDnGR>
Feedback-ID: i47b949f6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 05:14:26 -0500 (EST)
From: Janne Grunau <j@jannau.net>
Subject: [PATCH v3 0/5] Fix import of dma-buf buffers as DRM GEM shmem
 objects
Date: Thu, 03 Dec 2026 11:14:04 +0100
Message-Id: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NvQ6CMBRA4Vdp7sw1bfkRmXwP41DKBWrSQtrSa
 AjvbmAxTrqe4TsrBPKGAjRsBU/JBDM5aFieMdCjcgOh6aBhILmsBJcV+iVE7LzFgSyG0ZJFY+f
 JR+owDBHrUheqKFuSdQ4Zg9lTb57H4XbPGIwmxMm/jmESe/3fTgI55lUvSqWJF624PpRzajk5i
 rDjSX5AIYvfoESOnPP+rC5at3X3BW7b9gbTOBRGIAEAAA==
X-Change-ID: 20261026-rust-drm-gem-shmem-imported-sgt-85c4a45be283
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sami Tolvanen <samitolvanen@google.com>, Lyude Paul <lyude@redhat.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>
Cc: rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev, 
 Janne Grunau <j@jannau.net>, stable@vger.kernel.org, 
 Deborah Brouwer <deborah.brouwer@collabora.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3631; i=j@jannau.net;
 s=yk2025; h=from:subject:message-id;
 bh=vFB8E9YoHurhx7vzDAbn1eLflZIKGuDx4XGz8sQZ3LQ=;
 b=owGbwMvMwCW2UNrmdq9+ahrjabUkhmxBRwbjg+X659S+FjgGhqp57v732nBb4bKLd2xz+Kdf/
 7Zo+VeTjlIWBjEuBlkxRZYk7ZcdDKtrFGNqH4TBzGFlAhnCwMUpABPhj2H4nzRxufH+r50qYnte
 aBRbVLeVLVOZ0Jf7zvWylcmkBd6N6xj+Z1x4f0NRwFDCmJ03+9+WX0v+NX6aYV4aoqS75ec5t6g
 9DAA=
X-Developer-Key: i=j@jannau.net; a=openpgp;
 fpr=8B336A6BE4E5695E89B8532B81E806F586338419

Hej,

this series is triggered by the discussion of gem/shmem.rs SGTableMap
issues in [1] which has an additional issue with imported objects.
Imported objects are supported since GEM shmem's AllocOps use
drm_gem_shmem_prime_import_sg_table() as gem_prime_import_sg_table which
sets the same function pointer field in struct drm_driver.

The code is broken in two ways. SGTableMap::drop() calls
__drm_gem_shmem_free_sgt_locked() uncondiftionally which it must not do
for imported objects as the object does not own `sgt`.
The second issue is that the imported object is allocated by
__drm_gem_shmem_create() with sizeof(struct drm_gem_shmem_object) as
size instead of the size of Rust's Object<T>.

The first issue is fixed in the Asahi downstream driver together with a
drm_gem_is_imported() wrapper change taken from the Tyr downstream
driver.
The second issue is fixed by avoiding to allocate Rust GEM objects
from C. In addition to size issue v1 addressed Rust gem objects may
contain fields with non-trivial `Drop` implementations. Those fields
won't be destroyed in error paths in C code which "destroys" the objects
with `kfree(obj)`. Solve this by re-implementing
gem_prime_import_sg_table() in Rust.
The same issues apply to drm_gem_shmem_dumb_create(). As Asahi and Tyr
as render only devices do not use the `dumb_create` callback just drop
it. When a future driver uses the callback drm_gem_shmem_dumb_create()
needs to be re-implemented in Rust as well.

The series is tested in the Asahi downstream driver. As the prime import
code path is unused in-tree I marked the fixes as not suitable for stable
backports. The known downstream users of the code are aware of the
issues and carry fixes downstream. I don't expect new Rust DRM drivers
to be based on (old) stable trees.

Link: https://lore.kernel.org/rust-for-linux/20261019-rust-shmem-fixes-v1-1-3f7f6de5b5e7@google.com/ [1]
Signed-off-by: Janne Grunau <j@jannau.net>
---
Changes in v3:
- Bind AllocImpl's Driver to Self
- Import Alice's Reviewed-by and Deborah's Tested-by:
- Link to v2: https://lore.kernel.org/r/20261124-rust-drm-gem-shmem-imported-sgt-v2-0-000f7a9ccb8d@jannau.net

Changes in v2:
- Switch to Rust gem_prime_import_sg_table() implementation
- Drop unsound drm_gem_shmem_dumb_create() as well
- Add `#[inline] annotation to BaseObject::is_imported()
- Drop typoed mail address from To:
- Added Alice's Reviewed-by tags
- Link to v1: https://lore.kernel.org/r/20261026-rust-drm-gem-shmem-imported-sgt-v1-0-36f15ace04b1@jannau.net

---
Janne Grunau (4):
      rust: drm: gem: shmem: Do not use drm_gem_shmem_dumb_create()
      drm/gem/shmem: Initialize private objects via drm_gem_shmem_init() too
      rust: drm: gem: shmem: Implement prime_import_sg_table callback
      rust: drm: gem: shmem: Do not free SG table of imported objects

Sami Tolvanen (1):
      rust: drm: gem: add an is_imported() accessor

 drivers/gpu/drm/drm_gem_shmem_helper.c | 34 +++++++-------
 drivers/gpu/drm/nova/gem.rs            |  4 ++
 drivers/gpu/drm/tyr/gem.rs             |  4 ++
 include/drm/drm_gem_shmem_helper.h     |  3 +-
 rust/helpers/drm.c                     |  6 +++
 rust/kernel/drm/driver.rs              |  2 +-
 rust/kernel/drm/gem/mod.rs             | 17 +++++++
 rust/kernel/drm/gem/shmem.rs           | 81 ++++++++++++++++++++++++++++++++--
 8 files changed, 127 insertions(+), 24 deletions(-)
---
base-commit: 3497a403264b094ebd61b8b755165d56e7d9dc37
change-id: 20261026-rust-drm-gem-shmem-imported-sgt-85c4a45be283

Best regards,
-- 
Janne Grunau <j@jannau.net>

