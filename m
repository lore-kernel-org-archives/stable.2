Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876048;
	b=ij8ktiYiRDXHKTRxYVlbgfZpi6rXZq+pbhLi5bHCaMUXAFvBl9VM0fIJk1KZWK2tAnlm
	 AKRu8aRU9K7xM6f4j75tbdvZpuy90lOe9Tb/CritVDq6g0/Onrvg8YivGeiCZyK0Eo2L8
	 ofaP48kLgoeLm7w4eKrQ63tjPUFHICUPhmoxL5C8Gb4gvK6uG0gjJfGgGWU+nJM8K9RaF
	 BXZizLEf7CTKUNbh/T8PbPk05zwUemCtaBdgebZKM+HNek7p+FnjcQ0IY8TUW9uZ2/Xfp
	 yUVIWXkTqh4QAISwk3gcki+abZ35K8Fku1o7Yk6yLLRGxBmBqN1YJMXqmXgnZ6hCIzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
	b=DPvxS6J/Jb1Tfv56uVcodAHU/+U5zXaNycHNSwbHozJvHRJJ7Bhs+qFA2rPEfv+bPE50
	 kUQVCU2E0A3+ycJoK4M5taJuao4xsRMOhDBt1ukShCLbRvfgqyVXmAWb8cuFcEUHivwoO
	 LVeMKgAAFKLuTB+ArY1ab5VM2WST9SkDDftj/u2DGjc7aydC7hOToDR4CQxelslt7GRsc
	 Jw9PKNmURtCbNNkDtMnPkBVCIoXCyQYBMBLDQD5zq1S4FtPhrI0fD+O5VcaSgPovE2WLU
	 S/9lnhn+08Dy4e9YGLwiGKwA8gxShb8KfJZ/SOMuMMZ6tug5hIJ1R0Sp/ITRG/ZS03g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EniZBUlm;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA3BD607958B
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA3BD607958B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EniZBUlm
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ee2f54783bso2004989f8f.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876046; x=1798480846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
        b=EniZBUlmhY39lNg9cBpHaNrbPNoLZ8ka5bh38CCS6WeTfudw3ogwFBktKAL1S8P/80
         G8WkqTpKi23tV7+ZHbGlRAH9xAJyt139R3kgHZDBPDA6ZREfLI/0tl9E5ijNG2co2z91
         woHfcC5+GAvUoilVLItfBmXc+qy/f/9hLJUA2y5lfRm3x1T/J+9UMsSWG1zHlyA7QXaT
         Kc+32ZFHb3AL3uNX/NqcmJeLGt45XBnqtewCf45NXPOSK1r9/BzN+rpkuEr9DVOX7cjr
         t3UnEfb1MnZqinwhFGL1csTLptdpQ2PmjKu0koHAYa6mcJfp9pMVdmzL15tYaeNvvgR+
         EcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876046; x=1798480846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
        b=D1zLiFtvLeIokHKc+ghn3q2TXRTateZ6wf3PkMlPMNWckdxHJ17p5ummjAGKW6byt+
         3BKHo8Es512638KVhmyH0eaxjrSv+wqcCH3eg0NMSv5l7phVTpMvEpXOSS1Twuc3txEw
         hpTSOmHuRyXkwouKF2VNleuZZusyaDR0R31CjXVvpHsrgiE3VdMdqHr7HWFVzTFcI9Ty
         bPcZ5bfcWS8as/v3rKqHeTxU+v3ruElyTUhZ8lAPkaPI2XgaM2dVSWLcZOU1SdbPKsvS
         NVWMsipNKzXy+UHIx/ad/sJwZsLWy/uY4hjCZXpKoigHafIK/Pl+gkQHdQjnDG7fVBLp
         b6iw==
X-Forwarded-Encrypted: i=1; AL+hErFhyG2+OC8TYNRZlCLJAp2odRqsZtDOg/lxydw0oczlJQYNyIHsx33xD2pJd7/88r3uZi6uGus=@vger.kernel.org
X-Gm-Message-State: AB4q+uFm/70kdG0OH3Cz6KK6DjE8jk1ITHJ0qjdZNqOfNEeG37hAc58z
	RGrMOYv8b3G5VsapYYJFBAIRlKr6+pktJ9whT2vJUBXbQ7QUqsuxjU/vmk7uDw==
X-Gm-Gg: AZFdTZe8yirLwCmn+QS2tWSgM8BH7QPhUq6rfwLqUYYUzfbTGPCrCs6Nu4FpcC0rl0l
	KROpqG+oPUrZSAivy0PpOPfvtLLVYQWJt1Ex2sPttsI+bc5YCAl1hhLk8WSR71btyO4D2gcaW2Y
	00HW+iyhHZBEQBV4eJH3Ch8lKn8TsdTMfDnic7b4drTDCjQJ5+fmTrImZCMW0nERE1IxQBsBnRY
	tAU92cay59SfyZHwweaq4W6oHujAP4swXEH08Z9dglXL5/qHcLWNBGZ9h+cXqQg/lYjEW7I+pZp
	PnlGkPBSKEWYbvh8WYvf9Wd0eD3/CpcuZbZs2soWAyv662jF94lZ/5gVZ6NpOtDCI1h+n5mhALR
	r9fcuy8q12Av40Ydm6T9kDx5FeRpIVLJeq9+EZBdBZ2DdR0bSCsR0vyD/RHFGnQ1no9MyWHIGKS
	KXo//Jr6lBbbOa5DVNHEMkVdTVFe6oHjEMWgf9n0WBEjrWypKmk6yJJx42NvMjOoNYRBeU7WqUg
	TXzG1VZo1cM/DSe1TdAn4pR9TrRakvtD1slQz1s3WPeGnsmqBbmEiU+8PY0vCgswJ1OXdyevp2H
	oONV8XPwAskRLsvXDIm/Llm37TfInXEQR2EN5s1/kDIbxNTD3zLobkuoDutfyaYy3A7pJ6yodAU
	dHyH8
X-Received: by 2002:a05:6000:22c4:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4eee4bf615amr11780586f8f.53.1797876045703;
        Mon, 21 Dec 2026 10:00:45 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:677:2b29:4c6:515b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm14704110f8f.19.2026.12.21.10.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:00:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	dri-devel@lists.freedesktop.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Biju Das <biju.das.au@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm: renesas: rz-du: rzg3l_lvds: Fix next_bridge refcount imbalance
Date: Mon, 21 Dec 2026 18:00:40 +0000
Message-ID: <20261221180042.1026724-1-biju.das.au@gmail.com>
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

From: Biju Das <biju.das.jz@bp.renesas.com>

The bridge core drops the reference held on bridge->next_bridge when
the bridge is freed. devm_drm_of_get_bridge() only provides a reference
owned by devres, so storing its result directly in next_bridge leads to
a reference imbalance and a possible use-after-free on unbind. Also,
devm_drm_of_get_bridge() is deprecated.

Switch to of_drm_get_bridge_by_endpoint(), which returns a bridge with
a reference held, to be released by the bridge core on free. Drop the
now unused <drm/drm_of.h> include.

Fixes: 7c4bda20eb0f ("drm: renesas: rz-du: Add support for RZ/G3L LVDS encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
index 99ad6445d359..9cfc753be62a 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
@@ -20,7 +20,6 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
 
 #include "rzg3l_lvds_regs.h"
@@ -223,7 +222,7 @@ static int rzg3l_lvds_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable Runtime PM\n");
 
-	lvds->bridge.next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
+	lvds->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
 	if (IS_ERR(lvds->bridge.next_bridge))
 		return dev_err_probe(dev, PTR_ERR(lvds->bridge.next_bridge),
 				     "Failed to get next bridge\n");
-- 
2.43.0

