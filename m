Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796452854;
	b=ZDea6TlTPZKjdaDC5bMMS9A1/5VLqvYncaSOtvTdehnEHt6CwLvg7sBvZcFMrVX97wKQ
	 kgzoM/8fINekAp5uEWVqjDvSVMrwk2muanByQN1SYlLvzleJFxP0wcNe/8oktsmnM2tW+
	 64TpNHda5y2nMNyCffrYEpBAjCVtqdCcS4bFC8Ilg+OwKqitDWMQXYjr5Yo0CDUHti8xE
	 92ufMF70DzrDzyBHs9p9fws3QmG/m1BOrq5LIUj1Fzr80KZreUtqeOSJ5AOUSYPHHdyMb
	 DGI3sxsYkHFmIyZzmXb5n6GHdgqweTcge4rtiqmNREiJQcg3ZmTB7rt8ZOEWASrC3PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796452854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j5eV0Pn4JHYG9qVjJVNa1OoGLsZ6swBf72OV8rl2CWk=;
	b=duNoDim10k0lWi+aUEefE1HJpY634IOWOKmKlHQUSg51yGZlu59AzYeKrYiggFE2Piw6
	 CliFqSEcJNbolOs9AxAFqToe1CxMZAm4XvvU4wq9v97pM8X68g4Bm276SAacfVNzaP0VY
	 tEchVwwPLZjTMpKYHHNx5SIvR5iLK1c/6muj/J5x++REfOIy1OOSQsx7OvrqxUaZICfNH
	 DLWynlkTfH7QXaFGLympiJ9c0YWC0zeIFHt5ckhnpe7KzRYHBCptMjFYzp6Nm9R22APnF
	 8u2EsmQARehqjoqMmBLjp2Zw8BqiF/W9SS4+dSIP+/S9fivA6oLBBz8TvwZNVVtM4Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3h3Sojv;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF618606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 06:40:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF618606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3h3Sojv
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386c336eab8so3478118eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 22:40:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452853; x=1797057653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=j5eV0Pn4JHYG9qVjJVNa1OoGLsZ6swBf72OV8rl2CWk=;
        b=L3h3SojvKzroJudmrSixi4r4PzOhtUPKpfD85fZupo1C4kFLz7UOo1Wh9Wi/lfd50j
         cy5B2tIIta7l01YDMi4cH1lPDpX9pHZ2fA9Hnt77l95GAcfTyz9XRgQ8hsy1JdfMQtmg
         dxj2goIdqhBy+G0FKxdyaT0AdHbO2s7dE/C795wc/oqhXw4SpqIq19xcBWLsDM1a/Tew
         2emghOGQZ7R9XX9swtx0TM+b45HyME5EhdlDJKOQOme/IC5+I06NDgH46e1UjJuj8WFH
         EyyWy4XsAQMUi+gpRuD3QDxHKiMsCdnz72LFzaeBW5j8L2GZsQLtPWdx8FswfRsPbY8b
         nCSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452853; x=1797057653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j5eV0Pn4JHYG9qVjJVNa1OoGLsZ6swBf72OV8rl2CWk=;
        b=pw8nOtMi7WhmsTi/+iHNjSsK/IAdy9AybqSKknHto5D5aWhMnha5UbtGZnAnf3JtHL
         mE5siSe1yRzZP6N4QycLpMdRFbIurpTr/dqoOTUIAt2zN0VUN37Hyka150eQlLQdM+oi
         CsvbaBX0P2Txnkj7aVoiWXnVPFFQfOKhYpfQeBHK8LnDzBCw7QnLD07EWZev/JIY8i35
         N7W90UH4hs4sPxo1PwBmUNKf11YqovJ5VVcozaiNp3ksXbaqhYKfh8b1AIEC+NXs/Jly
         VTPY863NXXp1yLseU0qJV9UrJ0UfyLnDGnyEJ+wmA8Wtid7JvubBeDmFBBHvrrd2p9L4
         ZTfQ==
X-Forwarded-Encrypted: i=1; AL+hErHoCuZykwpHLJ8wFIcNF0Gc7RVo2jwlijgxY0X8ukTjYY3We2M62sMoOyw2XTEbA+CUdulrYVM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhsiQrOAu+dLoEecIv2TBwETMdy2UkswZn+CldKA+f1SgB6GIi
	f9zIQ4DUFP1UZPXvvb8seiOne0CE9QZdLr1ZhKVFuqT0BXBbSWdY4n3+
X-Gm-Gg: AZFdTZdUzLinjyUJj3C+Vj3pP0Se2tAiZ1sCPq2973WR+bfAlhrgKJBfcqZI7apNJcK
	4pm4ffOIKlxaCN2AvBljBkMN3Oe0+1g6TBwXjI4DG8gIpbmqaWzjf7LsSCvK1UfeKeiEgxXo2DO
	m57NEv3Op/JNadOOPm9whUeSXbqY1saw+n1RL/ztJOMM4ltB2Tx0aUIy2sKXwprk9GqhCWjibRl
	D4Geo0je2liRNCQ2gVihMqEp7y+CUquBmqg/Z3kZE1JUGYty0mIiy+s2cQiqzwx1DrJ6V8/89X7
	j/NjcXXPUNAbdBN0765IvQeYvaKTkhFzqPxb9NdcI+7tHsiRHL71HDQHEo0nBRFUedr2Sr4CV24
	/ScTVG5l1tPxX2VYBFIFHqXAL9/i0p+b3WJuMj++ayjvokLM3C3Fu/Z0xn3KECgoJaryKiimnIu
	Zuq93MM3/hQMPEvZ5xSLIH3dKMEx8nrAZfLHsG9zf6++UUP5Jj6PCHDT4n/fRU+Ye1e3vC534rC
	QIupp7gbkQJiIixZkMSd3f9ecclxer1WbQAsSsxmAJPOifxq8Y6Szy/LvQM6IOuVFSbQV30TT+Y
	NR9FqBBAi42VHZ/92Qj/vfddNArxXaf7sb5xcIXqNOF1zXf+U+1M333T+22cIaiVydvu+HMmwlM
	d5MkUQpbekdMFXw==
X-Received: by 2002:a05:7300:e5c4:b0:381:761b:f335 with SMTP id 5a478bee46e88-387520b79afmr4377499eec.6.1796452852762;
        Fri, 04 Dec 2026 22:40:52 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875222ff7fsm15931649eec.25.2026.12.04.22.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:40:52 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Prashant Gaikwad <pgaikwad@nvidia.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] clk: tegra: tegra124: Stop clock init when the preamble fails
Date: Fri,  4 Dec 2026 22:40:43 -0800
Message-Id: <20261205064043.2526214-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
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

tegra124_132_clock_init_pre() returns early when it cannot map the CAR or
PMC registers, cannot allocate the clock table, or cannot set up the
oscillator. It returns void, so tegra124_clock_init() and
tegra132_clock_init() run tegra124_132_clock_init_post() anyway. The
postamble then uses a NULL clks table or a NULL clk_base. An early init
failure turns into a NULL pointer dereference instead of a boot error.

Return an error code from the preamble and skip the rest of the init when
it fails. The Tegra20, Tegra30, Tegra114 and Tegra210 init functions
already stop at the same points.

This was found by an LLM-based audit that checks code against the rules
stated in kernel comments.

Fixes: 08acae34e8da ("clk: tegra: Add support for the Tegra132 CAR IP block")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by an LLM-based audit, part of research at UCSB SecLab.
    An LLM turned a kernel comment into a rule, and three LLM votes checked
    the code against it. The fix and changelog were drafted with GLM-5.3,
    then checked against the source and partly rewritten with Claude Opus
    5.5. I reviewed the patch and take responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64 allmodconfig;
    arm64 defconfig; arm multi_v7_defconfig), clang 23. checkpatch.pl is
    clean. Not runtime-tested, and there is no reproducer. I do not have
    this hardware.

 drivers/clk/tegra/clk-tegra124.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/clk/tegra/clk-tegra124.c b/drivers/clk/tegra/clk-tegra124.c
index 6c46592d794e..5dc1d9ae9f14 100644
--- a/drivers/clk/tegra/clk-tegra124.c
+++ b/drivers/clk/tegra/clk-tegra124.c
@@ -1451,9 +1451,10 @@ static void __init tegra132_clock_apply_init_table(void)
  *
  * Register most of the clocks controlled by the CAR IP block.
  * Everything in this function should be common to Tegra124 and Tegra132.
- * No return value.
+ *
+ * Return: 0 on success or a negative error code.
  */
-static void __init tegra124_132_clock_init_pre(struct device_node *np)
+static int __init tegra124_132_clock_init_pre(struct device_node *np)
 {
 	struct device_node *node;
 	u32 plld_base;
@@ -1461,14 +1462,14 @@ static void __init tegra124_132_clock_init_pre(struct device_node *np)
 	clk_base = of_iomap(np, 0);
 	if (!clk_base) {
 		pr_err("ioremap tegra124/tegra132 CAR failed\n");
-		return;
+		return -ENOMEM;
 	}
 
 	node = of_find_matching_node(NULL, pmc_match);
 	if (!node) {
 		pr_err("Failed to find pmc node\n");
 		WARN_ON(1);
-		return;
+		return -ENODEV;
 	}
 
 	pmc_base = of_iomap(node, 0);
@@ -1476,18 +1477,18 @@ static void __init tegra124_132_clock_init_pre(struct device_node *np)
 	if (!pmc_base) {
 		pr_err("Can't map pmc registers\n");
 		WARN_ON(1);
-		return;
+		return -ENOMEM;
 	}
 
 	clks = tegra_clk_init(clk_base, TEGRA124_CLK_CLK_MAX,
 			      TEGRA124_CAR_BANK_COUNT);
 	if (!clks)
-		return;
+		return -ENOMEM;
 
 	if (tegra_osc_clk_init(clk_base, tegra124_clks, tegra124_input_freq,
 			       ARRAY_SIZE(tegra124_input_freq), 1, &osc_freq,
 			       &pll_ref_freq) < 0)
-		return;
+		return -EINVAL;
 
 	tegra_fixed_clk_init(tegra124_clks);
 	tegra124_pll_init(clk_base, pmc_base);
@@ -1500,6 +1501,8 @@ static void __init tegra124_132_clock_init_pre(struct device_node *np)
 	plld_base = readl(clk_base + PLLD_BASE);
 	plld_base &= ~BIT(25);
 	writel(plld_base, clk_base + PLLD_BASE);
+
+	return 0;
 }
 
 static struct clk *tegra124_clk_src_onecell_get(struct of_phandle_args *clkspec,
@@ -1561,7 +1564,9 @@ static void __init tegra124_132_clock_init_post(struct device_node *np)
  */
 static void __init tegra124_clock_init(struct device_node *np)
 {
-	tegra124_132_clock_init_pre(np);
+	if (tegra124_132_clock_init_pre(np))
+		return;
+
 	tegra_clk_apply_init_table = tegra124_clock_apply_init_table;
 	tegra124_132_clock_init_post(np);
 }
@@ -1579,7 +1584,8 @@ static void __init tegra124_clock_init(struct device_node *np)
  */
 static void __init tegra132_clock_init(struct device_node *np)
 {
-	tegra124_132_clock_init_pre(np);
+	if (tegra124_132_clock_init_pre(np))
+		return;
 
 	/*
 	 * On Tegra132, these clocks are controlled by the

base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1

