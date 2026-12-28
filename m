Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439461;
	b=dOVcyM+buMkk+0YNLrs6ozjUGwAYZO7O2qr9elwSI3vnd6rA4dhFq4BkI1vAMCI3JmeY
	 XKZ5A0waONkZIqEMljPKxGAqNvyABLWU0S31khJqCNxzItNNde51vh7O8WmxNeTAESc6H
	 pJ6SDX/1BCvpLOuTS7umVMRnXQCbyXrQWqpQtNmfm9TV0gJB4p7QAjLwE3JybwPmLNeB3
	 8GT/EFW2dwaDUyAazGSiJdoGvdnQqFe4nQMlmQ/SV6BmQ78KR93vqEI4vRAKir26kQnqb
	 0LanWF7hO8wkRP4eeu2jNPjO8PWUAtZlGeQuKJP1nWQZbYW1tpKhIz9RekPO3JySrWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439461;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HiCCDP4Xtc+BbIC38PE/8HyCqKqwZsOr5qPLPZT4+rs=;
	b=NfpjyGVkYSE6Ozq9KSuHx5afUEm80pf0OS5yDXlryZwPdJKINvTfm9CX6nIr/opYzPzn
	 imRuHJF25k0L7ry3G3RZ7DXEHS/3+UAv+enHYSBYJhTXJpUogMFwcm0FSMTr3J4LwnYsC
	 4le4YOBb+GzxAq30xeKLiqZB8vmXC63J65YF8eZqlqmEscC3BlGKmJYfQaj5Li6NL3nvw
	 gBHsJwxBhLhWut2m1XhrfVMusbCcglN2mxeiMDmwU2FEq8+OrsxqZG/jmLl+iOfhPrPtB
	 Q47Ib82i9zsVblsrJxVhuF88Khfq5ZNt4Xc/v7ptVRqtyDF9pt4T49FlsY5vIqQMSXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jDH0Pqw+;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60702606A683;
	Mon, 28 Dec 2026 06:30:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60702606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=jDH0Pqw+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Hi
	CCDP4Xtc+BbIC38PE/8HyCqKqwZsOr5qPLPZT4+rs=; b=jDH0Pqw+yrZCBQcPvL
	pu/ipmIhsqz9wPuPC8X9o8bMCAMH2dX3/KgHfo/e14o45Blb6o5Q0KuRlvZXUu2+
	LPCWZguvVRCjGYvoGTJXmaG1c6ts0E9hJXC0tCH7CqYzxU5irkrlToTwfoX8LJfi
	6SH1+z8mRDQ2B3ClTaevj/Avs=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgBnZ3DfATJrh16RMw--.13053S2;
	Mon, 28 Dec 2026 14:29:52 +0800 (CST)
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
Subject: [PATCH 5/17] ASoC: qcom: common: set ignore_pmdown_time on DPCM frontends
Date: Mon, 28 Dec 2026 14:29:48 +0800
Message-ID: <20261228062948.1828-1-riverzhou2000@163.com>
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
X-CM-TRANSID:PCgvCgBnZ3DfATJrh16RMw--.13053S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJr17JFyDZw13XryxZFW3trb_yoW8WF4Dpa
	s2kan8CayxtF109a1ktw18Xa4UXa4rAFW7Aa1DCrW0ywnxWryay347K3sYkr95Wr93Wr17
	Aryjq34rWF98AFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-jjgUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC6wDf42syAeDspQAA3m

From: Jiekai He <i@seaslug.moe>

qcom_snd_parse_of() sets link->ignore_pmdown_time = 1 only for DPCM
backends, leaving DPCM frontends (which bind snd-soc-dummy with
.use_pmdown_time = 1) on the default 5000 ms delayed DAPM powerdown.

During stream teardown (hw_free -> close), the frontend DAPM widget
stays active through hw_free, keeping downstream WCD9385 headphone PAs
powered while qcom_snd_sdw_hw_free() disables and deprepares the
SoundWire stream, and only powering down the PA in close() after
q6afe_port_stop() and sdw_release_stream(). This defeats WCD9385
hardware CNP ramping and causes an audible teardown pop on suspend and
rate switches.

Move link->ignore_pmdown_time = 1 into the shared DPCM block
(if (platform || !codec)) so frontends power down synchronously before
SoundWire/AFE teardown.

Fixes: c149982c0176 ("ASoC: qcom: common: Parse common bindings for QCOM sound cards")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/qcom/common.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/qcom/common.c b/sound/soc/qcom/common.c
index 83b745f61..6eb538b3f 100644
--- a/sound/soc/qcom/common.c
+++ b/sound/soc/qcom/common.c
@@ -299,7 +299,6 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 			if (platform) {
 				/* DPCM backend */
 				link->no_pcm = 1;
-				link->ignore_pmdown_time = 1;
 			}
 		} else {
 			/* DPCM frontend */
@@ -312,6 +311,7 @@ int qcom_snd_parse_of(struct snd_soc_card *card)
 			/* DPCM */
 			link->ignore_suspend = 1;
 			link->nonatomic = 1;
+			link->ignore_pmdown_time = 1;
 		}
 
 		link->stream_name = link->name;
-- 
2.43.0

