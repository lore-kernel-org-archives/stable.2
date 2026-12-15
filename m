Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340425;
	b=gVab6rH1tKTv6F+D64E1xGuawFEIAL6QoXIPKGYBEsc26EXV3GHL6gAAKF5JYZlC9b2q
	 lW7hrgmpK8wOIdmp2kzaffl0GwkbWItAfFxzf1CyvT8z8u9WfL9GY9LlQI+BkSdIk5k1R
	 aJ4eDyCnA+1RWeOzguIrNfRS0hQ87qRC277omsLKCih3LMGAj4JAfI4UhoB24Ee0tDSz9
	 oWJRGwcis5Ih5Jx27fKMWjGxbPaqxqrHlfKxuhbDnZRK4CXd7wqY7VTdzSwnsTh4eFmIF
	 t5OAh132bwliZZIfBhHeqq0zRr0She3u6SphAQmwe5T06tt9duUt7Z3KuiEZSPYLzgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340425;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mgP2mVaf3BiaRUp8j+Fyh9U4qTVjd5LSDTwPKqPrAzQ=;
	b=cGcZddS320ToauHrpEX6H5AMtr4v+v8et7HviBdPvyJXi0Jl/hZsUnsW2xgKZwSIrNBo
	 ZCqLREEIyOe4+ln2u5MvJqboxDFnu1DNG/6Fd2p16UzVgjLRJbXzI2uOKGWs25WisBJ5c
	 19InkELyJ1u7zqG4+FIYdm/iuuZlI/MXhA4KK1djrY3l53N0h/RvaheBa1FTAZcmOQ310
	 C5Ly6H+D5idcCa7c+X2FYrfKiyfrBjMdxT1Su+v/fJHTzvlCKrcGdv3QTWhevDSjVILhm
	 dWP1sYVg945wdN+psiaWN2oiTvq68euydUm/oAX3TH9lLkp4GZkpeqxZWOTbCFDqFDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CK3Cz6z7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5F1606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:13:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CK3Cz6z7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639961F00936;
	Tue, 15 Dec 2026 13:13:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340425;
	bh=mgP2mVaf3BiaRUp8j+Fyh9U4qTVjd5LSDTwPKqPrAzQ=;
	h=Subject:To:Cc:From:Date;
	b=CK3Cz6z70GK1kJ8xcUE4X1GFV4snfZDSAjwXYkBlq5nsr7VvXrdOHJhfeUoWEyLVU
	 QUEmsv+9ntjQNIdLBLTEOLLHPVviDWa60dsqcUIfa9R679E+hPz25dmUvmoyQzOlU6
	 xp8UvIZqaejHZkpweglmOb1DHw8vei+fECXdfCfY=
Subject: FAILED: patch "[PATCH] memory: atmel-ebi: Disable SMC clock on probe failure" failed to apply to 6.1-stable tree
To: krzysztof.kozlowski@oss.qualcomm.com,krzk@kernel.org,sashiko-bot@kernel.org,vulab@iscas.ac.cn
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:07:34 +0100
Message-ID: <2026121534-stalling-manual-d3c3@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x c3cc990de568e949bf6a3cc93c8950bc1bd58dc1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121534-stalling-manual-d3c3@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

