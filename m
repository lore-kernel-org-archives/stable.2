Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798619834;
	b=CqqsPuhnP07xbSD6lYY5Q1reHA33rnzfNprLVxz1Bx79G8PgDenW/JlvCTxzP2wIX7ib
	 G72JquPJiV7BNbNwhI+PV6igruDFKdO0KhvRj5XfwJLk6LLD7epHNFSeWWywau68DE+NB
	 V37UywxxGLpJNuyhxoUbrXNRGjs31W5FALHdPn0Id8y8mWR7n5NuRMSnRdD+h9UbFLOrd
	 SjA31eVV+A3ah13RI1ZyYTS54TQo625FbYlPcCda8os1lExNOFEFp0AeBL+RyXbvWUYnB
	 rMj7CqD8G4iH/JDCP6ddiOvOw32wtWdBrpjTd/rz1dysKmhE70ntyM4AfUDY3vq4+bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798619834;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QAc1XKlEkZWEJv64eLtW6L0K45P7uUIdfoaxfRsjTsA=;
	b=MOhPpuviJaHuImq73PODxtxeDBuDnLwoihd34blm70B2B09ys1v5eFw187Ih/AQK2LFs
	 RfNwM0pT9fh2ts6Ce5b0AvYEoaiTRY6LRCcKEwrge+qsWeCkNlDPtApqjpJ36bqkkNUjj
	 znFXGO+eoNGF4R86vF7aG6FerxqFhsZjTFsie28Pf4tuyCdRgGJKWAPO15uTaHrpp7Auq
	 F3JLUMMfSeFjx3kgoPVhsS2orxXKj0sr6ip+4+8m9SQ0Pv01us1K3fQ3ISOR9LbYHakIU
	 O7gtWLO+71nB5cfVD3v+nfST8A5B4PYO71Z4viCRqMGWgcAu+4s652ErAoRCYHPGUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=btANf5cy;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC213606A31F;
	Wed, 30 Dec 2026 08:37:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC213606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=btANf5cy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=QAc1XKlEkZWEJv64eLtW6L0K45P7uUIdfoaxfRsjTsA=;
	b=btANf5cyF545N89e0gT1rAsfK2zY6QANrJcl7xlj2cnM6kgLOTHvAOXb/24BYF
	wkwVJXk534TRlzurlvqMswjFgureVNmIAH4gzLtmGE0l/VaENh7Iow2PTmlVWhj5
	L4ScYkt3GYiihRWsY+MPXeQCEKAkF7vI/R83zOJxUz2p4=
Received: from NUCI9.lan (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wCHdTdYwjRrStl+Sg--.5551S4;
	Wed, 30 Dec 2026 16:35:42 +0800 (CST)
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
Subject: [PATCH v3 2/2] drm/atomic-helper: hold modeset locks while resetting
 modes during resume
Date: Wed, 30 Dec 2026 16:35:41 +0800
Message-ID: <179861974124.18696.212078020173166813@163.com>
In-Reply-To: <179861973715.18696.8491065538009957949@163.com>
References: <179861973715.18696.8491065538009957949@163.com>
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
X-CM-TRANSID:_____wCHdTdYwjRrStl+Sg--.5551S4
X-Coremail-Antispam: 1Uf129KBjvdXoWrKrWUCF4fCrWUCF4UXr15twb_yoWkGFb_CF
	1UXrn2gr9xC340ka1FkFsavrySkFnrur4rG3yDKaySyr92qF13u3s0kFyruryUXF1rtFWD
	XanFqw13Ar17AjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IUe038UUUUUU==
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B6vs2s0wl7kNAAA39

drm_mode_config_reset() destroys and reallocates the CRTC/plane state.

drm_atomic_helper_resume() calls it before acquiring the modeset locks, so
a concurrent atomic commit can observe or use state that resume is
replacing. Move the reset inside the DRM_MODESET_LOCK_ALL_BEGIN() block to
serialize it with atomic commits.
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

