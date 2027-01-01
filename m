Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.203
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798777334;
	b=WyfW2/pWeqNCzCBSLJVOicZIyLdjGpa4d1cMNF3U4ppBuShBjK71EpTkf6Dn5Pvp2cX0
	 /fL5SxB/lQ2pfDaYLha5jY/MAuOlCGwmtSfXbt1ASgKZvkeRuvpSBPGuoFao2CYQGFrwq
	 dJwjyiy7U1uVuycu6tZV56PsZ0A/GvCxJNbTWfLWQK1g8nj/m6+NwBGZYfWMovAjK+9RG
	 8gnea/ddT26iTGvoyk/2Wf4z7BDbXGM0P9Qx7H5erv07XSf7p/bGpZqVt8YjmhwGK8Afl
	 xefSBXFsiD30v69qPCNEcQanTTLwhUWO2sfnPq0IAEQbeah7S95bFTK9IL/UVi+80gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798777334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
	b=jacJnGUV8gDXUYcBFdQmV1YTSGml1qD3jpcW+HFX12MLA/sxsnGyVMR67sNCYaDOawJb
	 SkpM+VVKpz+lVIgNNQVbE2HYRBszws9Qmx0xC5mhDju8TB7Xgn8WkfH7WSgBomq66pVdL
	 g+nJJDXF9ti+NSDMCCMbOBhe9rCc7qTupYtoBdFc253H9tF/kuWbNGD3JjFMH/VFMTikA
	 YdipYahZieLyvBQ/WjjyKTjadvkY2+7CXlHNovUJ+5A7KG8q0MbQ1HHqrR7HtRRHkvqiW
	 vICMSkdFEwEzxHQba0raE/BfvEzMZEEsB2Hn7Q2arzckyvTt2ixAEcbYbdGUGFYu5UA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D31W4Aj8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.203
Received: from mail-qk2-f11.google.com (mail-qk2-f11.google.com [74.125.230.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E982606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 04:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E982606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D31W4Aj8
Received: by mail-qk2-f11.google.com with SMTP id d75a77b69052e-560ad6b1201so69456811cf.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:22:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798777333; cv=none;
        d=google.com; s=arc-20260327;
        b=T9zwx34fGq3sbTHAFnfN+UPcbnezOSaGYptZBdEZ6Jx/MoTRlTXd1x7Gq1bsR7loYO
         zRBgtZrAluIuBGp0GexL8Tcps/Tl2ISMLAAQzFFHSa1zYqjH1yI7wBnBTE1IYx1Lkcus
         P2cuc1+mouDDLOfqa93m0oXaUaCk3hs9rbgq3JDFCz4MLaVyHeyuwpgLcPesxJet2ctm
         GY4vTi05yzYsW+tCBYbKw6MLs11W72AxoHeLczmVGWlprcT3zXerYn5O0pi8meHJw6tX
         R6GmKOefrioXIApRJWEkjjLiGU6gjE4vh/dCKxc1Sp0FBd/vk/gPWlMxfUUWdTISg3iG
         NI6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
        fh=lZRjzIjBcwNrtdk1Gox2bPW5VTWiM00r40FhRuowpWU=;
        b=BTRldQxfxZ4DjMOIYKbrvuXaDkdaqVwthXKNToNboyiCSiVi10+FQ6Zx6YP7aNVsj7
         /MhkP4+FRZreb5kaIYUFP2rskLHTEQaXLoAV9vKGYZsUBwacbMZnhck8MwU8lPibUPzi
         NTdaWaFeuhGRmtVDhtf9ZONpc0bwF67Pp5Ms9dDvVrl3E2IfaAXFdZzSb0U09oV4JtQK
         h/KQmwwNqk48vL3NwJK+8llbIlmUpyibsVlAd3pGQ8AkRD9Sp0fZOp04r+IjHfM9UAEP
         8ol7aTX8Hi5jOoBjxM1bzQOVE3VSGIMPorEOKfLk1SGss0kZ4lYjkZbOpZr3EbIQoXkM
         58jw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798777333; x=1799382133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
        b=D31W4Aj8iRW6aRKG9lJoFT22eKyQlVtMQzrHNG+iMPgxZ6ek4qWjL57/SGNoI6/hk9
         Ia1Hn7+kLLz3uxOYeVAY0CwqwiLXbwAGuNrBCT9VUld6xFeRxgYIe95Y29R/yEu8LJt7
         +migmVLULZ/eGuzFjqMXNut6ts20uGAR/MrQDlF2jFLPz43ZMC8+qepGwJ+aBKBdrJvL
         /OpIp5yOWNCYgiI55L8RIcX5WMXsJtWmsKmUEnf9VWo6itTsu2pEsNil58xiAGbHTwgV
         DbekaaaZsmVhJ33lqpUP2O/q7O7dz2aOEyHTWZOI2Qfc+algncmzU1CxV57S80u+9ngV
         rWYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798777333; x=1799382133;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JPG7ZAEQYWYUXmZ5gUHsoC9FNoAU8/kfvZxn9DZ268=;
        b=RUY/+KN/1TFTczH2aaYJ9VlANVOwnceahbtNadEpTIF3K3Eu5qh2nOwHOe2YFZZiyn
         2QoRFFgQYFBAAcahruz85tJqpgTWK/BqHWYfpMUvWlZJ8g1HrDPYcLjBNtF6XDR7pxa8
         WvIlf0F/F4T6xv6uovKbgd3tYOKDj48qV//NmsRLI0JVmNd03+Wa6KYK2vebeyriix+z
         bQR7Sor5Qn8CgRqp/bBsubxs6h3ixQ+bSGzTJ5VmiCVFpkIoyFOP/jRzLkzV5iVwqbZs
         oJro+nYWz4hJGB4Tzc6iKw4mgVTRuqp6mcShdVEwCT/HRbvcCTJfL1fr8onegkpAB/ka
         eFGA==
X-Forwarded-Encrypted: i=1; AL+hErG0OV3AlKayY+sfnEC4FkDVahhqLjM1J1X7QxxPJ+ig0AkmbAI8AaGNtai33m6aln7hfXvs2oY=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+6q7EFcxKmt/VsU6lVb9on9vs6EghMRt97JjZuvrKDFNasdZH
	cEL+f6Ft98O2xknS2Iv75ss4Hygit9yHCEk432u8V7eqU0xr7BxhKiX0m0rhxaXYlDrgn0L//68
	V+92TwbjevmDkQRgzpBGU2+aEyhm7yM0=
X-Gm-Gg: AZFdTZfn+4Bh51B2Tn5D+2jAiqykGyPDHz+fciLstiJ/KY82UyCQTe8b8UjcHve4rPg
	fHwx8fL+Hj5TmxUmKrQlC7k5SLNWV+h4FaLL110gDdERWv9/3hsyOnBkKVStsUUR3i5m3RZ5HQQ
	Vv+a5K51Rwn8/5kdYX5ieqO6birNxwARMFiZThnfZ1gRJJhutmck3NIjGQX1UIKHvikmc8jFJ8g
	/EXRpuf4nqR8IfGMQGZ1DdxTGK+NAvrWcIJJvt5L9nqIaYNqzTK6HjeNmveUj2zemp61xLbFnfg
	j3q4WOU9RFB+uyHzPywaNZlLePhTuEblGWZc5WbwuODqmA4jnnLrQVVhOr28wYP2HjYm8+4KUbp
	1NMOQjQN2z2bOXPCZ/JZWJyT//SjJ0l2uqJAvU9+yBPkejLyeGw16jeCn
X-Received: by 2002:a05:622a:9010:b0:560:8195:668 with SMTP id
 d75a77b69052e-5608f479121mr413280871cf.32.1798777333140; Thu, 31 Dec 2026
 20:22:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Xuanzhe Yu <xuanzheyu6@gmail.com>
Date: Fri, 1 Jan 2027 12:22:01 +0800
X-Gm-Features: Aa3M54qxQKZzpFaPCqlAjQ5NX3GpTNAie2K1I9rO1bFv9MXQJfvxdsqHkPQ7Lw8
Message-ID: <CAKW5h4U-OAW+Y0_NiuuLVfN6a_m0Cm_-NySOU6Jm5DXM4zHrSA@mail.gmail.com>
Subject: [PATCH v2] media: ti: vpe: fix runtime PM usage count leak in vip_probe()
To: y-abhilashchandra@ti.com, Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, dagriego@biglakesoftware.com, 
	Dale Farnsworth <dale@farnsworth.org>, Xuanzhe Yu <xuanzheyu6@gmail.com>, 
	Yige Jiang <yigejiang86@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

pm_runtime_get_sync() raises the device's usage count even when the
resume fails. On that failure vip_probe() jumps to err_runtime_disable,
which skips the pm_runtime_put_sync() under err_runtime_put, so the
usage count stays raised after the failed probe and the device can no
longer be runtime suspended if the driver is bound again later.

Use pm_runtime_resume_and_get(), which drops the usage count itself when
the resume fails.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")
Cc: stable@vger.kernel.org
Signed-off-by: Xuanzhe Yu <xuanzheyu6@gmail.com>
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---

v2: Move the AI assistance and testing details below the tearline
    and include the driver authors in Cc.
v1: https://lore.kernel.org/r/20261208051059.18446-1-yigejiang86@gmail.com

Notes:
    How this was made: the bug was found by an LLM-assisted static analysis
    tool under development; the patch and changelog were drafted with an AI
    coding assistant, and I have reviewed them.

    Testing: compile-tested on arm64 against v7.4-rc6 (292ac9b693fa) with
    W=1, no new warnings. The issue was not reproduced and the fix
    was not run on hardware, as no DRA7 hardware was available.

 drivers/media/platform/ti/vpe/vip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/platform/ti/vpe/vip.c
b/drivers/media/platform/ti/vpe/vip.c
index 9f71cf0ffa6a..a5fa27ed8cb2 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3587,7 +3587,7 @@ static int vip_probe(struct platform_device *pdev)

  pm_runtime_enable(&pdev->dev);

- ret = pm_runtime_get_sync(&pdev->dev);
+ ret = pm_runtime_resume_and_get(&pdev->dev);
  if (ret < 0)
  goto err_runtime_disable;


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
--
