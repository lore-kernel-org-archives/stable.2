Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970846;
	b=nAO7KYmdoKDRXnoWh5HrSfEptzyarPZq0fVHXatpJKPaIxr0QFPtpQFpxEXH9Azx5F3+
	 g9dyXh3ojMdCNy4F8424AWBKoSUI/T9X1XzRKzhOTkyRf+4WEE5Eftj8y6wa6A60d6QY4
	 U8fo+E4PBHm01YYwSGAtQMXMAUNuvIxs5UT7d5WSr7R7gLzccra9PzCxNjyPNfqV3C8e4
	 HR61xa20jjaFk8JF5QLEU/ox/hsko5lc6AHxvFlHuk/uWoL9mc6O0A1sIxD+8pUXRgxnO
	 TTzgTkd13mbDCgXp0rlA/in2hXoFNio7ObUGZlMhDjN/fBU6kjpiQdRWKcL2aggn+Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
	b=FvyBcpLPdhnIHeRYOamZ5eAG93JmoRenZp9ZFWUN8scNhBqqpgkf94IQ/Z/EXnJqtSeu
	 mYirUZWLYhXi7UTC1LVDcgX/RWqEJidgx1bgmgiFaFGB4JEo1QliIJdCRAcY2bVcnvs2S
	 KuvgsfaCrv5s3MNWgXLTqtc1xcR0qQmAE5qwWp3Dw8l5S15KK3hWlXIfoAhCpPp799vDm
	 6ZH2O1YuOOWYr2R79L8EPL8zRkvY9XGg7kYuUgkZnSb8gyGv3iPNkraxbf6PHne3HeOlC
	 e35PD+H4W8OyDL8dXj1MYPtHhLqUI1uZkM1aR9QJVhot7SC9rb2+VND+t0Hm3h9Fqtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmaVfMR8;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C275F606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C275F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmaVfMR8
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681d866374cso1514647d50.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970845; x=1798575645; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
        b=FmaVfMR8YpiXS6MtWW8kyciJDxfVSU6It1+rPAmX98ARFEDlrRwI4VpNmLLatLR5KU
         QB4o0mB9TxcHlaHVNl9NxgIp2ErpdweVcEP9GqN86JjLj/XLwR5KlFcaP4fmMqkiZFXr
         RmD9/494xuHlifi0tZ2xLTU62tqTOj9S32YXExba5kH9pQqBQOHy4ovfr/thlJwFGWKi
         aftVd8QfVCjfL7UfZ6wmGiUH7dbfiNW3fEt8LLibV3kJuXgY4FQheNGe5Ydf/3dyHgLS
         785dsV/znq2j/2mMB7IfRqzJCmwzN/ZGslRvKzKExXpO/pMXNwC3SOqGiRYj59HnznZo
         rspg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970845; x=1798575645;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0f1hWnKiVcDs+SFNSOfklFOHI1OHcBktXK199Pys61k=;
        b=oUJTDxGwQ9+AqmgbRFAHzw4hs6SU3/VRgmTBoAhMQQgwBoOSB3YcaGpO45x0Lcvgw1
         3fimURlzqtgoP2BZT1ZFRnh5KKNdO161AzrWLCcFJk8QDEBPRmohhG/kxk7JXCoiVC+t
         bfBoDnK4BbVwc/XsNgeLYp4280zSFigrV5XjiWpoRgFdHXJphgVqe7S/JmypLs8ulSET
         xI5vlFTdwJB9ssvRLv1Mw9F4IdTmB1uQSDu85dGmlV8xJtXfjS6Oc7hXXx4HDpHsc/Aj
         rHn2nKkyFi33UoM5+0HRQU32Iyd/E9lTeM6lSI4TVDzojpSSoC3wRbbFQqnHr8hOFDSw
         toaA==
X-Forwarded-Encrypted: i=1; AL+hErFMtMF0P1wZTfXuLiIUsg12PJNqNs22YSP33tfpVbj0LsOWmfubXOJ4QRw/Lo2P/PDqADqOajY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG0B4zhEbMpmG/ZM3UFpETpJDpvvNi3ApsVGbW9qYV26osHoeBx
	is7Gdp05NQrGZXagpC4Db9FQRpSCTTGh2sO9W0D8PbF/zCqDBfy15hoOfvXuNsLk
X-Gm-Gg: AZFdTZdiQijr56H8dfG6QiA6zYsVSbentbLnASn5KwUbfHPzVzvN7sNYAIuy5hV1ZZg
	7uWyIScqRuZdPW/atNrRfX6qiYHNXhs0zPrs5vdJqkrSc0VXhm0/rPpAt6XcPG5/9s/n7nNP0Z1
	uJxhtzSaUUYTjgayKgKxeBsOje6AGgXOTTBrPqA+F6NWzpDx04xQDRySl8X6obhOjCdIxSG2OFG
	O1rUG7uuOgZt9Np4oPazwon7BSNR/SUPcGsRYd0OXrS5xz/sDUYjiojFRmp+kMVaGtS50zrHSN4
	Lms9WPFtFH3XvqDcQRjc7iJHaGGlk06PGE/NPiUTHa8/pJ94iv3IE55cCMQZkW+ParidO3WcLrd
	BYXRoSAxDQTmDtfrIKVR9Jn8bL7Bo1W289JZul1kTfxLYeKqhCQpoDv23EngNvOeeN+hmer5jv2
	KHum7/kJJasNstdjAZT64WgZmDJ0CGId/+8U1lgowP5rB7jA5y244yGKVNMdd9FqKXCOL9fM3IJ
	ivFhfOhr6EsaZWsKRoFz9WKagaGYkiSJETzodd3ngA/Lj1Zz1Hufqmrnb6zz1nGydmdQUxvTDJ4
	13f7iVrG9fnYBK/MFkfBfV4aUHK2M+iiOKLjqNWQF468RoJ5wWgMytKffGsUMcAjzHqNYxcMCoD
	DXsdjhTb9Y7Z0cv9FrCBtYP0X/vfzjYROjt2Q1RRgxVBHlaFo/BS86naZ1792ji0=
X-Received: by 2002:a05:690e:e01:b0:679:a5fc:2f35 with SMTP id 956f58d0204a3-68208ae106emr1332940d50.19.1797970844868;
        Tue, 22 Dec 2026 12:20:44 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d941910esm4546447d50.2.2026.12.22.12.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:44 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:43 -0500
From: Matt Turner <mattst88@gmail.com>
Subject: [PATCH 0/6] drm/radeon: make GPU reset recover on r6xx/r7xx
Date: Tue, 22 Dec 2026 15:20:41 -0500
Message-Id: <20261222-b4-radeon-reset-v1-0-7ad648958880@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MQQqFMAxF0a1IxgbaIApuRRzU31fNpEoqIoh7t
 /zhGdz7UIEpCo3NQ4ZLi+65wrcN/baQV7DGahInvRdxvHRsIWLPbCg4OUrvhgQJKXmq1WFIev+
 P0/y+H77PuJphAAAA
X-Change-ID: 20261220-b4-radeon-reset-d2607fe2aff1
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2428; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=/0PiZEXusWV1IYgPeQwM1jr9T7YPP929VLdvud5iFUI=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1bs96O8+TcWebqE/U0i/H1YM599jurPtSw1mlZbjy/
 bNNwtaPOyayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU20ozMiw+/YR1vfbGq9Kcc+W9H2zXERddquPns5vc65Z00J1GkrXMTLcPla9bHv
 VmmerihXXlZ+6JaM81XXyPueKkkMbfs5/eTWMHQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

When piglit hung the RV730 in my HP C8000 (PA-RISC), radeon did not
recover. Some hangs blocked every CS ioctl forever, and some took the
machine down with an HPMC. When the reset did run, it could leave
command submission failing, textures corrupted or the UVD ring dead.

With this series, a piglit run in which 11 tests locked up the GPU
recovered each time and ran to the end. I also hung the CP on purpose,
including with the IB pool full. The GFX, DMA and UVD IB tests passed
after the resets.

Patch 2 needs the drm_suballoc function that patch 1 adds. Could one of
the drm-misc maintainers ack patch 1, so that the series can go through
the AMD tree? Both are tagged for stable 7.1+. Older kernels don't have
drm_suballoc_insert() and would need a separate backport.

I only have the RV730 to test on, an AGP card running with
radeon.agpmode=-1. Patch 3 changes the reset path for every radeon and
patch 4 for all of r600-r700, so tests on other cards are welcome.

I used Claude to write these patches.

Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Matt Turner (6):
      drm/suballoc: add drm_suballoc_insert_timeout()
      drm/radeon: reset the GPU when a lockup blocks suballocation
      drm/radeon: retry a GPU reset whose IB test fails after replaying the rings
      drm/radeon: always soft reset GFX when resetting an r600-r700 GPU
      drm/radeon: keep the rv770 GART enabled during a GPU reset
      drm/radeon: don't soft reset the r7xx RLC when stopping it for a GPU reset

 drivers/gpu/drm/drm_suballoc.c            | 57 ++++++++++++++++++++++++-------
 drivers/gpu/drm/radeon/r600.c             | 14 ++++++--
 drivers/gpu/drm/radeon/radeon.h           |  3 ++
 drivers/gpu/drm/radeon/radeon_device.c    | 43 +++++++++++++++++------
 drivers/gpu/drm/radeon/radeon_gart.c      | 34 ++++++++++++------
 drivers/gpu/drm/radeon/radeon_ib.c        |  2 +-
 drivers/gpu/drm/radeon/radeon_object.h    |  3 +-
 drivers/gpu/drm/radeon/radeon_sa.c        | 31 ++++++++++++++---
 drivers/gpu/drm/radeon/radeon_semaphore.c |  2 +-
 drivers/gpu/drm/radeon/rv770.c            | 26 +++++++++++---
 include/drm/drm_suballoc.h                |  4 +++
 11 files changed, 171 insertions(+), 48 deletions(-)
---
base-commit: 1fe77ae4352dad3841cca7eba06b14d7e08d4147
change-id: 20261220-b4-radeon-reset-d2607fe2aff1

Best regards,
-- 
Matt Turner <mattst88@gmail.com>

