Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678389;
	b=U+RXY45+W9hOK5xNK1zQOyv2H/WUOzURk7TgpEcV0NOU06CYZ4gwoA2EM2+BjgOWzlsI
	 q3ew9BbZhoDnDsQmpua6QPXRTRD9u2c8hUETuQ4JuFzCSTCtXUIddms45GHLuabshrr29
	 trnd2sZsRkr+n/Bp59oPO4nIVQhsv5QF/QmwQ+tOMaZP/cA3XaK0/Javnv5zZjSZGcR28
	 vyCE3qeQzBPiqI1TCY0RJWh68ush2LKQ05yoYNDiFkILXY/FB3TnKHsxXcMEYKJ14Txm2
	 +dEXODvM17vEC2QIwswMoMAH+OYDfErxP6nB/8r1170phWb4wTipwR19xgSDq/+ykNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678389;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ILOLACMX71nAWzTQQX3hHfydGRV0pGbV7nHGs3QNxO4=;
	b=PqUcSb0E6GcuOjs3BbXFVDsUVgQjXvEe/77LerQlnhsUkMHwJiWjrWx6g8G0EdbNUMEF
	 UnZ14Xk2aFUkbUJUlO9CkO9dGWCSjrNMNboJ+EVfTxzOOoZas6clXsuUC8I++fJfPNwlJ
	 sSv8BqmnsKM3LfBxsaAbJUeg2k4pTOidcAtbQI4G3fAzmXRWr2laSfCvYw83u9sSaA175
	 EkJel2xEv5M1OR3GvK4vFkVOY+cggeKS4I/t83uft/lveBTe+Mndjl/R20PRhAZHe9xpV
	 Sf5pBakO4LitD3VelyMGTlilcIE1upZAJOWCggh7nMcSJ1n0W4PlyttAgJ+IbzDr7hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=VqXQCUnz;
	arc=none smtp.remote-ip=115.124.28.53
Received: from out28-53.mail.aliyun.com (out28-53.mail.aliyun.com [115.124.28.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC34A606A32F;
	Sat, 19 Dec 2026 11:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC34A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=VqXQCUnz
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797678379; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=ILOLACMX71nAWzTQQX3hHfydGRV0pGbV7nHGs3QNxO4=;
	b=VqXQCUnzGFpBbFV2yDf+6WptrCIVbxK4IvlgCrKRL59g5gQ1BJFG1jMMOwydabGQPpTe5jvWgecjz/52Xk2dxWr9tfurHCSoXeSjVQm4/WAOo4cFJLCgLLMjVf3lScEdFSitNIXazvtAZcvaKzuwVUyITsJCwmGbXWWThpC/B7A=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1816059|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00691661-0.00246145-0.990622;FP=8961844727246452102|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034020;MF=liuc63@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kRcqdkY_1797678378;
Received: from localhost(mailfrom:liuc63@xiaopeng.com fp:SMTPD_---.kRcqdkY_1797678378 cluster:ay29)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 19:06:18 +0800
From: Liu Chao <liuc63@xiaopeng.com>
To: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: Liu Chao <liuc63@xiaopeng.com>,
	Lin Qiaojie <linqj@xiaopeng.com>,
	Scott Wood <scottwood@freescale.com>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] clk: qoriq: check the number of clock outputs of a legacy PLL
Date: Sat, 19 Dec 2026 19:06:17 +0800
Message-ID: <20261219110617.3117298-1-liuc63@xiaopeng.com>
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

legacy_pll_init() stores the number of clock-output-names entries of the
node in clk_num and registers the provider with it, while the array it
hands over holds four entries.  of_clk_src_onecell_get() uses clk_num as
the bound of that array, so a node with more names than the array has
makes a consumer read past the end of it, and a node without any name
makes the count negative.

Check the count against the array before registering the provider.

Fixes: 0dfc86b3173f ("clk: qoriq: Move chip-specific knowledge into driver")
Cc: stable@vger.kernel.org
Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
Reviewed-by: Lin Qiaojie <linqj@xiaopeng.com>
---
 drivers/clk/clk-qoriq.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/clk/clk-qoriq.c b/drivers/clk/clk-qoriq.c
index 2524c5c0eb46..279a6bedf1d3 100644
--- a/drivers/clk/clk-qoriq.c
+++ b/drivers/clk/clk-qoriq.c
@@ -1324,6 +1324,12 @@ static void __init legacy_pll_init(struct device_node *np, int idx)
 	if (!subclks)
 		return;
 
+	if (count < 0 || count > 4) {
+		pr_err("%s: bad clock-output-names of node %pOFn\n",
+		       __func__, np);
+		goto err_clks;
+	}
+
 	onecell_data = kmalloc_obj(*onecell_data);
 	if (!onecell_data)
 		goto err_clks;
-- 
2.50.1

