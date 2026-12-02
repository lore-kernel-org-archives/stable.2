Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796238944;
	b=vMEZhZwLi3a80gRav/9gGkhqBs8Do+ZS3QBuVTYDGlv1TuOhF+lHHFeT+zuB+ulMY2d9
	 BG+EXaS9cdar3DgM4A5i9ShI8P4SJh6lQ++OSGm7Uc+eiirUeUySy3zWVUZeniI3sZGnJ
	 YZ42d5hkQu1QTJevPgk+otDddHon4GB/kWG6fLrgPC/hf1kN48/Mmvy4l/pQaf+K53Wgm
	 m6qKEhIGsgf28CWpklVIcy2UPOrocqToMrzeEdpLYviNOBbmdTv53iFTWpl0I/KfSx03c
	 zPFAYjmTR96n5sdy+KoONZXg+/Ek+9F1NhdWkK4Ly5TQ0uQNDIWxalKWKcUsL0z1sxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238944;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
	b=EmsnQt5eKdV+RAyuqSZaIK1z4fCV/WYARe2OFjSfOXz5XU6ogwDwFQq8eXtnMBwlvgAE
	 wFRFeq7eoPVooZAmKR+pmHHBu/3SF+KXGBKKrcZR0CcBvPo2bCnQRUnjZ56e2B0um+zjb
	 xIKr5NxZripFcZDSQxewZA/3SUrQNYtEaSGTHB3sQotRWPghDLIwr2qMjRifxIkPOpwiU
	 RzpgmpucJxsmNaGJXgTU9sXBkxnVAJD8WzYjVjAikCm80CcR/h5u/g5fkEVU/7ybXLuFr
	 rhEA0oQ/UaiWmlnkR65QLSoiG4APGxOmrO/DB0yiLuZCbRtti+WNGPrCWN8Dql2ichQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6V4xpkZ;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93B56606A68A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 19:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93B56606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R6V4xpkZ
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so8678315eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 11:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238943; x=1796843743; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
        b=R6V4xpkZ4fwBAKb2XJWv23prTdrF+RxWfw5dBnOp+k3anJWl89HahISO0I6ymALOSb
         +EYamcXmKP3AjfCwrGlRbs9IO9iGBBwUBvxLuQnpGbGu3cnryVaHO4q2vwzXTZrrDae/
         xJ4MUqElHGBiqyKe+PsbMxYzOP1yCettw1y5zhrYCUijpW5CZgXgfwCyEXPV8R+v3DNd
         JfX4B6VLBkZG3Sd3Rl2G0LfjRx+cN2/MClhsZA5oLQEPar+woj4+c42g9gJH2mZrDkv4
         uny8UK9OupvfvTAov6CEUYP9Jsq3yVtcUej+lyWjEphp2E/RmN9jnwFIHtuxNCYoS0iI
         BzXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238943; x=1796843743;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fplwoqaT+PMdQ99FCT3i/BX6jFfDZKqxA/L387NstCM=;
        b=oJTK8//igG6r2AlOZ6si/O15Oh9nr9wQ+ZPMTTNsBqbx/7k3U4UhG070jziI65ejZe
         aIX+Ip/RDm7oYXTr9U1ZondcHNhAxvJXSGqmnPAXz5sjiQk7SZgVUUvnsHoQMaLF7ZVE
         buzEw4y1d9r4+L2dWGuDtNVtoTipu6MhFnlhGIFxiIcO/ctlKyQgfDqmDGnjdD+oYQ4p
         9cDT1XT2WRdgN5ubfifN4J8fvngWP16G5+SRVKmcJFuwg6Cm7XA/+jbYOsb9e82UrwIe
         ZhHlnQtYBEjhyxXGcFQ61x/zJB5EIOmHAJxL0vwog0dUVZiHgDzShpUPMtqVJMkvfzR6
         DQSA==
X-Forwarded-Encrypted: i=1; AL+hErEaimVGL9p8oGzq2ISLunIELDX9eyi1rQrLL2DktUjaoas2Oi7kzbY2JvndUl5CIohiHo6UwDk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/BX9lagabY4vv6c61PIb9mV+TcIMnxGKLf19FQW5UnotCQWNRu
	h2B+eZafO5XkhuM0MgGWHxkKsHKY2NB7cRcR6xeeZp18R5vQAKKKdx8=
X-Gm-Gg: AZFdTZfLbf4lUe6R4orrJu/KBEtr3qdp+yADVPVEeTibgUn/ft6AHF92E8OZ6yO1a/Q
	lWKG/3TGLYDjI2fiJQ92rD9KARm9y6440AhtvGc0yHZoHzFsDpAML3ojXniNl3PKr7uIY8NKZK6
	p8WnDKP6+bPczXsoLnTkgdDHATz2V3vRt9WQck0X8nGqXBq8y04DX4pXnpKxGMP+j60pvVvhwPz
	Biarg3TL8ohpJFg4cbSlQUCdVK190q8BuHPBIfDpnydn5wcjJ41BCGK/2LofW01RNImBYqjvq7J
	DOeLWRf7x2X5Ru+LmYjdDR57yeKM4P6Tzp7pG6VOV12xoNmjXWPOL/9zjdbpjb6MHgO5wObvhC0
	JlmLv0niYgHuGUXZcIZcXJ1Z3oxUJoXK0BGqO6KNhWtfQSMqu/En4zcYZjL/Q32PF1mQ9vmqN4A
	ySw3U9HWqe5SriRew2+1akimSmTwScp6oW74vPws1+XE3Q7RH+y2KwuJdrXjmsDtXYtsqhCpX6Q
	NQgKjeJaklChw0cgxM31EyjJaO4LIztNbm8CsZLTjocYmZJ64GAfKhRzBuWVSkGCicqXqyiVuAK
	HP2W+/VGc3GU7CzxNNaXtcj6+7YxheJQ4axrdtr235Rf2sPXgbdb3gHPekXvxw5/dg85
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr39569718eec.33.1796238942422;
        Wed, 02 Dec 2026 11:15:42 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f013:a857:4ef9:f8ab])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm43986270eec.12.2026.12.02.11.15.39
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 11:15:42 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Sam Ravnborg <sam@ravnborg.org>,
	Tomi Valkeinen <tomi.valkeinen@ti.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/panel: panel-dsi-cm: Fix double put of external backlight
Date: Thu,  3 Dec 2026 03:15:33 +0800
Message-ID: <20261202230210.3dd14d92d006.panel-dsi-cm@gmail.com>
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

dsicm_probe_of() obtains the external backlight with
devm_of_find_backlight(). The returned reference is released by
devm_backlight_release() when the panel driver detaches.

The probe error path and dsicm_remove() still call put_device() on
the external backlight as well. These calls survived the conversion
from of_find_backlight_by_node() and cause the same reference to be
dropped twice. This can free the backlight while its provider still
uses it, including during backlight_device_unregister().

Remove both explicit puts and leave the release to devres.

Fixes: 1efa9eff7b94 ("drm/omap: display: use devm_of_find_backlight")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Based on drm-misc-fixes-2026-11-27.
Compile-tested on next-20261104: arm64, GCC 14.2.0, W=1;
baseline and patched panel-dsi-cm.o built without warnings.
The driver source and code diff are unchanged from that build.
No hardware or runtime test was performed.

 drivers/gpu/drm/panel/panel-dsi-cm.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/gpu/drm/panel/panel-dsi-cm.c b/drivers/gpu/drm/panel/panel-dsi-cm.c
index ae6e9ffc46cb49ddb53981815ad248953bb37fbb..499ee6a43d8eaa68358d6a9a59745e5b893f7240 100644
--- a/drivers/gpu/drm/panel/panel-dsi-cm.c
+++ b/drivers/gpu/drm/panel/panel-dsi-cm.c
@@ -571,9 +571,6 @@ err_dsi_attach:
 	drm_panel_remove(&ddata->panel);
 	sysfs_remove_group(&dsi->dev.kobj, &dsicm_attr_group);
 err_bl:
-	if (ddata->extbldev)
-		put_device(&ddata->extbldev->dev);
-
 	return r;
 }
 
@@ -588,9 +585,6 @@ static void dsicm_remove(struct mipi_dsi_device *dsi)
 	drm_panel_remove(&ddata->panel);
 
 	sysfs_remove_group(&dsi->dev.kobj, &dsicm_attr_group);
-
-	if (ddata->extbldev)
-		put_device(&ddata->extbldev->dev);
 }
 
 static const struct dsic_panel_data taal_data = {

base-commit: bf57105b00e32d37b666c029c8c6b8708391da20
