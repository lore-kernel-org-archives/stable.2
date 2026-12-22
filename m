Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970818;
	b=a9Gh/xQe7E+49sFTILOeAhXCIETOnIuo7LOedqi0z+iL+fiayRL4TQK4N8YGveCm1qde
	 Xw9mWULpPmNzfsA+NyrHKjOZQX+KHXOHrazjkLjww7XKllKqDHCAIh3tVP3fNiaft0Bve
	 V0KwMZMAYoKAzvRyrLmiPiRq+JL/eOQlS4gdU1z//DdBvyMpj+RD/5QiWTGM50iyPhFb/
	 mCeU+yfMGTolnxr+5p2vK30W/M4Mhv0lJZj2njHCZeiWocKufQDi8gL0PeXNxSm4/HrQG
	 bjAWpdtz8MZtMj90lsBVohhQslkoAnhPjQXmImNYLi5aL0zhwfqXNIUzFmidtGLryag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970818;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
	b=vAcRRkQjSCJ6IujiIFSdhm8V6cf3w5Sa9kHMC2HbwT85pPsFyVOr708L0K+DYrQNWEuV
	 FnmORgU4ikHFxqNcWDcjbq6Y64JlPPd8Lq3XyzlFR+NA1yQ+2b2h0ZyJCUZegnK/jvzLG
	 YCYQ64lw5BJtHFkBH0q3U47cOylyw90qOofQDRMG2Ey1ts3v/H0BwlAizxlRUxhb6prpG
	 L7E5MYhreuqEVuJAAsHRbYjIfjWvp5NpiCcsUugX6MbyJptKIQcMZ2YJSZskbwZAVs5Jl
	 BRUjwq7nZc/XOfXkzbjXWSCWlQGhUUWzwEvZiEdq+cI/CMQFInfJJlfuGQipUjpadtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjErotIB;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1590F606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 20:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1590F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RjErotIB
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b90fc39805so11816657b3.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 12:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797970816; x=1798575616; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
        b=RjErotIBk2ApD/A6mjkp4HHpfaT9jLMBUC+FEE9ZzEC+ez9VXIl5KK5ONOTnn1mQUv
         2dNgh14yKO5MwgQ/O2C4tFyyUPb2f+pg8XbWp+4FX/ms9XcHHt9wKf8tEQ82O1Wzmuf5
         zTCq+DUk93Ti1DKe8rJw9coTAsiGrZ0uO2PgkwxqmPoBN3Bxh0OF/F0Y1qMeWjx8pzk6
         Eqvy9cNDZ2iNuf5deo82xvHkv8E/EWRYq0KPH8pi1QJxet63MYd5dVFyWa4YpL2EpDnw
         JdoW5JkyMbk6n7nz22n+aK206MsbYKJdYqSnE3u845w/rfmoXjLs3KeT9/GmEXPhLIfj
         qCJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797970816; x=1798575616;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dsbUoXT4/VZofOycNbryrPndF1/BBwjIQQmsTIJppNk=;
        b=IM7SbnMb+6WRH1DdPKZc3yNYfhbr8johY2DTwkB2wlP+g8q8SnAh4/pA0dUT5aVzNR
         PrE2PAaPD0CZAyjPY4anPZMcx5nlv/wST9PCFc0GOVdO2wJvMpDsnYOkjuge5AynDZ5U
         a4rzPLoECIffTKtNzTV8wcMoqTafO1I3pi4hPmEr5ePWPyC2ZNhQ++0bTzHv/Jttqqv8
         v2SZcJuFBir6huaQ1iQUyBUYHYYV9Uj2PCC9t8ehrPQGobCKFVWleI9LxjVsycuiDQEE
         xRiyjNkI0c0jPZU2Z+WyYGnfIVCFqkGXuZQ/ZdDagBLO5wNAUMXcDKoux7FAeUKD+Xdp
         +94Q==
X-Forwarded-Encrypted: i=1; AL+hErG/vjGWt1pPvq8wPvd+x880Aqp4uUZJlSDkTS7nBIJkIqFlObF2qfxirBWtl7czFmx59ifTDTE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEM5WeZpeYpjTnW/U4ufOr5A0PoNHgzEzto6gakF5/ZP0gQp3aJ
	Dudwov6ic+1ymDR5yJzgG6WZeKEHPpSEcNPktYe+29JSISPT6V9XY3S9
X-Gm-Gg: AZFdTZfImgoB9nH4DqgCqBVTaeincKqzqgV8hiNCIaEgCh6BGC7YBgXvBUrWeS1LrCX
	UGdemJHAB8XLjL8w74ddCin9D6+8SVTw5KciVghyEf0On8bKuChnLzIyg11u0jlj0Q30l/44SFE
	G24UzZq+PmXDUvC/OIJr7O0H7DzkxfBj3by3hQ4epAg68EuKLXDNRnXTNoS21t7eJrgW+NolEz0
	k/sJZodvRicXVmrx1NKdQHk/dBWA7vMaO+JHNVqP7wkMLWXgDMeYsOjxSMcAt4GAjXAQ0nsVuo/
	ezVXwxaRVJcVC7OoPEV4rjU2oJHSDmQMTLIqEjBsjscAGSxyf8T8S8edDh4QmL+xUhNA7gbnnxK
	ry6fIOxKBSy1CrThxzKaeYFVA6M8Kc+TA2Q9PFnmCR7h2dbkb7oxE121TSLE+deAD5v2Y9oSnaE
	RfHdDCqLpPz9/oORkBBKLcn2Xup/h+GUUu8MRjy2Rh5ZPu3bloC//1Qwk0zWXrO4T4RdPL1faUU
	gC5CO94gnRePCrrgz0ukIttO/ODUtZMh4PSXw1EVAipd552MLSw+9IuK2fR+5f0ULIN0NjBS+Mb
	y8q2x45fLtsHju/2aDYxqGLolT7/ZEoCJVYc5Gd963E+zevQW5eyW2Ng+U195ojoQt6VcC9K7v/
	sTzp+uoLbsuw7uS6PEA+8TLLb/mXS58j+uehShREUx49DGMgTu9rYo5SAp3LhSKc=
X-Received: by 2002:a05:690e:11c3:b0:67d:bbf9:11f9 with SMTP id 956f58d0204a3-6820eb5ecfcmr1223812d50.41.1797970816116;
        Tue, 22 Dec 2026 12:20:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d941910esm4545881d50.2.2026.12.22.12.20.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:20:15 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Tue, 22 Dec 2026 15:20:14 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 22 Dec 2026 15:20:12 -0500
Subject: [PATCH 1/5] drm/radeon: use the PCI bus address of BAR 0 as the
 VRAM base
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
Message-Id: <20261222-b4-radeon-fixes-v1-1-874970a1e56d@gmail.com>
References: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
In-Reply-To: <20261222-b4-radeon-fixes-v1-0-874970a1e56d@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Wu Hoi Pok <wuhoipok@gmail.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2732; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=ojKf6aVMXKXylIxvyVWWf45DB9HH1FS8DiVUItDs4S8=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLK1btfs8lzPedaiYlK4+LEp99QUpFd/0tyulbrMIbzj1
 amH1pGzOiayMIhxMViKKbLErVdkmdW2Y6nPaelfMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU325g+F/0LGUlGsbNGruRYtOdDt69OYErnK5bSsP/3mhstBoRwBPEiPDjbaPh7Z
 PnPryQx2L69vPgazbTP+ZFsjYTHBhbvr7aw07KwA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

r100_mc_init() and r300_mc_init() put VRAM in the GPU's address space
at rdev->mc.aper_base, which is pci_resource_start(), a CPU physical
address, not a PCI bus address. On parisc the two differ: the host
bridge maps 32-bit PCI memory at 0xffffffff00000000 ("F-extension"),
so on a C8000 a Radeon 9100 whose BAR 0 is at bus address 0xa0000000
gets

  radeon 0000:40:02.0: VRAM: 128M 0xFFFFFFFFA0000000 - 0xFFFFFFFFA7FFFFFF
  radeon 0000:40:02.0: GTT: 512M 0xFFFFFFFF80000000 - 0xFFFFFFFF9FFFFFFF

MC_FB_LOCATION and the CP only take the low 32 bits, which hides this
until an address is packed with other fields. r100_copy_blit() builds
its pitch/offset dwords as (pitch << 22) | (offset >> 10), so bits
22-31 of every source and destination dword are set: the pitch field
reads 0xff (16320 bytes) and bits 30-31 select macro- and micro-tiling
(RADEON_DST_TILE_BOTH). radeon test=1 fails on the first buffer with
"Incorrect GTT->VRAM copy 0", and the data comes back interleaved in
16-byte units across 256-byte rows, in both copy directions.

Use pci_bus_address() instead. aper_base remains the CPU address,
which is what the ioremap and fbdev users of it want.

Fixes: d594e46ace22 ("drm/radeon/kms: simplify memory controller setup V2")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
Tested with radeon test=1 gartsize=256 on a Radeon 7500 (R100) and a
Radeon 9100 (R200) in a C8000. The r300_mc_init() hunk is build-tested
only.
---
 drivers/gpu/drm/radeon/r100.c | 2 +-
 drivers/gpu/drm/radeon/r300.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/radeon/r100.c b/drivers/gpu/drm/radeon/r100.c
index 533215d6e9cb..7febfe689868 100644
--- a/drivers/gpu/drm/radeon/r100.c
+++ b/drivers/gpu/drm/radeon/r100.c
@@ -2864,7 +2864,7 @@ static void r100_mc_init(struct radeon_device *rdev)
 
 	r100_vram_get_type(rdev);
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);
diff --git a/drivers/gpu/drm/radeon/r300.c b/drivers/gpu/drm/radeon/r300.c
index 60a784769120..c7144f537451 100644
--- a/drivers/gpu/drm/radeon/r300.c
+++ b/drivers/gpu/drm/radeon/r300.c
@@ -488,7 +488,7 @@ void r300_mc_init(struct radeon_device *rdev)
 	default:  rdev->mc.vram_width = 128; break;
 	}
 	r100_vram_init_sizes(rdev);
-	base = rdev->mc.aper_base;
+	base = pci_bus_address(rdev->pdev, 0);
 	if (rdev->flags & RADEON_IS_IGP)
 		base = (RREG32(RADEON_NB_TOM) & 0xffff) << 16;
 	radeon_vram_location(rdev, &rdev->mc, base);

-- 
2.56.1

