Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879293;
	b=Vyxcmmi9SRIjHFftypLuK+HQSvzU8D7YNy9Inx4caVwTnLBOyDZZ8lIMJ0SxIT7JukdV
	 nNB3I2jeHT8ZsOqqlPRWs5G6fdmUvg5uPsMe23GbPWfdGH96auRxI0JC2HuDDBct1Wakh
	 eb+tMIdcMSjj44MqwAw4fIH5xgq76rk5G4e+SlOxL9rKUrmJ2NK4IEGEd2ZmPrQIV7lg1
	 5XqAHwnoVGtZ5dOTpLurvuLVv9XjMRZWoQy24svj03n+er6L2ufhHmJCTjg/Ilfzg1tUJ
	 xcSfbU1k/L3Z9EQD2atuAWFs+HlH35l1QoOdmxWYKe3hFbRUcuamOBH+o0oF2AOsHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879293;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Wlc4i2ivabdrlZhybLgsd5/+B5LX1Zq1a1BDXQ0E13Y=;
	b=3KBDKvKN/4S6MMxjo04eb4ov7WqY4O8ldWb4wk1UAZf3yIQKEo+Ky7MuW+AKz93HXHjW
	 sHeJUwjnBqFv4DqmTGkUtglAQigeaLY+HMj+MAHOzud+NZm/2MVO6KgBW4QY2PSL4HDPi
	 lKEmgSJhNzCG+e9cKlLywBooT0o11TEQi8Tw6GPVvst0tzdOzxszOcPiT7jvzcrMUQzBJ
	 lyCDTUAP1gGzsD0XF5E9tTinbASRFEwPoayHp+0mlQszvRlNhAbnCxNovpGQIO+nVJNKM
	 ZhnRltsJfERAKjp6c3/mzm3t+tZZApdQonl0/t4zlqzHtBLBQQtmO5GpMW6gj8bdEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAoRhIK5;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10964606A31F;
	Sat,  2 Jan 2027 08:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10964606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EAoRhIK5
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Wl
	c4i2ivabdrlZhybLgsd5/+B5LX1Zq1a1BDXQ0E13Y=; b=EAoRhIK5yPUIUBgU+g
	HmcR0PUSsU1uGKwmPLYp21MhvsL7/NYxUGcyks1bDbnoLC/AD5S2J78DaRRXcLX3
	5mn8uVe7xc88MyIxh8RWdQVULgGJsWfQ/IiSf+HqhhxbSZCAvT/NUJ+KOztScnex
	khw3MPMI5aZlHrSAzRwuYXZdE=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3HwgEuDhryDz2UA--.39075S2;
	Sat, 02 Jan 2027 16:40:37 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: mripard@kernel.org,
	dave.stevenson@raspberrypi.com,
	mcanal@igalia.com,
	kernel-list@raspberrypi.com,
	maarten.lankhorst@linux.intel.com,
	tzimmermann@suse.de
Cc: airlied@gmail.com,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/vc4: Account for consumed uniforms_size during validation
Date: Sat,  2 Jan 2027 16:40:36 +0800
Message-ID: <20270102084036.3262178-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3HwgEuDhryDz2UA--.39075S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF15ur13AFykJrW3CrWDtwb_yoW8ZrWkpr
	Wqqr15trWfXFWxK34UZw4xJFy5uwn0q3WUGry5u347CrZIq3W0qF1DKa43ZrZrX3W3Kr4v
	yw4DJFs7AryUt3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07URKZAUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QUYaGs4uAVQZwAA3B

In validate_gl_shader_rec(), each shader iteration verifies that
validated_shader->uniforms_src_size fits within exec->uniforms_size
and advances exec->uniforms_u, exec->uniforms_v, and
exec->uniforms_p, but never decrements exec->uniforms_size.

When a command list contains multiple shaders or shader records, each
subsequent shader is validated against the full initial uniforms
buffer size. A local user with DRM render node access can therefore
cause out-of-bounds reads past exec->uniforms_u in the temporary
kernel copy buffer and out-of-bounds writes past exec->uniforms_v in
the exec BO, corrupting kernel or DMA memory.

Decrement exec->uniforms_size by validated_shader->uniforms_src_size
after validating each shader. Because validated_shader->uniforms_size
never exceeds validated_shader->uniforms_src_size, the remaining
destination capacity is always at least the remaining source capacity.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: d5b1a78a772f ("drm/vc4: Add support for drawing 3D frames.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/gpu/drm/vc4/vc4_validate.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/vc4/vc4_validate.c b/drivers/gpu/drm/vc4/vc4_validate.c
index 565227657b43..3ac788912f46 100644
--- a/drivers/gpu/drm/vc4/vc4_validate.c
+++ b/drivers/gpu/drm/vc4/vc4_validate.c
@@ -903,6 +903,7 @@ validate_gl_shader_rec(struct drm_device *dev,
 		exec->uniforms_u += validated_shader->uniforms_src_size;
 		exec->uniforms_v += validated_shader->uniforms_size;
 		exec->uniforms_p += validated_shader->uniforms_size;
+		exec->uniforms_size -= validated_shader->uniforms_src_size;
 	}
 
 	for (i = 0; i < nr_attributes; i++) {

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

