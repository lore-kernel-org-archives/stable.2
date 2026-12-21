Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816182;
	b=0KDQdjtJOd2c8cpcWMEOaWjsG7b+J+RlEYRpKVFThDBya9niFOfXkldM64A5/LxWRr+r
	 FPSMCtyzRWo6OMdJ5oBHCypx9IRKYTA5cB5FcWcUrUFsEk+gUHZyYVOGFPbFmm53PjROb
	 4b6HvS1TKNp6ySbT0zNivpXwf0cr8Zm4Ao/u2L36G7ekSjZGTVISzY/Xjciu+Et1In836
	 /NtZ5zbbGtSy24IwtCulFd1Mzha1zNnGzwCUoHu7hWHO53G/QFe6xEWWG2uP572fxJnKD
	 6SgFLtOMSwBsf503EDlckAjDO4kmkwwMpVtM7Ie37r9lt2sb4V+N6OCC0lpeBS8yjKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816182;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
	b=ekl2osz1jFRkxk/0TVCBfekaos7Q3NNxTefnbUub0oeu/NkDFiuhkYfwQjAy+4shsdpT
	 VlgVv2b7qOALeA5b7PZLY4rtjyvhK1O+1cW2Pw7YAovANcau9mQkHvLGQTytonPtIU7/w
	 sQyBBJmkIYie5wLub1CFFCUDa4aLeeliKU+QCQM2BaVu5Qi/W/V0x0iF/X2gfKM1fQ4q6
	 vkm2+9zJb7gbPQGwQOGr0MTavSc5hijS5KCXgTLkM9JcOIdULr/fckVV4RBlojhSrRhsP
	 JvD486Cl4FAViNNPQj9ZSCMNqJwHPEYJH4L7w3znlp8d+G387DIDFfv5yhjBrgstBMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWj6xmO6;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6E1606A332
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:23:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6E1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jWj6xmO6
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5603e0fe3bcso41671831cf.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:23:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816181; x=1798420981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
        b=jWj6xmO6ONh0s6rusnVLnhso79AEk7AfcyXKOFB2xXdIgYZSO8XFcSszTDlaulDfiz
         KRRNg0XDo5X4QqUfJCl2DbFfcCLHA9IduCLO1g9aqbsTAWKtdmiryBKwcmgL0hRRlP4S
         rflBMr4GTzbpYdyRO8jeUCwIf+BbZ01+PPSsSulRCCnm2GuqORHp+GQ9xkD6ml61RbXn
         IOBBuzwQXJ28bX8QaHCydvA3FlMb8ljSAon4oB2BcroORfBoomG3dbCMmdcXXV1P6UpD
         kVND4t9irrQ9scwWsR19GtftfRzRSkyXbrIGDIylXnQQpny0miw0RZJRMmOj8wgxevWE
         sc2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816181; x=1798420981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cvu47+ST/CupLYY4UQ1/j+gvdvCeymYwbjqfX9GnP80=;
        b=1FOM/IuNvTHeITiJqYCiNQ/Ot3iN+OrncL9RknU3PzMRyiRrloC9AtZnHMjdx8LPW2
         GeJocVSMvPNLDesnnSwUx57P9zMOLJefyrpmL3HSIQiKrDN1kwkkRf3z2be4dMGC4hYk
         1NlFepWkoagztgQOl5cHcTSh1afBib4LkE2QY9Ci7PTWbkb1ZdLFD4qv4SHE54elbXUl
         aPT12ViX83smWR5EGSy7PB63zfVjW7t3GDZcI9Z2RI1/KSKIOYYz5LIZRMLxRxfqg7h1
         lsn+9Tn+OTo3cKGeye7hdR40ySfxD1INhxNKArdZywhLKGRl48LQWlbO2Def+gtn8vs3
         fxyw==
X-Forwarded-Encrypted: i=1; AL+hErFkuH6PFwQsWmHdsWijqyMpV4ymWn1kcLWxpVQ1tsyRvjdtv9PorCq+acOjlY3aFLZMwrcnpcI=@vger.kernel.org
X-Gm-Message-State: AB4q+uER6bWsv54QcAavtEmhMZV4UVQ9ipb2nW/oW+OZdcwR6amJWxsj
	PcUcnY1bv1fOyw+LQSaOhuN5pgdvcsEXW9o8444X6zhV3AncwPPwUbeNZMXHog==
X-Gm-Gg: AZFdTZebnTIg/BBMBHhtHjnzzKwLLYFEjQjZiwlCSsMp5AiwXPbwpZ84T1JFslshS8w
	4yihwqTT02QukvS6WFLUUIM8a8pQ0cIWLb379bnrZfQEMTB6zNkem/x6f2Hozxy0NGgAsGkpoxJ
	XOyur7n7jHRQs37+sv6l94rMCIiO45CcNxowzW1tzs0O1FlvRABRvCxcGpFVL6G2X4OC/Nyi+/P
	5T1j4lM/NLMRwHMrTg8IIIY5EKRroTo+s7aI74ilBkLBoGkygBcW492l0sATWbFIIQbCo0lcIkm
	3C5rO125BMvYZpjDRkjHBNjM3Qa54E67POATrscBpnKkC0J6IlBaFEB4CtXYwV9L4bYkGVGdnF8
	yvOm4oiR+TASRA+F76/fCS5Pghdw68Cvohpk17RwJxNOvxRVIOmAF6j0esEISwsKfJwNiqbA/7T
	m74VRLk7VEuatAs0Lj8bwb1WZZkgCmhL/OJCTnVOmTri1469trUIrMA73GPC9J4mXr6J8PSJJKE
	J1r7Q4RhP22sf3lNlk7P4v6PDJMCCOiLR41DLP79HvopwERlFGqm+GQK+XFAxgoDGn03I2XQ5sR
	2rQ5/o/vZDsVoruzVvlEZAA4J/KgXWAYkH2emePzd1Wzh92j/tibv7wLdu1sY5nQ9T+/2i0vRjq
	vwA5oosjE3Vy4e525ooD0aek02Gfdew==
X-Received: by 2002:a05:622a:874f:20b0:55e:299d:411b with SMTP id d75a77b69052e-5606a51c612mr78332791cf.43.1797816181354;
        Sun, 20 Dec 2026 17:23:01 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a6824a1sm49543991cf.23.2026.12.20.17.23.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:01 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Dmitry Osipenko <digetx@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] media: tegra-vde: Fix m2m device use-after-free on unbind
Date: Mon, 21 Dec 2026 01:22:52 +0000
Message-ID: <20261221012253.23359-1-gyf161023@gmail.com>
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

tegra_vde_v4l2_deinit() frees vde->m2m before it unregisters the device
nodes and destroys vde->wq. A decode in flight at unbind keeps running
on vde->wq, and tegra_decode_complete() then finishes the job on the
freed m2m device. The probe error path likewise frees vde->m2m while
/dev/videoN is still registered.

Unregister the device nodes first, suspend the m2m device so that no
new job is started, drain vde->wq, and only then release vde->m2m.

Found by static analysis.

Fixes: 24d5d2bafb46 ("media: staging: tegra-vde: Support V4L stateless video decoder API")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Depends on "media: tegra-vde: init m2m before registering the video device"
(https://lore.kernel.org/all/20261211152409.1718101-1-yuanfuxie@stu.pku.edu.cn/),
not yet merged.
The m2m core can still run job_work after v4l2_m2m_release(); that is a
core issue and not addressed here.
Compile-tested only.

 .../media/platform/nvidia/tegra-vde/v4l2.c    | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/drivers/media/platform/nvidia/tegra-vde/v4l2.c b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
index f74b356be..0c54e782c 100644
--- a/drivers/media/platform/nvidia/tegra-vde/v4l2.c
+++ b/drivers/media/platform/nvidia/tegra-vde/v4l2.c
@@ -978,7 +978,7 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 						 MEDIA_ENT_F_PROC_VIDEO_DECODER);
 	if (err) {
 		dev_err(dev, "failed to register media controller: %d\n", err);
-		goto release_m2m;
+		goto unreg_video_device;
 	}
 
 	v4l2_info(&vde->v4l2_dev, "v4l2 device registered as /dev/video%d\n",
@@ -986,9 +986,9 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 	return 0;
 
-release_m2m:
-	v4l2_m2m_release(vde->m2m);
+unreg_video_device:
 	video_unregister_device(&vde->vdev);
+	v4l2_m2m_release(vde->m2m);
 unreg_v4l2:
 	v4l2_device_unregister(&vde->v4l2_dev);
 unreg_media_device:
@@ -1003,14 +1003,18 @@ int tegra_vde_v4l2_init(struct tegra_vde *vde)
 
 void tegra_vde_v4l2_deinit(struct tegra_vde *vde)
 {
+	media_device_unregister(&vde->mdev);
 	v4l2_m2m_unregister_media_controller(vde->m2m);
+	video_unregister_device(&vde->vdev);
+
+	/*
+	 * Stop new jobs from being started and wait for the running one,
+	 * whose completion work uses vde->m2m, before releasing it.
+	 */
+	v4l2_m2m_suspend(vde->m2m);
+	destroy_workqueue(vde->wq);
 	v4l2_m2m_release(vde->m2m);
 
-	video_unregister_device(&vde->vdev);
 	v4l2_device_unregister(&vde->v4l2_dev);
-
-	media_device_unregister(&vde->mdev);
 	media_device_cleanup(&vde->mdev);
-
-	destroy_workqueue(vde->wq);
 }
-- 
2.34.1

