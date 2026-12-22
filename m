Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976539;
	b=b08CiYE/ZSmuGRiZumWJXzIGw3r4E0da3LGhhtsC4qB5gSBCrOO5Ch9yyGkcPy0XCnlI
	 IjkAXU0MLnDy0G1Wtcsiw22wReqTFAaOglXbyfx1TH/LejS+w2vig3+V1Yp+I6j9qj7Xa
	 FCvXBvSLy1Grahhw2Lx2PKN9htBHGneg2Cwa0Jc59p1Fpso93bdn3z3nwBuMrYIZWasAt
	 pC3i4n3NZwllzZ+aEITLJ4dlekozT8iqgfOytPaA2vZZrBD7g6Z7CBrOHXZ/pjnJd4YV8
	 NlA2474nlJ4y35eC99LxnpbFpAnEWnsVT1JtH0PUoRcaOgA6Cpv2n6TXe//0/vYcwFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
	b=EWZFsviAg653ecvpPpYMy1NWuw45ynPw+/ls9KG7LQWmt4uSt1vMO8UzgCbxfLdTODLZ
	 ZRwYOa1UkTNgn5cMJJ8vcgw971EdwqQmPbILtzPSHRLvyAdsSoEq0/eYwSOFY/gqmn3A9
	 UhWiaHdgu4fY7dMaj2ydTT+TEtCMGyFAuVO8ZINUMDRj8dvl2TAlzaR+RQ2gD8ExXfWc5
	 IH1flrMis5kHIr1h8ezoaE1ojtbcqv6T1lhME1zTST0joyD+rYQBhqb29X+orseZeD5id
	 s6M7bFeUbgTVT1UjQcmyI0UHnOL1VatHNdDVVYc5FtaPFJ6WecA6OuTDM76l7xPI3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGWqYr5n;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B28FD606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 21:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B28FD606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VGWqYr5n
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4efa36da9ccso759751f8f.0
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797976537; x=1798581337; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
        b=VGWqYr5nzr2ogNSuNxBPztowiTPFPPF8nCSbc87GleKCm6v6bx4QwY6cWwLxanM3ow
         VkK2aKugQq0NTyuTu+XVfa1rl75dCD0UIr5iuch3PFcgoSlSgFQr6EsS1K7MQB818mar
         GurH/HTZU1kJGlk5xdZlNRWyX6kDpAFCAQ4S6ijD/MtSC6yhPAGASg77xQn63Hfg3Pey
         kcv1jWHvWvo/WsnW6SQC+dMhoogXtG++O1HTRTP63H5CiBxrbIW2SNDvr6SyyM3qaK4a
         CF4SIULjRFJdFTagjxw4J+tAm/nf7eK/V/Olop1qG6ZlubRifWGHRsSTtWSnV1fIWWlk
         EBJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976537; x=1798581337;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tkvFewcXZxfhqoLO3PjtplPtR4j0nSx0LppTVLNCQp4=;
        b=hDwqrCVJgPDYAvSu972RAqdYhpJMtrYIn0UWNoUtvZuPEsOCxfquGUdx0WHgs03rky
         jjYB/tIRYTxXV+w/ymERyYh3OQX7JzdkU/97NPMAzJSCPAIw4NvJYKT5W7FKS0M4V734
         4Yb3WB3riTj12QcQHS6szllcgD11SbJY9VlPx8XexquYDd6ZGk8LR1iDhcUmO46ptSQT
         sZJH3BbzBiTfb2XNUh0rm28BiMChwNOayoVA/Tu2gKqRUBQBwH7A8m+qHdXwsuwd3exH
         WRrcdQUPDxkJC3PxxUugZXpd64iHcxHMjwmTHtAS16HL9coTn31NkwUPvhh5g20YyQzJ
         aKJg==
X-Forwarded-Encrypted: i=1; AL+hErEwFIKNEtEDa643MYHzF4qtEAPML7jn/mXrwdzVNGI3ph5JvHY94OzigIGuSoVDn2nmQSLN4XE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG391zpBGhPZI7BqSU9LmyYMyRPS2cVwmS8avvrawGzVnyAYGEG
	8rSN6VTjs0oeGD7Oz2iaqO+ZSz0E9jpPg3tHnWfBYT3WzgFpMk4Q8ko=
X-Gm-Gg: AZFdTZfCKrquh1SPrHeifug2x2oRb5HRMkVmY/KIGbmQuXAnCvE5YBvpgQ1AkDHdjv3
	PllAVGtKB/vJ27oVAnQwcOCgftCpinmqPiS9YoeKNFPCh1W89u92RzMhTjmsCxLyhxat6STfnsk
	SSB2952QvtBjuM6OZrPMydgiQkuCjc9EIanLdI23ifGsExNoUrp+thq79dyvB2lB/ASIOvd5oSq
	wRAVrdMET3j8JJt1IexXEbaNHbcenQh7s/m6oVK5HN+1pyBJRJkr3Djdp09LVSDzeWdf3ixcKa1
	wdUN4C1p9fachZKN0f9OoCUsd7/omwBVXtJRmLi8ya4sbdYAohDZaqpF2wJEhmvD7CQkslLuVD8
	ggQ3WCEz9hyAqTHZR0qOMKte+lgEcvsZrFBknJa70Hsi/BrKzspCCCLg/JhMpP2/w63xG44rZUo
	QKOuYhu1Etv1qtqvUy+/QH6o6tlGx3xGmtqZgN5KvR4TsO8TI1QbykxmU3bN89hNezUz4YIr/aR
	hoSqi3CNFfaTVjdY6lZU88qO2GnRZwXhnurOUBYNHLLjm8qV0oRjNi4ZM6mVIQOmANPvCW5d5JI
	tiPiacPAZwt9sy9nAHGYH9lvjkQmH/zXuGEhKyRysx8wcSpF4taAapL+VW1XnkVD2kxAhoaFvxO
	ieFms7umuqVk67bsQ/CYzF6XOQkpox7va48exnATyn3bbZwjhnO5jD22D1CLb8gaC9PiQz33d9s
	ZQ6crn9ptibaF3zy5GBg6PL1OkA96j+vs=
X-Received: by 2002:a05:6000:2003:b0:4e8:cea6:2451 with SMTP id ffacd0b85a97d-4f00dbfd842mr6776464f8f.18.1797976536979;
        Tue, 22 Dec 2026 13:55:36 -0800 (PST)
Received: from sulf.tail786eaf.ts.net ([2a02:2455:84a1:4000:beb0:f7f8:dfbd:609e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm5189479f8f.55.2026.12.22.13.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:36 -0800 (PST)
From: Daniel Betz <dnlbtz@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Mario Limonciello <mario.limonciello@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lukas Wunner <lukas@wunner.de>,
	Theo Andersen Carton <andersen.theo@gmail.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/amdgpu: skip the suspend state guard for a switcheroo-parked GPU
Date: Tue, 22 Dec 2026 22:55:29 +0100
Message-ID: <20261222215532.1231420-1-dnlbtz@gmail.com>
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

amdgpu_pmops_suspend() refuses a suspend into another state than the
previous one. Since commit e6d737e50a16 ("drm/amd: Apply the suspend
state guard to dGPUs") it does so for every dGPU, also for one that
vga_switcheroo has powered off. On a MacBookPro14,3, with the Radeon Pro
560 switched off through apple-gmux and the panel on the Intel GPU, S3
fails after an s2idle in the same boot:

  amdgpu 0000:01:00.0: [drm] *ERROR* Unsupported suspend state 3
  amdgpu 0000:01:00.0: PM: pci_pm_suspend(): amdgpu_pmops_suspend [amdgpu] returns -22
  PM: Some devices failed to suspend, or early wake event detected

The guard is for a GPU whose S3 attempt failed: it does not come back
from an s2idle that follows. A parked GPU is neither suspended nor
resumed: amdgpu_device_prepare(), amdgpu_device_suspend() and
amdgpu_device_resume() return early on DRM_SWITCH_POWER_OFF, and so does
amdgpu_pmops_suspend_noirq() since commit eadb85cca111 ("drm/amdgpu:
skip the noirq suspend reset for a switcheroo-parked GPU").

Return early in amdgpu_pmops_suspend() too, before the guard. in_s0ix
and in_s3 stay clear, so amdgpu_pmops_resume() returns early as well.
last_suspend_state keeps its value: a GPU that is switched on again is
still guarded by the state it was last suspended for.

Tested on the MacBookPro14,3 with CachyOS's 7.4.0 and the Radeon
switched off: s2idle, S3, s2idle and S3 in one boot, all suspended and
resumed. Without the change the S3 after the first s2idle failed as
above.

Fixes: e6d737e50a16 ("drm/amd: Apply the suspend state guard to dGPUs")
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Betz <dnlbtz@gmail.com>
---
amdgpu_pmops_freeze() has the same gap: with the GPU switched off, its
reset fails with -EINVAL and the hibernation is aborted (seen on 7.3).
That is not part of this patch, I have not tested a fix for it yet.

 drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
index d671471fb..30d253caa 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_drv.c
@@ -2665,6 +2665,13 @@ static int amdgpu_pmops_suspend(struct device *dev)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct amdgpu_device *adev = drm_to_adev(drm_dev);
 
+	/*
+	 * A GPU parked by vga_switcheroo is not suspended at all, so the
+	 * state guard below must not refuse the system suspend for it.
+	 */
+	if (drm_dev->switch_power_state == DRM_SWITCH_POWER_OFF)
+		return 0;
+
 #if IS_ENABLED(CONFIG_SUSPEND)
 	/*
 	 * Don't allow going deep first time followed by s2idle the next time.

base-commit: e7b61e848adbfe70a19a9505852d853cd9c8ffde
