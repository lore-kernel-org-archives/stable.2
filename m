Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306497;
	b=ocFVRUnRXLXK6EN+n2+QxtjokvFfwofnC53tqivsfyif7F7+zhg17zVmk1nU75ba+IPW
	 dGLdNaHWKI4C6IXTf4bGLLEfkWfurNSJn5XPzLAgrTZQ26SaM8IDAaSIM5wPMZ3kWneZR
	 TXPGjaztuTc5FOg+eiU/mgCnNsfuM3MqmjBylz6XR6rySOdxHihI6wc1F4ratOd9MsU+1
	 9Z/r7Zp22UlijhFjoegxyYV+2gPVwqUWHTYCm7gmmM+NUZa6Ztm1RzHtNo7ilAg22lMEb
	 lwmpP682agwlht0ud2xMSTdKus3LKUaudy1b0SCCU9h+umS6DzHb5bedbDfbvJtj0Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306497;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=v8Bl5Iqcb6C4QPSbdAYfIGWOtIriCHIdVreS4TDRAFI=;
	b=fgE6p4dAhRb3kp1uigh6nxfrXGsVvFGEQApdlUzyywpgqxplndmNxLaebpV07FvBzn4/
	 AlBGdIXMiA5Afdlr57Z28+EE0p2e6aTaeFDqiQVZ/Q0W4RyDWUTeglmbujU57XKbsf+d5
	 VbkIjbXW7sNqngJ1DblafNAmjHsUG7B/ObYaDZyLARNEju2m15EYVe8c1ZVhppSS/HfEq
	 gRyI8Zx7LGYjZlJNa52eJj4Sd2kaYPiHhjRM4IzlRimRW/f6OMK8DOIPMzzgvEaZgKSbb
	 +6M6lgYfMPy/wXRcad/xgUb6Vt/VB1un0qhmMw9d8UjFLIcsDoHA6wtzY2jlcdDJCkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=d5GsekhX;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3027D606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3027D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=d5GsekhX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:From:Reply-To;
	bh=v8Bl5Iqcb6C4QPSbdAYfIGWOtIriCHIdVreS4TDRAFI=; t=1796306495; x=2111666495; 
	b=d5GsekhXV8cVL4yuefFDDNFwZvKPEp7qo6JXssRRF7NE5BzsjzjGyh5NgtbkB0BiWl5VUt+mOrL
	DpBgPuMP4TVcoDO7kTBPWyN3pPWHaNQJxSlEBkUn4VkwhXZDw2Y69u0nS+GildiHMbBGQdjt4pIK5
	rahx8DpL3zXuKEV4LHoLXKRloQlvlCtvKg2C8Ch50tvnvdlw4QEcvZzaHSh+OvLXKc087RZrhMOda
	CVksxrf5aaNwGJCuq8fpjEvYJpg6emxdBV48hGqhtaSCOCK5WNqZ3KZ2LAw8v99tr6iC6L8KJpmPw
	C0jFTheGAODsZg6Q5n3ZQ59o/I/2E9bhgnNQ==;
Received: from [81.79.79.1] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xZ7NM-00000001fWa-3B0q;
	Thu, 03 Dec 2026 15:01:32 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Peng Ju Zhou <PengJu.Zhou@amd.com>,
	Monk Liu <monk.liu@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Ruijing Dong <ruijing.dong@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Benjamin Cheng <benjamin.cheng@amd.com>,
	Yinjie Yao <yinjie.yao@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 01/10] drm/amdgpu/vcn3: Fail job submission if VCN0 decode is disabled under SR-IOV
Date: Thu,  3 Dec 2026 14:01:19 +0000
Message-ID: <20261203140128.6813-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
References: <20261203140128.6813-1-tvrtko.ursulin@igalia.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far vcn_v3_0_limit_sched() handles the harvested config and fails AV1
decoding job submissions when ring is not available, but under SR-IOV ring
and it's scheduler can also be disabled in vcn_v3_0_hw_init() via the
amdgpu_vcn_is_disabled_vcn() check.

In this case sched.ready is set to false, and vcn_v3_0_limit_sched()
calls drm_sched_entity_modify_sched() with an un-ready scheduler, which
makes drm_sched_entity_select_rq() null-ify entity->rq and the following
job submission would trigger a null pointer dereference.

Fix it by repeating the same amdgpu_vcn_is_disabled_vcn() check inside
vcn_v3_0_limit_sched().

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: 564e3dcf7962 ("drm/amd/amdgpu: Recovery vcn instance iterate.")
Cc: Peng Ju Zhou <PengJu.Zhou@amd.com>
Cc: Monk Liu <monk.liu@amd.com>
Cc: Alex Deucher <alexander.deucher@amd.com>
Cc: Ruijing Dong <ruijing.dong@amd.com>
Cc: "Christian König" <christian.koenig@amd.com>
Cc: Benjamin Cheng <benjamin.cheng@amd.com>
Cc: Yinjie Yao <yinjie.yao@amd.com>
Cc: Philip Yang <Philip.Yang@amd.com>
Cc: <stable@vger.kernel.org> # v5.15+
---
I am not entirely sure whether this is the right Fixes: target, but it
appears to have added sched->ready = false for the decode ring so I
*think* it may just as well be first time NULL pointer deref became
possible.

Compile tested only.
---
 drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c b/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c
index 2f7d5d562cb4..4f2cb70cb55e 100644
--- a/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/vcn_v3_0.c
@@ -1902,6 +1902,10 @@ static int vcn_v3_0_limit_sched(struct amdgpu_cs_parser *p,
 	if (p->adev->vcn.harvest_config & AMDGPU_VCN_HARVEST_VCN0)
 		return -EINVAL;
 
+	/* likewise if VCN0 decode is disabled (e.g. SR-IOV) */
+	if (amdgpu_vcn_is_disabled_vcn(p->adev, VCN_DECODE_RING, 0))
+		return -EINVAL;
+
 	/* wait for all jobs to finish before switching to instance 0 */
 	fence = amdgpu_ctx_get_fence(p->ctx, job->base.entity, ~0ull);
 	if (fence) {
-- 
2.56.0

