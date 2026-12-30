Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620784;
	b=P6d4TuEqIrICSlcieexa/rDUwUBNRxKzlUryP0nzFBBLRy/dSD679DGYOoAPBSqvIzS5
	 v2HjbGUfHc49UIJtkKY0LP+jsf7+TTUMXFPTCu5i126aLQD61yhmE/GGNPffnLIjuE5eP
	 5eBH2NxdnEaQ7CwY2WZc16Lij5SeseAi6xK3MIhF4gzIRDT+joctFdqNdiQiGp09A4Ixx
	 D8bvV7aFjAE6N0bKFeHwrpIj7C7ubPRmcy7hO9+xuQeqPxf4JMnDndAek92pPujfB55R7
	 JZfkHxW9ZX191TjCA6U7RAxGr/BBv9NGnwAJ3aR4WLOKZo/u+9zazNzBTQZa99BKezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620784;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=qQUbTecyUrYXV8NewXGZ2/qF3TJyz8gbdjWg9V4VEqI=;
	b=18ElgMpsR52X2AXXZCktA13Rfv5ifNOf+IeoyoxCDrNjRHAeQKTeNWM/e6QzV2d4EOQZ
	 FWJXy9pwpfezzHz1FHXLCIvk2eRyTCo3teamPsKNb/RCM+DzTAoebl78qxLXfmc4ESnYJ
	 pRowwxraTzSi9/IWmUZmjASO5g0oEbmn/3b/9flovaRaE/ossV0bGeDYbAmYkmiNnU2VR
	 /nYrq4FMYPj+1VirvMY7h0AIXI5UPl0IHkdbtaaUg9ZM1fz44h03ywGu4jqWpOuTZQGr2
	 c3uaAVXuzLcTq9yj4ZysQfDfvLVey+j13/4F8NGdh+UGArladZpWft9NlcCq96DhyBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dL0CZLRh;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF236606A31F;
	Wed, 30 Dec 2026 08:53:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF236606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=dL0CZLRh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=qQUbTecyUrYXV8NewXGZ2/qF3TJyz8gbdjWg9V4VEqI=;
	b=dL0CZLRh7J29mMldQB9SIoJ9BDYvw/dZbTNU91cglFsct4EFjXR3FuPoKfBgCO
	XWF5Eq+0E25QSogKczOfEhGLfdDCAPJ4HCf9ZYHFQwSHICdmHeOgykCeah+/Ais7
	omilcLV9RbU6D6cTCU3w/q0nkxONadueO8PdspQY61P4U=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fywfxjRrCXMmSQ--.61281S2;
	Wed, 30 Dec 2026 16:51:44 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: maarten.lankhorst@linux.intel.com
Cc: mripard@kernel.org, tzimmermann@suse.de, airlied@gmail.com,
 simona@ffwll.ch, robin.clark@oss.qualcomm.com, lumag@kernel.org,
 abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
 marijn.suijten@somainline.org, arpith99@gmail.com, hverkuil+cisco@kernel.org,
 gregkh@linuxfoundation.org, sakari.ailus@linux.intel.com, j@metarealtyinc.ca,
 i@seaslug.moe, arpit.saini@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH v4 0/1] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:51:43 +0800
Message-ID: <179862070322.11628.10402328506565040959@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3fywfxjRrCXMmSQ--.61281S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrtw15tFy8AFWUZrWkJw4Dtwb_yoWDCrb_Wr
	1vqr9rGw1ftrWkKan3Kr42vFy3Kw1j9w1Yk3yfZFWaqa4DtwsI9Fs8A3sYvF17ZrWSyas8
	ZF9Iyw1aywnYyjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUnfhL5UUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AChpWs0xiCL1gAA3M

This is v4 of the River-authored drm/msm series. The v3 1/2 patch
("drm/msm/dpu: delete timeout timer when encoder is not busy") is
withdrawn: it duplicates Jun Nie's patch posted in September 2026, and
Dmitry Baryshkov's review of that approach indicated it is not correct
and suggested always deleting the timer in
dpu_encoder_virt_atomic_disable() and removing frame_done_timeout_ms.
That fix is left to Jun Nie and Dmitry.

This v4 contains only the independent drm_atomic_helper patch. It moves
drm_mode_config_reset() under the modeset locks in
drm_atomic_helper_resume() so resume cannot race with atomic commits. The
commit message now records the Y700 s2idle resume test: the horizontal
color stripes reproduced on the 6th resume cycle without the change, and
100 plus 50 resume cycles completed without stripes with it.

The patch applies to current linux-next and passes checkpatch --strict.

River Zhou (1):
  drm/atomic-helper: hold modeset locks while resetting modes during resume
---

