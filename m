Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347083;
	b=pwudUBd7JhvmO4S9HvGL1h5iVGlUCVKvW6gtmBrou7+9DagZUILAApouw5JNc5Jz03g1
	 XFD0uoA1f0x751Ush+Cgl7Q9ga8S+kOa/8xPGiFxIHsJ1cD2SSgOCaI9FnGoGyXKU/qFz
	 7WeZ/K7iX2mKXjEKd7cLIz5wA7knrKOC7+lQQzPmlMf9pxJWqYv7FoFZ8OfO8aOMsLk+o
	 00DOeO3EqDTrlFvArPLb9vjH0SgIhtZsRI7lnzItOya5z6xkZSkqbJ3+PbstgoFb1xRqt
	 ulhRkVeWU17t5fTbg05IFETd/dNtshqwhSuzbj+vSDfFIMWXQuCTWv6paXOchWsPUyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347083;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZeZlN9cTxpfT6+YrgufI6CIV/UsfMQIHhFohmXuEQlM=;
	b=JKJlM63x2QsSZUGSD+WKlawqdDLt8X5MG9mEFu2DwJlzV3IUSbGnJTC6ILHVg82l/pI7
	 YEnjqHeHPAyZqLxFoNu8M4KDFo5mFZvwcHIgA58oQhK5RMphxjTHdTHxbcKOXMp1IVIFF
	 s555Ew39r5e5ouWOudZa0MgMuIEFkZsSAktpUctIFWnFXnk3mehhtnsrKnTD5jKPikfgl
	 u05Wy1dy44eI+VA8hSP4r5s2FB8LxSsKpl7HezHRAFpZFuOn/ItgXP4MHtnK3eEsRvHra
	 jANxJFS7ccLUO1uRREtdQgLIpS+XWGhN18GIRo4rJ4UZneaEMOw7nVbRMUZfVtc00rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Tz9i/ovG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A778606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tz9i/ovG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C4A1F00936;
	Tue, 15 Dec 2026 15:04:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797347083;
	bh=ZeZlN9cTxpfT6+YrgufI6CIV/UsfMQIHhFohmXuEQlM=;
	h=Subject:To:Cc:From:Date;
	b=Tz9i/ovGt5GqLtEe7FAjk1lDTriyWNBiPUAyyRJ2wbgliGv7+Tje3439/kuUW8K2l
	 YNrNKjLt9ASynUZ3Nmy9KTPhd8f3NdSLx1rtQToPrRqzK0SFJwptw4awvwbkS8cXuo
	 Jq+PMLAZI8YuWHagm09vLQe0+gXf8f7AddYlLvgA=
Subject: FAILED: patch "[PATCH] drm/msm/a6xx: Fix GMU shutdown idle check" failed to apply to 6.1-stable tree
To: jie.zhang@oss.qualcomm.com,akhilpo@oss.qualcomm.com,konrad.dybcio@oss.qualcomm.com,robin.clark@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 15:57:30 +0100
Message-ID: <2026121530-mammary-appraisal-e4fe@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 575c09d24b6b3759c4a15e6130788ac3dd7ca509
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121530-mammary-appraisal-e4fe@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 575c09d24b6b3759c4a15e6130788ac3dd7ca509 Mon Sep 17 00:00:00 2001
From: Jie Zhang <jie.zhang@oss.qualcomm.com>
Date: Sat, 24 Oct 2026 16:00:08 +0530
Subject: [PATCH] drm/msm/a6xx: Fix GMU shutdown idle check

GPUBUSYIGNAHB only indicates GPU hardware busy status and does not cover
the whole GPU subsystem. Use CXGXCPUBUSYIGNAHB instead so GMU shutdown
waits until CX/GX/CPU busy activity is cleared.

Also, increase the timeout to 100ms to match the downstream driver.

Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/762793/
Message-ID: <20261024-assorted-fixes-oct-v1-2-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

diff --git a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
index 9e02d6f939af..7e80670736a6 100644
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1461,8 +1461,8 @@ static void a6xx_gmu_shutdown(struct a6xx_gmu *gmu)
 
 	ret = gmu_poll_timeout(gmu,
 		REG_A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS, val,
-		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_GPUBUSYIGNAHB),
-		100, 10000);
+		!(val & A6XX_GPU_GMU_AO_GPU_CX_BUSY_STATUS_CXGXCPUBUSYIGNAHB),
+		100, 100000);
 
 	/*
 	 * Let the user know we failed to slumber but don't worry too
diff --git a/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml b/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
index b3082738c99d..786fd7d2f674 100644
--- a/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
+++ b/drivers/gpu/drm/msm/registers/adreno/a6xx_gmu.xml
@@ -224,6 +224,7 @@ xsi:schemaLocation="https://gitlab.freedesktop.org/freedreno/ rules-fd.xsd">
 	<reg32 offset="0x23b0b" name="GPU_GMU_AO_GMU_CGC_HYST_CNTL"/>
 	<reg32 offset="0x23b0c" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS">
 		<bitfield name = "GPUBUSYIGNAHB" pos="23" type="boolean"/>
+		<bitfield name = "CXGXCPUBUSYIGNAHB" pos="30" type="boolean"/>
 	</reg32>
 	<reg32 offset="0x23b0d" name="GPU_GMU_AO_GPU_CX_BUSY_STATUS2"/>
 	<reg32 offset="0x23b0e" name="GPU_GMU_AO_GPU_CX_BUSY_MASK"/>

