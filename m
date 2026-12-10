Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893165;
	b=nOpL5T1KWYSHdt4RdyUkHskumP61H4LoTluv2woaYSUX6fxG7cfda8EactVE40KaqzcU
	 Q6XfSjpy5BPuLEI0gwhRTzUA0VU2k6QMMhPbt7OupaBXvoTRfj/gySX5AeGot1M8SOO+q
	 QifZiwUG8v5bfX2JiylSE95sUzMMPXOPvZi01S3+U7Nf298DhQGE5xbJodMPGObFJH2sa
	 tv/+cuXi/6oocugd7qR34darwHDAa8zl1PMy+acLKs3qMVWPfwDq2VUVpj3e12MD9nP5d
	 IlSMtH8HbzLJQuWKKe/ZB3qfBGvLn+Qaet6XDFjT0D2bwGZ0wpWMeTJmtV7V9CKehlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893165;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fCR9nNIbfj5QHM8VUZ891eM8JRRECJeTAcD4G6Mp4cs=;
	b=nbLDLMjsLv6l/n4ysaqrp4QLpeDVozEQzGGNy6alAd7TWOmpavLjCaYUjk9RnVM+D/bB
	 glU0EdGpPBDYFG7TlYOpmaqz4/irn+24JI/ZluX/pIITNbyL0FGYySjXpAEbUNXtAyAF3
	 Ghlt8Mxhp5NvHQmHGS+FK9ikLSiQV6V22mVnQ3GwjAv9Cwfs1MxXop1R95PWWP5TN7/uY
	 hN3F9jWePPl3L60l2jqeYIRV6ujAsI2StkBfrv5Mc7IUFXpBWjWuPKRi7VeyBdMSwznM7
	 eRagUeOelwr/fmzsoxdaR3YzWHfQ0cGXoFaxJ9cBJE9UvY/TWFBnNY/XT44uZqT70Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D173E606A335;
	Thu, 10 Dec 2026 08:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D173E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1338699|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00221578-0.000296395-0.997488;FP=14797684950474359459|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045139068;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kKe1TB._1796893154;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kKe1TB._1796893154 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 16:59:15 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	wangxiaolei01@kaihong.com,
	andrea.porta@suse.com,
	iivanov@suse.de,
	phil@raspberrypi.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for map cleanup
Date: Thu, 10 Dec 2026 08:59:05 +0000
Message-Id: <20261210085905.3478639-3-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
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

The rp1 driver open-codes a dt_free_map callback that frees the config
arrays of pinctrl maps and the map array itself.  This duplicates
pinctrl_utils_free_map(), which the pinctrl core already provides for
exactly this purpose.

The local copy only handles CONFIGS_PIN maps.  Because the driver can
delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
maps may also be produced, and their config arrays would be leaked by
the open-coded version.  The core helper handles both types, so using
it removes the duplicate code and closes that leak at the same time.

Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index 1cc037e38eb4..c37a8eed2c4a 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -1089,18 +1089,6 @@ static void rp1_pctl_pin_dbg_show(struct pinctrl_dev *pctldev,
 		   irq, irq_type_names[pin->irq_type]);
 }
 
-static void rp1_pctl_dt_free_map(struct pinctrl_dev *pctldev,
-				 struct pinctrl_map *maps, unsigned int num_maps)
-{
-	int i;
-
-	for (i = 0; i < num_maps; i++)
-		if (maps[i].type == PIN_MAP_TYPE_CONFIGS_PIN)
-			kfree(maps[i].data.configs.configs);
-
-	kfree(maps);
-}
-
 static int rp1_pctl_legacy_map_func(struct rp1_pinctrl *pc,
 				    struct device_node *np, u32 pin, u32 fnum,
 				    struct pinctrl_map *maps,
@@ -1286,7 +1274,7 @@ static int rp1_pctl_dt_node_to_map(struct pinctrl_dev *pctldev,
 	return 0;
 
 out:
-	rp1_pctl_dt_free_map(pctldev, maps, reserved_maps);
+	pinctrl_utils_free_map(pctldev, maps, reserved_maps);
 	return err;
 }
 
@@ -1296,7 +1284,7 @@ static const struct pinctrl_ops rp1_pctl_ops = {
 	.get_group_pins = rp1_pctl_get_group_pins,
 	.pin_dbg_show = rp1_pctl_pin_dbg_show,
 	.dt_node_to_map = rp1_pctl_dt_node_to_map,
-	.dt_free_map = rp1_pctl_dt_free_map,
+	.dt_free_map = pinctrl_utils_free_map,
 };
 
 static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
-- 
2.34.1

