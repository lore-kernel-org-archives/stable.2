Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796780827;
	b=2F0bcF5efflbQqlaOnyq5YVyYRP0Y74r+9Wpz8nNQ8MGLUv0aBt2JFCtkwXWHrcfwdsE
	 VnfmUkNPDTmtFOX6IJC/bCdzB8FcPXFp09jdKzdakhMucJpjisqpw5E8/Z6ClDmhhSGi5
	 9SsdowTgZ0wnYjj+utx1NmWN0RlOcLIfPf/3pXpv+lsL74Y7PW2UoFt61SQyiOm4GM3fa
	 4i80/v/wFx+n7piwpIMyAFllAKQOAKNsd0RQPzBdhuuvOXtGfVo+zAKVb3scrDdsDgbIz
	 YaGvPSjVIlknx8B40JiejsTz0pNISnJr5hnS94fptavTSeN9ODVV0stjt89rpcGj7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796780827;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=FPdHjhN5jPqzbc6hhoeVDMPd05xrTgYOvDNP21eXieA=;
	b=pDyJ69MDHzvosJ/NDROSUtYDxN9UiczRdyxNR1U9FgqYgLwyJUe3bJhvtcGndbwmRLUO
	 egSMMp5NVq+EZHPV70uBHMYl4NKcJjIUjNGCMsCQzmA//xz77gsMgmjU5xZdqaXE+hTWc
	 HiCEqOzQCPH0Sif9ZR3l2aB7TYkMCU/AgKpZmdWnkU9ZqvqAZY8TXPm9DBjMjLoUIbw8A
	 X+ki8n7DcR6LytMz/V7+jhRDhYeQqMlIA4PAp27orRXGsHcjgDR7ah8C5IkL8kpoDwpxE
	 XX2mTkiItHgQFHcx+uJqVjk9D1s9uicPF7NfgLVwhmkaDB8QfLXe1qYZCDHCOmglI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SCMtXUIn;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABCF606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 01:47:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABCF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SCMtXUIn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=FP
	dHjhN5jPqzbc6hhoeVDMPd05xrTgYOvDNP21eXieA=; b=SCMtXUInbgE9/vRdJk
	YpNBtXlzzbL/RVD1t6VrFRYrZw9QVXaq5Bp51d/Akgiy8vdgJHB/jCQ2shAkMk5Q
	Zz76H2NjVs6RQC6WDcTAX29B1sCmNSCMmES27R1RNnsrpKr1fq5WJ+diXwHtjn//
	Xux+swKfw1tIicsvAyStuavpI=
Received: from WIN-TOG0NDEIICD.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgBXMJH1shhr4cDMKg--.31001S2;
	Wed, 09 Dec 2026 09:46:30 +0800 (CST)
From: Shirong Zhao <shxzhaosr@163.com>
To: Liviu Dudau <liviu.dudau@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	stable@vger.kernel.org,
	Shirong Zhao <shxzhaosr@163.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v2] drm/arm/malidp: reject plane source sizes below one pixel
Date: Wed,  9 Dec 2026 09:46:27 +0800
Message-ID: <20261209014628.18-1-shxzhaosr@163.com>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:QCgvCgBXMJH1shhr4cDMKg--.31001S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWw1xurWUuryftrW5Cr4fGrg_yoW5Zry5pa
	y3AF15ZrWUZ3WfK3s2yw4jvF4fWa1rKFW3KFy5Jr1Ivr45KF4FyryS9ry3GryUJr9xGw4a
	yFnxArs8Xwn0yaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zMPfHUUUUUU=
X-CM-SenderInfo: hvk06xhdrv2qqrwthudrp/xtbC7RfKCWsYsveWgAAA3Z

malidp_crtc_atomic_check_scaling() computes the upscale factors as

	h_upscale_factor = div_u64((u64)pstate->crtc_w << 32, pstate->src_w);
	v_upscale_factor = div_u64((u64)pstate->crtc_h << 32, pstate->src_h);

where crtc_w/crtc_h are whole pixels and src_w/src_h are 16.16 fixed
point.

Nothing in the atomic check path rejects a zero source size.
drm_atomic_helper_check_plane_state() treats src_w == 0 as a scale factor
of 0 and keeps the plane visible as long as the destination rectangle is
non-empty.  malidp_se_check_scaling() then sees crtc_w != src_w >> 16 and
marks the plane as scaled, so userspace can reach the division above with
src_w == 0 (or src_h == 0) and trigger a divide-by-zero in the kernel.

A non-zero but sub-pixel source size (1 <= src_w <= 0xffff) avoids the
division by zero, but is still broken: the quotient no longer fits in the
u32 upscale factor and is truncated, and the scaling engine is programmed
with input_w = src_w >> 16 = 0.

Reject any plane whose source width or height is below one whole pixel in
malidp_de_plane_check(), next to the existing crtc_w/crtc_h limits, which
covers both cases.  A one-pixel lower bound is enough to keep the scaling
maths well defined; mp->hwdev->min_line_size is not reused because it
constrains the destination size, not the source size.

Userspace submitting a sub-pixel source rectangle now gets -EINVAL instead
of an invalid hardware configuration.

Fixes: 28ce675b7474 ("drm: mali-dp: Add plane upscaling support")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/20261206031343.60-1-shxzhaosr@163.com/
Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
---
v2:
 - Check the integer part of src_w/src_h (src_* >> 16) instead of !src_*,
   so sub-pixel source sizes are rejected too (Sashiko).
 - Fix the Fixes: tag; the division was introduced by the upscaling
   support, not by the initial driver commit (Sashiko).
 - Correct the commit message: the division is crtc_* / src_*, done in
   malidp_crtc_atomic_check_scaling().
 - Compile-tested only (allmodconfig, W=1, no new warnings).

 drivers/gpu/drm/arm/malidp_planes.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/gpu/drm/arm/malidp_planes.c b/drivers/gpu/drm/arm/malidp_planes.c
index 38db3d1..a918830 100644
--- a/drivers/gpu/drm/arm/malidp_planes.c
+++ b/drivers/gpu/drm/arm/malidp_planes.c
@@ -542,6 +542,16 @@ static int malidp_de_plane_check(struct drm_plane *plane,
 	    (new_plane_state->crtc_h < mp->hwdev->min_line_size))
 		return -EINVAL;
 
+	/*
+	 * malidp_crtc_atomic_check_scaling() divides crtc_w/crtc_h (as
+	 * U32.32) by the 16.16 src_w/src_h.  A zero source size divides by
+	 * zero.  A sub-pixel one (src_* >> 16 == 0) overflows the u32
+	 * upscale factor and programs a zero-size input layer.  Reject both.
+	 */
+	if (!(new_plane_state->src_w >> 16) ||
+	    !(new_plane_state->src_h >> 16))
+		return -EINVAL;
+
 	/*
 	 * DP550/650 video layers can accept 3 plane formats only if
 	 * fb->pitches[1] == fb->pitches[2] since they don't have a
-- 
2.53.0

