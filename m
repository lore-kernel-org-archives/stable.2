Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809589;
	b=rcyw0fqlazKKhBB1DLd5Ry8jfBKNpK+jiFZv2LwnNnuY9G+fvzg+AKP0jl/HDWLB+tLl
	 YDtx2n88DFx0Uu5tdLvnghNB4YFIw4n7hvEw3EqYKMnFB0pHCWwMAUOilmEx0a+eFTInR
	 uNaq2BNBcymEDaLei5WpCjseXgPyhQnQreBiX7AX1gUvb13pylPhNa8yQ/94jwxELTVCV
	 IUxdHXmfgS5vP1fYmd77gq8s5fqxMoi9HC062svQ3vBEOgXDtV8X/JebtReXckNCwa0xJ
	 ePHj62S0a6y45K9SqzBnjzE+MUIygh3YU5t/6C4zToW2v3mdqM9a1qJEoVhiHKDYoVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809589;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=o4T15lDwM6YB3ZrNr48jNlRMXWCb4MnE5pfBdpsDptA=;
	b=Y8qCWHBZ4EoZtzzGqkN2TFOi0JJ8FrjtmmAFz+soN1yn2Xndve3XQZ9YZ10QSwqOpNfA
	 lGu+JCqmi5LiYbbtpCKCe60dDYC+4fBisagj7dREhdKO1Xa4tHWnOJ+n4OnFKlWTb0zYq
	 fJ8QFzCAQRMWS7R+qt4phyWj7weBf7YwjX7UfgdADzmTdaHwnmsNKKQLAEw4+4N552xht
	 ATPdZyHhyfqqcc7imUlGiix+bNfWYocoMiwggX5hxN4JEpy6H+pYRMpuTDt2m7ZDdx97o
	 4bFLldQ6e1h0HKzjVrxIpbOGvh0IrKT7jPw0BuSPg2ldNh3dsjBcKGnDLAJ2a/SJ/nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oIB0dCrN;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B290B606A31F;
	Fri,  1 Jan 2027 13:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B290B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=oIB0dCrN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=o4
	T15lDwM6YB3ZrNr48jNlRMXWCb4MnE5pfBdpsDptA=; b=oIB0dCrNhLWUbmg/04
	XasQmdzH2GSCx0c2rNyWvU9pGh0E2DXALc+WIgWFivXP53EaaRYcPhkHA/nR6+m+
	o2AXc3xjF6RB/pDEAXjfIFii+gwkwbXYH9qGQxZjteJzA6YLvD56dOeuag8+307D
	/Qziyu7K7884gY8367s1csnek=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wD3N8bhpzdrR6w0Sg--.8933S2;
	Fri, 01 Jan 2027 21:19:29 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: lee@kernel.org,
	pavel@kernel.org
Cc: griffin@kroah.com,
	javier.carrasco.cruz@gmail.com,
	linux-leds@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] leds: bd2606mvv: fix fwnode reference leaks in bd2606mvv_probe()
Date: Fri,  1 Jan 2027 21:19:29 +0800
Message-ID: <20270101131929.3169430-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3N8bhpzdrR6w0Sg--.8933S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxCr4DJw1rZF1rGF48WrW3KFg_yoW5Ww1UpF
	WrC3WY9r45XFyxWrZIyFyavF1fGFyxJFWUCF4fG347AF1rAF4xXr1xtayaqFy3GFWxZF15
	Jr1UJ3W8GF4DJw7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07joXdbUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QHKG2s3p+G2kwAA3C

bd2606mvv_probe() stores child fwnode references obtained via
fwnode_handle_get() in led_fwnodes[]. If a later child node is missing
"reg" or has an invalid or duplicate "reg", the loop returns directly
and leaks all previously stored references. On the registration loop,
references are also only released on failure, leaking them on success.

Jump to a shared err_put_fwnodes cleanup path on early child-node
errors, and put and clear each led_fwnodes[i] entry immediately after
devm_led_classdev_register_ext() returns. This mirrors drivers such as
leds-lt3593 and leds-lm3692x.

Found by LLM-assisted static analysis.
Compile-tested with W=1 and probe-tested in ARM64 QEMU (xlnx-zcu102
cdns-i2c, Linux 7.4-rc3) with valid and missing-reg DT child nodes
(zero warnings); not tested on real hardware.

Fixes: ffbf1fcb4214 ("leds: bd2606mvv: Fix device child node usage in bd2606mvv_probe()")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/leds/leds-bd2606mvv.c | 27 ++++++++++++++++++---------
 1 file changed, 18 insertions(+), 9 deletions(-)

diff --git a/drivers/leds/leds-bd2606mvv.c b/drivers/leds/leds-bd2606mvv.c
index d43fd363d..0bcb83b71 100644
--- a/drivers/leds/leds-bd2606mvv.c
+++ b/drivers/leds/leds-bd2606mvv.c
@@ -73,7 +73,7 @@ static int bd2606mvv_probe(struct i2c_client *client)
 	struct fwnode_handle *led_fwnodes[BD2606_MAX_LEDS] = { 0 };
 	int active_pairs[BD2606_MAX_LEDS / 2] = { 0 };
 	int err, reg;
-	int i, j;
+	int i;
 
 	if (!dev_fwnode(dev))
 		return -ENODEV;
@@ -96,10 +96,12 @@ static int bd2606mvv_probe(struct i2c_client *client)
 
 		err = fwnode_property_read_u32(child, "reg", &reg);
 		if (err)
-			return err;
+			goto err_put_fwnodes;
 
-		if (reg < 0 || reg >= BD2606_MAX_LEDS || led_fwnodes[reg])
-			return -EINVAL;
+		if (reg < 0 || reg >= BD2606_MAX_LEDS || led_fwnodes[reg]) {
+			err = -EINVAL;
+			goto err_put_fwnodes;
+		}
 
 		led = &priv->leds[reg];
 		led_fwnodes[reg] = fwnode_handle_get(child);
@@ -124,15 +126,22 @@ static int bd2606mvv_probe(struct i2c_client *client)
 		err = devm_led_classdev_register_ext(dev,
 						     &priv->leds[i].ldev,
 						     &init_data);
+		fwnode_handle_put(led_fwnodes[i]);
+		led_fwnodes[i] = NULL;
 		if (err < 0) {
-			for (j = i; j < BD2606_MAX_LEDS; j++)
-				fwnode_handle_put(led_fwnodes[j]);
-			return dev_err_probe(dev, err,
-					     "couldn't register LED %s\n",
-					     priv->leds[i].ldev.name);
+			err = dev_err_probe(dev, err,
+					    "couldn't register LED %s\n",
+					    priv->leds[i].ldev.name);
+			goto err_put_fwnodes;
 		}
 	}
 	return 0;
+
+err_put_fwnodes:
+	for (i = 0; i < BD2606_MAX_LEDS; i++)
+		fwnode_handle_put(led_fwnodes[i]);
+
+	return err;
 }
 
 static const struct of_device_id __maybe_unused of_bd2606mvv_leds_match[] = {

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.43.0

