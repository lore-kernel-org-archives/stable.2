Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439511;
	b=lvnodpSfvzffurF8WAVRdLI7ue/cSRj4jtk+vlW0FrlQ4WWaV2gU+Ir04SDPMnBaG5R0
	 /xttIKTtEFLyKs/s7j7kyOB/b2eCatH0eB1vfu7yt3yxGJIxh13mKDnG2pT4Bfnr50cJ/
	 1cpw4AfjEPgLuDe6beSPAb0ozkPDRydjVqJLtuGh/zrtH4UaN5JfY+Gk0+8V9CqIRe/C1
	 yqGxLJD6h2USyu/HAwYn8EDSHn271TlSvtBlsFCg/Utznr31ZFTXDQDGih06uwvtXnv0w
	 ggawL7Z//qXuqDfGPlxqwjt8kaIzpY0QVcrXD0zl7sDQuK6apTkLTipUI29hSY0gceQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439511;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=e9+150oAUSpANbU+9N22sFqcrZNNokgFvNUKqWEuzPw=;
	b=wTbdspnTarom3cmJ7rApp+KhfZUC5AqhQyPD3MvJ6bbgGQkSnTZLSFLl6sBqbwbBB+IS
	 N/hLRflWhjAlAi9cR5E7Jysw7NMS/z3GKrJqsB09tePxluKFLIF25pa+mTrq66Kw+exGB
	 YTZEyIXFZ8RKz9A/kf0lE4KeaTJs1sJnYbVa1FMXFk7uZFmWj3mRNPv8gjySCgaM3XhOZ
	 3F1HK1ulDDPqSGB/f4XMW82fUtrqSrS6/2nNkTXPKRB0B1LD3QIHS9muup9ElkOoJROhs
	 HpYi6bcedhX5xfO67TloAt16lZwre3hNx8HnI5Tw7o5vlT5793vW5jhsJ7vnjx26++g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U5fo5U6w;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACFD606A68A;
	Mon, 28 Dec 2026 06:31:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ACFD606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=U5fo5U6w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=e9
	+150oAUSpANbU+9N22sFqcrZNNokgFvNUKqWEuzPw=; b=U5fo5U6w9aZsRv5yQ7
	fQ6bF3s1AkbV+xW+iwu+SEzj/g7r9+TXzRjzOwUioAHymgjvU+9XcSD7Xm3kYuzG
	qB7DXgN6cLrGoF6AOxUNV8WqBuImiTv0iVxZDtNn8TAImMTL+4NH74S6qlS0BwOQ
	KiP9jjuz8IDfnuksrafhP+Jg8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgCHaRjlATJrOBE5Ng--.11454S2;
	Mon, 28 Dec 2026 14:29:58 +0800 (CST)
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
Subject: [PATCH 8/17] soundwire: qcom: follow PCM sample width on RX and keep 1-bit PDM on TX
Date: Mon, 28 Dec 2026 14:29:55 +0800
Message-ID: <20261228062955.1870-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PSgvCgCHaRjlATJrOBE5Ng--.11454S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWr17Cr43CFW3JF1UAw13Arb_yoW7Jw1rpa
	1kua9Yv3yUJF10yr13JayFvFZ3C3yIkrW29ryUK34UAw4YyFyYyF1vkFyFyFZ3JFWDWry7
	GF98Zw4UWF13ArUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-jjgUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wfg5GsyAeftigAA3w

From: Jiekai He <i@seaslug.moe>

Allow Qualcomm SoundWire RX playback streams to program their negotiated
PCM sample width (16/24/32-bit, 8-192 kHz) instead of clamping to 1-bit
PDM, while preserving 1-bit PDM (bps = 1) and the word_length !=
SWR_INVALID_PARAM guard on capture/TX streams (swr2 WCD9385 AMIC PDM).

Verified on Lenovo Legion Y700 (TB-9707F, SM8250) across 48/96 kHz
24-bit headphone playback and dual-mic 8/48 kHz capture
(records/audio/226, 227, 229, 237, 238).

Signed-off-by: Jiekai He <i@seaslug.moe>
---
 drivers/soundwire/Kconfig      |  1 +
 drivers/soundwire/qcom.c       | 36 +++++++++++++++++++++++++++-------
 sound/soc/codecs/wcd938x-sdw.c |  5 ++++-
 3 files changed, 34 insertions(+), 8 deletions(-)

diff --git a/drivers/soundwire/Kconfig b/drivers/soundwire/Kconfig
index 196a7daaa..6de8b2b93 100644
--- a/drivers/soundwire/Kconfig
+++ b/drivers/soundwire/Kconfig
@@ -50,6 +50,7 @@ config SOUNDWIRE_INTEL
 config SOUNDWIRE_QCOM
 	tristate "Qualcomm SoundWire Master driver"
 	imply SLIMBUS
+	select SOUNDWIRE_GENERIC_ALLOCATION
 	depends on SND_SOC
 	help
 	  SoundWire Qualcomm Master driver.
diff --git a/drivers/soundwire/qcom.c b/drivers/soundwire/qcom.c
index c5e48e8a8..267fcb1cc 100644
--- a/drivers/soundwire/qcom.c
+++ b/drivers/soundwire/qcom.c
@@ -1149,6 +1149,19 @@ static const struct sdw_master_ops qcom_swrm_ops = {
 	.pre_bank_switch = qcom_swrm_pre_bank_switch,
 };
 
+static unsigned int qcom_swrm_port_bps(struct sdw_stream_runtime *stream,
+					 const struct qcom_swrm_port_config *pcfg)
+{
+	/*
+	 * PCM streams must use the negotiated sample width. The DT
+	 * qcom,ports-word-length values are placeholders inherited from
+	 * the PDM use case and would otherwise clamp PCM to that width.
+	 */
+	if (stream->type == SDW_STREAM_PCM && stream->params.bps)
+		return stream->params.bps;
+	return pcfg->word_length + 1;
+}
+
 static int qcom_swrm_compute_params(struct sdw_bus *bus, struct sdw_stream_runtime *stream)
 {
 	struct qcom_swrm_ctrl *ctrl = to_qcom_sdw(bus);
@@ -1166,7 +1179,8 @@ static int qcom_swrm_compute_params(struct sdw_bus *bus, struct sdw_stream_runti
 			p_rt->transport_params.port_num = p_rt->num;
 			if (pcfg->word_length != SWR_INVALID_PARAM) {
 				sdw_fill_port_params(&p_rt->port_params,
-					     p_rt->num,  pcfg->word_length + 1,
+					     p_rt->num,
+					     qcom_swrm_port_bps(stream, pcfg),
 					     SDW_PORT_FLOW_MODE_ISOCH,
 					     SDW_PORT_DATA_MODE_NORMAL);
 			}
@@ -1196,7 +1210,7 @@ static int qcom_swrm_compute_params(struct sdw_bus *bus, struct sdw_stream_runti
 				if (pcfg->word_length != SWR_INVALID_PARAM) {
 					sdw_fill_port_params(&p_rt->port_params,
 						     p_rt->num,
-						     pcfg->word_length + 1,
+						     qcom_swrm_port_bps(stream, pcfg),
 						     SDW_PORT_FLOW_MODE_ISOCH,
 						     SDW_PORT_DATA_MODE_NORMAL);
 				}
@@ -1253,11 +1267,16 @@ static int qcom_swrm_stream_alloc_ports(struct qcom_swrm_ctrl *ctrl,
 	else
 		sconfig.direction = SDW_DATA_DIR_RX;
 
-	/* hw parameters will be ignored as we only support PDM */
+	/*
+	 * ch_count is still taken from the PDM assumption, but the sample
+	 * width must follow the negotiated PCM format: the SoundWire DP
+	 * block length is programmed from stream->params.bps and a fixed
+	 * value truncates 24-bit playback.
+	 */
 	sconfig.ch_count = 1;
 	sconfig.frame_rate = params_rate(params);
 	sconfig.type = stream->type;
-	sconfig.bps = 1;
+	sconfig.bps = (direction == SNDRV_PCM_STREAM_CAPTURE) ? 1 : params_width(params);
 
 	guard(mutex)(&ctrl->port_lock);
 
@@ -1417,9 +1436,12 @@ static int qcom_swrm_register_dais(struct qcom_swrm_ctrl *ctrl)
 			stream = &dais[i].capture;
 
 		stream->channels_min = 1;
-		stream->channels_max = 1;
-		stream->rates = SNDRV_PCM_RATE_48000;
-		stream->formats = SNDRV_PCM_FMTBIT_S16_LE;
+		stream->channels_max = 8;
+		stream->rates = SNDRV_PCM_RATE_8000_192000;
+		stream->formats = SNDRV_PCM_FMTBIT_S16_LE |
+				  SNDRV_PCM_FMTBIT_S24_LE |
+				  SNDRV_PCM_FMTBIT_S24_3LE |
+				  SNDRV_PCM_FMTBIT_S32_LE;
 
 		dais[i].ops = &qcom_swrm_pdm_dai_ops;
 		dais[i].id = i;
diff --git a/sound/soc/codecs/wcd938x-sdw.c b/sound/soc/codecs/wcd938x-sdw.c
index e5ad36841..4901244f7 100644
--- a/sound/soc/codecs/wcd938x-sdw.c
+++ b/sound/soc/codecs/wcd938x-sdw.c
@@ -17,6 +17,7 @@
 #include <linux/regmap.h>
 #include <sound/soc.h>
 #include <sound/soc-dapm.h>
+#include <sound/pcm_params.h>
 #include "wcd938x.h"
 #include "wcd-common.h"
 
@@ -105,7 +106,9 @@ int wcd938x_sdw_hw_params(struct wcd938x_sdw_priv *wcd,
 		wcd->active_ports++;
 	}
 
-	wcd->sconfig.bps = 1;
+	/* PCM: follow the negotiated sample width so the SoundWire
+	 * stream config matches the master side. */
+	wcd->sconfig.bps = wcd->is_tx ? 1 : params_width(params);
 	wcd->sconfig.frame_rate =  params_rate(params);
 	if (wcd->is_tx)
 		wcd->sconfig.direction = SDW_DATA_DIR_TX;
-- 
2.43.0

