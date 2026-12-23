Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011304;
	b=d+50FHkCaNFc6NAMifFkcUYuqXJFGsExfA51wjb43qnZoe3JJ4nFOcG6RiAPYjnoF6Jb
	 2proVWJ1fUnM10YPC3A6j0QLVDTob5O6oFjUPhwvsLzMxoQl8rFTf4fpFslFhzUZL5gO5
	 +W+tXCz4FvujoJztpagUPRjxl3nEUlzbjt/r1VJa1etEkjhMyRIXRJ1CiQAi68FVD/Dxw
	 IAh5XCilSHl2vrr2SYv+ZUOusg4G1CnUT28rcHbKY5YYIwwNaFpqCY9/p203xxyDCpVAQ
	 0w38bcdPSHLIGt2p/1C39upOKVQVjmW+SbOcBDCRvd+i0IN7OVgnOXXz1AYOq9Yhetw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011304;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:Message-Id:
	 X-Coremail-Antispam:X-Originating-IP:Date:X-CM-SenderInfo;
	bh=XVrPs58RKfuoaJy2l0yiZ05oL3ZPdy+qOh5pehm3ZOM=;
	b=ezSBbMSKvtxzGaKohVWkX0Wo7XJNSpLFhmpHUQbk/5yJj+5Mz+Hr7aeilEXic/BfTGJJ
	 mcxcnL0zqZM4nY/Aj94Q4yu5XhRBT6dol6/mQkosWhEIIso9tWjGohrm0oQeqDqlk56ty
	 TCS0Exq5i2+BFrWxkvUPi9pUN4z+ZwF0BQ7EzP9KP4/C+ZNoaLTzJQdh9acelVYafH8US
	 OR2/aCGJU+FFZlMu0M1m7kLy7ZEpTF0sYsTeSmCSd2qktYSAhPFyDBqYiU+rSVwxaDGl1
	 bomIbS3aeS87cJ9HXwlvFXRpAQdk3B0zbkHXpqK8LZpkEaZj66yG01N00Y26rAH4Uwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G+UAu+4C;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18855606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 07:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18855606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=G+UAu+4C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Content-Type:MIME-Version:
	Message-Id:Date; bh=XVrPs58RKfuoaJy2l0yiZ05oL3ZPdy+qOh5pehm3ZOM=;
	b=G+UAu+4C5sYDsZvvlE+iymS6RuLBqqqtmO8eCdmuV1Diy1U2fSJ8abjia5+/9V
	Ej5wVp701H6k1/Bj6CB6C6WDzs1sEzpVlpaAfA9zIR2AbSu/Fu0eMrhTaon8yJ/8
	uvcA9ZJnW+Y3cbVd10NAF37qu0L1G4tMkSvloap9ujA+M=
From: Yao Zhang <zhangyaohao@163.com>
To: dri-devel@lists.freedesktop.org
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 stable@vger.kernel.org
Subject:
 [PATCH] drm/auth: Remove the magic of a file from the master it is leaving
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
X-CM-TRANSID:PygvCgA3mIWBeStroMr9NQ--.10406S2
Message-Id:<6B2B7981.416238.07620@m16.mail.163.com>
X-Coremail-Antispam: 1Uf129KBjvJXoWxXF4xWw4kKrW8Xr18tFWrKrg_yoW5CrWxpa
	1fGrZ8K3y8ta1IqFWxJ3W7XF1rA390qrWfWFsaq3y3u3WDZr1jya40k3y3Xry7tF1xAFyv
	qrn0y3yDWa1YyFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jOMa8UUUUU=
Date: Wed, 23 Dec 2026 15:34:26 +0800 (CST)
X-CM-SenderInfo: x2kd0wx1drxtrr6rljoofrz/xtbC7QIkD2sreYLm4QAA34

drm_getmagic() stores the drm_file in the magic map of the master that is
current at that time, without taking a reference.

When a file that is not master is promoted with the SET_MASTER ioctl
(drm_setmaster_ioctl() -> drm_new_set_master(), which requires
CAP_SYS_ADMIN), the file is attached to a NEW master object, but its entry
stays in the old master's magic map.

On close, drm_master_release() removes the magic from the file's *current*
master only. The old master therefore keeps a pointer to a freed drm_file.

The original holder of the old master never lost is_master, so its own
SET_MASTER goes through drm_set_master() and makes the old master current
again. drm_authmagic() on the stale magic then finds the pointer and writes
file->authenticated on the freed object.

Reproducer (as root, on any DRM device; vkms is enough):

    fdO =3D open("/dev/dri/card0");            /* becomes master, M_old      =
  */
    fdX =3D open("/dev/dri/card0");
    ioctl(fdX, DRM_IOCTL_GET_MAGIC, &x);     /* fdX -> M_old.magic_map[x]    =
*/
    ioctl(fdO, DRM_IOCTL_DROP_MASTER);
    ioctl(fdX, DRM_IOCTL_SET_MASTER);        /* fdX moved to a new master    =
*/
    close(fdX);                              /* M_old.magic_map[x] dangles   =
*/
    ioctl(fdO, DRM_IOCTL_SET_MASTER);        /* M_old is current again       =
*/
    ioctl(fdO, DRM_IOCTL_AUTH_MAGIC, &x);    /* write to freed drm_file      =
*/

KASAN, 7.4.0-rc3 (also reproduced on v6.12.0), x86_64 defconfig + KASAN + DRM=
_VKMS:

    BUG: KASAN: slab-use-after-free in drm_authmagic+0x96/0xf0
    Write of size 1 at addr ffff888004d81c00 by task drm_magic_poc/108
     drm_authmagic+0x96/0xf0
     drm_ioctl_kernel+0x128/0x170
     drm_ioctl+0x377/0x560
    Allocated by task 108:
     drm_file_alloc+0x41/0x460
     drm_open_helper+0xed/0x1e0
    Freed by task 108:
     kfree+0x10a/0x3a0
     drm_release+0x15d/0x1d0

With this patch the same program gets EINVAL from AUTH_MAGIC and no report.

The promotion needs CAP_SYS_ADMIN, so this is a correctness fix rather than
an escalation path; the write is a single byte into freed memory.

Full PoC and KASAN report available on request.

Fixes: a0af2e538c80 ("drm: Fix an unwanted master inheritance v2")
Signed-off-by: Yao Zhang <zhangyaohao@163.com>
---

 drivers/gpu/drm/drm_auth.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/gpu/drm/drm_auth.c b/drivers/gpu/drm/drm_auth.c
index e5013b870ba0..780ab0e44dc1 100644
--- a/drivers/gpu/drm/drm_auth.c
+++ b/drivers/gpu/drm/drm_auth.c
@@ -175,6 +175,17 @@ static int drm_new_set_master(struct drm_device *dev, st=
ruct drm_file *fpriv)
 	fpriv->master =3D new_master;
 	spin_unlock(&fpriv->master_lookup_lock);
=20
+	/*
+	 * drm_getmagic() stored fpriv in the magic map of the master that was
+	 * current back then, without taking a reference. The entry is removed
+	 * on close from the map of the *current* master, so it would stay
+	 * behind in old_master and dangle once this file is gone.
+	 */
+	if (fpriv->magic) {
+		idr_remove(&old_master->magic_map, fpriv->magic);
+		fpriv->magic =3D 0;
+	}
+
 	fpriv->is_master =3D 1;
 	fpriv->authenticated =3D 1;
=20
--=20
2.47.3

