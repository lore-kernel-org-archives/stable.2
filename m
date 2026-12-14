Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254986;
	b=rQFqSGiPkWSSoQNE7UGyyJZmd4VTdtUcjJ/O7XK7doMqifRitNiEH5b08rLdK8w+QJnx
	 mZxoBo8tVoPpEnGOtZHnz2q308ihLbGk0AhZG3GrvGZ3B8UZSHMpFB8ItEHTbl9nopKhh
	 VqeY3ZWcD7iBNXyUtyZh01aUBRSdBcEo0tbqtuaVpw0KHrb291GjFnuKp9ejwt3fpMXnM
	 gdtYhf7lSOz5Aevt8Lg6mA7cIlqMPS8OL+1+ex+j7i6yOlEUewmSCK+f5kFcRG++pvxaP
	 PCjKVegz+PzlcsIWAxCWYchfB+ju/iizhrTk86pS7AEp8tTsAP+6RFHqQ+qsxsCR3Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254986;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=MCq23SYnrDuK/gjBhFQ5j4skMwMQZJ/wcf3c+OoOmto=;
	b=1s3zn163AwGKU/m+mr8nL1btWY6+obZZR4/JA5AJH9pp+Bq7zkN1JATCMnmjgCVEWfa4
	 2lpqp0aQTktwQ1xVfqcaKUW/yqsS5i7RP7O/WVO4qPunNkMnVIIRD5BpV74tCOitE0cHm
	 IRHnW8nUL9huYUjjOMmmXQgdEuyH9MLmWmMxxaPJGZeUzW81SDsQIvufZL4u8dKbZd+C3
	 PGbPXysemkcge0nX2vSAcGAulPTWYtfH4NsRXQxydjkoqKkM8wcEJQflvCsXs1lUR1W4h
	 WpCnFu8Q+OjjL7PkzmPmlXaKISQA8s1Jcc8TP3f10RRXIFgrj/Xkc5kKu99SYRuw2ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hTsaxK4R;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7296606A31D;
	Mon, 14 Dec 2026 13:29:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7296606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=hTsaxK4R
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=MC
	q23SYnrDuK/gjBhFQ5j4skMwMQZJ/wcf3c+OoOmto=; b=hTsaxK4RopSCgxFQxP
	i0DedacMLqmWfguoNDHWYFQoSsaPlw3WP1J2shSiE974LrmuKOUy711p/sjJDjfn
	W3ZfBcuQHtJoTiuasxc364OWVuQS2XYOUNZ/tqD4mGtPujUVGbrKuQXXJAGwYdnr
	j6mWgA52t6T1NRKtgmyO+Nn4Q=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wAH9TYc7x9rKciYOw--.54713S2;
	Mon, 14 Dec 2026 21:29:01 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Srinivas Kandagatla <srini@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: codecs: pm4125: use request_threaded_irq() for watchdog IRQs
Date: Mon, 14 Dec 2026 21:29:00 +0800
Message-ID: <20261214132900.228033-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wAH9TYc7x9rKciYOw--.54713S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxZw13Ww17tFWDZrW7KF47XFb_yoW5Xw4fpF
	Z8CF4rKr18XF1fCw15Cw4kA39xtrWfuF18GrW7Ka47Jrn8Ar9Yvw4jyayagFy5CFWkJas0
	va98XFy8KFyakaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jg-BNUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7h2l9Wsf7x2XywAA35

pm4125_soc_codec_probe() allocates hphr_pdm_wd_int and hphl_pdm_wd_int
using devm_request_threaded_irq(), while pm4125_soc_codec_remove()
unconditionally calls free_irq() on both interrupts. When the component is
removed and the device subsequently detaches, devres frees both IRQs a
second time, triggering a duplicate free_irq() WARN(1) (and a panic if
panic_on_warn is enabled).

Match sibling Qualcomm codecs (wcd937x/wcd938x/wcd939x) by switching to
request_threaded_irq() in pm4125_soc_codec_probe() with proper error
unwind if IRQ setup or pm4125_mbhc_init() fails.

Compile-tested only on x86_64.

Fixes: 8ad529484937 ("ASoC: codecs: add new pm4125 audio codec driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 sound/soc/codecs/pm4125.c | 30 +++++++++++++++++++++---------
 1 file changed, 21 insertions(+), 9 deletions(-)

diff --git a/sound/soc/codecs/pm4125.c b/sound/soc/codecs/pm4125.c
index 22fada77b274..d99417e2e998 100644
--- a/sound/soc/codecs/pm4125.c
+++ b/sound/soc/codecs/pm4125.c
@@ -1334,25 +1334,37 @@ static int pm4125_soc_codec_probe(struct snd_soc_component *component)
 	pm4125->hphl_pdm_wd_int = regmap_irq_get_virq(pm4125->irq_chip, PM4125_IRQ_HPHL_PDM_WD_INT);
 
 	/* Request for watchdog interrupts */
-	ret = devm_request_threaded_irq(dev, pm4125->hphr_pdm_wd_int, NULL, pm4125_wd_handle_irq,
-					IRQF_ONESHOT | IRQF_TRIGGER_RISING,
-					"HPHR PDM WDOG INT", pm4125);
-	if (ret)
+	ret = request_threaded_irq(pm4125->hphr_pdm_wd_int, NULL, pm4125_wd_handle_irq,
+				   IRQF_ONESHOT | IRQF_TRIGGER_RISING,
+				   "HPHR PDM WDOG INT", pm4125);
+	if (ret) {
 		dev_err(dev, "Failed to request HPHR wdt interrupt: %d\n", ret);
+		return ret;
+	}
 
-	ret = devm_request_threaded_irq(dev, pm4125->hphl_pdm_wd_int, NULL, pm4125_wd_handle_irq,
-					IRQF_ONESHOT | IRQF_TRIGGER_RISING,
-					"HPHL PDM WDOG INT", pm4125);
-	if (ret)
+	ret = request_threaded_irq(pm4125->hphl_pdm_wd_int, NULL, pm4125_wd_handle_irq,
+				   IRQF_ONESHOT | IRQF_TRIGGER_RISING,
+				   "HPHL PDM WDOG INT", pm4125);
+	if (ret) {
 		dev_err(dev, "Failed to request HPHL wdt interrupt: %d\n", ret);
+		goto err_free_hphr_irq;
+	}
 
 	disable_irq_nosync(pm4125->hphr_pdm_wd_int);
 	disable_irq_nosync(pm4125->hphl_pdm_wd_int);
 
 	ret = pm4125_mbhc_init(component);
-	if (ret)
+	if (ret) {
 		dev_err(component->dev, "mbhc initialization failed\n");
+		goto err_free_hphl_irq;
+	}
 
+	return 0;
+
+err_free_hphl_irq:
+	free_irq(pm4125->hphl_pdm_wd_int, pm4125);
+err_free_hphr_irq:
+	free_irq(pm4125->hphr_pdm_wd_int, pm4125);
 	return ret;
 }
 
-- 
2.43.0

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24

