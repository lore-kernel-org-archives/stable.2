Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796984222;
	b=l2722p7QDXnnjyIGuby0mgm2HytWcTpGPjsv5ok2DSqWLw8hIzwktP0PsfJGs1QrMNds
	 1kYp1aKBlvHF1Hq01JmNpvPubhAs2KgLd1rKVHy+UdWCB7Um7RL2YElgf+idAZgiAt2+5
	 FAFKX2qTeukEzDrnGmoevYOFCPkEnN61UdVuxLheNKAgqTU7+tHilzSfNoddi9ZldrCvU
	 xTJl10l6CMGc5HKRExN8WnwuXGeNRg6QC7mzaQo1ZqJkL00C1rG5MPZRGpd4mEcAEo92t
	 DVzkMD6V9LRVa1pcNxp8xBOXLLtd/YhRS5puYUoBDmd/tZr7Bi5XDOwYb7HLGqEY2+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796984222;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XqYGpTcAzLRskH7VfRebTn0dleM/I1m4y577707i08I=;
	b=n14GknxI6B6N8uSoW3gUbLaEHV/j6bfHDA4YzWkWB3noeMQHI3cKqQr5YviIAFxmufdX
	 blVuUmv/HyQuxIQvCTUb1xH9naoMem8CehvArN0tNbgd3w9ZZDWIi+5VrHuzhR3VtnElD
	 kFdZvJ/IvB9qMnWQcWmNtq98uKYJuFrNPY5gcacDkGsY9lePHnIIv8kVPTghERftUDvLH
	 IJJY0toAteqwOkMErSFM8lF0rA2yUA5264CzGqfFGEcS0a8onelJGFUNHIh5G8Zy+tdjN
	 4e05NObjhNKWrbeZOY2kLujxu3iuzzbZNkloJoXKRWjFBhg/3157jUDGXNR+wg2ZTBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=aGu8olB0;
	arc=none smtp.remote-ip=115.124.28.2
Received: from out28-2.mail.aliyun.com (out28-2.mail.aliyun.com [115.124.28.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA5BC606A31A;
	Fri, 11 Dec 2026 10:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA5BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=aGu8olB0
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1796984213; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=XqYGpTcAzLRskH7VfRebTn0dleM/I1m4y577707i08I=;
	b=aGu8olB0Vxq/zsPQ1psgFE+i1ri01XGlQvMni2HBYLz9mfIo/2kcZT4dZLgsTgha6LcUjl/gk68ouivNIyw0XkRjrltyQJ5qv16KO/qfXg2wyUa3gNCoDHbE0etgGriXqQ0qPHeKjWi9OtPNVPdmkCls8JrdDKxjyWLlNClKkrE=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.08161517|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00375825-0.000789389-0.995452;FP=12612729503290697430|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=zhugl3@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kLivaAc_1796984212;
Received: from DESKTOP-UL5U09E.xiaopeng.local(mailfrom:zhugl3@xiaopeng.com fp:SMTPD_---.kLivaAc_1796984212 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 11 Dec 2026 18:16:52 +0800
From: Guanglei Zhu <zhugl3@xiaopeng.com>
To: andi.shyti@kernel.org,
	krzk@kernel.org
Cc: guozh23@xiaopeng.com,
	linux-i2c@vger.kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>,
	stable@vger.kernel.org,
	Guanglei Zhu <zhugl3@xiaopeng.com>
Subject: [PATCH] i2c: exynos5: reject a zero clock frequency
Date: Fri, 11 Dec 2026 18:16:51 +0800
Message-ID: <20261211101651.1859804-1-zhugl3@xiaopeng.com>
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

From: Liu Chao <liuc63@xiaopeng.com>

The bus frequency comes from the optional clock-frequency property, with
the standard mode frequency as the fallback when the property is absent:

    if (of_property_read_u32(np, "clock-frequency", &i2c->op_clock))
            i2c->op_clock = I2C_MAX_STANDARD_MODE_FREQ;

A property that is present but zero is accepted as is. The value ends up
in the timing calculation, which divides by it:

    div = ((clkin / (16 * i2c->op_clock)) - 1);

and the non ExynosAutoV9 path divides by the same value as well, so a
zero frequency makes the driver divide by zero during probe.

Treat an explicitly zero frequency as a configuration error.

Fixes: b9d5b31a0dee47e3a1351589d361443e66f4f125 ("i2c: exynos5: simplify clock frequency handling")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
---
 drivers/i2c/busses/i2c-exynos5.c | 4 ++++
 1 file changed, 4 insertions(+)

Verified by compiling an x86-64 allmodconfig kernel with this
change applied (zero warnings).
Requires the Exynos platform clock setup; not exercised at runtime.
diff --git a/drivers/i2c/busses/i2c-exynos5.c b/drivers/i2c/busses/i2c-exynos5.c
index 9c1c5f3c09f6..49d3428a559e 100644
--- a/drivers/i2c/busses/i2c-exynos5.c
+++ b/drivers/i2c/busses/i2c-exynos5.c
@@ -896,6 +896,10 @@ static int exynos5_i2c_probe(struct platform_device *pdev)
 
 	if (of_property_read_u32(np, "clock-frequency", &i2c->op_clock))
 		i2c->op_clock = I2C_MAX_STANDARD_MODE_FREQ;
+	else if (!i2c->op_clock) {
+		dev_err(&pdev->dev, "invalid clock-frequency 0\n");
+		return -EINVAL;
+	}
 
 	strscpy(i2c->adap.name, "exynos5-i2c", sizeof(i2c->adap.name));
 	i2c->adap.owner   = THIS_MODULE;
-- 
2.50.1

