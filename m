Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798398435;
	b=p8/pVtNI7FZRzCj//eUIspZGTlJSZjUSk7v7HTU7DVgmLWArOTb4WM2w1ZhEEzxPJRfe
	 MExDmHscMwaz7AFpNz1FLdn/XVTWrl2Qp/ZnCCuX/vpPxT8H7IA0X0wli4NoHUDRNcLgS
	 8HbzhPnib/gF7/Rjllhxphn9dEEbQYIIwNvjaEmSYwkl4GAQfGCqScVCferZJzkE1Kfta
	 Qv1z9qYPlCvZP1SRG6r4cGfIpswT8IaqVB0X4lIiBRudYS6ufLMNRG74DSRdpDBT2rUaX
	 Dm+koi87F/9wVUuzEuMxyP8H31z3HrO9O4uy9tHIbQIg8prR/G8+OUKGvKEkD4dU+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798398435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
	b=Ky1mHt4Moh9U8qyx3DTNIxiFthQR1iaeOwJVXqkoNjLPUDomHKy7KzxcdnLDq0gfJTOE
	 SF9VwPGuA6ro65y0zz/8CDf1aeWzWo2yHu5orPLaIN+hERO1cAZwgdUkp141Ak5aT96XS
	 6QtKSXg73WKWA9q70y7CbZFxwq2upSakflyKCwdbwJC5ob4rve7JhkvsczexLb3all9ww
	 9Vgxd4B6wQ3UPkZSQNEdGE/8COLinvkwjleuG4Ln1FKVm9fcN9hBhmzwvzou3luNj8GVq
	 vGzQbNC+IXxjqE8iz39ahqa2GSy1QDY6JCJCgKWtDCpw3xmNjW6v29l+iz9BEzu4mEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OjvjV2p;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C140D606A320
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 19:07:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C140D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0OjvjV2p
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff4679153so3983417f8f.2
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 11:07:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798398433; x=1799003233; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
        b=0OjvjV2pT4uZ4uOPnlokgDxN8f8Uk1qLsrG7FvAy1/41CIcx1hMXO8Hdek5UjTLYTW
         usIaQSZccQB23IPmlHoHn2A7vTX7ddNkfF034jeeK12QT7Zd6iQ7gfFb6gNZTTuLjvGB
         jkpiZ9/ixkrjwv8pjjdfF+zEwnrHwrdk4g1PFOcGMkoAOL3MmsSggPLuEGiDBTTtWqiv
         cEKvooxRSsdcohQkaQ8SKa0p8zmz11w3kAFMXHyx13FcWT789Ukio03wq/xCq/p/ZN6N
         CvYJSWwrHJ/Eb2gqtiBKujAA1l0ex6C57XZIIoDpxCPtJ4/SHhGWLkXq5k4Hnac/F3g2
         SQnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798398433; x=1799003233;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LjFNPsgS4YMk8+sZgK2FtV45FDf+Llh4WgFzCpWwYeU=;
        b=OABWQHiAUB3jPcBZ/8ybSSH/6W+y6m0Wd4Y0DzkRwcOr2gPPNrgAM/L+9QSE+dR040
         OAXv65cf2+m7jkqFoiy6kI4U+EH1nnVFO9zQoWzHdNKipWPnN3720xJhBKPDPMo+HKvV
         VZbtUW6CBOgCVn3gIg40z8ofImEZsETVGMfA/0iInOOvJhZHQ5aRx+8e6c8YZfK0zLXE
         P4hWY20XLb5pW+FOg4A+RdC2ectLlaVoNmXPHsLp9mLwfsnT9pP50CIdX/muGy+1qqOk
         3U1ZiQD9Q7rDWfjEeMftyOi9Vlfrz1hOMPLnuXJo+rOncKXBDmATs4aZltyF9rCeULqb
         gDdA==
X-Forwarded-Encrypted: i=1; AL+hErE5PC7wUht6gVkmgth302LF03edMwOh0PSFK756aM9yX32sMNcBPhfYqq8+akDoImNJd9c/L9w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA7hNquuojA1Z60IBD+vhxc/Iha5HjiwL8CTnE/2Iio9/ZP0eE
	XGGXFFZQYzIhIGGx4/jcN7yoY6+aaBMxHL5tqXY+hBU+8D7odivAIYDL
X-Gm-Gg: AZFdTZdRWajUesLJT7khgm3TLXEXPXFb1rmN6yqgmvetO6Cj0aiflHtaZZkCmMn1+Cm
	/xsWeukfneAZYi39ymk19SKut3/Jj5tHWxgrovHizYZv82JzmaacKZerqsNC4ltw0XgZhSN2kwV
	1Kc9/jpJRe/E0aAFpGlinmc3ZXBvttleaUOEsgkdY4TFuRZ5LJuswW7aqsNXTFZlToU6nrJj1gu
	PA/WeIE5zyAO+O+HD83/iHxxuXCJ+5zIJklF0f3EBkUv8kTqtXpeWyrE6IlcVjgIuJGCLyfOeF2
	bG2vHS+6e/0RMCAP2OE5XAv1khp5Slbv3bHlGV95YZBZP2iqFfYDe64KSU16ymfvKSz41Nq3ev/
	ukuyRQ9ZF+6nD0eCNg1xeWgp2/CE4fPlngxkDAMWA52gz7zJY77YJGZiu3ovBlRsq8O9UZtBvmd
	QARgKuEXnsfQTmGUs5RArXQjwA+kGAxExt1nazLv7BLXZZvWzHrco4H/yDCGcyxrr9GTMI3HGm7
	NfBTgs5z/ZnfbBG2Swliym5Z10uBG0elCpMDzCdI4h2WIyuluDeOtbejcrKDysjDMw+lAWw1/ZI
	te/hvsHhtMkaNUC8IU7HQLVaagCxGlznYTJKYX1GvAXValI+Ol4L2UJkGtLWNQ84C8tHL+ccuyO
	nI+tS5q45LP8P8HE9mQyLbHYKUtWmCASPbg==
X-Received: by 2002:a05:6000:240f:b0:4f1:5b2b:5a52 with SMTP id ffacd0b85a97d-4f15b2b5ebamr12036055f8f.8.1798398433135;
        Sun, 27 Dec 2026 11:07:13 -0800 (PST)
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
Subject: [PATCH 2/2] drm/amdgpu: don't set the valid bit for doorbell PTEs
Date: Sun, 27 Dec 2026 20:07:10 +0100
Message-ID: <20261227190710.877490-3-gyula.sbk@gmail.com>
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

A doorbell BO mapped into the VM gets a valid system PTE, but the
address in the PTE is the BO's offset in the doorbell BAR and not a bus
address, so the GPU accesses low system memory instead of the doorbell.

Nothing can depend on doorbell BO mappings since the address was never
right. Leave the valid bit off like for GDS/GWS/OA.

Fixes: 5f2f78314c5c ("Revert "drm/amdgpu: don't allow userspace to create a doorbell BO"")
Cc: stable@vger.kernel.org
Signed-off-by: Gyula Sebok <gyula.sbk@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
index 91b43c3a8815..b6ced187220e 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_ttm.c
@@ -1451,11 +1451,12 @@ uint64_t amdgpu_ttm_tt_pde_flags(struct ttm_tt *ttm, struct ttm_resource *mem)
 {
 	uint64_t flags = 0;
 
-	/* GDS, GWS and OA offsets are not memory addresses */
+	/* GDS, GWS, OA and doorbell offsets are not memory addresses */
 	if (mem && mem->mem_type != TTM_PL_SYSTEM &&
 	    mem->mem_type != AMDGPU_PL_GDS &&
 	    mem->mem_type != AMDGPU_PL_GWS &&
-	    mem->mem_type != AMDGPU_PL_OA)
+	    mem->mem_type != AMDGPU_PL_OA &&
+	    mem->mem_type != AMDGPU_PL_DOORBELL)
 		flags |= AMDGPU_PTE_VALID;
 
 	if (mem && (mem->mem_type == TTM_PL_TT ||
-- 
2.56.1

