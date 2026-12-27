Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398434;
	b=P3jMwmrdWaLum4g7BThWmiO5/LkPTgD3RxFtoEAwDwCWuZCR1JkWZqj0Q90nLs7KQeYT
	 I+OspfQqPWPCAETb/e3sKgWeKI54FPgu884hgpYlJtwT0hKqpS/JNh+FG4t53UGrSwvyg
	 xHYlc4OiKElvFkpKCbSPGYgL/NULw4MyuKIK5ipJoRHYZsDXXJqJDZ2dIoeb2Qzncic4l
	 ir8l0Y7BR7rA89x294qvgdQQa2aE2P/XAMYSMTzezKbSDju5zj/yj/cj764mVf3fv4/zO
	 NObb2iSFSB207GIDkK9sDL0u3jQ3nTrHnESOW6m19H0/cYx6rf9sRgjwG0ZGPDk4Hrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398434;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
	b=fgPga6bAuQy71+/OO8/N61MI0XXEhjETYNLWZKY3ePKu7S09ocSEDAqewFpCu9i36tFs
	 AfHDT+J7t4CLwtV0imvhHsfer/7CblEIfwZS6l71GopKJVvBGJn7OAsa2LzLTJNYQXdud
	 KPIZgp8Rk31zsC8B9mHcPot26mAJdmgCIlFv9C3YTjseBoTPwJZvhR19tFvvs57phtqXW
	 wSQwBnbeUsXExfiORMkKFjPdK6dlbsB/OzLye68gsPY96YL8RnL6gTiZOwwxfW5dowF6r
	 h4HqOQodPeoXWgk+fn0aZDoOvYD0nIdw7gcqeMCAYu+DeO1+Ttn+j8tXMQ0jqqE/IBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUs2kRUk;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2FB606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 19:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D2FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wUs2kRUk
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f15bc78cabso1077466f8f.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798398432; x=1799003232; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
        b=wUs2kRUkk0BVtHA2jRkwRF0AoeGx1AnqCqbKPJ+hmM3SVpArzIDZQQ8nsgr5I9oPbh
         4eOkk6p7TEQ2WET+v15WUIEVnfw9EtUi4Ru/q1srS7GfZV6k8y2Jp8bxeSU8DawpfF3d
         1UNxob8gGTulompJxqKHU2JoZRl3YdcgxuIxhJ+mr3bl2S2wRAVYmFkbLYnVxRGJV5TJ
         ++CsdHwdVQjvrUZ6ZfvovbDDQO/gW+XWExEf8KExhOeyclc+7QArYSFb9yQDaiVavBpK
         MrZcdhEDX0xo+Y/nty4K3elVGEeEGutHGTWhw5fTEBLnkl+3XaydvEp86Jy5Gz3+/0yI
         JRXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398432; x=1799003232;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDmjIn/b9JYK2pjBN6MxkFGZzcinH/KDJmuQcLfByAw=;
        b=EDxZHHkdfU4rb20KPFvZafMvwmP83Sg6GIhxAofytvP66ZXdgNbgmE+1PRqs3Qd3Iw
         7ObeGOH0w5b3J+VBXoN4WPksKqMq+1TPQjndjMYARaSw7K3UjT7ZcGBvF0uAr+oYoSx2
         O4myV4uxROSfhqfdyBFgYHk5NuVZ1RDyM7CiID4FBiIsAoPeFmlkxWwmKncHaOC5Kor4
         vc/srlWj95pWG++n26NaHmz0RZW/HCcaj3+C9H9yO6EW9tI9VLrodM5steKYMQS7pCCb
         Zn/Y3iaZZRkaN3UydiiIsU7mKFCogkE+M3Ug5Bh8g3HdLu8HceCw+7XIgAt3VyNA7UgN
         PNYA==
X-Forwarded-Encrypted: i=1; AL+hErE9m+9EHzxJnMeWM/k27JVBfISVsJJaXfscx7ROJpJKWbXklCR5Wl6qYIgxHjcjCCTCgbWSb4M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2jNKMlWVXTMkg/bpeM8L4s6hw82aBNEu2v986JtuC6BlnQjay
	OdNgo5NJ4mebot8dGsdPPOPvMIRhuVQOnRNcj0VSsGYuIBtHm4LOIDp8
X-Gm-Gg: AZFdTZdIaHcfpkU48aBzGgozgqiWHRbKFQu0uUSnOUJIn69TfrU3KVUJ39l2xBBzgz2
	u+6CB7VBIOZhiza6UoZT1TGQbLTQF7RsCEjQaI+RD8ktwh+97ptcYVmMNBdgssQw+SUwOxuBP1N
	EUY7tkpcI7Embobj3VeBwXTiR18hSPEBQkPCNZbyHJr28ULCiV8MhmlKU6sm4YPZEvXZr0hBhLv
	m2SHD88R1Ivr8xzbCmxpbEqsk1nMsrYp4ZgVqND101DI1VFuMOi9vx1WNhkg7k+fswLXUKqJONI
	urlj4myZEjGY9i2WamskDpIISYuEJY2ApBkmESAyONGpTknYeo1CNg7HRMazzkYN90NUS6skBzH
	5gwXd0PKvu/zOizvctOr533nAY3wJ7DNxrL6kMGxCxDU4cL29oU0y5o+M9y85dxmy2P5ozZPctL
	taAxjJXdwE3y9by0P4DVBAiYCtM4Xkqj62NdAWG2ezPSmgDk8rl+9OA9IXnoKzs4qQgHW0UW8YG
	6tYMLqmH7mQVgVm/Zl5Kf/ij2r73aD3qwlRToKlKFWCQZjCm5tFFSeOMFnDyzSmoKOOKY0xlxZO
	2n5yYOPXN0+8BxR/hleOlJeZomPlDW4y9VbC7Nxgpbkj9qK3xeyJGuqVP/UZFTV2382RUV4nSPI
	z8Js9KDquLHN286FqfewCTMQLXX+IBnuRH6Y7dqreF106nmVoU8EOrtQ=
X-Received: by 2002:a05:6000:41d1:b0:4ef:a931:2d12 with SMTP id ffacd0b85a97d-4f00e1d6b87mr27619323f8f.47.1798398432546;
        Sun, 27 Dec 2026 11:07:12 -0800 (PST)
Received: from sebokgyul (20014C4E32CDF6001DBA4CC705D27875.dsl.pool.telekom.hu. [2001:4c4e:32cd:f600:1dba:4cc7:5d2:7875])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm56811080f8f.40.2026.12.27.11.07.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 11:07:12 -0800 (PST)
From: Gyula Sebok <gyula.sbk@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Shashank Sharma <shashank.sharma@amd.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] drm/amdgpu: don't set the valid bit for GDS/GWS/OA PTEs
Date: Sun, 27 Dec 2026 20:07:09 +0100
Message-ID: <20261227190710.877490-2-gyula.sbk@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261227190710.877490-1-gyula.sbk@gmail.com>
References: <20261227190710.877490-1-gyula.sbk@gmail.com>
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

