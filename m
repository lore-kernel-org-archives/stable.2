Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797165114;
	b=PR+Ium3cj6dsJseMOysFezXji9IP8ZQ9cvQXC0kJdLGHRHHYYWOlDkzmkh0pwol3JQm7
	 lsyMDIh2rFqea2aXQczQBLa/0oCyLGPdTR4m50COF7zDJHOvhMcbyy6HyOFaHC2wZ4rdz
	 cyJGIAQZYSpsIIj4pYv5tTTQEAuFF+v5Fm6dBb90sh0tM+Vl0rhRMy+rE1Ur0/4F0Yp++
	 Up89zpnc9dIimhJ3dJ1+efBxID/iNtiup+I0VoQpar7visOQ0KnHF3CfT3ye6BURwwq6N
	 SnuYLpg5N6nBYkppGXeCnEfz9CcyLamBZNRlMx98R9Pr3i4ig7uub59t2gTYOZ8TFhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165114;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
	b=F9liDDeTf3oTxR8auRCTs4eBJIqeYOzq0sfU3zmlIezk/ZS9zEHEkcjzyaHokyzcd7E/
	 zDXLxIWp4Yvwv4fsfxFPSJ0KvpW1sFZWQYbGDtx5dU1R0kFjWEBEDbqREb90B1F45sZGZ
	 MXXVH0T3MWj5zxTWtk5nQxuYy2zNrVRRZTvlQSJ/O4Vr957shVmG9aF2CCxHYDO9krP09
	 1Y7CYHAIwgBT/xVidBEi33peYR/OI6N5SqQIk8K38XSXMNBM8DFHk8Ikhse5gpfrusPP0
	 1RAWe4DXfhQF2kZPItnYdaNlAXqor0eRdryoljebMRkCNogP/cYHwWbKsYWg0umLuPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaMlz7Et;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCAC606A32E
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCCAC606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QaMlz7Et
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e21b2cb1d0so129381b3a.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:31:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797165113; x=1797769913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
        b=QaMlz7EtWUxC1pEb2HnR2qpGuMBNcwlD6Kf+RUkjGgIo+jG+oqZNbd9QWd9C9UDtHI
         XgSS2DKWEA5TVLXOoVPc/p114mwSf2ah7HBE/EjrHQ4B7BlSrle3/oggjuJ7besO2F5i
         GLry9dPlVa0o2qO79J9++sQ9kzn6j2GWa7fSbI7z8sn4Z3JFzPS09xaka0G/+iGdJpde
         5bdJnkH2jqYSqWSSdNSg/rBYubQ6xRpZlQXsUDNFq1To+A5UzaorK4nNhQFiZacZ8LWt
         6GDEdCV5tnRozli1tP7lX3jxsVDH7F1V6HAI2HaCBGKhYQdUa8CGAvkC2C7amfo+8A4c
         xgDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797165113; x=1797769913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ABxCVEfRKjlnCfnm8jydsVNTK72cC+nXqeLw4pVvaC8=;
        b=p+jBemwETgBNf/JRV+OnOs8cmMTO9c2HsRv0IByqrK3lO/9VwEPeq3QC3foyxw5EKH
         Q4GYfb7jsbyQ4wqMRPgyRqnKXKSYupfYeAWb4NVVYw+XOEYN2N3IHwQzWY1sVvcCbXnX
         SALEG/g18Pm/7OWYpzVH2gsQIh8kmbWPmS1ui2iVOFU1ERfIQiLf9Yn4hYYQOrhges2N
         QDUaLH2S0xiJY80WTqKjV6/p0AnBSoL8k1n9utO+Zb6KmM8H/xC/+aNP8k+fgmo4mUfO
         xvIgANdMV4FGDZMGU3iGYiDy4iRmLvFO57Y5z8Qe+tqbuaAzFaTl5gx1dEob2H5Bg8X4
         LQhA==
X-Forwarded-Encrypted: i=1; AL+hErEGZadqeojDUwh90pmXqYeyP9/gZoe19Gz154BEfd+Y9IyBIeboci4e8EFQV0lifOrSRNtgkxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUlFHIXxhwIhZoMHe91SqUiPlcNrNVT3hnO7Xd16x8imP3714w
	TJzpOVMRm9gCK+Um+efb8+6996EV9lc2YEGPrzPLximilmlRYQ5+93Rr
X-Gm-Gg: AZFdTZfCgruXnjACmIL+Kkb9IaVg5RdjGa/b8hd9Sr2SpoX8DyHIHey7oJJ1Y/t6fiQ
	UjxAuP9DsI9bU2Y9hW91l0NITykIfHibXPLThkCT7JxRDQ8RKKDPLv/BM8/LYCW8eiFDIIvPPrV
	3sMJsl6ZnSUD8H2wMV/tnXbBlVjoF4LNeEtY4qHQ66G/O8yK71EX/Dic2tZxhywIZ0YN809Ubpo
	X8F+L+9jCr8B7uQY4tnZKe5WoyMGSn9IaLNjWw1AZgzxnic2jK+VHWDHlTwUGe79nZsMqvSTFQv
	ZTIucCdvI6tKLk7NrTQShP71NvF5CCouzuUuaH8ROw3INyiRXgCYwkOQHr/r1OFnZd2sLwHC77m
	vypX8hCCI1HvJm/5VwnXBmu+MXaZ5WbNw+8m+sWfPqhLxQa1ULtq7o/DBTG0DZxGJjIUapDYuWA
	BM/G6ufFgBiBzZEN1ZfV1OwctoyeGPJ0FNXuybrbPZOmCMujsw6nu9zJcGwyYpaj3fFN5VftzLA
	F2sZymEkGhBesDHJjAxjw1bkW8QTZMAPv8yQMEvle+Oby7OJIqNjrs4MqaxshOQ5j9C5Pq1mVU8
	VtWIZwEqelIsxDBQpfPLa47IFR4PQbf8E4tdihN4FDwKv1Yd7DcP/iwaXcFlMR/jSHuEkHbsiQs
	kg9Y=
X-Received: by 2002:a05:6a00:6b91:20b0:8a0:4f14:8a4d with SMTP id d2e1a72fcca58-8e89261a650mr6541544b3a.2.1797165113196;
        Sun, 13 Dec 2026 04:31:53 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea4536098esm1385671b3a.43.2026.12.13.04.31.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:31:52 -0800 (PST)
From: Jiwoo Kim <arpe1618@gmail.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>
Cc: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Anna Maniscalco <anna.maniscalco2000@gmail.com>,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 3/7] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
Date: Sun, 13 Dec 2026 21:31:26 +0900
Message-ID: <20261213123131.1149-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213123131.1149-1-arpe1618@gmail.com>
References: <20261213123131.1149-1-arpe1618@gmail.com>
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

A _NO_SHARE object shares the resv of the VM that it was created for,
and must not be mapped into another VM. It cannot be exported as a
dma-buf, but another file can still open it through a flink name. For
VM_BIND, the only check is the GEM_WARN_ON() in msm_gem_vma_new(), when
vm_bind_job_prepare() creates the VMA of the map. By then, the VMAs
that the map replaces have already been removed from the VM and their
unmaps queued on the job, so the ioctl fails with the pages of those
VMAs still mapped, and frees the job without applying the unmaps or
dropping the references to the unmapped objects. If the map was the
first op, the VM also stays usable.

Check this in vm_bind_job_lookup_ops(), along with the other checks of
the handles, before anything is changed.

The patch and its changelog were drafted with an AI coding assistant.
The issue has not been reproduced, and the change has only been
compile-tested.

Fixes: 2e6a8a1fe2b2 ("drm/msm: Add VM_BIND ioctl")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-264827@kernel.org
Signed-off-by: Jiwoo Kim <arpe1618@gmail.com>
---
New in v8, for the first issue in Sashiko's review of v7 patch 3.

v9: the error message only gives the index of the op, as op->obj has
overwritten op->handle by then, which Sashiko pointed out in its review
of v8.

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this and the next patch, msm_ioctl_vm_bind() only fails after
vm_bind_job_prepare() has queued unmaps when a memory allocation in
vm_bind_job_prepare() fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked() or vm_op_enqueue().

 drivers/gpu/drm/msm/msm_gem_vma.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..c1f8a112d479 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,17 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
 				   op->range, op->obj_offset, obj->size);
 			goto out_unlock;
 		}
+
+		/*
+		 * Check this before anything is changed, see msm_gem_vma_new().
+		 * Another file can open a _NO_SHARE object through its flink
+		 * name.
+		 */
+		if ((to_msm_bo(obj)->flags & MSM_BO_NO_SHARE) &&
+		    obj->resv != drm_gpuvm_resv(job->vm)) {
+			ret = UERR(EINVAL, dev, "_NO_SHARE object of another VM at index %u\n", i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

