Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797093379;
	b=Qjxut3nNQh8nOXW1JQ+D8RJlfalq4HrIwdZh1TbAr3mkmpaVBbdYYajw+XGRpC6NpL2M
	 D/Eum1Hm8ph/2DKZRcUcg5mf7IKqfyKbof2M+rd/m144Wsc6i5ywL6qDvaIKCRmz8pupi
	 juoAenYqIjaPYdywM4GutRpknMcpJGn4pzkkitSQxCaKl6c5nz9Mp4x2nAak3E5g+Pdqr
	 6G0IGZynbv5xfxSxfuikqurUmKe5SjMRMlNbOH/J7kK0gPu26WGlN2mEI/mMafNVb+j1e
	 5C5Geqvkk40G9LCeukROHDNOt+N5zYV/qvORjRqcM2BhdLpA/RNXYp4/NtGw+0bKVhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093379;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NXMKz1xWKRCWHLhZIen77SqdInjkqylHeDoriW5Yn7M=;
	b=uVIbPO2H9ePd5P42eNiWuJeoGHyVS6nLt6OuhDejBRRLGzzSpUczOEXMlHND5Nd+4BMV
	 TN+88RA8qu9yIcU7n1k0ZfpZwy+WqCJZzQQe+qgoBGrSSOXaPxMLnJo+6LTGH3vwDc3o2
	 E/FaLu7y36n0uzS5tzN+x44EXmsjTPsOiTI+kHadCKHvEN1tRXARxSseYkcVnu0qSymDQ
	 UKmQ1+HgM+QePslPLqcaRKW+yLSEyHSSQ4xtu6uWdx1XDRJ14zMjeKBlwFPSgj7/5WTuJ
	 6APkm8dpYEHDU2k7/2nCiZWJJLKs++vdmyToJIiHJ1P4qosTP7KLj8GNMilljGpTItg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu0cCQvu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4E4606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 16:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bu0cCQvu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797093379;
	b=aPM0UrrPeS/gfpNLY860fyb7Um3wuN0Z4vs5K7p9GdAkGPx4sge4PLZNMwlES5zBUG3E
	 MdpC+blUXkdmIvePlGBCWDiQs3gwSdTsKm8/O/4KUj1WarBws4r1YiEVKYXsvYSI+Ce0x
	 u5FeObVyKe2QRbMNV3mSupje4jtjcsLieI5brTuJfpBQ2bHV4oeSzYMwMZ7JIzsD3LHKg
	 9crE5llC3MGLOdTZqEMd/isAFzV95ginq6MBYJshDJlQqZTxIJ1rd0CFb2NovZXbUC2tl
	 bIQihf+YXFn17FBlJht8cLgGmLcccIMXZ3HYV8E9Kk4dSlkxmOdsrrEkGo0ljLocZsA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797093379;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NXMKz1xWKRCWHLhZIen77SqdInjkqylHeDoriW5Yn7M=;
	b=fLEmnxpYm/4vx+lwD777yYI6k28wYOgy1K1VHvTcY/oZmxdIHcHXec2Ywi7sqZdu2RWn
	 YKS47VjTcIDSt7M/zc3ThhLgYk2WkOeH7zZwzlqqj6ExqY0shszHhjqr///deDF7u1Zb0
	 v4pphyAcHLpo9XQ/4O1R300a/IVNz2XjxMZs2KhOGpGokFf+poYLhPp6oMoEKUt40x5HA
	 ZURiAyEAfKeMa0KWsPHoiRunG86tYWrgOoxq3w3wWxhoD+Nk/meIMgLKXrts6Qf6NJ3qq
	 bzlYkqTUIx/FPqk34S7sGIkN85ZbkxClmH/MIse+ec/QwVEvt5KNm3qQMeRKsBbRD0w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 414EE1F00936;
	Sat, 12 Dec 2026 16:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093379;
	bh=NXMKz1xWKRCWHLhZIen77SqdInjkqylHeDoriW5Yn7M=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bu0cCQvuxzMOOUG/aLwZiqpDtVVgl9m0py8vOVTIED8HE1squndQnoiBku6v4qtWK
	 Ag1QlDP4VtehKIiQWO6crBn3tuTjeZeh7EDIDH2oLiZ1lq08AYyfmEg+mRFb5WFRCD
	 am88ML0th4vvKChtUUgDd74RKdO56QezNqM5zopKClwPUVPGQcP3nT8ivSBpJN1wBg
	 j4MMEFwcyJ+XZWRm4a6fQJbRASwXMbPwH1+kmi5bvvoK1G0H3k9W0Gl8fcDANim5MW
	 x5/qH7BMTCx+Ga7YLVXGsXzy9zMUyPjp4tOuoNOpStFhvwToQnu7dLa/43FGsVd8ho
	 VlocqNvHB8Qlg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AE0A452F94;
	Sat, 12 Dec 2026 16:36:18 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Subject: [PATCH 6.12.y 0/2] V3D scheduler timeout fix for 6.12.y
Date: Sat, 12 Dec 2026 16:27:44 +0000
Message-Id: <20261212-v3d-612-v1-0-7c9ae84142aa@certik.com>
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
X-B4-Tracking: v=1; b=H4sIAAB2HWsC/y2MywrCMBBFf6XM2qlmCsH4K+Iij6mNSCKZWpTSf
 zdRd/ceDmcF4RJZ4NStUHiJEnOqR+068JNNV8YY6gc6kFakCJchYF2ojmYgZ8mYUUO1H4XH+Pq
 WzqB7Rf0bLj8uT3djP7dMM50VRlds8lNDwinMOd+x8f0/D9v2ARPUczSbAAAA
X-Change-ID: 20261212-v3d-612-18932ba299f6
To: stable@vger.kernel.org
Cc: mcanal@igalia.com, mwen@igalia.com, itoral@igalia.com, 
 dri-devel@lists.freedesktop.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797092864; l=1266;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=Pm7z6aJLmKmXYImk0+lCJuSOLRUBpjr89QCkTZQntS4=;
 b=Wli/rRATIeuA7TQ5Tt/9ayxMfOIfBohaPRKg82YNgrC9JqUGEOWjirXh7olG7ufQArvkVByp7
 6CVjoFBfB97BrWdM0ONtruV+IkOf5EJ3Bf5hvhrW+D7v8RhQ96K1ttw
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

Two upstream commits for CVE-2026-74638 on 6.12.y. V3D resets
globally, and with timeout handlers running concurrently a reset from
one queue can leave another queue's scheduler credits broken, which
hangs the GPU. Patch 2 gives all queues one ordered timeout workqueue;
patch 1 makes scheduler setup failures propagate, which patch 2
relies on. Both apply cleanly on v6.12.121.

Tested on v6.12.121: allmodconfig W=1 build (COMPILE_TEST, DRM_V3D=m)
of drivers/gpu/drm/v3d, base vs patched, no new warnings. Boots under
QEMU/KVM; the guest has no V3D device, so the timeout path itself is
build-only.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.

---
Maíra Canal (2):
      drm/v3d: Fix return if scheduler initialization fails
      drm/v3d: Serialize the scheduler timeout handlers

 drivers/gpu/drm/v3d/v3d_drv.h   | 6 ++++++
 drivers/gpu/drm/v3d/v3d_gem.c   | 3 ++-
 drivers/gpu/drm/v3d/v3d_sched.c | 9 ++++++++-
 3 files changed, 16 insertions(+), 2 deletions(-)
---
base-commit: 9d1a0a88d90ae4f45ec1a123b0a20ffd35ae54e4
change-id: 20261212-v3d-612-18932ba299f6

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


