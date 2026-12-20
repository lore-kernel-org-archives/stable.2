Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797759326;
	b=bpoSN9pdOyRJzVkC39q1WztY7LPuxCAupzMpfT5dAkxHDLA1eXaz0RczZPJDa/DdFJOj
	 yuZ0P1/Z4wa/q6JH1hxHdlzfSJZwoi1fMy+2HDre3C47hnbS4H0DTBAcSWBFRPQO2xVnS
	 fqQOaru0kKd0vsoIKu/oy0NXUU3zyeT9bs1SUJDMveLOzQGMMRtzj8kenxnrN7UDtGKq8
	 0LclAsg1SzUtnZuOCsoy+wF/oVJdTUL3eGYQ1MwZgKGaAeH8RiTqKvvrSOjdVbKBSOvwb
	 EehIPOnp1vFRUUc9gMtWAoxHRKA/y6iUAH0I38EEyq4Af70ODhatw2m6EL0KB04cJRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797759326;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=XsL62U9q0DsMGYRDmHnQLU4/gE6m/MUEDj6BHlaR6bI=;
	b=NDuy/zUQB5pFe2OzDbLWUXirTszLrmSjvfJaFY4eLOFBchOh3M77fiK3yOa7Oh2MZVfN
	 4foJXK4IdUmCJLLCO578Wd2Za+Bo5HBK5wUqKDhKQTgPz0Bb83Kle4sc7U9Y+FzCH24dA
	 i9cfQiHDoWmz/AC8hcsZ8BgG0HztsNDzF+l+h9h0hMOT/UFMhjHZqdVG1TI2eQKvLhSKS
	 BlreFOtW9Z78oDzPY7Vs1ZmssHrbnisZN6rt8Cbpcplr2AceM2bsQeoG5jlTBnb0JGAJ6
	 X0nELIl1+kz2F1PfMP/0DAwtMMT2mYzvusu6gw78a7Ni9h016dyBXSajECDli6VFSjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nrw8tPm+;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7C8606A31A;
	Sun, 20 Dec 2026 09:35:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F7C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Nrw8tPm+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Xs
	L62U9q0DsMGYRDmHnQLU4/gE6m/MUEDj6BHlaR6bI=; b=Nrw8tPm+DbgEx+b9xQ
	kaDj0c3mHW75z1IQPbSt80nThOZpvBlhh+OOLOrivQPOqsmALjcZz3bhQshXqNFY
	YdlCiBhSmpAQ8VfDjos1mXZJZCZ5v7nYAnUG1FPzXxSMCHTcVu9I9zxJ/emKi8Yq
	HpCdXtCl3TgseO+VGX3y3c4Sk=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAX3cwjoSdrmOsKPw--.1477S2;
	Sun, 20 Dec 2026 17:34:28 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Sean Paul <sean@poorly.run>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] drm/msm/a5xx: NULL hlsqregs after crashdumper free
Date: Sun, 20 Dec 2026 17:34:27 +0800
Message-ID: <20261220093427.183398-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wAX3cwjoSdrmOsKPw--.1477S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Aw1kKrWkCF4DCF1UXFy7KFg_yoW8JF43pF
	4DKayIkr48Aw1Sgw47XF1I9FyUCa43AFWI9rW8J3sxuF45ZFy5Cr98Z343Kry5ZFW8Cr1a
	yr97J39xuFWYkwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UgqXLUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QQWZmsnoSSOggAA3c

a5xx_gpu_state_get_hlsq_regs() allocates a5xx_state->hlsqregs and, if
a5xx_crashdumper_run() fails, frees the buffer without clearing the
pointer. a5xx_show() then treats the dangling pointer as valid, and
a5xx_gpu_state_destroy() frees it again.

Set hlsqregs to NULL after the error-path kfree().

Fixes: 50f8d21863b9 ("drm/msm/adreno: Add a5xx specific registers for the GPU state")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1);
not tested on real hardware.

 drivers/gpu/drm/msm/adreno/a5xx_gpu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
index 4af6501ef463..548bb6c61e77 100644
--- a/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a5xx_gpu.c
@@ -1563,6 +1563,7 @@ static void a5xx_gpu_state_get_hlsq_regs(struct msm_gpu *gpu,
 
 	if (a5xx_crashdumper_run(gpu, &dumper)) {
 		kfree(a5xx_state->hlsqregs);
+		a5xx_state->hlsqregs = NULL;
 		msm_gem_kernel_put(dumper.bo, gpu->vm);
 		return;
 	}
-- 
2.54.0 (Apple Git-157)

base-commit: 1e61db4fe7c354e8414e0ea90424301678ab0d41

