Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308694;
	b=FAXxwh7VuO9Vv8hPnZZpsmUlNp8ViFWHsMoWvw+memjbVM53bcemdIHDVyux9AaG/cQb
	 OrOLdEq7YIXnW001UBV0VNKUWuHyaoXeK9eSj412jM15Q/DlGX5MpL3nscxCN2CdijyXl
	 F/5LLQwYCfArU2GQZ1Uv+xQmRPvuNVUdwfraAEHPgJ2hYtATNhO0nHpeshQI6ODSaprfW
	 gbKMMUEk3gQRq3IgKGfJi8ySrkNi3I47yn+C/Y3T2ELAU9igtebJAAeLv7E3pqF2yF94k
	 Ll9Pv8boUC7fP/LSpxfpAnryviGQTu4+Jz/m2khQrO+Z8l8VXGZLlKZ9HH6N0vuMG0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308694;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9GFqhxXtKvFY0spupMM7VSFaBKG2LkZ/yFd5HRG+K4k=;
	b=Ck6+75RDQxf8T+vVv4Oq9d2EAcTAx00ed0ArGsybOp4hQYAsWs+sd0NQdS+EITcyhDbL
	 cFv2LUG6HlXMVYaoIf102A9s0riPrDNz75v7XJIiPInGhVhUS+xOtCGJC+qWPFzVOFCJL
	 w+p0DC2OHp+kjmo0+Nw49sZwyo8Tbl8MevWFTS7FB7rRZYR45byxlwhEJejrM/f28z3BO
	 RVbv3vRBTJz4p8NgbZUIf2TifgQAVI1pyTp9keSLQOFtEgC0zp5FBzL1ihwNDeGJuEiWx
	 h+/O76C6ijhW6xY+3AYHscopJcKDuD4HKy1QkEYw+h7AMiv69L8U8hAhTJxLyL08Drg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=V2TpAe7D;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD2F606A322;
	Thu,  3 Dec 2026 14:38:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=V2TpAe7D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	Cc:To:From:From:Reply-To; bh=9GFqhxXtKvFY0spupMM7VSFaBKG2LkZ/yFd5HRG+K4k=;
	t=1796308693; x=2111668693; b=V2TpAe7DlC7bsXk2HqJl1LfnWj/s+gt7SvP3a6KmFTVuqos
	rgo+ctkntnhJj5qDTK/7HZYoJ4z1s4EVLzJuoWGKgFxoAmWZ8/wTth0fT80kSZezFEvG6mKDsDnmC
	9ZUVqYCIx6pTECgnF4rnfm7c6CcfCugde16IvwBqHwuBFBu2OoQv5IK8aIBmdQTebePCMXdwtuVdZ
	DdfhyeTNvW5YNyw4rhhNfolw5p4fHtI3hk/47/Gok6dT25LzyLWBEiVcHT3A2OlvFHuHs0PIDOuHu
	bwsiReAIVNRMYLSMHsntydQa6WWrKEJL3VGGcqHnOUy7nVpU7a0NSxxx4dgISJLg==;
Received: from [81.79.79.1] (helo=localhost)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <tvrtko.ursulin@igalia.com>)
	id 1xZ7wn-00000001gYs-2zBr;
	Thu, 03 Dec 2026 15:38:09 +0100
From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
To: dri-devel@lists.freedesktop.org
Cc: kernel-dev@igalia.com,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	freedreno@lists.freedesktop.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/msm: Check drm_sched_entity_init() return value
Date: Thu,  3 Dec 2026 14:38:07 +0000
Message-ID: <20261203143807.7404-1-tvrtko.ursulin@igalia.com>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Check drm_sched_entity_init() return value since ever since commit
fd177135f0e6 ("drm/sched: Account entity GPU time")
drm_sched_entity_init() can fail with -ENOMEM regardless of the sanity of
the input parameters.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: fd177135f0e6 ("drm/sched: Account entity GPU time")
Cc: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: freedreno@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v7.2+
---
Compile tested only.
---
 drivers/gpu/drm/msm/msm_submitqueue.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_submitqueue.c b/drivers/gpu/drm/msm/msm_submitqueue.c
index 8d550d281704..16852cf0c081 100644
--- a/drivers/gpu/drm/msm/msm_submitqueue.c
+++ b/drivers/gpu/drm/msm/msm_submitqueue.c
@@ -227,8 +227,13 @@ int msm_submitqueue_create(struct drm_device *drm, struct msm_context *ctx,
 
 		queue->entity = &queue->_vm_bind_entity[0];
 
-		drm_sched_entity_init(queue->entity, DRM_SCHED_PRIORITY_KERNEL,
-				      &sched, 1, NULL);
+		ret = drm_sched_entity_init(queue->entity,
+					    DRM_SCHED_PRIORITY_KERNEL,
+					    &sched, 1, NULL);
+		if (ret) {
+			kfree(queue);
+			return ret;
+		}
 	} else {
 		queue->ring_nr = ring_nr;
 
-- 
2.56.0

