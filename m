Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238962;
	b=1v4zK5YRSRVCoh+UcL91uNcFEqWmk70eqoGQzElyDmG8xBHCH0gr10/AdF8WOylov8JV
	 5aU2ISIRkH1VRlQg5HFWJzl0CK9ZILh2FHCBRKV/3h1dKNaJyC2k6xfF9qspq/iQ0/q1j
	 iWRqjvHJfZOzBlQEbSGZEtLdAv47oVnS3viX+T1GG/rltzu5PPe/M10v0JrvMDE+4gSR4
	 cSQk1mqDSBnFVwlLfisqa2N2XYcP/IEaKm8usZo7HlFjOuikCh2GGn6sReQNNXLODd5mh
	 aStuGuMuyb70HK8LSs8Da7afOyjAHFAomOiFeX/uMOmVsBhv8bqfQHV7P8GdrkdKQuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
	b=wQq7zX84WuaswfTD6+w9ESlXWYS7bNuPEFGZ8HWCm5+sTdoQqhvOgL4IgfGVjZPB3Szm
	 V4p/OPmnWdLaESb+7ODRKvQLyrK1J+vu/1xTEBiRhlhx/1iWtCSvwmd7o4x3lg4RFK+iV
	 tklaMgleqNDWK+zFsGD40WN0BOcK6ciuo3jCVb46h3KgTabW1vvzDl7yGWv8YP9zWwOJi
	 cKxY0l5teYxwDN6KGvkANSmzQ4vou9dUCRiTXZnc0jMCkfT5RHiZrs5fRfhCwuN5dlapB
	 2EOuCwYFRgd1zVqgYtBrDoq/H8MFEknWLdQogXhgMRDEyHQB4sRIxDStiqY4rAcJDvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGrvMjn;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05571606A333
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:16:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05571606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwGrvMjn
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b59bcb3301so104032a91.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:16:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238961; x=1796843761; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
        b=nwGrvMjnjhqw5d9OsbndPjixo5dobNcgMC4cDskfWxRmiYakhbRo7bmvq8a4I9mxQe
         qI8dRLOZTLWZ235v5xbSLezjNrP6cDIqQo3R+qunha99QLpO2hh37bUtJc8I/4dTP2ZI
         jz4Im8R52SLsqpInhtzbBLgiQ+5r9HheFZ1wugna+qj6C5nDrJfZemP8ageW3RfUETtT
         E9YZdZO18FgP3TpXlSPS6I3vvh+tp7Yi9UPfjD4YeGnEePLE0GRsodm0aWa3aA6G/9cN
         mWV2/PjSvF6xc6dcD6i0k6UENzq5MSCoyIiC9rZ97vukxmBBO3ibOYUUBCuHQzGJfswx
         BS8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238961; x=1796843761;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KYRZFmFhSwTJP1LTEE6lbn/eZBNTHILT6+Vd37e/Z4=;
        b=c8FMYS00g+7An1MRBX74NUet6yizFonlGVjvRfa4USDSyFmuB3VtKyJU7nPgdNMtbV
         lppOIuxWvxQY7zUwe6QvzrNTf3yMHySsBe1e7bO6ugluEtFyIcpfcPBpSgf29xUonJga
         vw7XrAXQagI9YdF4+4FhFMQoOzse0SXb9KqIPCJyfxYp9UTf4ETQIj86Vo8BHPP4Ls1h
         6Dn0E8uKVwcquGayy130LLfl6+ASwthU6Cm3j7xHgXt9DZqug2+MrqBvsDs8+Qng+eoh
         0o3cp81wnsJzyxIF1lh5nMDlstuzP42yo4cdcsV3AZ8CmKToUAd4uCfHstAZ21JsGNoI
         idEw==
X-Forwarded-Encrypted: i=1; AL+hErEURfzjgwzjMoE7+xP6Lr8C7W1o2fn3ph3Tp0hQkWHZ2JJJRTnPbGYcoA37Uiv0Tr2d2RqR51o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+11S8fO5KmNZSlmfTBp32xZnbZu2Flw1yEVzFH49sDVtqQRXmV
	qA5iTaeHnJ20Wz6HOo5bdv7fOfG50fBPHj09mEi+ZK+JwHpZ2ghh78w=
X-Gm-Gg: AZFdTZfUC9SmJjPT99BHB3CGBcLehOxOrxIhZksLho1jkGrOOWOK/r2YTvMZAcA95tB
	5GA/vssS+c9tQxmFHgWjwukoDuVIzJWpq1HWeQmfJVHDn7lAu27mz3DTPEjHB7QaF8ztFlOX9Fj
	GP34iTq/0cJZHeCJSoj4PpzMtI8CpvuyrALVpN1kcb98QjGe5D/DUpMcpua1O3UcPv8X9UTbf5M
	rS6O44dd7vtE1HyPLRA6M6zuDJ+hHoYVeh7eg1p0Ue+Isneukwitku2YhZIixlC6XGwTKOSGC+h
	3/mMrkVpDcXi6N5VfnQvDbbFknThN0FWu2eV5HUyMZj8ri6hXl7Ds+eUu9RB7KmPd4yEUaeC7p0
	n8C+oCVIl2iHIDzQSea4ECmk0jQsLWlZ1brwR8hL/zwXosgewNh/Hul9dCtPY1pD8z/WVahDVXL
	vLWX7n/BkDE4ZpHoriCitSrNQOylNAO/YEHyLRsqyIcDUHW3aIzbUXk2D6jmKJJA+76iUHfylk1
	ZGbD1m1Mjm+Qxv3hhpMiIesNCZWD0SohmOB5cZ7VmteVM14sttmEztFbTo=
X-Received: by 2002:a17:90b:5887:b0:3ae:3e9b:5265 with SMTP id 98e67ed59e1d1-3b41c93c24emr26877500a91.26.1796238961284;
        Wed, 02 Dec 2026 11:16:01 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d06sm496084a91.3.2026.12.02.11.15.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:16:00 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Paul Cercueil <paul@crapouillou.net>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sam Ravnborg <sam@ravnborg.org>,
	linux-mips@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/ingenic: Unbind directly when the IPU port is missing
Date: Thu,  3 Dec 2026 03:15:55 +0800
Message-ID: <20261202233911.cc464592b027.ingenic-drm@gmail.com>
X-Mailer: git-send-email 2.50.1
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

With CONFIG_DRM_INGENIC_IPU enabled but no IPU at port 8,
ingenic_drm_probe() calls ingenic_drm_bind() directly. The remove
callback chooses its cleanup using only the Kconfig symbol and calls
component_master_del(). No aggregate device was registered, so this
does not call ingenic_drm_unbind().

The clock notifier and DRM device remain registered while devres
releases the register mapping, clocks and DRM device reference. The
notifier can subsequently refer to freed driver data.

Tear down any aggregate device first. Its unbind callback clears the
driver data, as do failed bind attempts. If driver data remains after
component_master_del(), this was a successful direct bind and needs
to be unbound explicitly. This also handles an aggregate device whose
components have not bound or have already been removed.

Fixes: 3b5b005ef7d9 ("drm/ingenic: Fix driver not probing when IPU port is missing")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched objects built without warnings.
Both CONFIG_DRM_INGENIC_IPU=y and =n were checked.
The code changes are the same as in that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/ingenic/ingenic-drm-drv.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
index 625ec76cf04d8798d1946249bb3d1305817ff29e..cf7b0f914fc37bf7648d4d35c856911ab3c2e30c 100644
--- a/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
+++ b/drivers/gpu/drm/ingenic/ingenic-drm-drv.c
@@ -1480,10 +1480,12 @@ static void ingenic_drm_remove(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 
-	if (!IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
-		ingenic_drm_unbind(dev);
-	else
+	if (IS_ENABLED(CONFIG_DRM_INGENIC_IPU))
 		component_master_del(dev, &ingenic_master_ops);
+
+	/* A direct bind is not torn down by the component framework. */
+	if (dev_get_drvdata(dev))
+		ingenic_drm_unbind(dev);
 }
 
 static void ingenic_drm_shutdown(struct platform_device *pdev)

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
