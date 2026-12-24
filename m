Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798128050;
	b=gk4HTsM37pT5aDQE+VBYWmGLiQZcKwfQFkrEf2IDs6wfrFOFxaDpZUsE/Az4LhwRYsWz
	 Jow/5gauPjjOtn9K8N3aGoqyGc1iJIp6UN+/GFNIe3/9kafnfVDa2OtSTLxEwNBJ8kJW9
	 oGD8xd/DJt0tDvfm63RFlFQPi+fOmO96k197x23mUR9ZB7+YH3O0ab447vsokQPrKFcZ6
	 DkJql9fJf48wVKl69+UpGFvs3wvRDhGcoQwztd5C5OqjPPWQoi7BYTIom6txh9GIYRxBs
	 ztg70f7+Wpbq/5vcO0qKXSotdn3Mg7t+41bcATXMQpfi+oLUiBc/zEopneITbgAkpeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798128050;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5qHHdBMkpnfnJRBYCIIOoswAzU3FqljPO11xqIpgaFY=;
	b=E5E9GLW6nN2CD3cNw0eT8SOKP/HQKv98/F7iH2Tek+QzKoTkeYO6RG8rChwYE9IYhsxH
	 Nz1X+TWPR8ab2xh/l0YJ6DKuJu1yI0IJC7PiCAmAy+Bam5olmPcr+5uESgII77+qAqL+v
	 YWAivdVnrg6jtMQO2Wq5/r8n1veNcKXuQ7B43rwbG3Xl4Q86lL1o4cxzy256lIzRpBzqD
	 O8HpZD7MRPWsxxGVkCbW/xhL6EQ+T0QUzjD0Q/Ct+HZA4t9a3HKlJb97II4UdBWoktUAI
	 ld/hx99kXK0cBIiSYS4oJ7r9GQHN3RoJdVil2VkxmV7GmkBCYpoXatPzqRvozb7+yBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dmOjzqtO;
	arc=none smtp.remote-ip=115.124.28.148
Received: from out28-148.mail.aliyun.com (out28-148.mail.aliyun.com [115.124.28.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82698606A31A;
	Thu, 24 Dec 2026 16:00:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82698606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=dmOjzqtO
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1798128039; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=5qHHdBMkpnfnJRBYCIIOoswAzU3FqljPO11xqIpgaFY=;
	b=dmOjzqtOmgwUZOUGxg/GddpjOuFSTJfziQ3B2xU/dmRXIguc/uBEwhw9/G22B8in0PweT03E08asfwoL5mHePjeP9J/OrxavghmdCWD2YNr79ruX9EX/aBeAi1YK++045Yyu3rVs3j6G1R3G62MPCB0aBl7+5E4siIp6zFgWEuo=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07454472|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.342189-0.000706034-0.657105;FP=9458336669431817078|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kVNlj.K_1798128038;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kVNlj.K_1798128038 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 25 Dec 2026 00:00:38 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abelvesa@kernel.org>,
	Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Val Packett <val@packett.cool>,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	stable@vger.kernel.org
Subject: [PATCH v2] phy: qcom-edp: bound the DP voltage and pre-emphasis levels
Date: Fri, 25 Dec 2026 00:00:37 +0800
Message-ID: <20261224160037.3257691-1-liuwb@xiaopeng.com>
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

qcom_edp_set_voltages() indexes 4x4 lookup tables with the maximum per-
lane voltage and pre-emphasis levels from dp_opts, and walks
dp_opts->lanes entries of the four-element voltage[] and pre[] arrays.
Out-of-range lanes or levels cause out-of-bounds reads.

Bound dp_opts->lanes and both levels before use, selecting the table set
for the requested link rate and checking both dimensions.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 2300d1cb24b3 ("phy: qcom: edp: Introduce support for DisplayPort")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---

v2:
 - select the RBR/HBR or HBR2/HBR3 table set before validation
 - check both axes of the selected lookup tables

 drivers/phy/qualcomm/phy-qcom-edp.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..d3fa5f18ff7e 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -351,6 +351,8 @@ out_disable_supplies:
 static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configure_opts_dp *dp_opts)
 {
 	const struct qcom_edp_swing_pre_emph_cfg *cfg;
+	const u8 (*swing_table)[4][4];
+	const u8 (*pre_emph_table)[4][4];
 	unsigned int v_level = 0;
 	unsigned int p_level = 0;
 	int ret;
@@ -363,19 +365,31 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	else
 		cfg = edp->cfg->dp_swing_pre_emph_cfg;
 
+	if (dp_opts->lanes > ARRAY_SIZE(dp_opts->voltage))
+		return -EINVAL;
+
 	for (i = 0; i < dp_opts->lanes; i++) {
 		v_level = max(v_level, dp_opts->voltage[i]);
 		p_level = max(p_level, dp_opts->pre[i]);
 	}
 
 	if (dp_opts->link_rate <= 2700) {
-		swing = (*cfg->swing_hbr_rbr)[v_level][p_level];
-		emph = (*cfg->pre_emphasis_hbr_rbr)[v_level][p_level];
+		swing_table = cfg->swing_hbr_rbr;
+		pre_emph_table = cfg->pre_emphasis_hbr_rbr;
 	} else {
-		swing = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
-		emph = (*cfg->pre_emphasis_hbr3_hbr2)[v_level][p_level];
+		swing_table = cfg->swing_hbr3_hbr2;
+		pre_emph_table = cfg->pre_emphasis_hbr3_hbr2;
 	}
 
+	if (v_level >= ARRAY_SIZE(*swing_table) ||
+	    p_level >= ARRAY_SIZE((*swing_table)[0]) ||
+	    v_level >= ARRAY_SIZE(*pre_emph_table) ||
+	    p_level >= ARRAY_SIZE((*pre_emph_table)[0]))
+		return -EINVAL;
+
+	swing = (*swing_table)[v_level][p_level];
+	emph = (*pre_emph_table)[v_level][p_level];
+
 	if (swing == 0xff || emph == 0xff)
 		return -EINVAL;
 
-- 
2.50.1
