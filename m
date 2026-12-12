Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070337;
	b=40/c8Zq6+LMIxiwyitp9X7pv9+yZCbwb2Fi6UnYCyFkJxIGdyECeEfV19O79NB5zB6nm
	 2noA+GoUS5fb01zFSIcY9FVZIiMZx+aU66Di6PyS67qy0KX4Lne+EsamPb4B7Du+DYUjA
	 mLmRl3LhEiH1mp6fcPO5buP4C6wLNwsK6G5m+5djpwk1LmdtthqMAUNBLXbVJptfeRWzj
	 70HrrMdfmK6GBK2NgQ5bs+aMIbw8hIqhRvj0+5atFP1yuEaeVkKRfrYNW19EhguOKc+Zp
	 IhQuSwTZGOLV4vdlP63ovMVNO5/VRGe8d2pgKkCQbJdPC7lpRg3hDHhLBwjoVuq6LnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
	b=PBpLY1YkORPYclIQBdl8uATxkpVxYdZclF5MmaZMoexSSCpei6C6fpw2dlYSZ+j/D8Fp
	 rg4NEglVHE/p2YrmRtGV2tlHibB5gUByVAxfhNDoTcPIx25oaXBz7DgbbX08PCbFVTCxO
	 aRABCJFrnaF+hLikg6gbkcmMoKcvjliZZvw2PC4IOR44LQpG3iHy0x2r1F7DoYYl3GzUr
	 6Yhc47Fl05THji/xBjomZOzFBi7LH5CrZrkgAMX0Zyr7CtN5FqZnkWmxU7es9hCUWMEPh
	 Tgdq3hkBWrE7X/E0oJ1PLUOf5Sf58iiZGD0jLiYT+akVS34WnNI8Yg9NiHqHdTq/c9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCGTLeqH;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FD4C60A260B
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FD4C60A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GCGTLeqH
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3873d290514so98889eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 02:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070336; x=1797675136; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
        b=GCGTLeqHV1ap7lL4Ex7db9m5gmkc/degRlEpxZrCT2uxO4q6lldMlAV00Fw8xzWbMt
         u+u4vZ353fZACiPv0nenhgZtrfasGCXQlzoooJpgoHl8L4Loznu4LNnjg37ZHjxbqLWu
         8LwVx/Gn1hWQq4i+MN8mDN514/PNjgQsJPfD1m1OJ6+vC4bZJeD2W1Ja6a9NtpQPilWh
         SjGhQlml/vXOzIplhI8dj2Qoyhs2aqxVcoBHuWd3ucjLthBg0VI84e+f0kgcanhkR1Xl
         A2als0Eq4ilJjKlsoMXpgazOyGuqLTUF63rr57Ec0cC0bAZz3SVL7IBaPdF1XeyVRCoK
         Y3QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070336; x=1797675136;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8n/5OWcP6rOqMHjAkL8WWS2tLRgZIAuCZvVye/DAIeQ=;
        b=Jy7Axp2dByRNN6Aj63RZK2sF0MowhfHRQnPYe1m38wUasRGTY9KosEY0IPaFi8ctVS
         ACWlOS76tATM/wfZkAbclhrOALhSpnULrOBVA4znanIwTinu53BKATWs/pZOdmOOqG1z
         LmMcqCEEZutyg0wHRLJ/Oo+CSp2Jf8HwgWTSSniQce/0tnTV834XCLJvSVDIAe6x/QGD
         1Sg8025lVA/g3EyorORp0Vwpo66NZNFvSHkSXUAW6yvzKOW/IsgjljmZPP7AM1HLFZCm
         dkbCZzygbWvI90ZCrupzlGvlOdlg4XwwWVQQstWu8UZlPGufQu8+5XHUC5ejd2GQv8fG
         xJcw==
X-Forwarded-Encrypted: i=1; AL+hErGfU2TKJ7aa44cxcWvsGgcELYeOIH9CTnP2vNn7iXh7Yzl7OExf5e/MrmQ2pPUVXn9Nlv2X6xo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmOSLJqpGbxQZjVTxFy7idoa9L8tWDArL35h9Zv6jZ1fha9Z1R
	F94GxXNxp2VoIRisvLMiRJSEAtZzHBPbEPMo/TXzNaF6nasazwbS+5Rb
X-Gm-Gg: AZFdTZfjuxuEv+22Yg9qgvT5QsKu8mN5LDFU51qYChMdvLnSjWoCZnUDi+1z18ySKGs
	Nu+FKHpqbpewOt8VXglApBm3H1d8jAJqfQhyhcL59lgEJj6uSLGQqWfYn+ggowKEaAZC7Oa9UmG
	2R8xQ40jZfOZc4dbiM6MyGr5Dp6rmpMY+4sO2ltg52cQguC817CC0kq7spjQ0kgkVVjg8IQMMe8
	I7/b8/smeNsNDzwBkSGEBK7bqqqYmHzkgxlxfIvR+fG1l1HPlOAlgDlreQHYVAhrdxTsiulaKiz
	YbOtq3VQbVSkkJd4/0nV+ICljjBp16OFaf12zkM7GznTeYl8NpIouCW0j52BFQmFrtbhDJOLaa2
	i5DNJnqlqFgbOO66xoDRfOH4biiFJtZS/ux57EowhhHIaXdbRu9GGpKD8bnuhYkoOOMUov7ZotM
	P1RO1yRQ6BYD9z3/dbDxlGU/Pf1d/Oo3vIEqbzTgTh846Xx33xWqahkKoLSmszBh0mIpkbcGdhj
	xUNbgyB9IXY7BsqHQWZCZpV7fkp59neo6a2NwZyUL6wh/bjjopTyABU/Fs+oZNFEDwnSm6Wj7sN
	gqu3UJmhpCCBN3yXEx65/mA+XbrRhe3sxZ254SBcu2Z7vrX9f+1E+fgG2CwJZZTAT7sDqPWdJeU
	Ksmg=
X-Received: by 2002:a05:7300:828a:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389f47d1e9bmr2180342eec.1.1797070335631;
        Sat, 12 Dec 2026 02:12:15 -0800 (PST)
Received: from DESKTOP-CJ1L666.localdomain ([211.198.99.62])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76dcca8sm5482714eec.20.2026.12.12.02.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:12:15 -0800 (PST)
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
Subject: [PATCH v8 3/5] drm/msm: Reject VM_BIND maps of _NO_SHARE objects of other VMs early
Date: Sat, 12 Dec 2026 19:11:50 +0900
Message-ID: <20261212101152.1472-4-arpe1618@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212101152.1472-1-arpe1618@gmail.com>
References: <20261212101152.1472-1-arpe1618@gmail.com>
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

msm_gem_vma_new() keeps its GEM_WARN_ON(), which no VM_BIND map should
reach anymore. Outside of VM_BIND, get_and_pin_iova_range_locked()
rejects _NO_SHARE objects altogether.

With this, msm_ioctl_vm_bind() only fails after vm_bind_job_prepare()
has queued unmaps when a memory allocation fails: in msm_gem_vma_new(),
drm_gpuvm_bo_obtain_locked(), vm_op_enqueue() or sync_file_create().

 drivers/gpu/drm/msm/msm_gem_vma.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/msm/msm_gem_vma.c b/drivers/gpu/drm/msm/msm_gem_vma.c
index 27aaabf8bb83..10464b01a37e 100644
--- a/drivers/gpu/drm/msm/msm_gem_vma.c
+++ b/drivers/gpu/drm/msm/msm_gem_vma.c
@@ -1227,6 +1227,18 @@ vm_bind_job_lookup_ops(struct msm_vm_bind_job *job, struct drm_msm_vm_bind *args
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
+			ret = UERR(EINVAL, dev, "_NO_SHARE handle %u of another VM at index %u\n",
+				   op->handle, i);
+			goto out_unlock;
+		}
 	}
 
 	*nr_bos = cnt;
-- 
2.43.0

