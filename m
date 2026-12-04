Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343453;
	b=yYwyui2DYgSjm7Zok5B2ZowGcHt11+7YPkr3dnJx9/rUQ3JrjNu+01eTtb3CsdFc4p80
	 SFi073XSD83QvoFQmYL0OCOxoQEunkI3vPdwBg/uOFgishueQqDvXBzDuiHzhTdtbrB6g
	 ka+L3CyHwWLaYuei71BjmH5ddunYUeUh8X7Nqkwi02Jwd4fNhNCK0YvwkGpeeNDynm42Y
	 Dk+eqzCqJi5kuOMDcTolGGRdPVoZRrSFIJVR2EFdh/VpIPfwIre4/Mxv39WrfaORrU8Rg
	 csXaTCeEecvU1lR1HbBlSlzRnpyIu2sWlp7PBwNJmzhE0e7ikJ4OLYoC9hP0rPMdvDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343453;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:To:Cc:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Date:Message-Id:
	 In-Reply-To:References;
	bh=WFDFCXSBUfzAcrmB9IwTLlqBBTqofzrYmEenVg5yHWA=;
	b=w3K94HwMyeZkX4fkfnDC+Y3I0iaDWXkJ7JWhKNw2QAnaZXr7nnbC+JqZKATagL9LF+wj
	 4VxYDqoWUWWjPnge8GxlLdoRInQs0PRABjwJawP+NTHseeNlOCFiGfUGOzlbFE+EFV6y6
	 vCkRlqk2lb+8e8yS1FgIubZOIui0cT2Q8x/+QozUGbEl+ftBTLGOuC+njBnlLxFd7z3V+
	 yrIRvud0H58V2oLiN1WFt4e2DJSX5EqAKb1ubQj8hqGVEq7llb/j/XIut0Q1fpiRT3d3T
	 JQ64S4eZuEATWYMSGTZY02OUWS8mIQmTaRfcGycrtXUh4pZaLcO7/qQIq2qDIxleMGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cressey.dev;
	spf=pass smtp.mailfrom=cressey.dev;
	dkim=pass header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE;
	arc=none smtp.remote-ip=95.215.58.9
Received: from mta1.migadu.com (out-9.mta1.migadu.com [95.215.58.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1276E606A32F
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 00:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1276E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cressey.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cressey.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=tDoVe+HE
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yFAPeB+5AFkm0K4xbtFSnTSjDK5EnnzKR0ke9yqXooY=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796343451; v=1; x=1796948251;
 b=tDoVe+HEYbvGJY2AZweySbz7DPTLQrNvSO+uvrdLKAJ/4fHAT6BCB1MWjQQi6HKsatyhS7o7
 d43ciGlfJVHMu+daRDjIYws48cVP+3+zrmULjSfGZAzsOMtBr2wcfAcw1VQ5wLMsNpOn6TpVZiY
 upjowFDjBwJFMeBoeHPMkVfdT2oWcgLDimDxdoQfs1Y277bCSeT4MXfRn4cVANiW0KLyYQJKrK8
 eeBQ4f2D5AOuYQBtHa+Cwy4r7ugcmNqi45Qxw6NM/pXK9N807FRiyOtekFz+Vu+3aHwqBHSwSYn
 PNKXFDD/DGm+qFvIIjhPkRs8cMBeH4G2cGiGUZX4YffiQ==
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b10ec1d39e9f9b4c;
	Fri, 04 Dec 2026 00:17:31 +0000
X-Mizu-Trace-ID: b10ec1d39e9f9b4c
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
Subject: [PATCH 06/11] clk: clocking-wizard: Assign .num before accessing
 .hws
To: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, 
 Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Emil Renner Berthing <kernel@esmil.dk>, 
 Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, 
 Kees Cook <kees@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-riscv@lists.infradead.org, llvm@lists.linux.dev, 
 linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, 
 Changhuang Liang <changhuang.liang@starfivetech.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Thu, 03 Dec 2026 16:15:44 -0800
Message-Id: <20261203-clk-onecell-count-order-v1-6-2b0e4e8d9ea6@cressey.dev>
In-Reply-To: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>

hws[] is annotated with __counted_by(num), but
clk_wzrd_register_output_clocks() fills it before clk_wzrd_probe() sets
num. The count is still zero with Clang 20 and 21, where
devm_kzalloc_flex() does not set it, and on v6.13 to v7.3, which use
devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
probe. Nodes with xlnx,static-config do not reach this code.

Set num right after the allocation.

Found by an LLM-assisted check of __counted_by users.

Fixes: bb487924b161 ("clk: clocking-wizard: use newer clk_hw API")
Cc: stable@vger.kernel.org
Signed-off-by: Ben Cressey <ben@cressey.dev>
---
 drivers/clk/xilinx/clk-xlnx-clock-wizard.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
index 9f8830b40122a..d1e9b11da2011 100644
--- a/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
+++ b/drivers/clk/xilinx/clk-xlnx-clock-wizard.c
@@ -1302,6 +1302,7 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 				     nr_outputs);
 	if (!clk_wzrd)
 		return -ENOMEM;
+	clk_wzrd->clk_data.num = nr_outputs;
 	platform_set_drvdata(pdev, clk_wzrd);
 
 	clk_wzrd->base = devm_platform_ioremap_resource(pdev, 0);
@@ -1337,7 +1338,6 @@ static int clk_wzrd_probe(struct platform_device *pdev)
 		if (ret)
 			return ret;
 
-		clk_wzrd->clk_data.num = nr_outputs;
 		ret = devm_of_clk_add_hw_provider(&pdev->dev, of_clk_hw_onecell_get,
 						  &clk_wzrd->clk_data);
 		if (ret) {

-- 
2.56.0

