Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667298;
	b=VFE1pqq29GZWI5TWDJqT9BLfABkfkQmn6n19W5hTuQO7s3dSNxR0GQHmSyH5mhDjrOPs
	 yizvKgZUULH1Aa6fdnY1EDW66N+J8pFHyVo+JKw/OPhciQDJRpqGRsxJMMpzQ+V1rBJBj
	 SX8XmrWNH0TbaGw7BVsV+UvHENU0hu9mQCmL5wmkB3e9STQNwlwdwehBPGbJzz8FmA86y
	 4+o+xCZJWPIVuXlw2FhgK/4gbhXxETvdcLsW/Jmval/PCIMKbSAY9HNhS0fbkY3YsfDDG
	 ZEIY8zYZhBT/2vzUn7r4CvU1KTWt7vLPorN8XUM9ndCkOtOLS+sMRlNjcUbAeJsUZ2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667298;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZvSjwaz5xfmDCS2JWn5gar2FPE5mTZ+W9+Bkzrw/W4M=;
	b=qrGov2ryb2tShAZTIorZxQSFPoCBdbC56eeKpYTuEtT+V8gYTUA2KvL6VVsZZs7mtkhv
	 d0JQSCDRBpoUrDY0K+NZ4FnCXfDt4KKB7p+dU90HW0Rz9TX+Z4IF2SKvW+H8+TVrBBFfw
	 voTVT2E6U7JBRFhORB9BaIk+Qe0TGStUA8vuFNm02GHa9yL10V+7hMeJvqB7iJUWD7C0v
	 /KwhuKG3aDNdUkd5ijoUQxNuZsPkGZBfdp/L4UjWMGebOB8eiY9QrlhHQG+nGgHNESFvF
	 iAHGRgEwOn3EFgmeHSjfV8ebQgm/plUSEnaSasrwLEqVDogOxy5HoOHJHqOSiiBDw0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.com;
	spf=pass smtp.mailfrom=yandex.com;
	dkim=pass header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b="WsQ4rSY/";
	arc=none smtp.remote-ip=51.250.60.164
Received: from forward104d.mail.yandex.net (forward104d.mail.yandex.net [51.250.60.164])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E15F606A32F;
	Mon,  7 Dec 2026 18:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E15F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=WsQ4rSY/
Received: from mail-nwsmtp-smtp-production-main-27 (mail-nwsmtp-smtp-production-main-27.yp-c.yandex.net)
	by forward104d.mail.yandex.net (postfix) with ESMTPS id C47D2C0020;
	Mon, 07 Dec 2026 21:14:52 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-27 with ESMTPSA id fEVX6A1Xba60-Qphokl5T;
	Mon, 07 Dec 2026 21:14:52 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1796667292; bh=ZvSjwaz5xfmDCS2JWn5gar2FPE5mTZ+W9+Bkzrw/W4M=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=WsQ4rSY/ipIJUxQdrIcVYtg+POMK8Kgqo5tMs7GDoGMnCIUfqCvhEoAOeSbdUIFxg
	 LjWeNrZjr4MdZbY+cQ1TWP87UjKLbtbDQk/VQP6vPwz6RfZQpD5s7AKnFpArXZ5jK5
	 cGZrKavZny/gkzex/sZWT9LykWwu94acwkTiwtjQ=
Authentication-Results: mail-nwsmtp-smtp-production-main-27; dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Martin Roukala <martin.roukala@mupuf.org>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Alex <xnderv@yandex.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] drm/nouveau/therm/nv50: mask update bit in fan PWM duty readback
Date: Mon,  7 Dec 2026 21:14:37 +0300
Message-ID: <20261207181439.45501-1-xnderv@yandex.com>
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

nv50_fan_pwm_set() writes the fan duty cycle to 0xe118 with bit 31 set.
Normally the bit reads back clear, but when the register is read back
shortly after such a write it can still be set, and nv50_fan_pwm_get()
returns it as part of the duty cycle.  nvkm_fanpwm_get() then takes
divs = max(divs, duty), so divs becomes 0x8000xxxx too, and duty * 100
wraps around in u32 (0x80000000 * 100 == 0 mod 2^32): the fan speed
reads as 0%.  nvkm_fan_update() uses that as the current speed and
steps up from it, so it writes 3% to the fan and then ramps it back by
3% per bump period.

Mask bit 31 when reading the duty cycle back.

Fixes: cb9fa62671ac ("drm/nv50/pm: add support for pwm fan control")
Cc: stable@vger.kernel.org
Acked-by: Martin Roukala <martin.roukala@mupuf.org>
Signed-off-by: Alex <xnderv@yandex.com>
---
v3: split into one patch per file, as Danilo asked; the sentence on the
AI assistance moved from the commit message to these notes; code
unchanged.  Martin's Acked-by was given on the combined patch and is
kept on both halves.
v2: https://lore.kernel.org/nouveau/20261029130012.21738-1-xnderv@yandex.com/
v1: https://lore.kernel.org/all/20261025101640.49779-1-xnderv@yandex.com/

Found with the help of an AI assistant (Claude); reviewed and tested by me.

How it was found: the reads that hit this come from the two therm timers.
nvkm_therm_alarm() (the 1 s poll) and nvkm_fan_alarm() (the bump alarm)
both call nvkm_fan_update(), which reads the duty cycle before it writes
a new one. When the two alarms fire within microseconds of each other,
the second one reads 0xe118 right after the first one wrote it. On a
GeForce GTX 560 Ti (GF114, nv50 PWM path) a bpftrace probe on
nv50_fan_pwm_get() saw 7 of 239 reads in two minutes come 7-25 us after
the other timer's write with bit 31 still set (e.g. 0x800001e1 with divs
0x21c), each followed by a drop to 3%.

Testing: same workload and probe with the fix, no such reads in 155 and
no fan drops.

 drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
index 9cf16a7..9272256 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/nv50.c
@@ -72,7 +72,11 @@ nv50_fan_pwm_get(struct nvkm_therm *therm, int line, u32 *divs, u32 *duty)
 
 	if (nvkm_rd32(device, ctrl) & (1 << line)) {
 		*divs = nvkm_rd32(device, 0x00e114 + (id * 8));
-		*duty = nvkm_rd32(device, 0x00e118 + (id * 8));
+		/*
+		 * Bit 31 is the update trigger set by pwm_set();
+		 * it can still read back as set after a write.
+		 */
+		*duty = nvkm_rd32(device, 0x00e118 + (id * 8)) & 0x7fffffff;
 		return 0;
 	}
 
-- 
2.53.0

