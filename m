Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548152;
	b=OEQL9TucOHfXnqBEFKUiL1GVH5BUpyXPvfI5YtNOlZ6ZUMYD/MbZwVCseDkR2uUWtOlS
	 t1vGO/K9DLApXiBo8tb7hECkDSkLKaUMxqVavcfFP6LS/2V870GTO2qTJzwQy51QveVhh
	 BgnWMSlSYN4RauIoXmHQL0fS6N0wF3nO20jzG14nxSw30G1jznfSQ4MEa/m2vf/8yb7P5
	 jA41dnGEXQ/JFTp3XoGUO84K1hR8e1a7Rd4vE1ImxOwqF30iasU5UilRfZi6xEP9oIBiN
	 7t7KDd9ETs9skxvKAcNeNFQCOXUz0Ot74OhwQS2jTXHJUiN60GWegYmmO/NMoo53f1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
	b=xQW54kftrFFNogoIZ2a9lxZkSbm07kIzaoJ13Y0q3YQHV+nw19vfrcyShn+E3FYlBKJM
	 oljdbhCI/HmTfy0thBGxUhVCJoLWtuSjS2eECzV+ksSefZz6LCvg401/jHJTbN/sJNURv
	 XRx5d8o1w3E1D5yjyRUZXGk4DWurHNIW8ezEgHBjQwvDqdGLK1HWcu+BnbZ8ube5BaokZ
	 0vZDbpSoLcN6STkwRdY4FuJkFw38a1pavNoBSepaZOD5sios4rRdH6L+ec/sRrLFpMIyg
	 ZcooRmsv2jweeWSGB/Q9SygV3xsrzZwK8NcIrbpghgZA25k+ULKopq/MpMHY628E70Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3CCaBfM;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B8C606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 12:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0B8C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G3CCaBfM
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so50127795e9.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798548150; x=1799152950; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
        b=G3CCaBfM2HIR91nVzNqfcZhwqdkdzVQntCHsxqOd3XjWl5W+/L/lm4GSGf55XL0jb1
         YkKhQ+erU2hX+zXsjYR58WwIKSqdueTleva8j8LWkUTf5kU1wMvf4v3192tdsk0nzQWJ
         XEFPPxFlRbNRRNZtoLJgloY0NuBlMOfInAByPEh/3JzQmOQaE7dSU9jiR7S5Yz60bJ80
         gXsNd1kHHBtxL+6nw4tx2d9dBrw5T3wPfxbeV+PZUKcj0PoNYMlS1eOXQPgeUcZaE0US
         wFyXKDfClphCnOQUWKSgfeYqBzYW4g/tSVtnX0addWbM8mxWrnbL/pjXKSy1mnO7EYWG
         wmFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548150; x=1799152950;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
        b=ckUrVP5KqaY2kkRWeEg/oV0e4wFErlqh7HyNg6pyewO+NcKGqlORO8CiAqY7yaBeMv
         ETH16dlR5Jwj7fQz6DvOpNRxSQIaP12kfBCDq1cGoGhH2qrxI8Z4+xVcJ/DxjWvCiHaX
         wid11GLZworg8EoZ+Qt28RGNqA6mdo/9lFDt4Y9yQGNCGUhz9T2VPfWgnIiQGvqSR8Sv
         eS9661ut3uwrRQzWLZ8/vbHSqRSAs1JVqmJbYdudwz+jvOsZYcVzmZ62000bvhPQP5HG
         6Qe2a2u9kGML/Nt10Mw1zqcHXNy8IDoihGw7ANG64B3UWQnUxV9E1rhO7vji88VZIxPA
         4+nw==
X-Forwarded-Encrypted: i=1; AL+hErEBzStm86Y9pBDqB6kH6o7ik7huNuvNmTKc1OXUEfpVCDflIqbNPWk9Za4h4VqMV7ySfrgViAc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCZF1Lj40NLApva9EuAu1VwS/FbgFsbcY6ZZWD41h3fwTXcesM
	uj8l0c9aQQ9SAnTxn6ZAtzrQ3BT5NaJFf4EfCSukSMBddkyciVX9VunT
X-Gm-Gg: AZFdTZczKyfHjOt25gv1nbPJIOC6ZEaHVmRoKb8NNlUWkyKMWPYOiIhwqCTbujvVOY2
	PdyKCJRdmwocuL5r6PqZzPbAIGK8Cl8x3PXStHr6OaCCTeVQ6MEAeOzgicCQciOHiHcyKzKvwOO
	7J8BdspnZPG83X6GHeGZrDwSH07zKdSZttqD+1wiD6MyTlX1i0Y4I7wcKIoebl1We6dzUik3zjw
	3SivtxZfhe5D38dyTlipppQojIEg1giG9Mpp7AAMiHyQlfN42kfetoJzZJI2S41aZxdvPYS++ku
	naWWVM/QPy5zvROiDG483ps4/MAjgLa3z3PK+WUbmLs/U186aW3ifidke3sQLDEdt7yundNRZog
	5ZJ9a4LgugTJv9WXAgHxA6aa5B4dGKSlVLJMqbjmZPtqzwEh34IhxGkk/hpop32L1ikPkVwKKtz
	ahk8bAqQiuF5c6aIk/lkAd7Pk70DXMooBj13kNLWaYSoUeste+LYl2pTCBuHpNHbV6NkMfs6Gm3
	SaEEOZtpXUGmEqHBnsxhLM0jTXROpYBtedPAwP0wso6ZWWMlkrZoMQ6KBkp0E8vxfVSAne1GsbI
	NN6otdUkQaY8bG7jH4wlezaQa/qCuzI6h4IDP194YCauCKMa1BB++5zCvNE0ksJUMovjV0JwDfA
	ApqCqcpX5qlxv2BVELyNfxicuVr1+ONQxJw==
X-Received: by 2002:a05:600c:a00e:b0:4bc:1aec:987e with SMTP id 5b1f17b1804b1-4bdcf8b5779mr369496775e9.20.1798548149782;
        Tue, 29 Dec 2026 04:42:29 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdcebd9c2csm466849505e9.2.2026.12.29.04.42.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:29 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	=?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
Date: Tue, 29 Dec 2026 13:40:41 +0100
Message-ID: <20261229124042.63203-2-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229124042.63203-1-gyula.sbk@gmail.com>
References: <20261229124042.63203-1-gyula.sbk@gmail.com>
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

When userspace maps a GDS, GWS or OA BO into its VM we write a valid
PTE for it. GDS, GWS and OA are on-chip memory and not VRAM, but the
PTE still gets a VRAM address and ends up pointing at the start of
VRAM, at memory owned by other BOs.

radv maps every BO it creates, GDS and OA included, so we can't just
refuse the mapping. Leave the valid bit off instead.

Fixes: d38ceaf99ed0 ("drm/amdgpu: add core driver (v4)")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 9ad3b6fa6853..91b43c3a8815 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,7 +1451,11 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	if (mem && mem->mem_type != TTM_PL_SYSTEM)
+	/* GDS, GWS and OA offsets are not memory addresses */
+	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
+	    mem->mem_type != AMDGPU_PL_GDS &&
+	    mem->mem_type != AMDGPU_PL_GWS &&
+	    mem->mem_type != AMDGPU_PL_OA)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-- 
2.56.1

