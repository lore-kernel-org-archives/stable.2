Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859867;
	b=auPCIzi2C4/eM+Bqcehj5VvkFoxxK5Ii90K97umdDP3NsWBy0Hntnp5MhuKMR4IooPuq
	 mr6zB4GZiLQH/BunvC2eJqovNggymBpae5gfJdR7yLr4bDYONw8+ZIoemXf4vxk9ELeGH
	 FvarR9lQ5fsFi14A5sZ+DXAcbcMjT4JYQwDaC2LEPDHl/dB7wz9OBZP93loOYn3/+Q/jK
	 5HSeH7URF3HboaOUOUJQLzKCrnTC94K7gpcN0Fu/BG4XSBN6QAqMCC6zD8vmi4ExSSquW
	 f47SRkdGVLTDaMHQ4cu9vbAB3gAUg91V7ceJbNOpOR5eGM+MVFeXpUPVqG9AcxyDNmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859867;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=WlgACdSxqsh6Rj+W7O5vZm8Q5WMauy+oh53HZX2IkJA=;
	b=eIcYOGqow5P9AhT6yvootb4MGnxb/NTs4zo3PCT8WVqQQV77o0zfGBG0oW1ipAsi3wQx
	 pO9NCAaoOdl/Rr2a+L5PePgZ46gjV9X2/vLlTZaSPtfOTztwmeaD0Nol78BxEUoLFJar2
	 cH0ZWp5XfCh8C0LBfOYZB31TPiMfZeG1KWA36X4mDQCHuT0dlDTf27CXf/myLxTzvSjQg
	 zn9cHK++YeMqhRZ8rKbZ5hsp4EuT7wpp6eQLrgrSH5G874NiDSIAfW4sAnSg2YUs3fupr
	 wG8DnGRm6NtZIBL8zmFeEiwNVO3rDUolfcDCohUhMOz+Haf+exkHK00baqWqyoy8JIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Af7rUTdk;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CA5606A31A;
	Mon, 21 Dec 2026 13:31:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CA5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Af7rUTdk
Received: from lgs.. (unknown [101.76.242.43])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b410ffa;
	Mon, 21 Dec 2026 21:31:00 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	Frank.Li@nxp.com,
	shengjiu.wang@nxp.com,
	sboyd@kernel.org,
	jbrunet@baylibre.com,
	dan.carpenter@linaro.org,
	johan@kernel.org,
	dakr@kernel.org,
	rafael@kernel.org,
	driver-core@lists.linux.dev,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	dinghao.liu@sdu.edu.cn,
	guoshanqing@sdu.edu.cn
Subject: [PATCH 6.12.y 2/4] driver core: auxiliary bus: Fix IS_ERR() vs NULL mixup in __devm_auxiliary_device_create()
Date: Mon, 21 Dec 2026 21:30:54 +0800
Message-ID: <20261221133056.1013075-3-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
References: <20261221133056.1013075-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa298cc614f03a1kunm3f6adaf1fd268
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaTUhKVktPH0NKQklLTR9CT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9JVU9IWVdZFhoPEhUdFFlBWU9LSFVKS0lCTU
	tKVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Af7rUTdkPF8dEnNt2FKifOnKicG3Y11pWcBlRiHytiRcxuoi975jm505orzMS/EtVl8zuKHKPFGp3ZZvG6FWxaWIY5WRHSD0y6azg5LVlzzF4o16GPwCL/HTH0qT5ANps/cU+Ga75j96udA40R8lUGIeebv4T8DfhwsY2Gy9+gM=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=WlgACdSxqsh6Rj+W7O5vZm8Q5WMauy+oh53HZX2IkJA=;
	h=date:mime-version:subject:message-id:from;

From: Dan Carpenter <dan.carpenter@linaro.org>

commit 2806c6b8f3d1e406f2b7e3266ddd21100fbe7151 upstream.

This code was originally going to use error pointers but we decided it
should return NULL instead.  The error pointer code in
__devm_auxiliary_device_create() was left over from the first version.
Update it to use NULL.  No callers have been merged yet, so that makes
this change simple and self contained.

Fixes: eaa0d30216c1 ("driver core: auxiliary bus: add device creation helpers")
Signed-off-by: Dan Carpenter <dan.carpenter@linaro.org>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Reviewed-by: Leon Romanovsky <leon@kernel.org>
Link: https://lore.kernel.org/r/aAi7Kg3aTguFD0fU@stanley.mountain
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
 drivers/base/auxiliary.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/base/auxiliary.c b/drivers/base/auxiliary.c
index 70685369f34b..9c86b6db30c5 100644
--- a/drivers/base/auxiliary.c
+++ b/drivers/base/auxiliary.c
@@ -510,13 +510,13 @@ struct auxiliary_device *__devm_auxiliary_device_create(struct device *dev,
 	int ret;
 
 	auxdev = auxiliary_device_create(dev, modname, devname, platform_data, id);
-	if (IS_ERR(auxdev))
-		return auxdev;
+	if (!auxdev)
+		return NULL;
 
 	ret = devm_add_action_or_reset(dev, auxiliary_device_destroy,
 				       auxdev);
 	if (ret)
-		return ERR_PTR(ret);
+		return NULL;
 
 	return auxdev;
 }
-- 
2.43.0

