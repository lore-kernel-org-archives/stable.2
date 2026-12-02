Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222679;
	b=zQpO80TYfJI5Ocfa6n2pa4oqWzBvO13cPQmuL6+dvtWZohs79ABVXZHgaHJDw5U8R6w7
	 5DryE+Xy/gOnRkfvdUySUKHVSHG6lX5gbhaBIFHdfgvohHAWVs6LEmTWOMbJuZs7Ihdw1
	 ZB9JyvRqve+/vAW5ZezCQTS8ltcskmQyH7ZAioFh0fRIiOrSMgDM7gnCRmObwRJj6AFPn
	 u8NV8uhq1FOL+rQdQ7O69syPAjTSU02B35z5tfMAqfSo4gVH6K2JBQzmgLF1EkeYyshpg
	 +mkOLgjU7q148+I2Z78LZpqMvgcAsOydvqnVJwuCpvQF8HaL86y735c3OKAHRwG7Jig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222679;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CmRCUVXuUxD037QRS+u13npVk2iDBe0knhhVTgpytSw=;
	b=RBFu4sI6hpFn3Jlst0m/Mp0x7t5YI1eowgjVSzG8x2GjqoRIn6QWUA5J12ljfyRgqs8U
	 16ewiWMKpnk75qZyaKpk2fUp5QnunIBrc9rQaKtk92mzFBXYN2/I9DLIeKJUxAUkBGRwx
	 UJacAwvr/0gmdxoQiyQHXhxyG1sZU3t1BerX/4evHmAyhC9B7d6+LbkvlVWGoMbTa7yES
	 b45A6XJfKHKFORoxwP51ERcXDYFIDojeKCwT1fUKjDwvr1JECOvM05/eEeoBIBHdli6BE
	 e4XTpDl6+RUI6YlTUwP/Dbe1+QU1ZNENtLsajVAVLnrZaBr4F1gTTL2MNotmuafacSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRbpJH0y;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25121606A323
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:44:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25121606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mRbpJH0y
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso5726699a91.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222678; x=1796827478; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CmRCUVXuUxD037QRS+u13npVk2iDBe0knhhVTgpytSw=;
        b=mRbpJH0yh5H5VMWr5V40K0ANVkjihKgJx3undpp+e3uTVz24GprWMiVrRHiSB64wI8
         IgoiAX7ZtEJQykgoqjiCZDkuXcn+Pr2XivRCbpuiMV4nGcDvu0P5w9D7lq8wRYqMytpZ
         NCjzF+vqTxBZcxL0tjRt45ZWetv2+yNWfv4TdJWWgtIHkbewXTRexVrMR+j+puZklWvy
         DpSoK3f1rNkLR6gDpiv0cneK2Heu/4i8Jrzkd59hVT92ou/stpQF70ze+fNPPZw7lcW5
         HWWhJgxCimcYcAOni7A/UI+KTuNMg5JNurOVe6gGMrEewmtYt2Dj6L+N8TN1B9Sa48pu
         m/zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222678; x=1796827478;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CmRCUVXuUxD037QRS+u13npVk2iDBe0knhhVTgpytSw=;
        b=FmGUt+vdHrgE5KFpLhiw4gPTUXszCnz34yB7JvgOBAleKbpKjDufVMBX3tTX7IKJ31
         VW4dfQHbTeYZjlXx6b5kj82zkfMIf+cZ99vOEda7kmcp7qDAYNk/i6ciIuwJh+4agGok
         5b90BLkKnHTusFMVmrJTYQNIWAMFo5AITRDs48te7d346OwPNsBJ9+mWw/vdcWp/+Xed
         EApmBVTINUkDpLxmOX6Tmnd8lETvP24qNkwbLAc6X0YQOnUswftEvB6kGZh/MmU9JRru
         s5KU2HhYGRcTxNTWlfB5ArKzHKMO28Hejunj+rK8so05oisXz5Yfm0N7wrEgCm5FNoQ7
         IsRg==
X-Gm-Message-State: APuU4Z/vlmHMNzX4yuQjeJ8egJqNDbF71dMcB6v2DmccHYVuvVsIuOUi
	GAVozJc2ycmfo4HI3EKr8Y9wSijE6u0wFQ6QOYCWpqSe9/AJ4htjnodNGDCAEg==
X-Gm-Gg: AZFdTZfzdy02tUBmIaC8fn6ouoVW/igJLibWiiAv1PNJK4sI8/xbJEMGbnm+jYC9PN5
	tlOVJS2C+K2e5Q2D/apTZLf/QF/pvdBUlNwfTQJqm3zUqbrI+u2dao4vwhipg87cjmHOEDBCukW
	xd7cuWaJRH87SJLE+Vrm/WCrDw9zawfOrXS4G4Y0iozz/7PLp5fspawWaTCGbXutZPnQBYccWET
	0rr52rK5fZbNYU+4Nxg77K1x/nvKKkcqV5vbZagW+cVaaJxmr6hf2l4X0/L1wwTJNVZzeo3L8gh
	w77CNXkpVK0VKRqKS1u78WVJrxFKRzPMlUaVUicxERQJ1S97jObZJHU90B9u6LNpdKPf9V/tdub
	cA7oiutkzghTr9CPYBmzVlxlZZ6hN/pAHpdxpqMvgzjvuut3AydcUhHtazyesDYFgSR33BAVwqa
	PcTuVpz4cTbxH9oAQYLilhm8V5GG6drc39GUgBXu+FrgHQLUVh3/v+p7FM6u5I/NHRkdnLHegGP
	pf1e0rRI7e7mK6IVw4WBM/ZnvH/S7boxbZ9kCt0I0wiaD0hNLq8HEmB6WVbhcz7FXvztrOToYnP
	ZHRvbhds3qsgw0CACvaeBYCCLiATh/KfJXAVZeVdUp95+g==
X-Received: by 2002:a17:90b:4d10:b0:3ac:9176:e836 with SMTP id 98e67ed59e1d1-3b41c8d4860mr39002711a91.21.1796222678343;
        Wed, 02 Dec 2026 06:44:38 -0800 (PST)
Received: from gye-SER8.tail6a86d6.ts.net ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cea7c38sm22427128a12.2.2026.12.02.06.44.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:44:38 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
To: stable@vger.kernel.org
Cc: Guangshuo Li <lgs201920130244@gmail.com>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Gyeyoung Baek <gye976@gmail.com>
Subject: [PATCH 6.18.y 1/2] accel/rocket: put IOMMU domain on BO creation failure
Date: Wed,  2 Dec 2026 23:44:06 +0900
Message-ID: <20261202144407.622758-1-gye976@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120220-unwelcome-sift-a74c@gregkh>
References: <2026120220-unwelcome-sift-a74c@gregkh>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

rocket_ioctl_create_bo() takes an IOMMU domain reference for each newly
created BO.

The normal GEM object release path drops that reference from
rocket_gem_bo_free(). However, the BO creation error paths free the
object with drm_gem_shmem_object_free(), which bypasses the driver's GEM
.free callback. Those paths therefore release the shmem object without
dropping the IOMMU domain reference.

Drop the domain reference explicitly on the BO creation error path before
freeing the shmem object.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20260708114354.753817-1-lgs201920130244@gmail.com
(cherry picked from commit 90035d3f26e011e16fcf9c5071571f0d956b5219)
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index b1b24d60973..7256fbf1e91 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -126,6 +126,8 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	mutex_unlock(&rocket_priv->mm_lock);
 
 err:
+	rocket_iommu_domain_put(rkt_obj->domain);
+	rkt_obj->domain = NULL;
 	drm_gem_shmem_object_free(gem_obj);
 
 	return ret;
-- 
2.43.0

