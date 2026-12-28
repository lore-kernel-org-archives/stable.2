Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439486;
	b=o4Bq6CGsXVPEzGjEUSDmo6ktKQJEGJx/7W4QWREIvPFON0cKft5rQJdOR3jLUYllWcsE
	 ZquBfaCyXiummFgE0tjwOo9FqnB1KV0Dn9Nh1DuWK2AxOtTiLqIe6JogBFo6h2dNAngk2
	 eoASKVMXt/ZuOtshw/11ovsQwqxdyYNDhPpHS0oRHcoTXAyHMWxTkjGcLk3w3V7ZyAFH/
	 H5DtGBN7SURYs6xPA7hh295bWjEiGV9W+JijwmaFLMAF8N0Mhu9Ck49Ud21P6EvEYGCqr
	 2eEYm+kcfFGKfnpZNZNtlNkKQheaqstMGtD1NAagbEj9jmvfF034qd43d60qC1/GMmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439486;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BbXJEcc3GsknVC9xsp1oJCCe6Yiu+RCafubUQpwjE3c=;
	b=zS3zwtjhKPfEiit+878KzWMMIxGWJZZT1LZSetzFUUlpcVjvZEuU7jDwAe9Rqn/ml68W
	 3ikIjNPKzLc2HDZLU2Q+zF7Ia4+3T6V9bXm8GCb25Qhkp5p4kD3xazVuf7TRMygvHENej
	 ZnTUHP9GToAyQ9/3PoUtZQ6BaZGumH6JWmAIc6WqS9JkgjETQEJOxvQ5YF9MIFygpXGlS
	 ujeCuDfAfVA6XKCP7wU4A8ZLrhuYjpFtbSnokI/DEdfv/WKuPZtVgzXL1PNR1qBEZNp+h
	 eE4V2Fg8na+eqm+fv1EhOitoKBhVD5lbGiN+G2vxYtvva9fHzGE6tX5FPKxh/9bDHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FJM9wxsR;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA64F606A6A8;
	Mon, 28 Dec 2026 06:31:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA64F606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FJM9wxsR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Bb
	XJEcc3GsknVC9xsp1oJCCe6Yiu+RCafubUQpwjE3c=; b=FJM9wxsRwoUhuPGTS2
	mcGkZSspfcAqCAJ52O7zGHmaMvo2tX9tl6mOv+EP9i4TZ31R1+OUTtPK9yK9HyPE
	BkFf/Hv7BxjYmKtyC29foF6qQk6mgSb13drHNrE0VgLKDtWGELpUmbI+DYIu6wjG
	qSV9R+pBX9smnZQREq+hPtB28=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wD3f17jATJre_86Rg--.17986S2;
	Mon, 28 Dec 2026 14:29:56 +0800 (CST)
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
Subject: [PATCH 7/17] ASoC: codecs: wcd938x: fix wrong RDAC HD2 register in HPHL DAC POST_PMD
Date: Mon, 28 Dec 2026 14:29:53 +0800
Message-ID: <20261228062953.1856-1-riverzhou2000@163.com>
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
X-CM-TRANSID:_____wD3f17jATJre_86Rg--.17986S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrtw17tw1DAFWUWw1DKr17KFg_yoW8Jr47p3
	93CrWkJ345Kr1Fy3WSv3Z5Aas7G348uFs3C3Wjy3y5Ars8WrZrWFn3ta4ayFWkXryagrnI
	9FZxCrZ7Jr15K3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j-jjgUUUUU=
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7ATg5GsyAeQinAAA3u

From: Jiekai He <i@seaslug.moe>

wcd938x_codec_hphl_dac_event() programs
WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_L (0x3133) on POST_PMU, but erroneously
writes WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_R (0x3136) on POST_PMD. This
leaves the left channel HD2 resistor divider stuck at 0x82 after
teardown and corrupts the right channel divider if HPHL powers down
while HPHR is active.

Write WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_L in HPHL POST_PMD to match
POST_PMU and wcd937x/wcd939x.

Fixes: 8da9db0cd669 ("ASoC: codecs: wcd938x: add playback dapm widgets")
Signed-off-by: Jiekai He <i@seaslug.moe>
---
 sound/soc/codecs/wcd938x.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/codecs/wcd938x.c b/sound/soc/codecs/wcd938x.c
index 9a9ea37ec..6b553eee2 100644
--- a/sound/soc/codecs/wcd938x.c
+++ b/sound/soc/codecs/wcd938x.c
@@ -506,7 +506,7 @@ static int wcd938x_codec_hphl_dac_event(struct snd_soc_dapm_widget *w,
 		break;
 	case SND_SOC_DAPM_POST_PMD:
 		snd_soc_component_write_field(component,
-			WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_R,
+			WCD938X_HPH_NEW_INT_RDAC_HD2_CTL_L,
 			WCD938X_HPH_RES_DIV_MASK, 0x1);
 		break;
 	}
-- 
2.43.0

