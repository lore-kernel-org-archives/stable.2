Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680194;
	b=VKJJtirOb4kQdI1dWR1DmwHIFXLYAKENqmaoMcj1gIVWdkX6irpiUiFt1swDHuu4w2d+
	 C8BPMn6PQOySDnul8q04+hU4tggf+M5+rMt72FvRarEDBmQwo5GbMYCru39CRocJxz/FU
	 0UUSMKGJgHzgPB23ugCmWDW5i+/cH1pZhZraY0K+n4E1lv/+dELq2YxXOhCRVidwHdP3A
	 o4/ud3rvoZkReBjz2L9w+0Ut4CNS3XiyyVuMMliAb+W/60Iiu/XNXY8eybnu5bZ13UnXu
	 a1RYvMcYDy6c9/yGYmUs9g/+nO4jrEqvLLj3gIzCFHB7LwyFO44rIUPNNj9797U4jdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
	b=bExSXzO2xnTXWNDgN9oB+vwIgOzntMkJnvAGGauQhaEf4tuUselXjJdi/JMN2dNAuT5T
	 uMLt5JEafRH6LOUBbPLE/AUAWKxTQPKrA+USdfy7gH4nIbOsjby5i21wXMxCJM0UMl+5P
	 rI+joLYnp/XmKx6CANCcW4MjL0GFvnLvGCH6EqzDX34DNgG61GVhPNNySZq8XTR3lzjdM
	 9AnyQ1kXgopPgF4u+zCicsVaPEKJT+ZxmJQnsHo5lAJ+0OsfCa5Yp7RVGzcYalDM1MlwW
	 RZ1jVJfY8PAdYKnWeG5HiEl6rMzIKbfzZ0IPLGYJqtFyChrBiEdJzUsEMnqfUTgwHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYYpWg+X;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3468606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 21:49:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3468606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KYYpWg+X
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so2155803f8f.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 13:49:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680192; x=1797284992; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=KYYpWg+Xvp3CPCU9th2REK6eqmWG+yalAhdh/hT1nt7bfTGCmf83HAG56G80ea1we2
         sawAo/N0lRgb25J9xJszCWwW3zsLVyslsabJKS5NnBthkWlrfNeuTerJMeW8S008DBBg
         zjkdGXaneNFwadJNiTu630EEHtmp9DkxybJZjq8EuCkZBIh6CwfU3dkRxETtQiAweXWC
         vSZK9On/5gcNolXLP4AXcB81xZPmGi3WiE0gZicgYnSzFlzbGuajVe/xd8WduErgaFJo
         q9WzoNGjxPYA/v2908650yvzscDu2Cpxiu8EW0PH1KSkkzJReuwOul0/EJ7+299TFkB0
         NgIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680192; x=1797284992;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=1X/iJ/1S3ZWS93EhrizGq8aB/lCRCqzYi2trWiuY/hQ=;
        b=VLKjm8X63HDEqjCydrcc93p2iBvS8QRzT57G8W+8A45wFusjO40J/nnXarcZy8OgWm
         LQuXK9cNhLTPJPrq7cc/DJx5KRL1XbQYEHUKJ7TmnssmF1VPmmiRcOpKeGacJlfiQjyl
         xckPWyyXaet3Tx4Q49Ze9JQTegsHXnT10V4YzyNlT9Cv6CgfFmkIY0MCSGYIKLzyLo7v
         JdxvFJ8Odt1Q6qQzLSo8AeUZABupxEnZK/hbcHBEA1nnwnza3AaMmFvI346EWD7ZQXf6
         K5Ol9ZpinxNkKaJLTXo05ldZ/i1wEiR2CCzqBMYPR22OAI1AqBJXrKh5V1kuoyOtgm6E
         TZAw==
X-Forwarded-Encrypted: i=1; AL+hErF85ykatJ+1WF74d7uzum5RQT63ZQ3wxjaVWzdj1r+H71e8+RQPDMMyp8L4V5RFonECI2j4ZPc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xWF5Zb3crGVJmK0K0fyoFrsLr3zP06B6NolumvXHn/TAhKyh2
	2babqgJao6tSSLcvjHK/R0Dm9Lr8ibbFNfOfm3IMfWEOlpogp1opGLhf
X-Gm-Gg: AZFdTZcDF15hI5mptwzj/WXeL0ocnLjFN6WiSkpyTpfD3/2lVlO6Grtk4x2ZzG69MXO
	M1ghi2eS3R5ctIbfZqQLgz3g7xssrmP1LkReo2m+tihIXxy4nKLw3eYnT9L0AX3xPg1wJmkWtOv
	JaGebUy9jVjI18Ng9RkhYXdk5EOqubLxD+0aPwRQkzG1B2ji0Dc/znJWRVbEfy7XC/aH4PsJMQl
	Bh4dohn7ARGD8/xB+eR887XbGcVxIihKRFQYjyAa5Mx+QO7uFvehgsUEdThbY/VFbzd5t49rnDD
	lC8dSnWdjYqqBSjkfDgPABMaN36ibKHvAEZDU4hyqq2vdXN3XvU2qKVxWN2pSrZGDOcEwl70ZOM
	R6Yjysnr5OfUTwQxKoaYF/hBjZ0gX4Fu0sJDWoJscgKGW6tpIfd1MjWL5Y1W4eXNh4NShbj7fLC
	y3ngsdiQKYeeDUsE8Dynm3bX0mNpY+o1sHFFZ4rCAe1G+xMu9UGDjkoicQyji+ffWypTdJWej//
	yOxAL6wbgxCpx34rorWipwcrE4dBWgZfvzJhQ9Ug5oz3OEpA7jAKKrViE7kWXIjLo9UXrIoKO3H
	Pw/3uO9PXEovq/j8HV4eJvHnzdqHfdoVIkQ42XniJr1U5w5AH8RxVlb5rfHlZTZ7bs9lLGIz
X-Received: by 2002:a05:600c:3b0e:b0:4bb:6847:791f with SMTP id 5b1f17b1804b1-4bbeb8bd481mr251492905e9.7.1796680192216;
        Mon, 07 Dec 2026 13:49:52 -0800 (PST)
Received: from [192.168.1.100] ([2a00:1370:81aa:2314:1396:2b87:c9e9:eea6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc078a19d7sm4806265e9.0.2026.12.07.13.49.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:49:51 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 08 Dec 2026 00:49:48 +0300
Subject: [PATCH] clk: mediatek: Fix module dependency cycle with
 mtk_clk_get_hwv_regmap()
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
Message-Id: <20261208-clk-mtk-hwv-cycle-v1-1-6a63b079d5b9@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0auQWXeSlgWiVzEu2nFqx1ZsAFFDu
 HupLt/i/wyBvXCAk8rgOUmQp6voGgU09e7GKNdq0K02nW4PSMuMjzjj9E5IX1oYrT3q3hBZHgl
 qt3oe5fN7ni9/h9dwZ4r7CErZAJ1ojqt1AAAA
X-Change-ID: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc
To: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 Laura Nao <laura.nao@collabora.com>, Chen-Yu Tsai <wenst@chromium.org>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-clk@vger.kernel.org, linux-mediatek@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2

clk-mtk.c calls the registration functions of clk-mux.c and clk-gate.c,
and those two call mtk_clk_get_hwv_regmap(), which clk-mtk.c exports.
With COMMON_CLK_MEDIATEK=m each of these files is a module of its own,
so the modules depend on each other and depmod fails in modules_install:

  depmod: ERROR: Cycle detected: clk_mtk -> clk_mux -> clk_mtk
  depmod: ERROR: Cycle detected: clk_mtk -> clk_gate -> clk_mtk
  depmod: ERROR: Found 3 modules in dependency cycles!

Seen on arm64 with MFD_SYSCON=y and COMMON_CLK_MT8196=m as the only
MediaTek clock driver.

Make mtk_clk_get_hwv_regmap() a static inline in clk-mtk.h, so that
clk-mux and clk-gate no longer import anything from clk-mtk.

Fixes: be8999925937 ("clk: mediatek: clk-mux: Add ops for mux gates with HW voter and FENC")
Fixes: e504d3bdb3d0 ("clk: mediatek: clk-gate: Add ops for gates with HW voter")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
The MT6895 clock series [1] adds a third caller in clk-pll.c; with this
fix it needs no change.

Tested by building arm64 with COMMON_CLK_MEDIATEK=m: before the patch
modules_install fails with the depmod errors quoted in the commit
message; after it depmod is clean and clk-mux and clk-gate no longer
depend on clk-mtk. Also built with COMMON_CLK_MEDIATEK=y and with
MFD_SYSCON=n (W=1, no new warnings).

[1] https://lore.kernel.org/r/20261207-clk-mt6895-v1-0-50b3bea13c96@gmail.com
---
 drivers/clk/mediatek/clk-mtk.c | 16 ----------------
 drivers/clk/mediatek/clk-mtk.h | 18 +++++++++++++++++-
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/drivers/clk/mediatek/clk-mtk.c b/drivers/clk/mediatek/clk-mtk.c
index 26e5e177929f..f4c4a11724d7 100644
--- a/drivers/clk/mediatek/clk-mtk.c
+++ b/drivers/clk/mediatek/clk-mtk.c
@@ -731,20 +731,4 @@ void mtk_clk_simple_remove(struct platform_device *pdev)
 }
 EXPORT_SYMBOL_GPL(mtk_clk_simple_remove);
 
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
-{
-	struct device_node *hwv_node;
-	struct regmap *regmap_hwv;
-
-	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
-	if (!hwv_node)
-		return NULL;
-
-	regmap_hwv = device_node_to_regmap(hwv_node);
-	of_node_put(hwv_node);
-
-	return regmap_hwv;
-}
-EXPORT_SYMBOL_GPL(mtk_clk_get_hwv_regmap);
-
 MODULE_LICENSE("GPL");
diff --git a/drivers/clk/mediatek/clk-mtk.h b/drivers/clk/mediatek/clk-mtk.h
index 11939e3e0b38..c109299b9a88 100644
--- a/drivers/clk/mediatek/clk-mtk.h
+++ b/drivers/clk/mediatek/clk-mtk.h
@@ -10,6 +10,8 @@
 #include <linux/clk-provider.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
+#include <linux/mfd/syscon.h>
+#include <linux/of.h>
 #include <linux/spinlock.h>
 #include <linux/types.h>
 
@@ -272,6 +274,20 @@ int mtk_clk_pdev_probe(struct platform_device *pdev);
 void mtk_clk_pdev_remove(struct platform_device *pdev);
 int mtk_clk_simple_probe(struct platform_device *pdev);
 void mtk_clk_simple_remove(struct platform_device *pdev);
-struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node);
+
+static inline struct regmap *mtk_clk_get_hwv_regmap(struct device_node *node)
+{
+	struct device_node *hwv_node;
+	struct regmap *regmap_hwv;
+
+	hwv_node = of_parse_phandle(node, "mediatek,hardware-voter", 0);
+	if (!hwv_node)
+		return NULL;
+
+	regmap_hwv = device_node_to_regmap(hwv_node);
+	of_node_put(hwv_node);
+
+	return regmap_hwv;
+}
 
 #endif /* __DRV_CLK_MTK_H */

---
base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
change-id: 20261207-clk-mtk-hwv-cycle-8892a6cc8efc

Best regards,
--  
Alexander Letuchiy <asalde.le1@gmail.com>

