Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080482;
	b=0WFK93eJ+ipr3M50V2+AR7X6ZHKQQmN9UwoJwxmAwU54sljplZu5oc/AIfnYHexqoqHD
	 EFXIMWi2pLOfubGr0PO888saM4EO4wJEPLiqRuES+hTYNgAQdRlyTJhcxq9t08Hew9+o/
	 r9/WQrR3KvndgsED2OFJe5XctwVfFE+2wt4VpLg2FL61xvk1dh77BHSvN0yPbZ+hGxy0r
	 sAOEM7sst4XscQWaxkeENBVwBN4nf331LRU1lWyFBgHVqnbR3TLJ0NH9X6Ehl8FpSTe2/
	 xjcvjimA7nfp7DntzF5ANoLSlX9ZG2rrePQ3T2vlttExw0dGFoqpUItTSScujDF0jYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
	b=0iM8xYOfU6UV58t4nrl04nwMHtu7Xk+xbN5i6J24FWh4Sk/1ILDj1GBwt259jA8TLAhA
	 jEI421oxm+4/UFlLFWN6V5/lwtivERgPXedU54MDXTC3RQsXQdfcytOa//ryWRGhEXv4H
	 7m3bx0vpHx5bzEsw6pcB8I23DSzTwgOazs38whSThLoV7SmiOKSUgS7upEoOs05I5jnIg
	 EMbuI2AH34eVpqWHhrI7tltquKOsSV+181v2ItuJ7IjzcVGb8dIhxwOe1tNwXO0jRa+gL
	 y/+8KWk4s/hYwihc8klXCdwCm01HkniEzKrbcx2Ym15Vxc1J6h0pW7ZEKzbFruq1veg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkSzi9Pg;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE679606A337
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:48:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE679606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WkSzi9Pg
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1443638a91.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:48:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080481; x=1798685281; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=WkSzi9PgCt6/BIUGXFFT89r5VetlzS+YWvzNgac+LpTKTREWsG8/B8M/r8XmZg49zN
         AaqjFOmN2EikhH/aaRe6rff9F2euRLXoAZTBFYMd/7oeo58XNmFAizH1qxYYFN4rsCc0
         6SUngcv0yFTCdk1jvvFPb4YMJfk6/EJTaO8mb8fMgFEAFqYGH+kBYPPzKL/K7cuITgks
         eInE3/EyPKRz2tmXboRq9B5W7fGO/NOK56aG+QguStcJ27dqAwDP4ipUN22JbkMheP7+
         wlMnGStMqVlktOzP82bAThv/SZ9wJv7YA8FicOMXTmTn7QPLTX5Bw8P6FtUbSiiOYbkQ
         mLdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080481; x=1798685281;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pd4HzXk1X2lI/hFejYvU9nPgiViM1mtFwVilRx6xwd8=;
        b=ZIb/nckWuBmW1+frcfTfxRrOSG/uk4o2LQ00PYhWx6Q8SeoEMLT2hBi72W83J0I8Kf
         BXXI23kyagPUqWjK/VSsKrTT5cIkPqtlu6p3acOUoflG7O5DE7HtM5dvbc8eg9tTabuT
         ukZ7IfEnL08k9I9/T0tDiCHkNDrAePICysgIRzoNIebuCSMFleNe69RvWIGSIs9jN1mG
         ZP6HSyCNmomTE2aBF9ZOAhWMS96FEtTTZLZFIWBbgMjVFT+9Z98x21y6zWbu2q9aeJsG
         UKTXAsmLTx550f7EWkybrZqoG4LbexdQz4Ke8ilOd194kOSVDHvLrU1d0eSkZE6V84GV
         IYZg==
X-Forwarded-Encrypted: i=1; AL+hErGcvro076H085lhPSF04swK1caTFoN2ATDmrfFPfofncnsFK0KgK2VLenQLWhK9mA9AaUfSPMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBqOs9zs2kRRJg66iuh1lRlR8qAAJ4hcD00hCt17NGLiS8gFJ4
	3F8WHSMGMN25KLbF/CAsUzsFi2m9+1O1LjQeSModG+U+FNI2aSLST5zF
X-Gm-Gg: AZFdTZeACvaHq24eU8HuCLFuQuu6fxE8Q/gtMEgaeummsZbmQVxAHar4z7blNL0Kk2t
	1lXzMzpskluisBqpjmskXXqNLPukySrCLluqpfVcAwYeoyuuKHzwgUwbaXyBmBRJFRs6ZjmCRSZ
	ZcmQiHn/wu8+xUMrxEuk+s4nWugrRevOOYJBECVNvLqp3LOen7uPZBaRViymsgdI6Qi7y2aY+f6
	p+N23MXZHA7WZeR1chyj80qLY8sUbS9xyPMNUetYuJjsf4u5V1JlezDENjyg6eRy9D8gIjNuB9Y
	yZyLTwom9XUVAOyU90SXyAwyw2VgMfjrznoM9euhv5neidfhXAXcYwiI7epMRCg50frzYzrxjz3
	uhw1Cf4e/5gZ5nM5bpeiTpATHiM8lSDNJ9aOXUyYBiCaz2PNwr9e/bASzZmFgBKEumf5HPisHBR
	JGkxYtVjEHGuCUB3itJd/4xqawOtpzYuzUz+dXSCbW4mG6tGMy28/uoYXbLwLHTyigFxUIHWc5W
	tI4UJFau6z7cnsFM3jETtH1kbvBFmeT7vkLzwrKbd1jawxRSnQCMcTN6Hsx4y3RnrybZ7eWOFCe
	rV3166at5ZgWTBM2D4pM+ewY61oKYrYUUMmpGSEgAzp2LTaPvUgH50XEZCt5j/YGxZej3vVwCiZ
	CWxkZzjrLo8bXganJ75wHcbY=
X-Received: by 2002:a17:90b:1c91:b0:3b7:e5d3:2f29 with SMTP id 98e67ed59e1d1-3bbbb8e30d5mr6392610a91.58.1798080480534;
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
Received: from [127.0.0.1] ([2a09:bac1:76a0:450::57b:76])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb75416c47sm20908486a91.13.2026.12.23.18.47.53
        (version=TLS1_2 cipher=ECDHE-ECDSA-CHACHA20-POLY1305 bits=256/256);
        Wed, 23 Dec 2026 18:48:00 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Frank Li <Frank.li@nxp.com>,
	Xu Yang <xu.yang_2@nxp.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>
Cc: Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	imx@lists.linux.dev,
	Zhiqi Zhang <zhiqizhangg@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] perf: imx9_perf: Check ida_alloc() result
Date: Thu, 24 Dec 2026 10:47:50 +0800
Message-ID: <20261224024750.33264-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

ida_alloc() returns a negative errno on failure. ddr_perf_probe()
stores the result directly in pmu->id and keeps initializing the PMU.

If the allocation fails, the driver can create a name such as
"imx9_ddr-12" and try to register a PMU without owning an ID. Check
the allocation result before assigning pmu->id and return the error
immediately, matching the pattern used by the i.MX8 DDR PMU driver.

Fixes: 55691f99d417 ("drivers/perf: imx_ddr: Add support for NXP i.MX9 SoC DDRC PMU driver")
Cc: stable@vger.kernel.org
Reviewed-by: Xu Yang <xu.yang_2@nxp.com>
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance: I found this bug. Codex changed the code; I reviewed the patch.

Changes in v2:
- Add Cc: stable@vger.kernel.org as requested by Xu Yang.
- Add Xu Yang's Reviewed-by tag.
- No code changes.

v1: https://lore.kernel.org/all/20261222082138.2240-1-zhiqizhangg@gmail.com/

 drivers/perf/fsl_imx9_ddr_perf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/perf/fsl_imx9_ddr_perf.c b/drivers/perf/fsl_imx9_ddr_perf.c
index 739c6567cd..2fc4d35009 100644
--- a/drivers/perf/fsl_imx9_ddr_perf.c
+++ b/drivers/perf/fsl_imx9_ddr_perf.c
@@ -797,7 +797,11 @@ static int ddr_perf_probe(struct platform_device *pdev)
 
 	platform_set_drvdata(pdev, pmu);
 
-	pmu->id = ida_alloc(&ddr_ida, GFP_KERNEL);
+	ret = ida_alloc(&ddr_ida, GFP_KERNEL);
+	if (ret < 0)
+		return ret;
+
+	pmu->id = ret;
 	name = devm_kasprintf(&pdev->dev, GFP_KERNEL, DDR_PERF_DEV_NAME "%d", pmu->id);
 	if (!name) {
 		ret = -ENOMEM;

