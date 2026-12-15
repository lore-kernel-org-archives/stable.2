Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340429;
	b=V1+cgTQ8O1h7mXDq46rgvAlJSwJNDvvGNxe5z1dpGDXPhieBJeNU0o7RyuyROfPYmWDt
	 4/tzvsGxZZa+lkockYCNlr/VtvPHLPaTRjO2Dr726cw09UaPVaxb4+fbbwRZ30SRT8rq4
	 gu8fwUZLMOa7GaMNIjCd6/NkRBHIPIxt6zPgwAnzB+vaRKVa72uGMQzyHaHA1Td4rhXzL
	 jtYdKY8rFu9K7TkVWd6T16tZE0NGmRnnKp2LFpYsjxfcHPGB3vPfcgHk/vFCGfKf+uhR3
	 ShZTcv+9fVtA4LuGdaWJOjl8bt99xgZnsfaq3IOh95xenhXcpkS53sHKaByHbMbsvUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340429;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=2X+8iOEjwXteYz4cqhNL0PR17xOqqGY7+VLR5htuZ4k=;
	b=nZyEfPjzpssaRG4BpQ5xJKCvisnZnsEyvuwjh+DLfaGYkJtbNTYl4FjklvCBGfckF30p
	 AK2p7npYIm70+uIqG8KWxZnqecFKewg3XO8255sbvEjidUn2GSfTvxseKKArh6SgGiGzU
	 O5OpD+1ZWggLBA9MZ+3QKi/dTugDeJnv42TlZHhVYD0qZ5BMs+7wsp1nS8PrRMjRdYajI
	 pO4N0Kg63SplUpn5BqQRMcyhPxnK/GTVn8l+l1H7WOoQrVWYRXeytrw+Ip1w0wdW1DFw5
	 sVJ3YEfv9JwNdP66psPvEAXULj5mvZ1Y4ds+b1lI+VyVRzL27KzkfFfllL+2zjWtQlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MntQbqUF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D157606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MntQbqUF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0290D1F00936;
	Tue, 15 Dec 2026 13:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340428;
	bh=2X+8iOEjwXteYz4cqhNL0PR17xOqqGY7+VLR5htuZ4k=;
	h=Subject:To:Cc:From:Date;
	b=MntQbqUFRMCk8VBFPGqOJGwXaDPoN4nFSlwsNszmTgnxaA+/7VGKALWLx1LsSRm0f
	 d0ZtIcE0MPteQXuK6ri9EmT2A00t9DsN7O2zrcp3FE0P2jj+B0cWxpuWBMU03Z2HRJ
	 FWneR3sXQumwj/BNZAL4QO3efEoSzPOsuU+lpYic=
Subject: FAILED: patch "[PATCH] memory: atmel-ebi: Disable SMC clock on probe failure" failed to apply to 6.6-stable tree
To: krzysztof.kozlowski@oss.qualcomm.com,krzk@kernel.org,sashiko-bot@kernel.org,vulab@iscas.ac.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:07:34 +0100
Message-ID: <2026121533-sandpit-contently-d72d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x c3cc990de568e949bf6a3cc93c8950bc1bd58dc1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121533-sandpit-contently-d72d@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c3cc990de568e949bf6a3cc93c8950bc1bd58dc1 Mon Sep 17 00:00:00 2001
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Fri, 30 Oct 2026 16:24:06 +0100
Subject: [PATCH] memory: atmel-ebi: Disable SMC clock on probe failure

Unprepare and drop the SMC clock reference, if probe fails to avoid
resource leakage e.g. during probe deferral.

There is no remove() callback, presumably on purpose so only error paths
are handled.

Cc: stable@vger.kernel.org
Fixes: 87108dc78eb8 ("memory: atmel-ebi: Enable the SMC clock if specified")
Reported-by: Wentao Liang <vulab@iscas.ac.cn>
Closes: https://lore.kernel.org/all/20260917101623.2146392-1-vulab@iscas.ac.cn/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-8e236c81-01b2-4274-a213-11c3f31acfc2
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261030152405.281376-2-krzysztof.kozlowski@oss.qualcomm.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>

diff --git a/drivers/memory/atmel-ebi.c b/drivers/memory/atmel-ebi.c
index 1e8e8aba2542..7dc2f7add1b1 100644
--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -562,7 +562,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 	}
 	ret = clk_prepare_enable(ebi->smc.clk);
 	if (ret)
-		return ret;
+		goto err_put_clk;
 
 	/*
 	 * The sama5d3 does not provide an EBICSA register and thus does need
@@ -572,14 +572,16 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 		ebi->regmap =
 			syscon_regmap_lookup_by_phandle(np,
 							ebi->caps->regmap_name);
-		if (IS_ERR(ebi->regmap))
-			return PTR_ERR(ebi->regmap);
+		if (IS_ERR(ebi->regmap)) {
+			ret = PTR_ERR(ebi->regmap);
+			goto err_disable_clk;
+		}
 	}
 
 	ret = of_property_read_u32(np, "#address-cells", &val);
 	if (ret) {
 		dev_err(dev, "missing #address-cells property\n");
-		return ret;
+		goto err_disable_clk;
 	}
 
 	reg_cells = val;
@@ -587,7 +589,7 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 	ret = of_property_read_u32(np, "#size-cells", &val);
 	if (ret) {
 		dev_err(dev, "missing #address-cells property\n");
-		return ret;
+		goto err_disable_clk;
 	}
 
 	reg_cells += val;
@@ -603,11 +605,22 @@ static int atmel_ebi_probe(struct platform_device *pdev)
 
 			ret = atmel_ebi_dev_disable(ebi, child);
 			if (ret)
-				return ret;
+				goto err_disable_clk;
 		}
 	}
 
-	return of_platform_populate(np, NULL, NULL, dev);
+	ret = of_platform_populate(np, NULL, NULL, dev);
+	if (ret)
+		goto err_disable_clk;
+
+	return 0;
+
+err_disable_clk:
+	clk_disable_unprepare(ebi->smc.clk);
+err_put_clk:
+	clk_put(ebi->smc.clk);
+
+	return ret;
 }
 
 static __maybe_unused int atmel_ebi_resume(struct device *dev)

