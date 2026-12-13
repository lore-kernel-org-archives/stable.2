Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797168976;
	b=CMn1KEif1xi8TZ8RY3Ltgsta6LIA6qemlInJ52kkDEunt9iAUszpxkbq19n4YbggyPLO
	 WXZ8AvejCFwStC5VpVDy3bP+9hQdu5UmO2u06yTGl6hUvFFuuNdPKxJmhgyQBoek15+P5
	 6IRY1XMvFnrfcS8iQ0qDJmAtfBFyFlI3XN51mjDOI/vRAU82f7AxvZGeEdfujZlvnV4/O
	 aufBfbcGPkhFPLjSP5NM9lI/vkCMhKvdRoPDm7CwoEFy0Sc36dNqzMjssOIVZjQ5ByEVH
	 OK4gMAyMbffn7ycLeBKewi5YfxDXOzfI5z7R8d9W/yBVY9CotLejLiQ3hF80nv4faCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797168976;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=HnE7mnhOR1s9pbtiSxxDuz07nolFvW7cxWLHiqnQZXU=;
	b=Rz+eppacL7IrRPnl+PdewfpExIqsdNT7g4MKWTbeVa66P/eBvsHgmq1MQ+5SyNafXVgw
	 /7Q5lcMHe5DhjozfO63fLWLhwVoReZUbRi4UydA8hVsS+JUztEAGrZg/ZrdUDr0C5ahEt
	 MTcAkrE3M9+ZGIqr0wUponHtjg4mGD2wIX9HV9QuAzyyMm47g0x81yW6pj4UWTARdrIFt
	 uurIXQQAtFDSF9b/G31R8O6T9xgpGM3k8nv/u1w9Fmjp+eYh0msRkvz3fnNAC/cAgciLI
	 rivkFVwNsfChhzHC7RRJ33rlNPdHuLwUY/uDR7z5y0LZUndS9NL8cZBmgmGxq17ACDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hzS2V4u/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F054606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hzS2V4u/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795531F00936;
	Sun, 13 Dec 2026 13:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168976;
	bh=HnE7mnhOR1s9pbtiSxxDuz07nolFvW7cxWLHiqnQZXU=;
	h=From:Subject:Date:To:Cc;
	b=hzS2V4u/TiBbe3j/uApHj8GFKGvc9BBd+YUAZ8nMSsJvIjmPfoE1wxeVC7WIJiTcP
	 TvXdnX/tGz6kbI3DV10gYRZ3ITrScPXiIhl+WXsiiaXgU44opKGQu2jAABpdYQU8v6
	 kAA+fUUJBVhfMo4OCU/n5p7HKa8/ycQkkWgQEoRzx1qUJrYYUdZbsf2UywM/3bnf2x
	 r8k6sITMkgsT41aoRKA8RMPS0wS31x0P+nqtlL6yUD9S8YrOuw/jzTkgxQ5SyeOSdq
	 4fRA1pJmCUvkauF7FX2SMmhrhyB97komHHXIIVHe35BZuBgOYGsWWGBO2B9mcwu2M6
	 Z81HCdcwNDJVg==
From: "Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: [PATCH 0/4] Allow loading amdgpu on gfx1170/gfx1171 on linux-7.3.y
Date: Sun, 13 Dec 2026 07:35:56 -0600
Message-Id: <20261213-linux-7-3-y-v1-0-6b9575fc5be0@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3ZzMvNIKXXNdY91K3cTklNRkk+TERMuUFCWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgBbfJ3vbwAAAA==
X-Change-ID: 20261213-linux-7-3-y-acdec4caa9dd
To: stable@vger.kernel.org
Cc: Mario Limonciello <superm1@kernel.org>, 
 Ovidiu Bunea <ovidiu.bunea@amd.com>, 
 Michael Strauss <michael.strauss@amd.com>, Roman Li <roman.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 Suresh Guttula <suresh.guttula@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Mario Limonciello <mario.limonciello@amd.com>
X-Mailer: b4 0.16.0

SoCs with gfx1170 and gfx1171 can have multiple streams of microcode
signed with different algorithms. However the algorithm used by the
platform needs to match the algorithm used by the drivers as well.

linux-7.3.y can handle the default signing algorithms, but not the
alternative.  On a platform using alternative signing algorithms
this means amdgpu won't be able to bind.

This is fixed in 7.4.  Backport the fixes to 7.3.y so the LTS kernel
can be used with this combination.

To: stable@vger.kernel.org

Signed-off-by: Mario Limonciello <superm1@kernel.org>
---
Mario Limonciello (1):
      drm/amd: Select the firmware signing scheme the PSP reports

Ovidiu Bunea (1):
      drm/amd/display: Add support for more PSP footer sizes

Suresh Guttula (2):
      drm/amdgpu: bypass IMU ucode loading for GC 11 APU
      drm/amd/amdgpu: Enable IMU_I/DRAM FW_LOAD CMD

 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c         |  4 ++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.c            | 30 ++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_psp.h            |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.c          | 35 ++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_ucode.h          |  9 +++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vcn.c            |  4 ++
 drivers/gpu/drm/amd/amdgpu/gfx_v11_0.c             | 16 ++++++++
 drivers/gpu/drm/amd/amdgpu/imu_v11_0.c             | 29 ++++++++++++-
 drivers/gpu/drm/amd/amdgpu/mes_v11_0.c             |  8 ++++
 drivers/gpu/drm/amd/amdgpu/psp_v15_0.c             | 47 ++++++++++++++++++++++
 drivers/gpu/drm/amd/amdgpu/psp_v15_0.h             |  1 +
 drivers/gpu/drm/amd/amdgpu/sdma_v6_0.c             |  2 +
 drivers/gpu/drm/amd/amdgpu/vpe_v2_0.c              |  2 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.c |  2 +
 .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_dmub.h |  2 +
 drivers/gpu/drm/amd/display/dmub/dmub_srv.h        |  2 +
 drivers/gpu/drm/amd/display/dmub/src/dmub_srv.c    | 41 ++++++++++++-------
 17 files changed, 219 insertions(+), 16 deletions(-)
---
base-commit: 5c986616994475d0e5f56f22dfddd2fadcd2c07b
change-id: 20261213-linux-7-3-y-acdec4caa9dd

Best regards,
--  
Mario Limonciello <superm1@kernel.org>

