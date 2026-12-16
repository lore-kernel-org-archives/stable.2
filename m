Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403635;
	b=XKfcPvwnn1ZXPwEDzVsKozpqY0/yMEQg821aPtNsaHbNoC/Z7PFAVzUAieI0GG3h2ka8
	 55qd+3vJIGpkP+o9SsdY0q2W45jsLY0+DmHp9ht9kmDCQunuus31B59sP1sIGaXrBcfcg
	 dVUv/ss0ACled8TgDDvfGow68RmmYasWoPoO23RSw2qGrYg7vmYn5yB0GacNMLiW1p50P
	 xt6mzGqhg9U8e4Q6iNkeTUl0ZqSh9prFKDNmCUogg4cFI284u2nUDIZ3Y0l5jcqaSAoj8
	 Pyo/aUzxan0CSlnVTd8B335PzS4p3wzFnmGGEJHLhB9ycjvPLyLcTuhCWUm/AkSnhzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403635;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KL+X9Gn37z+u42bSqHf5IXuu1vOfXorwAQEFAPGVOJo=;
	b=FZGcBmu96PohkqoE4Eciap/6CS5Iv2oh4n1CbT3CzzHtD+b6wYmVh2EMkQ9mnNe0L9Ie
	 bSBBOgjsRiAtGEHNeT6ViOMZs2dG6TKM58F0S0zKL2icdybTZsutS7cTbaaDnLsdjW5iG
	 MWBQwZo/ncn584rpmOxgqT3r8ufcoShzJlfJm4tirvQrCxsuC7JJ1y/GyWpDFkrG0Y1ow
	 uZtSyCKDHOUhkdHDKN7ImCzZ5xili3G3V9IXTyX3ApJLzz3qGo6tUV1ntYE6JODJvWU4c
	 3bRsgrrCW2xkOcuR0bIRGlH3yrMO6EIfiXxZFtnIsVA5QjNyewD5aWYX70JQT92rI9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EEA606A31D;
	Wed, 16 Dec 2026 06:47:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89EEA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 7ea6f48cf91c11f19a56ed5b684f684d-20261216
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1358910a-a00e-492f-b127-93073485c253,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:7aeee04fb6705798170062f738fa2785,BulkI
	D:nil,BulkQuantity:0,SF:102|136|850|865|898,TC:nil,Content:0|15|50|99,EDM:
	-3|-100,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,O
	SA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 7ea6f48cf91c11f19a56ed5b684f684d-20261216
X-User: yanglinlin@kylinos.cn
Received: from localhost.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <yanglinlin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 832216796; Wed, 16 Dec 2026 14:47:00 +0800
From: Linlin Yang <yanglinlin@kylinos.cn>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
	Prahlad Valluru <vvalluru@qti.qualcomm.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Linlin Yang <yanglinlin@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH] drm/bridge: lontium-lt8713sx: fix firmware update error handling
Date: Wed, 16 Dec 2026 14:46:45 +0800
Message-Id: <20261216064645.412657-1-yanglinlin@kylinos.cn>
X-Mailer: git-send-email 2.25.1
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

The size of the firmware file is only checked against the 256K upper
limit. A file smaller than 64K wraps fw->size - SZ_64K around in the
second memcpy() of lt8713sx_prepare_firmware_data(), which copies a
huge amount of data and crashes the kernel. The first memcpy() also
reads out of bounds.

The error paths of lt8713sx_prepare_firmware_data() release the
firmware without clearing lt8713sx->fw, so the error path of
lt8713sx_firmware_update() calls release_firmware() on the dangling
pointer, a use-after-free.

Reject firmware files smaller than 64K and clear lt8713sx->fw when
releasing it on the error path.

Fixes: 4037c6adc1f9 ("drm/bridge: add support for lontium lt8713sx bridge driver")
Cc: <stable@vger.kernel.org>
Signed-off-by: Linlin Yang <yanglinlin@kylinos.cn>
---
 drivers/gpu/drm/bridge/lontium-lt8713sx.c | 19 +++++++++++++++----
 1 file changed, 15 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt8713sx.c b/drivers/gpu/drm/bridge/lontium-lt8713sx.c
index 18696b75bec1..6037bb4b34fe 100644
--- a/drivers/gpu/drm/bridge/lontium-lt8713sx.c
+++ b/drivers/gpu/drm/bridge/lontium-lt8713sx.c
@@ -110,16 +110,22 @@ static int lt8713sx_prepare_firmware_data(struct lt8713sx *lt8713sx)
 
 	dev_dbg(lt8713sx->dev, "Firmware size: %zu bytes\n", lt8713sx->fw->size);
 
+	if (lt8713sx->fw->size < SZ_64K) {
+		dev_err(lt8713sx->dev, "Firmware size too small\n");
+		ret = -EINVAL;
+		goto err_release;
+	}
+
 	if (lt8713sx->fw->size > SZ_256K - 1) {
 		dev_err(lt8713sx->dev, "Firmware size exceeds 256KB limit\n");
-		release_firmware(lt8713sx->fw);
-		return -EINVAL;
+		ret = -EINVAL;
+		goto err_release;
 	}
 
 	lt8713sx->fw_buffer = kvmalloc(SZ_256K, GFP_KERNEL);
 	if (!lt8713sx->fw_buffer) {
-		release_firmware(lt8713sx->fw);
-		return -ENOMEM;
+		ret = -ENOMEM;
+		goto err_release;
 	}
 
 	memset(lt8713sx->fw_buffer, 0xff, SZ_256K);
@@ -149,6 +155,11 @@ static int lt8713sx_prepare_firmware_data(struct lt8713sx *lt8713sx)
 			i, lt8713sx->bank_crc_value[i]);
 	}
 	return 0;
+
+err_release:
+	release_firmware(lt8713sx->fw);
+	lt8713sx->fw = NULL;
+	return ret;
 }
 
 static void lt8713sx_config_parameters(struct lt8713sx *lt8713sx)
-- 
2.25.1

