Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928828;
	b=4/kJBooTmDHtwSKBwGkptOJ/AFZZqeslor7JeauhffA+txx/s5rTfonyr9yhgJaCUPB0
	 bC3KyEyw3jTICyVsnw7kbVP8hVtKK+IJJw90Fqe/Yn3n+nqIa0bvk0XXdoZUuiTOP/c7h
	 LXTJ+qLNxfJKglW8DPBpGT0ZQR5fMW6CsN0OQV1nZsApGBmP3oyk0Ak9GMVGYXDYaePL6
	 gfAgsaKdUxXeMNvFSCNz1YSGo33EjqQ3Uv6tUrj8iCi3FmjhnjMBa+PrQbjyJ1dPZpuo/
	 vlBOkoeZVkJxTwKsC+8o1Xn5Nn6ehZqjLyi5YIz42piFz6I/hmnIBff16vdl5ireNPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928828;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yEwaoiV/5jS81HwAe2BZB0zSA2QL7guMs3NwsPgTSBQ=;
	b=iFUX0z4ZTK3LOSqe6t1AjzKuUAPVOGjDcCxxcT+JkzJsoPRMyoy13UZS7Gyj7x2Pj/T6
	 LbaDHpGrbQFk/rZK6g94jqFCHL00bes7iLnApJgkboi+sJpMYGVlD8GPLiz5HDTD7MgOd
	 kiScExIw6C7E08RG08EP3cPJcnQU8mQygpN/jR3obtRzG016201zNQafg1VxpZVBi53bK
	 Wk3bFlNsH0nolBruqurFlvHSeBjXuRPTKpKsc4Hj0QLS6NpdYaW5/WZSfZIz9Dtinz3vG
	 3nA/XVCxfQSko6K14bDS+t7GxG2QCZYUiBp5R/1jFfT27HxGpT+YbfESGXtAwGnkG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=RiMXDhji;
	arc=none smtp.remote-ip=115.124.28.51
Received: from out28-51.mail.aliyun.com (out28-51.mail.aliyun.com [115.124.28.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78266606A31A;
	Tue, 22 Dec 2026 08:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78266606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=RiMXDhji
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797928825; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=yEwaoiV/5jS81HwAe2BZB0zSA2QL7guMs3NwsPgTSBQ=;
	b=RiMXDhjijCIXKO9N09Nsqra7qM8pvsEo0ZIJGdk5c3ZBh6IHWOWzzKBL+Fw4JmS75GNDmRLtZoKnunSUnss4torDEeL49PDhazNSKqHVr+0eBDt8VLcZQ08wKD6tRj3AP1O8kvZaJAATPKRI6Jt+6PjQyKpKzOVOcnEArNEqF2U=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.09381456|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.0161069-0.000441041-0.983452;FP=12849564781162194742|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=12;RT=12;SR=0;TI=SMTPD_---.kTW5x.x_1797928823;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTW5x.x_1797928823 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 16:40:24 +0800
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
Subject: [PATCH] phy: qcom-edp: bound the DP voltage and pre-emphasis levels
Date: Tue, 22 Dec 2026 16:40:22 +0800
Message-ID: <20261222084023.896845-1-liuwb@xiaopeng.com>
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

Bound dp_opts->lanes and both levels before use.

No hardware testing was possible; verified with a userspace replica of
the affected code path in QEMU.

Fixes: 2300d1cb24b3 ("phy: qcom: edp: Introduce support for DisplayPort")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Weibin <liuwb@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..f8f7ac854416 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -363,11 +363,18 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	else
 		cfg = edp->cfg->dp_swing_pre_emph_cfg;
 
+	if (dp_opts->lanes > ARRAY_SIZE(dp_opts->voltage))
+		return -EINVAL;
+
 	for (i = 0; i < dp_opts->lanes; i++) {
 		v_level = max(v_level, dp_opts->voltage[i]);
 		p_level = max(p_level, dp_opts->pre[i]);
 	}
 
+	if (v_level >= ARRAY_SIZE(*cfg->swing_hbr_rbr) ||
+	    p_level >= ARRAY_SIZE(*cfg->pre_emphasis_hbr_rbr))
+		return -EINVAL;
+
 	if (dp_opts->link_rate <= 2700) {
 		swing = (*cfg->swing_hbr_rbr)[v_level][p_level];
 		emph = (*cfg->pre_emphasis_hbr_rbr)[v_level][p_level];
-- 
2.50.1

