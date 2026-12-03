Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796263590;
	b=zh2kTT6o9ROk3qfk+7gII7eINHay0kKmc+WkNJ56LNOOywAz+aQWTBZUlb4x5PBsoL/G
	 uXhWjgyuXlgv/jzFGM0KSi/fVmcqB301papo672mivHEtYncPiErFtswxNp8xJpht2hdb
	 QieAZYN4Fo++Ew/D8NvOaqy4ZK+JiK8Dq/KqzQ+HI+uFQtFuJBxxheCS5y93OZTuKAMpP
	 ajWLs6C62nwpkr+JQs9VBgZvS525kRgOHPjjuDWeuDwAlxfEqpmjJ4O7g31n4UzCE7BDM
	 8Uh12PFOJomzFkrUQDjEr8AZpDZzB8OveNGm5ts1swQMlUuR53gfVGU1rMPk7KdQBfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263590;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=0fSYTKzyI0ykxon6U9+Tq+uKIAK15aNRIWwKDuemW8U=;
	b=l2HG61NmkCWdHodaI2W7N7wYD/psBzkjHs32IGv3EZWA79/jyzWfKmIaaqWmJM05kP97
	 wlJsePDNV+cRMWssIPDdqaGwG9JB3oM8bUDKuJ9YNgsKe29gpF/SefBT+qf5Bh+6ZuBj1
	 JHQyhNGHFCIRYz9KztFy/DeksJvZQV3cyiIMZ8LkxEIwcnMvU+/9af+Xedlvxds6nArEJ
	 TW3MPCREPnTaf2Wr2xdbs29d/PUDno49vxLb8J8yUo9oLpEEnB/JP/4As+n84DUecF/Cs
	 qkqmk3i1xrKsLLWrTXgMynvMImn7TPihULM9NTVo6I4hwmzUvRfP+slUbmp6z1aZXjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOl7IcaA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C4C4606A322;
	Thu,  3 Dec 2026 02:06:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IOl7IcaA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796263590;
	b=e80b0a6WLDudQrbT3C/LmYOTsVM7VSDRFlNs7xJzlCeFkXNoI9w2DxFpf2FQHCaNGHz4
	 sthO3SKpmNCmkwePTZv9nzb0V8efYHPIaBrnsPgyBaydFuRyc+guO9inntkNJn5RTlR7I
	 2X3KUGnUqIlZdQGAMGYnezlW7nD99BicInJip7kj4k693eLmD09n8PYQmSdApYI8e6zVE
	 i1eWD87pg87U4a+1kkZju86GIqQae2n5nM636DDfTbO8n8zjnDL81WF6IFjt35cgtTEmz
	 1dxF+fLnEHSr+tAurNN9uCVmHN6VyfZpmMA2ZcIYpLFuEPTYgfeKe1PPB1Bf45Foc4Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796263590;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=0fSYTKzyI0ykxon6U9+Tq+uKIAK15aNRIWwKDuemW8U=;
	b=tHA/RsclPtMv8IJStr74PaBPNBG0hR2p3Z0FyUpThV2z+hnFFumVRNLRceT6085JtrO1
	 DtIj+K4Az8aUopToTjHJ+auyQRNDiMPhjXqBEJksDDXeKJ/MRsft/8jwiapOasX8yxDdY
	 /K8wFUc1b4pvMDLIKdMdg0OaaZLPWCYx7Mm9T8j+HXlCtxqBFKbJS3qAcgNBACzIed1Aa
	 Mmbu1mTxSDTRIIfHwseZklExb8IxlyAKCUcqNMu/75hJivYh1xuN4ErBWwxIK/Wmr3a+A
	 RZfNo/nsQTapfxmJTyg9Ct1rXq9N+wM7ieLXKkxQgov6U57MV/cRA+QXDJoapUDTRjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8CDA21F000C1;
	Thu,  3 Dec 2026 02:06:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796263590;
	bh=0fSYTKzyI0ykxon6U9+Tq+uKIAK15aNRIWwKDuemW8U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=IOl7IcaAP5quV+00nt1Vf/d+egAPkCttnd9u99R21wTHyImbOatIERDTRIQf3FUGS
	 cVP0iORdY4H296OnwcV0Xlvj6Ah5zQy8bb4oEh6Kv1kq6cmt4qrxgT7bbA4vIwXD6j
	 Mg4LFqHTaXPKagWr0GUzhE0qLZCWyELA0cj68JMXkewhx1566UX8pEs+/fhmN1MCAr
	 wD86wLKMubPteL3fnwMoqNobhkfTxo9hIVkcklXXiCAlW7qAbtJ0wyTZhryjI3VEYl
	 fUlIxwVaP9Kxz7L5Gke/HliKcfGLiXUvRYyUMqBELWELY/Nm8GN29a7cDDk4viKuCc
	 7mBO938fil7+Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0753B4F73A;
	Thu,  3 Dec 2026 02:06:29 +0000 (UTC)
From: =?utf-8?q?Eren_=C3=96zen_via_B4_Relay?= <devnull+erenozen.protonmail.com@kernel.org>
Subject: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9
 compute frames
Date: Thu, 03 Dec 2026 05:06:24 +0300
Message-Id: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqEMAwF0K2E+23AVhTsVmQ+fCQacBxpBy2Ie
 xc8CzgXkkSThEAXohyW7LchkCsI49Jvs7BNCARf+sb5suJZc8tnfwiv9rU/a62Vn2o3OG1REPY
 oavkdu899PzSyRkNhAAAA
X-Change-ID: 20261203-gfx9-wave-limit-f5f32d51b1f9
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Nirmoy Das <nirmoyd@nvidia.com>, amd-gfx@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796263587; l=2326;
 i=erenozen@protonmail.com; s=20261110; h=from:subject:message-id;
 bh=c2xxKNwho6jCp8gpMKoi3MMF6bBjLyw069QOc2l61lc=;
 b=zN7R2VxX3e2+dbF3Af4130s0Pk5774FQk0WFTiYz61GPLb2LWKSETxlqntlvAbQkHmDPAyP3y
 ip1d1VeFGaGBW45Hlr6I0zEHjlcTGPq3PKsSFI00QkeXw5h1EpWJ0XB
X-Developer-Key: i=erenozen@protonmail.com; a=ed25519;
 pk=tPAwfVmIbYF3QziJ3LcoTIZDU12BsjVK+EkAB9nN1gA=
X-Endpoint-Received: by B4 Relay for erenozen@protonmail.com/20261110 with
 auth_id=1479
X-Original-From: =?utf-8?q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Reply-To: erenozen@protonmail.com

amdgpu_ib_schedule() emits the wave limit twice on high-priority compute
rings (set and restore, 20 dwords each), but the gfx8 and gfx9 compute
emit_frame_size count it once. This is the follow-up I offered under
the SPM VMID patch.

Patch 1 fixes gfx8, where the frame size has no spare room for the
missing 20 dwords. Patch 2 does the same for gfx9, where a generous TLB
flush reserve hides the shortfall today. Patch 2 has no Fixes: tag
because it needs the compute max_dw of 2048 from commit f0e06b8eb4bb
("drm/amdgpu/gfx9: make room for the SPM VMID write in the compute
rings") in amd-staging-drm-next (the patch text names it by title,
since the hash will change); on older trees it would trigger the max_dw
WARN. Patch 1 has Cc: stable # 6.5+ because older kernels lack the
192-IB limit from c30ddcece3a0, and the larger frame would lower the
largest compute job they accept.

gfx9.4.3 has the same single count, but I left it alone: counting both
calls there raises its compute worst case to 165 + 125 * 7 = 1040
dwords, 1280 after alignment, which is more than its max_dw of 1024, so
it would need a larger max_dw and, after rounding up to a power of two,
twice the ring memory. Its TLB flush reserve already covers the missing
20 dwords. I can send that change as well if you want the count to be
exact there too.

This also corrects my note under the SPM VMID patch: I wrote there that
on gfx9.4.3 two high-priority submissions in flight could overwrite each
other. That was wrong, because the TLB flush reserve covers the extra
wave limit dwords, so a submission never needs more than its
reservation. For the same reason the "writing more dwords" message I
mentioned there can only appear on gfx8.

I used an AI coding assistant to help analyse, test and draft these
patches.

---
Eren Özen (2):
      drm/amdgpu/gfx8: count both wave limit writes in the compute frame size
      drm/amdgpu/gfx9: count both wave limit writes in the compute frame size

 drivers/gpu/drm/amd/amdgpu/gfx_v8_0.c | 4 ++--
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: f0e06b8eb4bb207e5742f9e1566621f0962878e0
change-id: 20261203-gfx9-wave-limit-f5f32d51b1f9

Best regards,
-- 
Eren Özen <erenozen@protonmail.com>


