Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612456;
	b=OvLK9ff7U7sstJkUN7ztj7rbP/xZHLUNMqGdH31PT++Fuhp4WPF4WFi9BWVGgo6VFlju
	 hEYpn5qCr6o/rLgG3OC56JEK5xss/8qOkcKAsrKSZaAJIjGmgQMH2Gm88vxXBBEwAyAi1
	 iq2jc9kxfFMgz6gtkDF7hb5OszQQ9qMDKEL8eo+O7DgVfe/4Nd7VUBDUxp1vvFILvofHf
	 6O6ObUlNJ9mY8PNhILJqxo2z3sw369pb2UTYd6gOxlEnEvdssALxaXAFsMdg0QmrDbYW0
	 JlsVTHUPct7nA/1VJTtwKQaWLbYeMls9QFl2BdS1A4WwTN+CNnOPjs8wAf5sNLUZE2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Rh2/KaBXKd1WWVlQFM7lt/FsPVjRGvgE9Jyy/Af6nN8=;
	b=Q+zIJ08zb05jNjGgRaRHKxTTX+ZUzDlFl/Ab4B+X3ER4bz4sfJSvtt+RFn+H5S+Yhqkd
	 kQEfEIhnChSh5Xw/CdoVHcRyo+4spLztM9i3IciycfqWRI7YZ00371L9VjEzijeuFI4Ws
	 Apy5bnrjwZt59z/qeiaW17AeK6LHONoqvtKKJfOqzd61k6N7wCfEtlV6SKAqzPb87LoVo
	 iUP1gVIoN+DOQJ9555kS32GBfZMDRir+u53wx2jS1tN1FY86SyzKa3eWlk4yfUnezsdIG
	 f1ODCVJEVCElhvs7kfVhHe43XWTvIjOmq18kDOGJmbyHiVaaCYt/gVwXILuVcUMcTqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKVqcJMj;
	arc=none smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBCC1606A31F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBCC1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HKVqcJMj
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b5f67966adso24129627b3.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796612455; x=1797217255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rh2/KaBXKd1WWVlQFM7lt/FsPVjRGvgE9Jyy/Af6nN8=;
        b=HKVqcJMjooRkx0HrNf1q3PeIy2Q342Vz45BLovYiLyxYia5UCVMq4zsftpu+CS2mvE
         IP5llGXBJmxnLiK9qRBu0nFJdXhd3Y3IlOuQ2xulDsYSaBae1Kx+jhOsDDyEvsj7MFR4
         Keus8pwKTuCThfbRt01oWb4kZMDgPiOmG/C30lpLDlFsSlg4NLjinZycEgQ/dL9U7g7x
         GfBeEyzCb7veAZbBzQmoi8ISOVShE5NuFPjuz9qdEbAIpcch1ALJAcLGrmEerMOudo2D
         kxQZe5c4ACiL73ON5MuzcVPgyXMjtkIzN1xOywhhL0aBYu5lddyRwuqBL9bmiMq0fGj0
         tPww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612455; x=1797217255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rh2/KaBXKd1WWVlQFM7lt/FsPVjRGvgE9Jyy/Af6nN8=;
        b=nwMFG6OEzal4QtURw8T4YnSCX0Faur2/iYtqJrrbSH1emBu6INua1yHgE5T72j8PrD
         8CslJlpAuQZHEJxPCBghUdAP5Pzgn4j6LqS8MWXtqRdoQBPP8oZ3itu8oGnEm9DG0NAL
         FcM4LNw3nzZi+m7KQFToYEFxHJtpxkwPU6w4QhkT2iGU1Cr4xBUxteLFBSs1Z+S/se0c
         onyptGP/4lHOt3PpTTaX5QVrh9SNWUxmP7bLNNgV1TlrTh7JMsqXioYEPURSub7su805
         kcUKg08fWvr/LtJj2hp/KeERkZmdKbUh4HqUe2Bt8eslHQAGuHAZUlDftefyKTcenHYm
         PYEA==
X-Forwarded-Encrypted: i=1; AL+hErGEX1I0h0l4bAiCg8CPar1qUYEHov8fgxP9fU86XAw+io05zxtY8N24I5O34IqyMi2bH345iWs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTJIDWh0sUvDAVnx8m/GXyRh3/eQhViY++x6CAnMltRH9h4S8j
	S+Q42OEP+Ao9W7XX0TnFgJsj4H9zLr0pzRDG39MFDwa8flAe5m8yzEdb
X-Gm-Gg: AZFdTZfbBHjtUreLEweuSzQDLZ084Td0QxYwgUpIL8Goy3SuhKDlqFxTQR6DIyKUf8y
	Bbng8dDZb079y5c2YSRm8vUtdSM8nrBciDSnm9xGSbv7FGOm4pLczrgvZm+7dv7PzPQvSwJUfm3
	7SIlAFKFYpNggWc5jAr8zTCZg6FoXnfwImuGo65DBO436bxZTd2KFgElnRwAsamQQ/vF3Za0Umz
	T5uxhTcd25j10gGYH5DOeXbPjYF5mYNH0DnDHmPBbFqik8j3B1tlRJE5xLkbis79GCClyn+fyi/
	8s5UZ9qnnpP+RD6wbXdM4E5xKaMu6J9pLKDhc7qXnjFDdA1Hq+Dlwy/B67Ss1esvCCrwy6TUrSB
	3pAQJjYIkLfNgoK/M6rLE1YJPhbNJvRGkWn/xwxFI94IR7gFnBvlQEUszP/2J4XmbFc/qKBBbWk
	0IV5ezQcegFS3On2No7uF2sr8Z/cpr81w8eUvPwAnonO+ATzLUCqK2re3lT9dhv4ZC+FgfX6XM0
	ON2SrL+tebeAMbOt9r3ZPKY53r4zrd4q4dNl3KVHaS7kOx5+TyS0JZBSEE6+bwwNpx8w14p+oDL
	jsqB8vNSAj62r85TvOqLJNezbiYMOxNzxXwakNQXxQGy7Nt+C2yN6LHT6v4bkokXNPcrq97BMdT
	DVsIuaIhIQfhe74O9T7m4I5XQEfHrerVp2DQa/rqSCw==
X-Received: by 2002:a05:690c:592:b0:8b4:d9d2:df93 with SMTP id 00721157ae682-8b660677c30mr47805207b3.24.1796612454680;
        Sun, 06 Dec 2026 19:00:54 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:8bc4:8aec:108d:7a04])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d85f8esm40883927b3.27.2026.12.06.19.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:00:53 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Sun, 06 Dec 2026 22:00:51 -0500
Subject: [PATCH 1/2] drm/nouveau/tmr: derive the NV04-NV36 PTIMER rate from
 NVCLK
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-nouveau-nv04-ptimer-v1-1-15ec82782c51@gmail.com>
References: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
In-Reply-To: <20261206-nouveau-nv04-ptimer-v1-0-15ec82782c51@gmail.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 Matt Turner <mattst88@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3613; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=1/G8veSBqf9QXygu2zXZPzaxfJUptxWNMp8zuluc01Q=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLLFFJPEki5unL1Zruig+Fydl6r+W1j1s43vJwdbMC16H
 CMhMXdpx0cWBjEuhpliiixx6xVZZrXtWOpzWvoXzBxWJpAh0iINDEDAwsCXm5hXaqRjpGeqbahn
 CGToGMVD5PQYNDKLi0tTi3TTCooc8vJLEksy8/OK9fILUvMK0gv00jLTSjIy8ouKU4FG6OWllpi
 6OroZGRqYWDpamDlZOJqaODs7GTq5OTo6uzoZWZqbGDhbOpq4WpozcHEKwFzDP5mR4fJtS/Mkb2
 a5lqUq90LXxOpKskxd2LhEbcrDCa2npvxTfs/IsErHj19Ha4KJDPPKeYkVEh4fU92TNmqfz9v6v
 12FMbScEQA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Before NV41, PTIMER is clocked by NVCLK. Commit 591b06d73bb8
("drm/nouveau/tmr: calibrate for ns timestamps on init") programmed
NUMERATOR/DENOMINATOR from it, but commit 5a5c7432bbbd
("drm/nouveau/timer: port to subdev interfaces") disabled that path,
and since then nv04_timer_init() has kept whatever the firmware set. A
PC VBIOS sets them up, but Apple's Open Firmware leaves both at 1, so
on PowerPC Macs PTIMER advances 32 ns per NVCLK cycle instead of per
32 ns.

On an iMac G4 with an NV34 (27 MHz crystal, NVPLL 0x00013a03, so NVCLK
is 261 MHz) the GPU timestamps run about 8.35 times too fast, which
breaks GL_TIMESTAMP and timer queries.

Decode NVCLK the way the old code did through nouveau_hw_get_clock():
the NVPLL coefficients, including the second VCO stage on NV30/NV35
(same register) and NV31/NV36 (0x680570), times the reference clock
from the BIOS PLL limits table. nvkm cannot call into dispnv04, and the
NV04 clk subdev has no read-back, so the decoding is duplicated here.
Keep the firmware values if the PLL cannot be decoded. On PCs this
replaces the VBIOS-programmed ratio with one computed from the same
clock.

On the iMac G4 this programs 1044/125, and PTIMER then agrees with an
NTP server to within 3 ppm over five minutes. Only the single-stage
path was tested; the two-stage decoding follows nouveau_hw_decode_pll().

NV40 has the same problem, but its NVPLL is at 0x4000 and is left for
a separate change.

Fixes: 5a5c7432bbbd ("drm/nouveau/timer: port to subdev interfaces")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c | 46 +++++++++++++++++++++++-
 1 file changed, 45 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
index 0058e856b378..f42d7abf6ad9 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/timer/nv04.c
@@ -24,6 +24,9 @@
 #include "priv.h"
 #include "regsnv04.h"
 
+#include <subdev/bios.h>
+#include <subdev/bios/pll.h>
+
 void
 nv04_timer_time(struct nvkm_timer *tmr, u64 time)
 {
@@ -87,12 +90,53 @@ nv04_timer_intr(struct nvkm_timer *tmr)
 	}
 }
 
+/* Return NVCLK in kHz, decoded from the NVPLL coefficients, or 0. */
+static u32
+nv04_timer_nvclk(struct nvkm_device *device)
+{
+	u32 pll1 = nvkm_rd32(device, 0x680500);
+	u32 N1 = (pll1 >> 8) & 0xff, M1 = pll1 & 0xff;
+	u32 N2 = 1, M2 = 1;
+	u32 log2P = (pll1 >> 16) & 0x7;
+	struct nvbios_pll info;
+
+	if (nvbios_pll_parse(device->bios, 0x680500, &info))
+		info.refclk = device->crystal;
+
+	switch (device->chipset) {
+	case 0x30:
+	case 0x35:
+		/* The second stage's coefficients are in the same register. */
+		M1 &= 0xf;
+		if (pll1 & 0x00000080) {
+			M2 = (pll1 >> 4) & 0x7;
+			N2 = ((pll1 >> 21) & 0x18) | ((pll1 >> 19) & 0x7);
+		}
+		break;
+	case 0x31:
+	case 0x36: {
+		u32 pll2 = nvkm_rd32(device, 0x680570);
+
+		if (pll2 & 0x80000000) {
+			N2 = (pll2 >> 8) & 0xff;
+			M2 = pll2 & 0xff;
+		}
+		break;
+	}
+	}
+
+	if (!M1 || !M2)
+		return 0;
+
+	return info.refclk * N1 * N2 / (M1 * M2) >> log2P;
+}
+
 static void
 nv04_timer_init(struct nvkm_timer *tmr)
 {
 	struct nvkm_subdev *subdev = &tmr->subdev;
 	struct nvkm_device *device = subdev->device;
-	u32 f = 0; /*XXX: nvclk */
+	u32 f = nv04_timer_nvclk(device); /* PTIMER runs from NVCLK before NV41 */
 	u32 n, d;
 
 	/* aim for 31.25MHz, which gives us nanosecond timestamps */

-- 
2.56.1

