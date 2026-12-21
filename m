Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=207.46.229.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845089;
	b=ZcUuZDHILp4hfCeFK4pkeV7wg7iyMi5x7BGv8v9K+DYps4BC/mbT+0AwWjDzD5pM7olr
	 H0kizyNdRyETkUvx7Rt+hyv4P2QQuzexkYMnjSWq56DpS55t7Pjb4WXZCL1YHNFhPZxC+
	 vlsMKFscLFH+nEv3uS+u1OQvKB//irBQBOt2qC9gYfu5uuKgeydNyl6zLkpoOvhac/AMn
	 Tn8NrWwFSh/NSpUsrTtjqt6mQCLBYmPMJqNxJVzXTEzXa+L7AB8tVKqBb6diLiFfIJPt3
	 URlNkX7/0wYx2+pNO9MUTB8OnAVGpZ3ycDXH2h2NB9UwZTPUq6XF0LIh1NCiee2xUtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845089;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=QzCrYPUJEOWbAyX2WrgQn5fGOvH4Wr7UHHyGH9rBIcc=;
	b=JCNCOLQaIyLp5Ugd3zZkDEUsNPLzQhDvHs351Q5Ssp7lM8UDaTE4JlvMiu87XjxE1fZi
	 9xWGKCx0WXbWHOveUaFd6CLqwhVVXk0oTa4A99Vpd2wy4yn1kO5yq2jWwBiqoyTkCZUT2
	 EOhPBMBB7h0TWC9YYFz5ydMir19Pxo1CJ5a3TphvJX3gVFf9Vtp+fV/5aZTuvf6T+SW4X
	 86y2yfGaCEw+k/uiA7kGaMFECEtOXCkijayOk1lTJKWeO8r+9LE9g+UqZ2MIlIMdZMkVi
	 LVEBIf0+JoPj3xCHtU+yp6trW81FTw2A6iz+2bAQPRxtfD68NzBmB3l4eD+pbI80msg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=207.46.229.174
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [207.46.229.174])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A3E6606A31A;
	Mon, 21 Dec 2026 09:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3E6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app2 (Coremail) with UTF8SMTP id IQEQrMA2_sdW8ChrXT8NAA--.31304S2;
	Mon, 21 Dec 2026 17:24:38 +0800 (CST)
Received: from pride-PowerEdge-R740.. (unknown [222.20.126.129])
	by gateway (Coremail) with SMTP id _____wAXw1RT8ChrkCIVAA--.4618S2;
	Mon, 21 Dec 2026 17:24:36 +0800 (CST)
From: Quan Sun <m202672221@hust.edu.cn>
To: linux-sound@vger.kernel.org,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz
Cc: tiwai@suse.com,
	geert+renesas@glider.be,
	kuninori.morimoto.gx@renesas.com,
	khanh.le.xr@renesas.com,
	peter.ujfalusi@ti.com,
	briannorris@chromium.org,
	Quan Sun <m202672221@hust.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: ak4613/ak4619/ak4642: use the saved regmap in system suspend/resume
Date: Mon, 21 Dec 2026 17:24:33 +0800
Message-ID: <20261221092433.3016793-1-m202672221@hust.edu.cn>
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
X-CM-TRANSID:IQEQrMA2_sdW8ChrXT8NAA--.31304S2
Authentication-Results: app2; spf=neutral smtp.mail=m202672221@hust.ed
	u.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Xryruw1fWF1rGry3uF4rXwb_yoW7uw18pF
	9YvFZ8Jr4xuF15Zr15tr18ZF1SkryFkFWYy343K34I9rn8tr1vgF1YyF1jvF90krW8CFnx
	Zw1jv34UK3WrG3JanT9S1TB71UUUUb7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUHFb7Iv0xC_Zr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1q6r43M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	W8Jr0_Cr1UMcIj6x8ErcxFaVAv8VW8uFyUJr1UMcIj6xkF7I0En7xvr7AKxVW8Jr0_Cr1U
	McvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCY1x0262kKe7AKxVWUtVW8Zw
	CY02Avz4vE-syl42xK82IYc2Ij64vIr41l42xK82IY6x8ErcxFaVAv8VW8uFyUJr1UMxC2
	0s026xCaFVCjc4AY6r1j6r4UMxCIbckI1I0E14v26r126r1DMI8I3I0E5I8CrVAFwI0_Jr
	0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0E
	wIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JV
	WxJwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Cr0_Gr1UMIIF
	0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvjxUTzVbDUUUU
X-CM-SenderInfo: bpsqjlqxssjio6kx23oohg3hdfq/

The ASoC component suspend/resume callbacks look the regmap up through
dev_get_regmap(), which is a devres lookup.  The component is unregistered
from a devres release callback, after remove_nodes() has detached every
devres node from the device.  Since these callbacks are invoked from the
card device's PM ops (snd_soc_suspend() -> snd_soc_component_suspend()),
not from the codec device's own PM entry point, device_lock() does not
exclude them from an in-progress unbind.  A system suspend/resume racing
a codec unbind can therefore pass a NULL regmap to regcache_cache_only().

ak4619 already keeps the regmap in its private data, so just use it.
ak4613 and ak4642 only kept it in a local probe variable; store it in the
private data there as well.

Fixes: f9ae17ba97e0 ("ASoC: ak4613: Implement suspend callback")
Fixes: d5212d2d50f3 ("ASoC: ak4619: Add suspend and resume callbacks")
Fixes: a2ebd58627e9 ("ASoC: ak4642: Implement suspend callback")
Cc: stable@vger.kernel.org
Signed-off-by: Quan Sun <m202672221@hust.edu.cn>
---
 sound/soc/codecs/ak4613.c | 14 ++++++++------
 sound/soc/codecs/ak4619.c | 12 ++++++------
 sound/soc/codecs/ak4642.c | 14 ++++++++------
 3 files changed, 22 insertions(+), 18 deletions(-)

diff --git a/sound/soc/codecs/ak4613.c b/sound/soc/codecs/ak4613.c
index ea0d8880e0..5d2471f589 100644
--- a/sound/soc/codecs/ak4613.c
+++ b/sound/soc/codecs/ak4613.c
@@ -220,6 +220,7 @@ struct ak4613_interface {
 
 struct ak4613_priv {
 	struct mutex lock;
+	struct regmap *regmap;
 	struct snd_pcm_hw_constraint_list constraint_rates;
 	struct snd_pcm_hw_constraint_list constraint_channels;
 	struct work_struct dummy_write_work;
@@ -792,19 +793,19 @@ static struct snd_soc_dai_driver ak4613_dai = {
 
 static int ak4613_suspend(struct snd_soc_component *component)
 {
-	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+	struct ak4613_priv *priv = snd_soc_component_get_drvdata(component);
 
-	regcache_cache_only(regmap, true);
-	regcache_mark_dirty(regmap);
+	regcache_cache_only(priv->regmap, true);
+	regcache_mark_dirty(priv->regmap);
 	return 0;
 }
 
 static int ak4613_resume(struct snd_soc_component *component)
 {
-	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+	struct ak4613_priv *priv = snd_soc_component_get_drvdata(component);
 
-	regcache_cache_only(regmap, false);
-	return regcache_sync(regmap);
+	regcache_cache_only(priv->regmap, false);
+	return regcache_sync(priv->regmap);
 }
 
 static void ak4613_remove(struct snd_soc_component *component)
@@ -906,6 +907,7 @@ static int ak4613_i2c_probe(struct i2c_client *i2c)
 	regmap = devm_regmap_init_i2c(i2c, regmap_cfg);
 	if (IS_ERR(regmap))
 		return PTR_ERR(regmap);
+	priv->regmap = regmap;
 
 	return devm_snd_soc_register_component(dev, &soc_component_dev_ak4613,
 				      &ak4613_dai, 1);
diff --git a/sound/soc/codecs/ak4619.c b/sound/soc/codecs/ak4619.c
index ab2e68acdc..b8bc4c7179 100644
--- a/sound/soc/codecs/ak4619.c
+++ b/sound/soc/codecs/ak4619.c
@@ -801,19 +801,19 @@ static const struct snd_soc_dai_ops ak4619_dai_ops = {
 
 static int ak4619_suspend(struct snd_soc_component *component)
 {
-	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+	struct ak4619_priv *ak4619 = snd_soc_component_get_drvdata(component);
 
-	regcache_cache_only(regmap, true);
-	regcache_mark_dirty(regmap);
+	regcache_cache_only(ak4619->regmap, true);
+	regcache_mark_dirty(ak4619->regmap);
 	return 0;
 }
 
 static int ak4619_resume(struct snd_soc_component *component)
 {
-	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+	struct ak4619_priv *ak4619 = snd_soc_component_get_drvdata(component);
 
-	regcache_cache_only(regmap, false);
-	return regcache_sync(regmap);
+	regcache_cache_only(ak4619->regmap, false);
+	return regcache_sync(ak4619->regmap);
 }
 
 static const struct snd_soc_component_driver soc_component_dev_ak4619 = {
diff --git a/sound/soc/codecs/ak4642.c b/sound/soc/codecs/ak4642.c
index 4d228e97e2..d8a0ed4294 100644
--- a/sound/soc/codecs/ak4642.c
+++ b/sound/soc/codecs/ak4642.c
@@ -143,6 +143,7 @@ struct ak4642_drvdata {
 struct ak4642_priv {
 	const struct ak4642_drvdata *drvdata;
 	struct clk *mcko;
+	struct regmap *regmap;
 };
 
 /*
@@ -527,19 +528,19 @@ static struct snd_soc_dai_driver ak4642_dai = {
 
 static int ak4642_suspend(struct snd_soc_component *component)
 {
-	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+	struct ak4642_priv *priv = snd_soc_component_get_drvdata(component);
 
-	regcache_cache_only(regmap, true);
-	regcache_mark_dirty(regmap);
+	regcache_cache_only(priv->regmap, true);
+	regcache_mark_dirty(priv->regmap);
 	return 0;
 }
 
 static int ak4642_resume(struct snd_soc_component *component)
 {
-	struct regmap *regmap = dev_get_regmap(component->dev, NULL);
+	struct ak4642_priv *priv = snd_soc_component_get_drvdata(component);
 
-	regcache_cache_only(regmap, false);
-	return regcache_sync(regmap);
+	regcache_cache_only(priv->regmap, false);
+	return regcache_sync(priv->regmap);
 }
 static int ak4642_probe(struct snd_soc_component *component)
 {
@@ -665,6 +666,7 @@ static int ak4642_i2c_probe(struct i2c_client *i2c)
 	regmap = devm_regmap_init_i2c(i2c, drvdata->regmap_config);
 	if (IS_ERR(regmap))
 		return PTR_ERR(regmap);
+	priv->regmap = regmap;
 
 	return devm_snd_soc_register_component(dev,
 				&soc_component_dev_ak4642, &ak4642_dai, 1);

base-commit: 649e54c0362dfeaec1a2cd8d41331ffc93a471d4
-- 
2.43.0

