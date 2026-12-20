Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797747140;
	b=D0Jsyr9WhdyntBmCL3h3V5Fy+Cvb+ZkPUAWNeFkCkHftde84f4KJD4QqxIiY5fNJCKH4
	 FS9Vg21l3dptW8Kt6bKc4sT+HvncGDs27HafXObNpbqaa4gQwt/RKafLCIdXwddjDV5GG
	 7TzyhLmj9axee86YUWD7f0QmylIqNAMu1bN8ohWW8bl4VW/gaWUCTJix6JE+emZizoqRV
	 Uu74+6mNfRhN6+w8qJ/2r1blifHbADuUXXLVYKBiHyfa4CgdZ6yiY142ZfDXRVD5wO0eE
	 mLXyK7FaE1XXZusR1AJmBfZV8M0mZXZ9rUVtaLEWPNddNJduXHJX+ZvaFjUTWvBlRPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797747140;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VL4EfW0HhLygai5r5v4VdTbmGZcokzHXd+TdWVsbyOY=;
	b=YHrdDQYKtZebiCVpKuRckKVzeGdDRjYx8yyCanqqkc493GizjzzJ1v8Dcea/e5AcE55I
	 KP7WO0eRQUhHk83pQz3ZEaTs8/3QUyYYw7s11U357Ztp/9qXhP0VmnmDEMMNMgKYLMTQL
	 hnwhyTTuuZPYfvN98eYug7imnUcVIyNbO+VCfgH16l8tPoPaQ6uu3c1MAf1W61jR/23dD
	 ZRizzVWA1+Nvf67MGxFCFYNh64LcEzL+bm3bjvIenimT9ragEp5A7JZFBgPalF+bOSXtg
	 bVs9cIdUHQjlafIQ7kkKUYAcj6b4lW9jRkEThYK2zRfZ4fTzuVBsh2/rlNF5oJfAN5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=MWwgAG+8;
	arc=none smtp.remote-ip=115.124.28.197
Received: from out28-197.mail.aliyun.com (out28-197.mail.aliyun.com [115.124.28.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23671606A69C;
	Sun, 20 Dec 2026 06:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23671606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=MWwgAG+8
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797747113; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=VL4EfW0HhLygai5r5v4VdTbmGZcokzHXd+TdWVsbyOY=;
	b=MWwgAG+8XfUBTB1pqf4AcOlwpxe+uBjslJTJa55Nv40LUw4UyBVJGPnElt+CUE9CqWWKcNhDpbu1iU8gyVILDdCaUBsGV4wAkvOxoDifuzB6H1V/XfUhq8gLmtmYEsgKnCCJQMupA/hVqpflfSCIXV+LWwjatzNR7wkYsYdrCl8=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.4259538|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00613575-0.000580316-0.993284;FP=3278324193543771860|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kS0dp0Y_1797747112;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kS0dp0Y_1797747112 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sun, 20 Dec 2026 14:11:52 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Steen Hegelund <Steen.Hegelund@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	UNGLinuxDriver@microchip.com,
	Linus Walleij <linusw@kernel.org>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Lars Povlsen <lars.povlsen@microchip.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: microchip-sgpio: reject an ill-formed port range
Date: Sun, 20 Dec 2026 14:11:51 +0800
Message-ID: <20261220061151.1717174-1-liuc63@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

microchip_sgpio_get_ports() validates every range it reads from the device
tree and then folds it into the mask of the ports:

    if (start > end || end >= SGPIO_BITS_PER_WORD) {
            dev_err(dev, "Ill-formed port-range [%d:%d]\n",
                    start, end);
    }
    priv->ports |= GENMASK(end, start);

The error is only reported. With end past the width of the word GENMASK()
shifts by more than the width of the operand, and the resulting mask no
longer describes any port of the device.

Reject the range instead of using it.

Fixes: 7e5ea974e61c ("pinctrl: pinctrl-microchip-sgpio: Add pinctrl driver for Microsemi Serial GPIO")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/pinctrl/pinctrl-microchip-sgpio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-microchip-sgpio.c b/drivers/pinctrl/pinctrl-microchip-sgpio.c
index aa0f7c809978..4c583eb7915d 100644
--- a/drivers/pinctrl/pinctrl-microchip-sgpio.c
+++ b/drivers/pinctrl/pinctrl-microchip-sgpio.c
@@ -627,6 +627,7 @@ static int microchip_sgpio_get_ports(struct sgpio_priv *priv)
 		if (start > end || end >= SGPIO_BITS_PER_WORD) {
 			dev_err(dev, "Ill-formed port-range [%d:%d]\n",
 				start, end);
+			return -EINVAL;
 		}
 		priv->ports |= GENMASK(end, start);
 	}
-- 
2.50.1

