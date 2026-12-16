Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797409155;
	b=1DRAF+5f+PxfsG7XRhPasfkclDZw6vru8yUD2V+IktPYG3gh8InL3cs7JA1PWz0Mbl70
	 2nxKY+TGvI2Vdn1NxpxaCRr1hhFpkMaPW8C3OUMsM93uBw8bXHBnNlfJWIql5beMIQWS4
	 mRt9UyLcUDfrNwgF54Mc6afMUDbQGtWuEgr3Fh0sBPda2b0fOTPfO+2VW7IJO3rg6QPZ7
	 zAKID0WfQ4Wc2Ku8RT90cRYUsj26L3R+OZxz7v7ijmDJEIQctLIaFDZmhQOSX7A9bgD6q
	 oC/TiMUGL1fuTT6na2IlJfz5B3MbdXrpXw6ZdIFcnvdS2Cx6rkTMYcdiPGTL9bjoE9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797409155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
	b=GHtnV+w5Ei6bCM3MQ3YWvWXwRpJ6xIG5Tnfl2AtB0VWCT4IXv+L9y9y7QDgm/BUOtIaC
	 tM4oyhjpqk+UYM/ILLi2BUhzxMz2WCXH9+xddh5MBWwT4saFPjJwb7ZuXlNjqvjFgNJSs
	 uG9gTXw3p/MRuql4axAHbFPS6bq/hWOA6m1/hx0D2ZvJjAWtz12BV2o0F8uV18unvz3kS
	 2Zih6DaTWIQ7h/I23iDUqIhqVdw26989ScbJ+yyUi6kDPw/IlaM3Tlk9/r2SAYo8WHIsN
	 iHhVPCtRsfYho6ia4NBEn2NdO9UyRvER0fYAgeVRq8KYEkEkQMlYqJG9OdS9eHZREgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUMEysLQ;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DD5606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:19:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30DD5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fUMEysLQ
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b8b77ce866so73973a91.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797409153; x=1798013953; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
        b=fUMEysLQMVuodUTusSro8lUoH+GI/slmewQUIWQAKIHe+684cNBgJfv++bt9bjkBS+
         K66WwSnPPpdnWaBhQdafgayuSYsuLCbw+qMoXYBvDwh0F2p0n7Zs2rEwY3p4+zkk5Oae
         ltHwGwRnbTBKzxg1NdpzwBwWzwHDIsmxBaGuIqfwhf8RizhqAzdNoozxLh/2LXObw3bz
         29SJ6+lYMLZ5gF3toB5FY/lb8FzoCG6paApxv8SixA31ERoRkoqDLJ66VsJhf43aeHRl
         l7y9hbzA/P3YOOIOAlnZUpPJN3etm4OOiPXfhhuYPsIW8PapIfLLkWyVSMOLcwdTSkfu
         SRvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797409153; x=1798013953;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5YVzfSjnrSoI84zqkn72IvDpXl05xhDvydsMZLJG8Jo=;
        b=pNsAVOfe+jL/4Eu2DEzTqfNyvXHjHIurVQ3qZ/iMy66eHAIubIqFEAYTWwjEKJB5aW
         UmEnKXs/4wZAeFbYQixY5s7SIu6aQRs+6HbUWNkh8KzEBZ9N2ay4mfXY0BlBtK4Y0Ddl
         dVVwZ1EBO59M6EFnrrrkcqJ8aHGqQnFvDBVOl1SPHGRq7tAC4PqxiF0lOvf2xXXU8yhS
         xICUj7UVEo8untc/gixSvf6Dba2YeE99v1yotNw7JEaq0maSTfpwIPZGAW2dbc0aVMUx
         Kb10hIyHhs/w0mxxaQcsW7UNU7WvpD9fvkae1T2ZGM2rddgIoeXOPH6hTqkz2NeE3fbh
         xcbw==
X-Forwarded-Encrypted: i=1; AL+hErGxX0p6dHsa3v1EUFF8eMSx1Bd0GLNuaV1JIJ1rKqiwaAVhQMGkI59mWIjll10oyHGR14VaMPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFF88uWb6Amma7Fk8DOyNP+j487HcWaMjV3fHNdhD8J7b8cJTqi
	VJR7/5dX5QHufpUY+rtbGGhOZ8CB0QS04BRspuTNzfC7jlqJDcnT1Xxr
X-Gm-Gg: AZFdTZdD/apVSSbW/jHmgpkqhdnLRTr0aci3pxJd4A4BEXpBB0wTquefoGj+MaASYyV
	Uf3BwTZITkOSXBc1xV8ZUspV5216LZ+SxJPAxuGtGlcRS5DB/9fqHruBpaVyZPoR+XgGmZjFA+q
	1bNXRBSFsI2LBoMCod9GyRJMU46ZQUaMppcPO/TjwJIHZEZlqrS2PU8kXB7xKZqKgXwgyPPbHLw
	lVBwQr4aXkJ3OUsMdcJTgW0p8J4BO+N/6K3yuAZ2/4oPbJ0eo17HiVwDl8Twpo/pHDwTtwRSfEH
	dB/5ish3R0W2ZuCH1Yb37c9B1k8B+Zbf3Zq1AJBzbsy5y1FAAQBCzIAlRO9RwCb0715BIWQkFMz
	yCykOxL0Ft+4TMp5BdYaqMC2ORLveVM8pRt3XWmdu7VZHMkcipPhJVJ4N8hb3Dv9pvrRzCcti45
	x3Y1C0RksuEknKpPtSlshNvIowRlequ86bjwstOqd3icUI+konHc9hlAdP/x4CmyvFFSqnHMphp
	2h9/RdhbgZVd15neOkV/XSx6EaeIJ30nu1oSu2QBlXJ3CnUIftqmorYKYymsgkBr/ViBswEUCId
	3zgH5M2wpZNaHvCXm92Gpc3LXE4UuejdGMQBNCIrUPf0uv0=
X-Received: by 2002:a17:90b:394b:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b946057994mr3346531a91.4.1797409153382;
        Wed, 16 Dec 2026 00:19:13 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm8610401a91.11.2026.12.16.00.19.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:19:13 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/rocket: Fix iommu_map_sgtable() return value handling
Date: Wed, 16 Dec 2026 16:19:08 +0800
Message-ID: <20261216081908.2909797-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

iommu_map_sgtable() returns ssize_t, whereas rocket_ioctl_create_bo()
stores the return value in an int. On 64-bit platforms, mapping a BO
with PAGE_ALIGN(args->size) >= 2 GiB causes a successful return value
to wrap to a negative int (or to 0 at 4 GiB).

The error check then treats the mapping as failed and frees the shmem
backing pages without calling iommu_unmap(), leaving stale IOMMU
mappings pointing to freed pages.

Store the return value in ssize_t mapped, preserve negative error
codes, and call iommu_unmap() on a short mapping before tearing down
the BO.

Fixes: 658ebeac3351 ("accel/rocket: Add IOCTL for BO creation")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/accel/rocket/rocket_gem.c | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/drivers/accel/rocket/rocket_gem.c b/drivers/accel/rocket/rocket_gem.c
index 8f802df..2e3a305 100644
--- a/drivers/accel/rocket/rocket_gem.c
+++ b/drivers/accel/rocket/rocket_gem.c
@@ -66,6 +66,7 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	struct drm_gem_object *gem_obj;
 	struct rocket_vm *vm;
 	struct sg_table *sgt;
+	ssize_t mapped;
 	int ret;
 
 	shmem_obj = drm_gem_shmem_create(dev, args->size);
@@ -94,19 +95,21 @@ int rocket_ioctl_create_bo(struct drm_device *dev, void *data, struct drm_file *
 	if (ret)
 		goto err;
 
-	ret = iommu_map_sgtable(vm->domain,
-				rkt_obj->mm.start,
-				shmem_obj->sgt,
-				IOMMU_READ | IOMMU_WRITE);
-	if (ret < 0 || ret < args->size) {
-		drm_err(dev, "failed to map buffer: size=%d request_size=%u\n",
-			ret, args->size);
-		ret = -ENOMEM;
+	mapped = iommu_map_sgtable(vm->domain,
+				   rkt_obj->mm.start,
+				   shmem_obj->sgt,
+				   IOMMU_READ | IOMMU_WRITE);
+	if (mapped < 0 || (size_t)mapped < args->size) {
+		drm_err(dev, "failed to map buffer: size=%zd request_size=%u\n",
+			mapped, args->size);
+		if (mapped > 0)
+			iommu_unmap(vm->domain, rkt_obj->mm.start, mapped);
+		ret = mapped < 0 ? mapped : -ENOMEM;
 		goto err_remove_node;
 	}
 
 	/* iommu_map_sgtable might have aligned the size */
-	rkt_obj->size = ret;
+	rkt_obj->size = mapped;
 	args->offset = drm_vma_node_offset_addr(&gem_obj->vma_node);
 	args->dma_address = rkt_obj->mm.start;
 
-- 
2.56.1

