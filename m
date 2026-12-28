Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479762;
	b=NmQ5DjOkwD45FWiAoSqLYBTgljxVyiUt1gz0Id6wLoqExB8WWR6vJvpahlCSGg/0oE+6
	 MUTNyrPSIXH+Q2GTtBpFls/TOQ47779ppY0GyMAiPXweEklErhwvlAxsQRvwE17GI3MEc
	 SnmOR1T9g4dKAkYzv1KdJbmZU6oXnd1Am9YoAUVFH/+5Fp1Eilinvas7CrfzbU7I8JuHZ
	 aj4amkW/pzgykGcz2AQ16PVzY9EHU9dikM01yqY9xX2sPoespQSh/38+s/v9WaI7bvGTb
	 ng6KIEO7Ais3tsfU3dMjc24Fcj2JVHgmuJ6EFhISwemu7a6mQhuAVRkTsV8xp+rzU8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479762;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MEyyhfj/bABA2xGux7KY7CJvdHCWIFxHk1qhvqGsRWA=;
	b=TL3HiSlbslXHpZwO/1xDEkojoj2YUTb8nyDSoxulUh6mP6lpscAttSl6RLW3DQbbCL8G
	 iXSUDwkt0cL6lpJtl/1BsawIvSuy0FRZBI5NEV+uNKKuLSFcaycX562DacH+0kCrlB1ai
	 p/hbdvknelj6t6m61C9BYx7VTbCeoUrbYKxrkR4zoYMd6Dy+UPodKXlHZvFAjK+mNq3nX
	 oJ62gDxO6Zp17hD3cY3iF9+MNvJ7yJxTFPMGncfXtRoYQmn0La2iZsB+QfA4vDKSXMesJ
	 TJu/VlqQJ0IHf1SSvF3GN5hbTALfG6y3sJWmzcePDn1asjfvQKrV5Y+Tq4AyY92Eugw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fC7DC1Lg;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E9E606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:42:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9E9E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=fC7DC1Lg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:From:Reply-To;
	bh=MEyyhfj/bABA2xGux7KY7CJvdHCWIFxHk1qhvqGsRWA=; t=1798479761; x=2113839761; 
	b=fC7DC1LgNGiwoPV1myFyjnYJzVXIYnEOWcLXMic8Te9SHM5BX8m5lrAy7suyI9+ak8fCfC3t0xw
	X4Tg56kFHr47ET0YEWG/Ucp85B5aoldsBwju3p+agH5E0aV0XUaeZSfCs8terIpEmEoDbNafWS07F
	51HYDaBeQvrgYiullhduS8+RVIAWAMyEuqF1YmXY4VRqlMAilx0uvldsHQZeLSG43OBCDuDJwTCZn
	jixsr8PoZEJrgy0bPv7HyZQrIOiCjCs9XE6/A60H36IWkK6icTB5mRWyMZur38pkVL6xMCgyKNSLq
	JYW9YrYwo9/jDIEyPFtohQdZk0dmXNlrYIUA==;
Received: from [81.79.79.1] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xiEk3-0000000AnW0-0X56;
	Mon, 28 Dec 2026 18:42:39 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org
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
Date: Mon, 28 Dec 2026 17:42:24 +0000
Message-ID: <20261228174233.90250-2-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
References: <20261228174233.90250-1-tvrtko.ursulin@igalia.com>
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
decoding job submissions, but under SR-IOV ring and it's scheduler can
also be disable in vcn_v3_0_hw_init() via the amdgpu_vcn_is_disabled_vcn()
check.

In which case sched.ready is set to false, and vcn_v3_0_limit_sched()
calls drm_sched_entity_modify_sched() with an unready scheduler, which
makes drm_sched_entity_select_rq() null entity->rq and following job
submission would trigger a null pointer dereference.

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
2.56.1

