Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797838887;
	b=Rq/YTEQ+zWducK0YoqC9PNdI/qU7UeS8AqHPHsP/ssSMmmDJk/XT5PXgsvmDI9lDH/B8
	 1Ht7G0Fa8E5YpzHpCKxCdIIjjNijYy6tLHUou64Y3Fj7ue0EvbJN17QajyUIi/mC6EwVa
	 WS0VBK0qonNJ/r2mTiJNUYvuI0h9iXx2mAo+9D0zqKbZauOBKJQ48qlSifcp2Td7Dj3tj
	 y22do3ErZYBwLegWfAUo1eQh0vaaaLtnjjrinb7KirmT6/gyIZxnx51Y2R/kejq3s+bJF
	 g+065IM5RB12m7nlzyDnPdRxYla+yt1fUYf5sIilHNvL/zis9+nEVs5XGMF2mBQqjGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797838887;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KorS+5nzZDnfYBE9BkdqXYxVdyjaQSMbcOEWSJm5Xp4=;
	b=LCQdDaBkI1lTmc36/n5CRqeLKWBNWCHtlgYy4WasC5rZZVjynGBlMGXaNZClW1V3Zy2m
	 2ls+SfvJKtaqHyHidsUDd+4SrYQVpzOD2agWDXPKNJu9t/TLPs2vvzRsey3UISmoftFiY
	 pELT3NgzOQGJ5VOPxGZxlB/o1d6+cR0tJtC2Xo0eZnRsOOxDwbdxnfBoVm6dSF9lJ1d5D
	 Eb55K88JfOoeDD9z+dJ1veeNiQjd4Es4clHslBpoh13bPOV/T8q0uNP168fKlzxR9J8NP
	 RIgXNWfXUZ4AAurNDCvR5C7Xj7t+1fq2DxMuuuW26hwY5aUg6hXTnNIubui74jvAi6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GWu75CK2;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E635606A33F;
	Mon, 21 Dec 2026 07:41:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E635606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=GWu75CK2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Ko
	rS+5nzZDnfYBE9BkdqXYxVdyjaQSMbcOEWSJm5Xp4=; b=GWu75CK2xMs5s1525v
	9BMjmKf6AI/okzXSMgZ89Ggz6Ir1DS9joC78u1VkIJBSGPFG/XYLxLYoELwE9raE
	uXEtIG78m567Fff5/6gV7vC9I9dHo+ztYzYm18SR2K1XcNGI7oWrpxDwYCk/UGMl
	QumQY49DFJcOD00wV7qsTmWJg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wD332QB2ChrsSpXPQ--.35475S2;
	Mon, 21 Dec 2026 15:40:49 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-renesas-soc@vger.kernel.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] clk: renesas: r9a06g032: propagate clock registration errors
Date: Mon, 21 Dec 2026 15:40:47 +0800
Message-ID: <20261221074047.318653-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220130446.209560-1-zihengw03@163.com>
References: <20261220130446.209560-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD332QB2ChrsSpXPQ--.35475S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3JF13GrWDuw4rKr1fGw45Wrg_yoW7CF47pa
	1vgr15Aw4Yqr18uw4vyF1UCF95K3WrKFW8urWrJw1xZr1DXry8KF47XFy0vF98CrZ5u3yY
	qa1UWa1UCrWDZFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UtHUgUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QEba2so2AG2IwAA3T

r9a06g032_clocks_probe() stores each registered clock in
clocks->data.clks[] and later passes clocks->data.clks[d->source - 1]
directly to __clk_get_name(). While the four driver helpers
r9a06g032_register_{gate,div,bitsel,dualgate}() return NULL on failure,
clk_register_fixed_factor() (K_FFC) returns an ERR_PTR. Because
__clk_get_name() only handles NULL and dereferences ERR_PTR values, a
K_FFC registration failure crashes when a later child clock looks up
its parent name.

Returning NULL from the four helpers or propagating NULL verbatim into
clocks->data.clks[] hides registration failures from DT consumers
(of_clk_src_onecell_get() returns clocks->data.clks[idx] verbatim, and
the clock core treats NULL as a valid 0-Hz dummy clock). In
create_add_module_clock(), IS_ERR(NULL) is also false, so
pm_clk_add_clk(dev, NULL) causes pm_clk_acquire() to fall back to
clk_get(dev, NULL), binding DT clock index 0 while leaving the actual
module clock unconfigured.

Return ERR_PTR(-ENOMEM) on allocation failure and preserve the
clk_register() error pointer in all four r9a06g032_register_*()
helpers. Initialize clk to ERR_PTR(-EINVAL) in the probe loop. When
d->source is non-zero, check IS_ERR_OR_NULL(parent) before calling
__clk_get_name(parent); if the parent failed or is missing, propagate
IS_ERR(parent) ? parent : ERR_PTR(-ENOENT) into
clocks->data.clks[d->index] and skip registering the child clock.

Found by LLM-assisted static analysis. Compile-tested on x86_64 (W=1,
CONFIG_COMPILE_TEST=y, CONFIG_CLK_R9A06G032=y); not tested on real
hardware.

Fixes: 4c3d88526eba ("clk: renesas: Renesas R9A06G032 clock driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v3:
- Return ERR_PTR(-ENOMEM) on allocation failure and the clk_register()
  error pointer from all four r9a06g032_register_*() helpers instead of
  NULL, and initialize clk to ERR_PTR(-EINVAL) in the probe loop.
- Propagate IS_ERR(parent) ? parent : ERR_PTR(-ENOENT) instead of
  copying NULL into skipped child slots, preventing dummy-clock exposure
  and the pm_clk_add_clk(dev, NULL) -> clk_get(dev, NULL) fallback.
- v2: https://lore.kernel.org/r/20261220130446.209560-1-zihengw03@163.com

Changes in v2:
- Keep ERR_PTR values in clocks->data.clks[] instead of converting
  K_FFC registration failures to NULL, and check parent validity before
  calling __clk_get_name().
- v1: https://lore.kernel.org/r/20261220093406.183318-1-zihengw03@163.com

 drivers/clk/renesas/r9a06g032-clocks.c | 35 ++++++++++++++++++++++------------
 1 file changed, 23 insertions(+), 12 deletions(-)

diff --git a/drivers/clk/renesas/r9a06g032-clocks.c b/drivers/clk/renesas/r9a06g032-clocks.c
index 871a915c24b8..b4fad20dd74a 100644
--- a/drivers/clk/renesas/r9a06g032-clocks.c
+++ b/drivers/clk/renesas/r9a06g032-clocks.c
@@ -893,7 +893,7 @@ r9a06g032_register_gate(struct r9a06g032_priv *clocks,
 
 	g = kzalloc_obj(*g);
 	if (!g)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	init.name = desc->name;
 	init.ops = &r9a06g032_clk_gate_ops;
@@ -919,7 +919,7 @@ r9a06g032_register_gate(struct r9a06g032_priv *clocks,
 	clk = clk_register(NULL, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
-		return NULL;
+		return clk;
 	}
 	return clk;
 }
@@ -1065,7 +1065,7 @@ r9a06g032_register_div(struct r9a06g032_priv *clocks,
 
 	div = kzalloc_obj(*div);
 	if (!div)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	init.name = desc->name;
 	init.ops = &r9a06g032_clk_div_ops;
@@ -1088,7 +1088,7 @@ r9a06g032_register_div(struct r9a06g032_priv *clocks,
 	clk = clk_register(NULL, &div->hw);
 	if (IS_ERR(clk)) {
 		kfree(div);
-		return NULL;
+		return clk;
 	}
 	return clk;
 }
@@ -1151,7 +1151,7 @@ r9a06g032_register_bitsel(struct r9a06g032_priv *clocks,
 	/* allocate the gate */
 	g = kzalloc_obj(*g);
 	if (!g)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 
 	names[0] = parent_name;
 	names[1] = "clk_pll_usb";
@@ -1170,7 +1170,7 @@ r9a06g032_register_bitsel(struct r9a06g032_priv *clocks,
 	clk = clk_register(NULL, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
-		return NULL;
+		return clk;
 	}
 	return clk;
 }
@@ -1241,7 +1241,7 @@ r9a06g032_register_dualgate(struct r9a06g032_priv *clocks,
 	/* allocate the gate */
 	g = kzalloc_obj(*g);
 	if (!g)
-		return NULL;
+		return ERR_PTR(-ENOMEM);
 	g->clocks = clocks;
 	g->index = desc->index;
 	g->selector = sel;
@@ -1269,7 +1269,7 @@ r9a06g032_register_dualgate(struct r9a06g032_priv *clocks,
 	clk = clk_register(NULL, &g->hw);
 	if (IS_ERR(clk)) {
 		kfree(g);
-		return NULL;
+		return clk;
 	}
 	return clk;
 }
@@ -1353,10 +1353,21 @@ static int __init r9a06g032_clocks_probe(struct platform_device *pdev)
 
 	for (i = 0; i < ARRAY_SIZE(r9a06g032_clocks); ++i) {
 		const struct r9a06g032_clkdesc *d = &r9a06g032_clocks[i];
-		const char *parent_name = d->source ?
-			__clk_get_name(clocks->data.clks[d->source - 1]) :
-			__clk_get_name(mclk);
-		struct clk *clk = NULL;
+		const char *parent_name;
+		struct clk *clk = ERR_PTR(-EINVAL);
+
+		if (d->source) {
+			struct clk *parent = clocks->data.clks[d->source - 1];
+
+			if (IS_ERR_OR_NULL(parent)) {
+				clocks->data.clks[d->index] =
+					IS_ERR(parent) ? parent : ERR_PTR(-ENOENT);
+				continue;
+			}
+			parent_name = __clk_get_name(parent);
+		} else {
+			parent_name = __clk_get_name(mclk);
+		}
 
 		switch (d->type) {
 		case K_FFC:

