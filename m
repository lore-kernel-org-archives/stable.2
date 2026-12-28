Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439501;
	b=Khy5CA8fWpwK8KLPP2jPP3FvRiE4VI+xNwLP2OKAr+91cHOCogl/H9dhmAv5Pd+ctfPz
	 3GtTsEZHaDg4fOAxjelgJ224VcrvQmopN3bGUKwo1+5kOmVA517q/hU1jbVPE3lVUW2Xq
	 jta1ogTupOJ3HPhmhMTjm6dIpvKeCSPktnF35EnQ+bYvD7jgpBXcEK6WbryBTyNtEmPfl
	 Dl/MmGFvO61E0KAAxbVeiWb+MDGG7+l/XC6Z7fuOIYFOOYD07g+yULvAsVtLXxHhva3Qc
	 UDE+GQk7e1sGcuMTxt2I9V2zQU/aOeouuZJ6AOwkhucY68cavprSQ+ErYfLRBxJ0OBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439501;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=MfJKq1bjBgD/WNXCn5ZlA1YNwAM5hf0Lj69Iy+XP0D4=;
	b=dqfBlWI0RthmmialT3YrjLEi/unvVFyY9aO3qnG7CzZNWi+RsPDpe7wwVoui50KzqHFa
	 mlY1vkndXLNimNZH1eXRp60hf4HH7uVC3uKNsWIgR3y7LIoBmN2GLJFI3t4Rryt1VFtsG
	 IiWi0cr8LdEB48eouw+Lb0Dt//5+O++Z81aOOjHl7O0qPJKKyjU3XSEhc3cvCukFPXb1s
	 G6dhr4+X3WeWkXr98Q/NasgtdybjNAWOCrcsBJ6gOEtkPgr4HlT6rB077eXb3Wry8BI41
	 PQeBsHV9NaXIpUGqOlYXbYM72SVlAkBMA0wGUKBBduUo68SHcc4+lBspMg+10ncW/hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lle+PxST;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F57E606A695;
	Mon, 28 Dec 2026 06:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F57E606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=lle+PxST
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Mf
	JKq1bjBgD/WNXCn5ZlA1YNwAM5hf0Lj69Iy+XP0D4=; b=lle+PxSTzKeML7rLIn
	myALqQRmoiYK58yM4YX62b41ZKOx74Yxv31RZu+K5JvYLS5XnqNPCNjNtXecWR9D
	N8sO/l2EGf9pRStyz3GtJXJ9sFbcEY3AyAfnLhZKQh0Kdv37ae4z3KVnCk74+63t
	x6KA+DOdp5vaiK7UrD072zrf8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3X9jhATJrKcVZRg--.2115S2;
	Mon, 28 Dec 2026 14:29:54 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: vkoul@kernel.org
Cc: yung-chuan.liao@linux.intel.com,
	pierre-louis.bossart@linux.dev,
	srini@kernel.org,
	david.rhodes@cirrus.com,
	rf@opensource.cirrus.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	i@seaslug.moe,
	j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	arpith99@gmail.com,
	hverkuil+cisco@kernel.org,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	alsa-devel@alsa-project.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 6/17] ASoC: codecs: wcd-clsh-v2: track active states as bitmask and guard v3 transitions
Date: Mon, 28 Dec 2026 14:29:50 +0800
Message-ID: <20261228062950.1842-1-riverzhou2000@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <03-audio-cover-20261228@163.com>
References: <03-audio-cover-20261228@163.com>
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
X-CM-TRANSID:_____wD3X9jhATJrKcVZRg--.2115S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFy8Jw45Wr17XF15Wr17Jrb_yoW5ArWDpr
	s5Gr4Ska4UJ3s5KF13Xr18Xas0kws7Xw4UtFyY934fCa45JryFyF9xK347KFsxAry8Xrnr
	Ka1Uur4DZa10qF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jd5rcUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wLf42syAeLs6wAA3o

From: Jiekai He <i@seaslug.moe>

wcd_clsh_ctrl_set_state() overwrites ctrl->state with the single
requested state on both enable and disable instead of updating it as a
bitmask, breaking callers such as wcd9335 that query
wcd_clsh_ctrl_get_state() with bitmask tests.

On Class-H v3 codecs (WCD937x/WCD938x/WCD939x), unconditionally invoking
_wcd_clsh_ctrl_set_state() on every channel also causes stereo playback
to re-run wcd_clsh_v3_force_iq_ctl(enable=true) on the second channel
(writing CLASSH_MODE_2=0x1C and CLASSH_MODE_3=0x02) while
wcd_clsh_v3_buck_ctrl() skips releasing force_iq because ++buck_users is
already 2, leaving Class-H dynamic tracking stuck in startup force_iq
mode throughout stereo playback. Asymmetric single-channel teardown
likewise resets shared HPH/flyback/buck mode registers to CLS_H_NORMAL
while the remaining channel is still active.

Track active endpoints in ctrl->state using bitmask set/clear. Keep
per-call dispatch for v2 codecs (< WCD937X), where multiple lineout
widgets share WCD_CLSH_STATE_LO, and for v3 codecs (>= WCD937X) invoke
_wcd_clsh_ctrl_set_state() only on IDLE -> active and last active ->
IDLE transitions.

Fixes: cc2e324d39b2 ("ASoC: wcd9335: add CLASS-H Controller support")
Fixes: 19c5d1f6a0c3 ("ASoC: codecs: wcd-clsh: add new version support")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/codecs/wcd-clsh-v2.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/sound/soc/codecs/wcd-clsh-v2.c b/sound/soc/codecs/wcd-clsh-v2.c
index 62ca22ea0..0c36f3213 100644
--- a/sound/soc/codecs/wcd-clsh-v2.c
+++ b/sound/soc/codecs/wcd-clsh-v2.c
@@ -847,6 +847,8 @@ int wcd_clsh_ctrl_set_state(struct wcd_clsh_ctrl *ctrl,
 			    enum wcd_clsh_mode mode)
 {
 	struct snd_soc_component *comp = ctrl->comp;
+	int old_state = ctrl->state;
+	int new_state;
 
 	if (!wcd_clsh_is_state_valid(nstate)) {
 		dev_err(comp->dev, "Class-H not a valid new state:\n");
@@ -855,14 +857,20 @@ int wcd_clsh_ctrl_set_state(struct wcd_clsh_ctrl *ctrl,
 
 	switch (clsh_event) {
 	case WCD_CLSH_EVENT_PRE_DAC:
-		_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_ENABLE, mode);
+		new_state = old_state | nstate;
+		ctrl->state = new_state;
+		if (ctrl->codec_version < WCD937X ||
+		    (old_state == WCD_CLSH_STATE_IDLE && new_state != old_state))
+			_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_ENABLE, mode);
 		break;
 	case WCD_CLSH_EVENT_POST_PA:
-		_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_DISABLE, mode);
+		new_state = old_state & ~nstate;
+		ctrl->state = new_state;
+		if (ctrl->codec_version < WCD937X ||
+		    (new_state == WCD_CLSH_STATE_IDLE && new_state != old_state))
+			_wcd_clsh_ctrl_set_state(ctrl, nstate, CLSH_REQ_DISABLE, mode);
 		break;
 	}
-
-	ctrl->state = nstate;
 	ctrl->mode = mode;
 
 	return 0;
-- 
2.43.0

