Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907107;
	b=3NAP6KPdYPyUi+1TfkZv+VkW5dFTn0ARZ+LQxsG2iGACPfJFtRThakKqNPTi+IlcENNu
	 1w3UY0v9opXhWVsb1HqDWq7EHolu7LP900J2Ry6vEyK/bQscelFGS2VxrEBj8mn6Lgi2R
	 5aK+lsEglAN6wav6EKDhLXfyHCptZibpRFy6baT8II36neAR/vdAVWsmw39ZVBbETCPtc
	 K3kQ6n7l7FULOQJ5JdI9cr9AgTtwgk93oZ0JiD3M8wHL1XZFnrXvfjh6Mhz5eJ3Pb6fe8
	 MSi7IqI67ldy44pisO/GsgQxzEULRM3h6REm+P2CgYBSwFjEZXufFhX4KNsOnAToS6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907107;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=oy9rT2pSg1XL86UPOAC+5E+3kt3XdYXHB6pgcBaGKgY=;
	b=ujncDCZ75be7bxWBurUAe+5udaj4W0J+ZRMrCoxcDa6WzpZJZaL2ir8R3OVGhZD8+BWs
	 sMDcXVw5ozd5CKHQmjaIwx3tN2jn6h3tSu7r27iO59muHkQf0DV8YaZehhaqr0oexhdfu
	 gEnmVAuSx4VYqKnMZlo7V3Y0kzQ7wckd2jZ0osg39xkO0hUHADLxhiOxHhzBGZgr9ip16
	 yFjvq95+1cNNwkF5dTpe/65PsUWcy21t7VslSW7vSSWtf3JtCf30OQXgBm9VExxq375KZ
	 B78OkJ8IFKasnNVlWpHbR45h+k4sxF1GEgHvIO09zE27AcL7+trjKBEVLcgYVXIsdUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=M3XtaJ7x;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB14606A31D;
	Thu, 10 Dec 2026 12:51:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB14606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=M3XtaJ7x
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076c5098;
	Thu, 10 Dec 2026 20:51:41 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: stable@vger.kernel.org
Cc: abelvesa@kernel.org,
	peng.fan@nxp.com,
	shengjiu.wang@nxp.com,
	mturquette@baylibre.com,
	sboyd@kernel.org,
	linux-clk@vger.kernel.org,
	imx@lists.linux.dev,
	sashal@kernel.org
Subject: [PATCH v2 6.12.y 6.18.y] clk: imx: audiomix: Prevent a double free on reset device add failure
Date: Thu, 10 Dec 2026 20:51:40 +0800
Message-ID: <20261210125141.181653-1-liguangshuo@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa260026e2f03a1kunm702027cb93935
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTRpKVh9CH01DQxpPQkwdTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=M3XtaJ7xk67oidUU1OnJKf/G53VeEqJnmDJ0/9VWcBnauKp97ioROpv8CBcx1xt1Q4tF7sRixbcoOli6R6rZj2gsik7UNjrw8Uk75jj4vLjVUNCxQjrW7CjK8sryuwXdI8gzZPhkGDN5tNPP3/3pS9ZMNS6uF91SCUDKNW2fBAg=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=oy9rT2pSg1XL86UPOAC+5E+3kt3XdYXHB6pgcBaGKgY=;
	h=date:mime-version:subject:message-id:from;

If auxiliary_device_add() fails, auxiliary_device_uninit() drops the
device reference and the release callback frees the reset device. The
scope cleanup also frees the same allocation on return.

Pass no_free_ptr(adev) to auxiliary_device_uninit() so only the release
callback frees the device.

This is a stable-only fix. Mainline commit 9d97a2fe48ae ("clk: imx:
imx8mp-audiomix: use devm_auxiliary_device_create() to simple code")
replaced the registration and teardown code. The helper is unavailable
in 6.12.y. Although 6.18.y has it, neither branch needs the full
conversion to fix this error path.

Fixes: 6f0e817175c5 ("clk: imx: clk-audiomix: Add reset controller")
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
---
Abel, Peng, could you please ack this fix for 6.12.y and 6.18.y?

Changes in v2:
  - Drop the upstream commit tag and explain why this is stable-only.
  - No code changes.

v1: https://lore.kernel.org/r/20261208084118.2613916-1-liguangshuo@mail.sdu.edu.cn/

 drivers/clk/imx/clk-imx8mp-audiomix.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/imx/clk-imx8mp-audiomix.c b/drivers/clk/imx/clk-imx8mp-audiomix.c
index 775f62d..e8eab3c 100644
--- a/drivers/clk/imx/clk-imx8mp-audiomix.c
+++ b/drivers/clk/imx/clk-imx8mp-audiomix.c
@@ -268,7 +268,7 @@ static int clk_imx8mp_audiomix_reset_controller_register(struct device *dev,
 
 	ret = auxiliary_device_add(adev);
 	if (ret) {
-		auxiliary_device_uninit(adev);
+		auxiliary_device_uninit(no_free_ptr(adev));
 		return ret;
 	}
 
