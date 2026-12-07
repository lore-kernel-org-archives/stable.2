Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667307;
	b=i23nFfDNK/sIxiSU7ruSLN10/dVIcXsJ8fLtvD1rBsXLllHE0yyOknG2hFNmJ/Ne+311
	 sVVhTSaAs+W0HcwDnelOAKX3aW/GtPSTx098jd0g0S7HCM9uAECpUqHpt6UXluvH/qh1i
	 WDUxF41JPz3fX2CnaIHL9TEawTJZB7BRlombazWhVTIYllZK/5xm6QjUF8MX4FWRe+JIx
	 BO6ChotNAcSmzH7VyoI/WZe7KvKn0hDzUEE0sHaJrefAixYXeYZDiiPmD2Bs3hSvV0YlJ
	 8gkLXWEt8bbBxaLP6pObmT4PSw9A+Mv2sWdVW3eCCwQQxypnVZYZkNzmpUxQYizB5tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667307;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L0Cxt9fW5b7XO4JV8OlrkxeSwyjMH3XfLh7siTPKQ5g=;
	b=fL5N1RXAyLw/TRBT6b59Dn2S7cTEJv23d9l4xzhrudHDPW1C55LQA8baRhj357gjkA3X
	 4qvIIuWd6aoj7h6WefXPjTqcmloxBsB7dPuxl/DM2T0L2LWFWIS05H/zcutL0/L700KQE
	 3DJPOljJWGEf+DECR0f0ZzeXQ1D1C+k8EH0TPCu+VHobU0Km4l0QQPPaijG+TzsvC4GMp
	 llSM4fs4THnfb1Bo8K4UzE3mvR2nkh7IPijGttHNmFFPm/36zpQo3T36d2MwFCXYYYOob
	 kGyxEkxyXTWpG42WgPTtHdRJBAzLYAOPGK3rYpBciUV1p6kGmkOlyo+2wdo3979gqGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.com;
	spf=pass smtp.mailfrom=yandex.com;
	dkim=pass header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=XFAxDf4Q;
	arc=none smtp.remote-ip=93.77.172.69
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE01E606A338;
	Mon,  7 Dec 2026 18:15:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE01E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=XFAxDf4Q
Received: from mail-nwsmtp-smtp-production-main-27 (mail-nwsmtp-smtp-production-main-27.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id F0ACBC00E3;
	Mon, 07 Dec 2026 21:14:57 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-27 with ESMTPSA id fEVX6A1Xba60-ggmV964i;
	Mon, 07 Dec 2026 21:14:57 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1796667297; bh=L0Cxt9fW5b7XO4JV8OlrkxeSwyjMH3XfLh7siTPKQ5g=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=XFAxDf4QyQ/9dQ+NRiFVXF26ZjNREU7kvXBeCfGLNDDqOu6IlgKRPnHKaDHVUleu2
	 OOTqK2IW8g1LjLXkAwqCRDzyPvNGcRtG3oVg5wv8I18VFAZLaTfGz3FZME9MXdOrOl
	 x7Jzpq6PP8UB74WsBxcXBFqkNoc5WIpORTgBN4fo=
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
Subject: [PATCH v3 2/2] drm/nouveau/therm/gf119: mask update bit in fan PWM duty readback
Date: Mon,  7 Dec 2026 21:14:38 +0300
Message-ID: <20261207181439.45501-2-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207181439.45501-1-xnderv@yandex.com>
References: <20261207181439.45501-1-xnderv@yandex.com>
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

gf119_fan_pwm_set() writes the fan duty cycle to 0xe118 with bit 31
set, the same way nv50_fan_pwm_set() does, and gf119_fan_pwm_get()
returns the register unmasked.  If the bit still reads as set shortly
after a write, the duty cycle comes back as 0x8000xxxx,
nvkm_fanpwm_get() computes a fan speed of 0% from it (duty * 100 wraps
around in u32), and nvkm_fan_update() steps the fan up from 3%.

Mask bit 31 when reading the duty cycle back, as the PTHERM path of the
same function and gm107_fan_pwm_get() already do for their registers.

Fixes: bc79202f4c8f ("nvd0/therm: implement more appropriate pwm fan control functions")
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

Testing: not tested on GF119 or later hardware.  The effect was observed
and the same change tested on a GeForce GTX 560 Ti (GF114), which uses
nv50_fan_pwm_get() (patch 1/2); this hunk changes the same register in
the same way.  Builds without warnings.

 drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
index 684aff7..f56e763 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/therm/gf119.c
@@ -74,7 +74,11 @@ gf119_fan_pwm_get(struct nvkm_therm *therm, int line, u32 *divs, u32 *duty)
 	else if (indx < 2) {
 		if (nvkm_rd32(device, 0x00d610 + (line * 0x04)) & 0x00000040) {
 			*divs = nvkm_rd32(device, 0x00e114 + (indx * 8));
-			*duty = nvkm_rd32(device, 0x00e118 + (indx * 8));
+			/*
+			 * Bit 31 is the update trigger set by pwm_set();
+			 * it can still read back as set after a write.
+			 */
+			*duty = nvkm_rd32(device, 0x00e118 + (indx * 8)) & 0x7fffffff;
 			return 0;
 		}
 	} else if (indx == 2) {
-- 
2.53.0

