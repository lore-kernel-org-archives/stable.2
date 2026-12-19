Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797666744;
	b=JUMRxj8nRoHCPYEvFqAatwswzQE73QVYpFr6WxN/RM1wXsezBPeYPGuTBelRL4IE/qwK
	 2KaUmUjPfZ7GMtsCZmw/OXO1z8ceuJsZJmDHff1FHvXuJxOJYcNKyRGI/Oip+iG2UWsyB
	 Kqp17IjeobV4sR5+ZA8We/W/nGS/3M80qQp+fUnegAMLMxunNPGswkcH4YgMwfm3/0eGM
	 V0rg0mc1ZImdOFAM/2VWPEN4szhSH1RitfxuCruuZW/ItSiVadmUsdIez/5egQGSWqq3S
	 T34mBhApUSs4Ue3WpucJ8yo+yrv6ZlrvOCAFtRowzdhfFf/G10kke2/gT0MrObmwsWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797666744;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RWmeykbmD/Exg70DbskPdsCG5ktLEeJzrnflsXnXFV4=;
	b=ov2G9+ytYiVJ4YQ7IAzOcsKNZ8IjCHgc+MAQVyUyXsdJoTxWrI0XKeLLc47K0BYLWWiY
	 88AbSBtNJwYTiKPqy3/zg1a4mLSpt/paQDn0eFvLJ6ZReqiWjVmBFj4wZrTXGKo30Tsjs
	 U0XMXIBVf4tUzBCGzKTZMoDVQOHvvego5tR4BmHwg11rh1cPJ23Zhi8tTT5b0MD7MnOtp
	 n5lexe1b1h41tGZGH+KKyBwhWI1PwUahFbfyD71BORPmqgBrDG9D/A/DHFyz4AsLuJfkG
	 5bVMDgA0H7gtEdbvbn6IDdCNqWKEFHWPeZtCSuQAHl2JGOGO9BWKAORbtOM8FlwuRPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=NhpTAhLP;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E8CC606A331;
	Sat, 19 Dec 2026 07:52:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E8CC606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=NhpTAhLP
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797666734; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=RWmeykbmD/Exg70DbskPdsCG5ktLEeJzrnflsXnXFV4=;
	b=NhpTAhLP+ZfVf5YAiWPwHfibTWuq2UMSkli+SIJV1jvY8Y38YdIleAt6LDy56Wdb1tjjw6sbEefuhxFYq6/U2TN2++Krbo8IOY6p+n10SJoDHbaRbrmA1wqDx5Y+BFVl7+SM9oRKUMre4W0EhWVsN+EvqhLeYasKkQxDO5qqUk4=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.696177-0.0122956-0.291527;FP=10380776729856458392|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033045038069;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=11;RT=11;SR=0;TI=SMTPD_---.kRTQmH7_1797666732;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRTQmH7_1797666732 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 15:52:13 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Peng Fan <peng.fan@nxp.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Lin Qiaojie <linqj@xiaopeng.com>
Subject: [PATCH] firmware: imx: sm-misc: bound the reset reason index from the firmware
Date: Sat, 19 Dec 2026 15:52:12 +0800
Message-ID: <20261219075212.1046407-1-liuc63@xiaopeng.com>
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

scmi_imx_misc_get_reason() prints the name of the reset reason that the
firmware reports:

    rst = (const char **)of_machine_get_match_data(allowlist);
    ...
    dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
             system ? "SYS" : "LM", rst[boot.reason],

The reason is an eight bit value that comes from the secure firmware, and
the two tables behind the match data have 32 entries each, one per reason
that the SoC defines.  A reason value of 32 or above reads the name past
the end of the table, up to 224 entries beyond it.

Keep the size of the table next to the table itself, and report a reason
that does not fit as unknown.

Fixes: c17216c1a922 ("firmware: imx: sm-misc: Print boot/shutdown reasons")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/firmware/imx/sm-misc.c | 45 +++++++++++++++++++++++++++-------
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/drivers/firmware/imx/sm-misc.c b/drivers/firmware/imx/sm-misc.c
index fb8d7bdb5b08..af210cd238f0 100644
--- a/drivers/firmware/imx/sm-misc.c
+++ b/drivers/firmware/imx/sm-misc.c
@@ -34,10 +34,25 @@ static const char * const rst_imx94[] = {
 	"sm_err", "fusa_sreco", "pmic", "unused", "unused", "unused", "por",
 };
 
+struct rst_reason_map {
+	const char * const *names;
+	size_t count;
+};
+
+static const struct rst_reason_map rst_imx95_map = {
+	.names = rst_imx95,
+	.count = ARRAY_SIZE(rst_imx95),
+};
+
+static const struct rst_reason_map rst_imx94_map = {
+	.names = rst_imx94,
+	.count = ARRAY_SIZE(rst_imx94),
+};
+
 static const struct of_device_id allowlist[] = {
-	{ .compatible = "fsl,imx952", .data = rst_imx95 },
-	{ .compatible = "fsl,imx95", .data = rst_imx95 },
-	{ .compatible = "fsl,imx94", .data = rst_imx94 },
+	{ .compatible = "fsl,imx952", .data = &rst_imx95_map },
+	{ .compatible = "fsl,imx95", .data = &rst_imx95_map },
+	{ .compatible = "fsl,imx94", .data = &rst_imx94_map },
 	{ /* Sentinel */ }
 };
 
@@ -101,28 +116,38 @@ static void scmi_imx_misc_put(void *p)
 	debugfs_remove((struct dentry *)p);
 }
 
+static const char *rst_reason_name(const struct rst_reason_map *rst, u8 reason)
+{
+	if (reason >= rst->count)
+		return "unknown";
+
+	return rst->names[reason];
+}
+
 static int scmi_imx_misc_get_reason(struct scmi_device *sdev)
 {
 	struct scmi_imx_misc_reset_reason boot, shutdown;
-	const char **rst;
+	const struct rst_reason_map *rst;
 	bool system = true;
 	int ret;
 
 	if (!of_machine_device_match(allowlist))
 		return 0;
 
-	rst = (const char **)of_machine_get_match_data(allowlist);
+	rst = (const struct rst_reason_map *)of_machine_get_match_data(allowlist);
 
 	ret = imx_misc_ctrl_ops->misc_reset_reason(ph, system, &boot, &shutdown, NULL);
 	if (!ret) {
 		if (boot.valid)
 			dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[boot.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, boot.reason),
 				 boot.orig_valid ? boot.origin : -1,
 				 boot.err_valid ? boot.errid : -1);
 		if (shutdown.valid)
 			dev_info(&sdev->dev, "%s shutdown reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[shutdown.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, shutdown.reason),
 				 shutdown.orig_valid ? shutdown.origin : -1,
 				 shutdown.err_valid ? shutdown.errid : -1);
 	} else {
@@ -134,12 +159,14 @@ static int scmi_imx_misc_get_reason(struct scmi_device *sdev)
 	if (!ret) {
 		if (boot.valid)
 			dev_info(&sdev->dev, "%s Boot reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[boot.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, boot.reason),
 				 boot.orig_valid ? boot.origin : -1,
 				 boot.err_valid ? boot.errid : -1);
 		if (shutdown.valid)
 			dev_info(&sdev->dev, "%s shutdown reason: %s, origin: %d, errid: %d\n",
-				 system ? "SYS" : "LM", rst[shutdown.reason],
+				 system ? "SYS" : "LM",
+				 rst_reason_name(rst, shutdown.reason),
 				 shutdown.orig_valid ? shutdown.origin : -1,
 				 shutdown.err_valid ? shutdown.errid : -1);
 	} else {
-- 
2.50.1

