Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762742;
	b=PZfDES3/hwTUOZD1Ndzwmgoh5KP6i02U3OZQQYQORSH106iYRWf1E979wYZF8XxXJwSn
	 DqqPBAtbcueo9o7m2ABPFou0iqoljhYIMQQINnRM3PHUJ8W+BZNtkbSromRFGXgm1D3N4
	 YLhhDp5YujguraxkbEPMv0zp4mx0FO2bjCc5rhEUj5Bkl1DApEY3wphNHhfxPfsi/o7EJ
	 3oecXcmRQqa6N2/LeYMTupgjMRQBbeikUtI2NlnniHEVtH3zjMTiFxhTofmYUzMb2vMwZ
	 6cilgGEcfydsIWx1jXpinP5UxN3/CxoN0BmiKpUfR9f8qLL6/wxm+6Uauh3gi38uldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Ft1aT41OQVMgG37Q0ddd/nr0wUtwUMSD4yHNev/WTw4=;
	b=yyoxtO+CSJ8NLEJBFewwohkLrzL292izflBGqujBCs4eOQbaMRzuhb8SyKKrL0QlAEH2
	 iusbLfrUNIJCfa3Ln8Y3gtLOrS0CmvAoe9pyv4xAoATrelWwhdmCUoFJggPytlpwfIX45
	 numN1uUruTiRB8uKnFNX0zu+GGTy1T13bp823Oho0ZMltKv9ESWwo9RzmOXPwoiLq0nTP
	 M5GR+NJoDes7w/Ar5U0VYsO+9u0vk+CeCk6tT6Kvymk9XpdgLkhExRZp+9fPjX9EBSXox
	 cM6qFYaUhQ+lAS/9Nf21cEbbBsVAABY8o0dKMjPP70pV+OG6pFOOr4xq+t4geQImiDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="dYgF/ZhQ";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B70C606A687
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B70C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dYgF/ZhQ
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so59298345e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:19:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762740; x=1799367540; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ft1aT41OQVMgG37Q0ddd/nr0wUtwUMSD4yHNev/WTw4=;
        b=dYgF/ZhQ3TMfdEUw6NUjcJ1S6VRRCUlPN8pIf4bEfLIHFzsv5gNGVQlyM0Ti7cgHfr
         c4tEwvcDEJGzEUkc3KjwJKCPrSlghhE6ddxg/3dfLMYYR+tiNm//y4kQkGL3Rkxizi76
         iWz6tNcig6VN8kgwl6DZuRKIdgJmgK0rsh55hE52C8rS6gOeT9PUzPdO8D2RsB3GQ7c6
         MOyIZzWVLabwqpw2aX6YLEuUQXy3cVRyp3XsbexKSuKKSibh381+p8aEgsh4JHbjeJNy
         mGnXi6XxHfY8GxQ09OUiXgHFII2dfqhLvsO1fWbFj1A2bUMYgOYsWpo+j8GvfppliPsp
         7bCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762740; x=1799367540;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ft1aT41OQVMgG37Q0ddd/nr0wUtwUMSD4yHNev/WTw4=;
        b=SP3OUcfdHLkJXllJR3lhpBVGvybdAfkKshpPq0GjeDyw3CePjUX4laNrpCaUhv8g3E
         Xtufypbt9bdybaz0M9izwvYydPI8NyId6bMaIXCgYGnLZ/vdbV3swCEgCGJPTqrpeSNH
         y/zIyVFhTR18yGhAVbRJ9ghLyag4IEQnCFDNbjtfEJk7SeQiQ5dhZQWkSK/b1ezcPtu0
         L7EbKonaeu90nL7dGGkRow+OzIfIUGnUZo2f+SZCgXGZFMTMHUkHf0nzX3ICXd9/jtpa
         /dWSSyUcy7hAr6BYVYAMMnZocdffWhtazyCZo7Yt9qShDqqR/mZ+DTaHMUYHIak+9cEj
         oJuA==
X-Forwarded-Encrypted: i=1; AL+hErGoYAnlGrpCY0bGWcgyfqUVXbv/skyvMgiltcf8AiEtc/zJSOJA72ey2wZYVV+sEM3wx37twas=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlemUSD/K3eWyhnfjENSZPHFLFO4f2o7j1et7aGdYk6w/HIL5u
	Z0w2xvBJ3kgw4JM3o6488vc0eq1SdvElYGJyMkk9MTNvS2XYtIbKnyZS
X-Gm-Gg: AZFdTZexhx0meUsUC/QubC33ztFCJxEfn/IYTSZ7qkzLzoEDYkmnkng2ijigzqRjO43
	3PypOkxhSp4q2XHhWiwryiFy7glzmmJpX0UfVpbi4PaNwlFf84sIN+jc/FOcc4uDo9aRZgOu7Gn
	RlrxoBP6XkzN/jWs7tl/by1X8z59kJp+rcNOJLZhygSpY4xt4D58qCzLT3WjOk/KBbkpBAEI6kg
	drHCHQOquMlae3FtV605CAtrKZ/ex6kH6WO852s6MzWfDqcdygYMpw5rhP+3Em4rRO8oQZHGPQn
	fj4uRSI5kjs7XNsV7UL9o/sLs/M6RLojuNgTNnXFNl+mcF9FM6iNyaGPFSoTq/XwLw4il4GrlvI
	HXI5TBmwHVbH0j5YzfLh20pXFBflFpbHPalWOEizwpMBPfBteyyvDTlLU2LVS7R0DLSlM/TA5tu
	RHko89kqtnDaMiJbhLEyzBFaFw3mCdwjd5+NPNZqCvVACMRVMIKCnvlMb+jBYm3iJLMPeV8LbU8
	WvRE1IDckj46HbPFa24QQZvhh/EhDo/dKsy6eGkbFIuw3JYTAM9jqhhJdrFz+S4osb1mDQ5vm02
	jaj5Bzl2+PL7PC2z8DM2H9WywRj/hkevHw1Q7ulJieNoxFqVK6jDiRlAqtGJslgOb2BQPymbNOk
	35Yk=
X-Received: by 2002:a05:600d:18:b0:4bd:d53c:a399 with SMTP id 5b1f17b1804b1-4bdd53ca3b2mr386017285e9.27.1798762740494;
        Thu, 31 Dec 2026 16:19:00 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb101d0a1sm975646145e9.5.2026.12.31.16.18.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:00 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:18:52 +0300
Subject: [PATCH 2/2] drm/v3d: Don't map a BO twice in two-BO CPU jobs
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
Message-Id: <20270101-v3d-cpu-job-vmap-v1-2-e7332258d572@gmail.com>
References: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
In-Reply-To: <20270101-v3d-cpu-job-vmap-v1-0-e7332258d572@gmail.com>
To: Melissa Wen <mwen@igalia.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>
Cc: Michael Bommarito <michael.bommarito@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762736; l=2525;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=kxbW8yFQg3Dwj25Mb75qXp6rvLkgBmsy5MCen8LYnUM=;
 b=kNa+3yTrj1tK01ybJ6TYDOS4fsqI5PRx5bww1Ow/F2/HNk3cIbyVJ4KQ2TUi1375L7RGd1tGH
 JW/E0M8dZaSBrk4PslxG+7faTMbs7KYhCzlIB1qllwocsY2PnoqpeZN
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

v3d_rewrite_csd_job_wg_counts_from_indirect() maps job->base.bo[0] and
the indirect CSD BO, and v3d_copy_query_results() maps bo[0] and bo[1].
Nothing stops userspace from passing the same GEM handle for both.

In that case both v3d_get_bo_vaddr() calls store into the same
bo->vaddr. The second vmap() overwrites the first address, and the
first mapping is never unmapped. The first v3d_put_bo_vaddr() then
unmaps the second mapping and clears bo->vaddr, so the second put is a
vunmap(NULL) no-op.

Each such job leaks a vmalloc area and its vm_struct. A render node
client can repeat the submission and use up the vmalloc space, which is
small on 32-bit Raspberry Pi kernels.

Map and unmap the second BO only when it differs from the first one.

Fixes: 18b8413b25b7 ("drm/v3d: Create a CPU job extension for a indirect CSD job")
Fixes: 6745f3e44a20 ("drm/v3d: Create a CPU job extension to copy timestamp query to a buffer")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/v3d/v3d_sched.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/v3d/v3d_sched.c b/drivers/gpu/drm/v3d/v3d_sched.c
index ced02a7401..fcdde4501e 100644
--- a/drivers/gpu/drm/v3d/v3d_sched.c
+++ b/drivers/gpu/drm/v3d/v3d_sched.c
@@ -424,7 +424,9 @@ v3d_rewrite_csd_job_wg_counts_from_indirect(struct v3d_cpu_job *job)
 	u32 num_batches, *wg_counts;
 
 	v3d_get_bo_vaddr(bo);
-	v3d_get_bo_vaddr(indirect);
+	/* Userspace may pass the same BO twice. Map it only once. */
+	if (indirect != bo)
+		v3d_get_bo_vaddr(indirect);
 
 	wg_counts = (uint32_t *)(bo->vaddr + indirect_csd->offset);
 
@@ -455,7 +457,8 @@ v3d_rewrite_csd_job_wg_counts_from_indirect(struct v3d_cpu_job *job)
 	}
 
 unmap_bo:
-	v3d_put_bo_vaddr(indirect);
+	if (indirect != bo)
+		v3d_put_bo_vaddr(indirect);
 	v3d_put_bo_vaddr(bo);
 }
 
@@ -533,7 +536,9 @@ v3d_copy_query_results(struct v3d_cpu_job *job)
 	int i;
 
 	v3d_get_bo_vaddr(bo);
-	v3d_get_bo_vaddr(timestamp);
+	/* Userspace may pass the same BO twice. Map it only once. */
+	if (timestamp != bo)
+		v3d_get_bo_vaddr(timestamp);
 
 	data = ((u8 *)bo->vaddr) + copy->offset;
 
@@ -555,7 +560,8 @@ v3d_copy_query_results(struct v3d_cpu_job *job)
 		dma_fence_put(fence);
 	}
 
-	v3d_put_bo_vaddr(timestamp);
+	if (timestamp != bo)
+		v3d_put_bo_vaddr(timestamp);
 	v3d_put_bo_vaddr(bo);
 }
 

-- 
2.98.0

