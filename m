Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236967;
	b=2CVZD98uJxYmoxmvt8gHoDJuqIgm5kN+W9x1e3MPjcCk51bL3s1F+58mXBhuvvdZUtdq
	 JR/wz7Izesb7/tLZ2Hb0a86wNzAtxheT+3GdBzm7t9CKC4ID3bXM3DdeN50bE0YqKVbbj
	 5Ewd47AF7nTqmT9JDe2/xLTdQ3RdlLeot4NT0yKUyLmAZA8ddQjzNW4H0vUgseqnQ++ED
	 iXj7yj5uq6PpRGyLOIFzvmDYgIQOC8kGmahhMOluONiJJ4ZG7BHTHDKhcGDYtprU7YJgq
	 Hmu/FGk3KbzBwVIIS8qlGeEE8L8R8dLHvzwoZVSz4UmaAPZ81H3yHS1whiE5YcX0ncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236967;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=/zL9J0S5pgfamUtU6TVFMHEkpEJ36+qahXPT6Y7+Z70=;
	b=ikE+KcEK4et2eNRiyDcAiekV689B28YjlJPabG+fpUOjaRy0JH4/23XDS3dTGYsdg+PH
	 ChAyK/0p3kskVDqaEoiAzrJBp1BUjYF+p1qCPn8LcIh+2AMNQl9zbxL8zqXtvJlORN82I
	 NrtS01J3fS3tjMKj8CfPAP4hq+I7ueNc4yWAHwR6FXKeQkUr7HF3TaNFRauf1x191bjw4
	 JAjEMOlbNAqrY8m7l2SM/QVkdmXWyqQMpykNcIMhKMx/pv6LhJ7M8RePq/7NGxbuqunt+
	 LMyj2vKWRwHacM5I4d7K5YxqK8AgtPYfnaz/1ndsqlZ7LVtUkURlOCHbLTqVqgdYvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.pku.edu.cn;
	spf=pass smtp.mailfrom=stu.pku.edu.cn;
	dkim=pass header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vy4Wb9xx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 560CD606A693;
	Mon, 14 Dec 2026 08:29:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 560CD606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.pku.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=stu.pku.edu.cn header.i=@stu.pku.edu.cn header.a=rsa-sha256 header.s=default header.b=Vy4Wb9xx
Received: from AAStation.lan (unknown [58.206.232.49])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70d386178;
	Mon, 14 Dec 2026 16:29:22 +0800 (GMT+08:00)
From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	dri-devel@lists.freedesktop.org
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Michal Simek <michal.simek@amd.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm: xlnx: zynqmp_dpsub: fix the audio drvdata lookup
Date: Mon, 14 Dec 2026 16:29:22 +0800
Message-ID: <20261214082922.2497339-1-yuanfuxie@stu.pku.edu.cn>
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
X-HM-Tid: 0aa273abb67803a1kunmdc9d73a9190278
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHRoZVhpCSUsZSxlJTUhLGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlOQ1VJS01VSUhJVU9CWVdZFhoPEhUdFFlBWU9LSFVKS0lCQ0
	NMVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Vy4Wb9xxnWTNBgQSb3cVUxgXfb7ITW417YV2dGsxPqx8cMk3nzxSOfKIl0X1ti2RBg12iHCfV9gy0v2gkxIy+LOZ2zrUZRfX+h5V78s7wD0kqQOG2/O3kexxToUlyF+NpDWKEnOSJUqRf2V8ALO+de5exfZfFrg/PVHhhfFcwmQ=; s=default; c=relaxed/relaxed; d=stu.pku.edu.cn; v=1;
	bh=/zL9J0S5pgfamUtU6TVFMHEkpEJ36+qahXPT6Y7+Z70=;
	h=date:mime-version:subject:message-id:from;

snd_soc_register_card() overwrites the DP device's driver data with the
snd_soc_card while it exposes the ALSA control and PCM devices, so the
volume read/write callbacks and dp_dai_hw_params()/hw_free(), which
fetch the zynqmp_dpsub pointer with dev_get_drvdata(), operate on the
wrong object while the card is being registered.

Store the dpsub backpointer in the card's private data and read it back
from component->card and rtd->card in the callbacks instead.

Fixes: 3ec5c1579305 ("drm: xlnx: zynqmp_dpsub: Add DP audio support")
Cc: stable@vger.kernel.org
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
---

Compile-tested (default and W=1) with the patch on v7.3
(c03c1a14507d), with the required ASoC and clock options enabled; no
new warnings.  The patch applies to v7.4-rc6 (292ac9b693fa) and to the
master snapshot b3b75d4f18c4.  Runtime testing was not possible: the
shared test kernel cannot link the module, and reaching
zynqmp_audio_init() needs a ZynqMP DP device with clocks, resets and
DMA.  checkpatch --strict is clean.

 drivers/gpu/drm/xlnx/zynqmp_dp_audio.c | 21 +++++++++++----------
 1 file changed, 11 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c b/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
index 1a46a046103f..afc5c6801bf1 100644
--- a/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
+++ b/drivers/gpu/drm/xlnx/zynqmp_dp_audio.c
@@ -31,6 +31,7 @@
 
 struct zynqmp_dpsub_audio {
 	void __iomem *base;
+	struct zynqmp_dpsub *dpsub;
 
 	struct snd_soc_card card;
 
@@ -102,9 +103,8 @@ static int dp_dai_hw_params(struct snd_pcm_substream *substream,
 			    struct snd_soc_dai *socdai)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct zynqmp_dpsub *dpsub =
-		snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
-	struct zynqmp_dpsub_audio *audio = dpsub->audio;
+	struct zynqmp_dpsub_audio *audio = snd_soc_card_get_drvdata(rtd->card);
+	struct zynqmp_dpsub *dpsub = audio->dpsub;
 	int ret;
 	u32 sample_rate;
 	struct snd_aes_iec958 iec = { 0 };
@@ -194,9 +194,8 @@ static int dp_dai_hw_free(struct snd_pcm_substream *substream,
 			  struct snd_soc_dai *socdai)
 {
 	struct snd_soc_pcm_runtime *rtd = snd_soc_substream_to_rtd(substream);
-	struct zynqmp_dpsub *dpsub =
-		snd_soc_dai_get_drvdata(snd_soc_rtd_to_cpu(rtd, 0));
-	struct zynqmp_dpsub_audio *audio = dpsub->audio;
+	struct zynqmp_dpsub_audio *audio = snd_soc_card_get_drvdata(rtd->card);
+	struct zynqmp_dpsub *dpsub = audio->dpsub;
 
 	guard(mutex)(&audio->enable_lock);
 
@@ -262,8 +261,8 @@ static const struct snd_kcontrol_new zynqmp_dp_snd_controls[] = {
 static unsigned int zynqmp_dp_dai_read(struct snd_soc_component *component,
 				       unsigned int reg)
 {
-	struct zynqmp_dpsub *dpsub = dev_get_drvdata(component->dev);
-	struct zynqmp_dpsub_audio *audio = dpsub->audio;
+	struct zynqmp_dpsub_audio *audio =
+		snd_soc_card_get_drvdata(component->card);
 
 	return audio->volumes[reg];
 }
@@ -271,8 +270,8 @@ static unsigned int zynqmp_dp_dai_read(struct snd_soc_component *component,
 static int zynqmp_dp_dai_write(struct snd_soc_component *component,
 			       unsigned int reg, unsigned int val)
 {
-	struct zynqmp_dpsub *dpsub = dev_get_drvdata(component->dev);
-	struct zynqmp_dpsub_audio *audio = dpsub->audio;
+	struct zynqmp_dpsub_audio *audio =
+		snd_soc_card_get_drvdata(component->card);
 
 	guard(mutex)(&audio->enable_lock);
 
@@ -313,6 +312,7 @@ int zynqmp_audio_init(struct zynqmp_dpsub *dpsub)
 		return -ENOMEM;
 
 	dpsub->audio = audio;
+	audio->dpsub = dpsub;
 
 	mutex_init(&audio->enable_lock);
 
@@ -414,6 +414,7 @@ int zynqmp_audio_init(struct zynqmp_dpsub *dpsub)
 	 * HACK: devm_snd_soc_register_card() overwrites current drvdata
 	 * so we need to hack it back.
 	 */
+	snd_soc_card_set_drvdata(card, audio);
 	dev_data = dev_get_drvdata(dev);
 	ret = devm_snd_soc_register_card(dev, card);
 	dev_set_drvdata(dev, dev_data);
-- 
2.43.0
