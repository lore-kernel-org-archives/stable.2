Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798620785;
	b=QE7v4IjPbXV1zQzQ1f0ltu+uz1Kdv9uzPBKng8aNgkAb+Ksfpae2A5RB9bLoBA3j+2RP
	 2hqz3cxeDJOAmuTXZrSoe+Xnm0fVUG/DALnaZ/E9hHVuba7+xDmgm4cz3qGjpHhMGjYDL
	 LKesbNZBxgbZ+6A2plue/BQtMChQeXJDgWVCBQF/27xyd34UETgo3MFL8vaE+cl7C0i/J
	 LtxKB/gIh+hRnIR2ZXgU/451dCCshDIkAypPBE3LNkv6tgY8eo0FIPzvl1h+9cEuwqOEP
	 OnOYEHLCkWBojE3qjbliuGr5rCfH6J/ASCgU7dFzVvZX4JRWS+VRJ5/xlD5dwrPRyIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798620785;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MWvwMAgD+L7Teip8XofTt39NIToxGn+cn7qcw7/x2Ek=;
	b=lTU1+liI7gWEVaZz+wqXPWezEA6iulbuaP31CuAXPm0aV3PORxFihq0dEgjFhQtzaGhP
	 32HPl/C0mFXKrFhmP880WryfzabqNxt+A2BV5nqLCdVC+6A4/BlWHFNs45Z+h5YI6Hz9u
	 i2YCoNE+UkgYK0BNiRSHXWvGnMlC4o8UhrUc/vfbdel0fbYAjJOIZD2qvY4HqBQDT5f9N
	 NtOWgGMf3bGOy+JngZKu5By9cM9i9cfT8kPXySgh3J3ZnbUfhWzYLICmZ0VstDKVfTSAG
	 bk5iA5+dHJhmfqIGzqVeF1+6SPKM7rlAtkttOv66Dx0BSEANNoB3FnHCgBxqafdsEmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PivVVPtt;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 402AD606A682;
	Wed, 30 Dec 2026 08:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 402AD606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=PivVVPtt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=MWvwMAgD+L7Teip8XofTt39NIToxGn+cn7qcw7/x2Ek=;
	b=PivVVPttv6+gUf+xyXeZ0xOOG98VveC1z8Uy4HnlJcXyoqFNWx1J46g7qzIgYo
	0oEwDxW2Ged1DCRghRuEOVjbHrCCCuJ5nqfhuX77TAKw7iOs2Cn6YUbZ0o4PJoF0
	UKPp0uddQSrG03fNsZkOzgX9J1o2Nm9Mcrqi4myog2lz8=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3fywfxjRrCXMmSQ--.61281S3;
	Wed, 30 Dec 2026 16:51:45 +0800 (CST)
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
Subject: [PATCH v4 1/1] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:51:44 +0800
Message-ID: <179862070428.11628.4758812110471766304@163.com>
In-Reply-To: <179862070322.11628.10402328506565040959@163.com>
References: <179862070322.11628.10402328506565040959@163.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:_____wD3fywfxjRrCXMmSQ--.61281S3
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF1fCw48CFWrZF48WF48JFb_yoW8Gry8pF
	47KrZFk3yYvFs8Kan7u3WI9a43ua12yFWFgrs5tws3u3W5K3srZFWFqa15WFWUJryxuw1r
	tr9Fy34UZF1UAFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jqlksUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7AGhpWs0xiGMCgAA3X

drm_mode_config_reset() destroys and reallocates the CRTC/plane state.

drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
a concurrent atomic commit can observe or use state that resume is
replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
serialize it with atomic commits.

On the Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC) with Linux 7.3.11,
the horizontal color stripes reproduced on the 6th s2idle resume cycle
without this change; with it, 100 resume cycles and a further 50-cycle run
completed without stripes.

Signed-off-by: River Zhou <riverzhou2000@163.com>

---
 drivers/gpu/drm/drm_atomic_helper.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/drm_atomic_helper.c b/drivers/gpu/drm/drm_atomic=
_helper.c
index 285aac355..d251f749e 100644
--- a/drivers/gpu/drm/drm_atomic_helper.c
+++ b/drivers/gpu/drm/drm_atomic_helper.c
@@ -3920,10 +3920,9 @@ int drm_atomic_helper_resume(struct drm_device *dev,
 	struct drm_modeset_acquire_ctx ctx;
 	int err;
=20
-	drm_mode_config_reset(dev);
-
 	DRM_MODESET_LOCK_ALL_BEGIN(dev, ctx, 0, err);
=20
+	drm_mode_config_reset(dev);
 	err =3D drm_atomic_helper_commit_duplicated_state(state, &ctx);
=20
 	DRM_MODESET_LOCK_ALL_END(dev, ctx, err);
--=20
2.43.0

