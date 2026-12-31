Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686498;
	b=RcCeg6p1oD9MqMzMtfEyg34TKEc34HV2uPftbtEzmbZrsuCdP5NQ38FoY6EvyRMD0zJz
	 veUkPSxjAjatYmzibkK9peKlp38wcu0CoYF+6gWaAxwdr5RHw2iG8LlOUNGdwR/hIXW9+
	 xdpoPvzYInJsWuoY4/NMNtrfY+wLsrb/msI7GzalaR+PAkaA6W1rBiSKKSW2MVuL/8M77
	 TuR30/ZAJ2i7B1dgxX+sb4Pcfvutt4+Lciigo2dCqzTnMAwcT1A7L6JLANrpuDDN0qWZt
	 +18yVcRlmZlKA8bulc/8gWnpw7OSx2v1NwK6y4Ml1XlyQcItueKy9z7aaG7ZFvQZAWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686498;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BtpuFlilMbj3cSv5RpOLgGQKvH0XD9F0aswBvIl7yKI=;
	b=pXBO7V8iDU+9KLuaYxF9FteEYlCRUu5m0eiYiGnNKeTAFsJOQmTYQEOVKWnN2pWxNyYZ
	 EoRnNrNfp++NuBLi5sZlRocFgsuHwAiz3eSVc3CIcbrpSTnMXqystaAxik0qsmLz0Rg06
	 hFqrQs7Povz8s74SSrU5LI8XfVYJ3vZtU4juUizbF9sEHFMnkY+vxHtSuV4+0gqHp9/OX
	 s8HxHul4f0zxjS9hdWq7Z86Vix5zX2yE1Be4GiGHcq0o1QJu8gV1WRIHFUkYj/++yOpzI
	 EbKL8+5qLFDxyC75U+mARutglT0Z15PpDFyso5h3KQ9UKHaF+EOZ0WU/5jomB0cmQag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0773606A31F;
	Thu, 31 Dec 2026 03:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0773606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 68e104d804c711f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:1ef116b2-4d99-4596-9213-6d0840de03da,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:b270cf387fc55614809c292d13afe90a,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:ni
	l,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES
	:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 68e104d804c711f29a56ed5b684f684d-20261231
X-User: liupeng01@kylinos.cn
Received: from t14 [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <liupeng01@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 530893059; Thu, 31 Dec 2026 11:08:10 +0800
From: liupeng <liupeng01@kylinos.cn>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	liupeng <liupeng01@kylinos.cn>
Subject: [PATCH] drm/nouveau/disp: use trained link config for DP SST watermarks
Date: Thu, 31 Dec 2026 11:07:50 +0800
Message-ID: <20261231030750.17890-1-liupeng01@kylinos.cn>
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

nv50_sor_atomic_enable() trains the DP link with nouveau_dp_train() and
then calls nv50_sor_dp_watermark_sst(), which computes the watermark and
the HBlank/VBlank symbol counts for nvif_outp_dp_sst().  Those values
describe the link that carries the stream, so they must be derived from
the configuration training selected in outp->dp.lt.

The function uses outp->dp.link_bw and outp->dp.link_nr instead, which
nouveau_dp_probe_dpcd() fills from the sink's DPCD MAX_LINK_RATE and
MAX_LANE_COUNT.  When training falls back to a lower rate or lane count,
for example with a marginal cable or an adapter, dp.lt is lower than
dp.link_* and the calculation is sized for a link that does not exist:
for 1920x1080@60 10bpc the function produces hblanksym 1449 and
vblanksym 10241 for 4x810000, but 960 and 6823 for 4x540000.

The nvkm display supervisor already computes the same quantities from
the trained ior->dp values copied by nvkm_dp_train(); the GSP-RM path
added in commit 9e9944449023 ("drm/nouveau/disp/r535: initial support")
is the one that uses the advertised maximum.  Use dp.lt here as well,
and return early when training left no configuration behind (lt.bw or
lt.nr is zero), as commit 449c2357bad7 does in the supervisor.

Measured on a TU116 (GSP-RM 570.144, 7.3.11) with drm.debug=0x106:

  Lenovo T2214sA  DP->VGA  2x270000  1080p60         22 / 266 / 3642
  Samsung G7      DP1.2    4x540000  1080p120 10bpc  25 / 473 / 3405
  Samsung G7      DP1.4    4x810000  1080p60 10bpc   22 / 1449 / 10241

The fallback path was exercised with a test-only change (not part of this
patch) that skips the highest rate when the next lower rate still
satisfies the mode: 1920x1080@60 10bpc advertised 4x810000 and trained at
4x540000 changed from 22/1449/10241 to 22/960/6823, and 1920x1080@120
10bpc trained at 4x540000 changed from 24/715/5114 to 25/473/3405.

An AI coding assistant (OpenAI Codex) was used for the code analysis
and to draft this changelog.  The submitter reviewed the change, ran the
builds and measurements described above, and is responsible for the
submission.

Fixes: 9e9944449023 ("drm/nouveau/disp/r535: initial support")
Cc: stable@vger.kernel.org
Signed-off-by: liupeng <liupeng01@kylinos.cn>

---
 drivers/gpu/drm/nouveau/dispnv50/disp.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/dispnv50/disp.c b/drivers/gpu/drm/nouveau/dispnv50/disp.c
index 9966c02ffecc..c4f7d6286991 100644
--- a/drivers/gpu/drm/nouveau/dispnv50/disp.c
+++ b/drivers/gpu/drm/nouveau/dispnv50/disp.c
@@ -1618,8 +1618,10 @@ static bool
 nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 			  struct nv50_head *head, struct nv50_head_atom *asyh)
 {
+	const u32 link_bw = outp->dp.lt.bw;
+	const u32 link_nr = outp->dp.lt.nr;
 	bool enhancedFraming = outp->dp.dpcd[DP_MAX_LANE_COUNT] & DP_ENHANCED_FRAME_CAP;
-	u64 minRate = outp->dp.link_bw * 1000;
+	u64 minRate = (u64)link_bw * 1000;
 	unsigned tuSize = 64;
 	unsigned waterMark;
 	unsigned hBlankSym;
@@ -1637,7 +1639,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	unsigned DSC_FACTOR = bEnableDsc ? 16 : 1;
 	u64 pixelClockHz = asyh->mode.clock * 1000;
 	u64 PrecisionFactor = 100000, ratioF, watermarkF;
-	u32 numLanesPerLink = outp->dp.link_nr;
+	u32 numLanesPerLink = link_nr;
 	u32 numSymbolsPerLine;
 	u32 BlankingBits;
 	u32 surfaceWidthPerLink;
@@ -1645,22 +1647,23 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	u64 NumBlankingLinkClocks;
 	u32 MinHBlank;
 
+	if (!link_bw || !link_nr)
+		return false;
+
 	if (outp->outp.info.dp.increased_wm) {
 		watermarkAdjust = DP_CONFIG_INCREASED_WATERMARK_ADJUST;
 		watermarkMinimum = DP_CONFIG_INCREASED_WATERMARK_LIMIT;
 	}
 
-	if ((pixelClockHz * depth) >= (8 * minRate * outp->dp.link_nr * DSC_FACTOR))
-	{
+	if ((pixelClockHz * depth) >= (8 * minRate * link_nr * DSC_FACTOR))
 		return false;
-	}
 
 	//
 	// For DSC, if (pclk * bpp) < (1/64 * orclk * 8 * lanes) then some TU may end up with
 	// 0 active symbols. This may cause HW hang. Bug 200379426
 	//
 	if ((bEnableDsc) &&
-	    ((pixelClockHz * depth) < div_u64(8 * minRate * outp->dp.link_nr * DSC_FACTOR, 64)))
+	    ((pixelClockHz * depth) < div_u64(8 * minRate * link_nr * DSC_FACTOR, 64)))
 	{
 		return false;
 	}
@@ -1672,7 +1675,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	//
 	ratioF = div_u64((u64)pixelClockHz * depth * PrecisionFactor, DSC_FACTOR);
 
-	ratioF = div64_u64(ratioF, 8 * minRate * outp->dp.link_nr);
+	ratioF = div64_u64(ratioF, 8 * minRate * link_nr);
 
 	if (PrecisionFactor < ratioF) // Assert if we will end up with a negative number in below
 		return false;
@@ -1683,7 +1686,7 @@ nv50_sor_dp_watermark_sst(struct nouveau_encoder *outp,
 	//
 	//  Bounds check the watermark
 	//
-	numSymbolsPerLine = div_u64(surfaceWidth * depth, 8 * outp->dp.link_nr * DSC_FACTOR);
+	numSymbolsPerLine = div_u64(surfaceWidth * depth, 8 * link_nr * DSC_FACTOR);
 
 	if (WARN_ON(waterMark > 39 || waterMark > numSymbolsPerLine))
 		return false;
-- 
2.53.0
