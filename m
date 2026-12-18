Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612099;
	b=tRh3YrwFomquM/yoUgEMGN2SyzQEtr4NErtfKpDnbcP6gyAk2XjtVP3gK9ZbszkJ9i9s
	 kTfHIjbKJxpZWoduOQYxMkAGWYFZNvk5Vkmynp//LUNeK1z2S9748q42yRepbrY+X/Oz/
	 hfMrOSVrfyNUzz/QuM4SHwdLvOIGfLUjrWUjIiaDRS9B5t1jo8qcpiqSE4ABfwC7lzUde
	 28QBY+TUXNBBEMNR0JEH5GS60yYt6V7YD5W4LpkFQkUOBdKINaxz7WnBhPpWMVtO4C8Pe
	 og+2Z5gKqB3MQtWV37CSO3Rnh/nmBWikpmOTGLCno7/Usx7Tb162YgM9DPsstTk/Qhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
	b=atp32EV59wSoEHG5QQX9dZBLYm77dat7Yl8Yg3vuwH5vy9xW25omrF8k0ZUvYj0bF44f
	 SGqLEqWmXhC+puDO7CKnOCoGiLBzB75mnrZgPMGBIcKitkHS+9tmtkclW7wLaUoTB/4YU
	 F7pxobmuX2QGyw0Bocic6M0BaFU31+tvPjgj9y6hYnWbT0JS89iwI1wlwky9xrwvXC2kb
	 bAwCRkzuAYp0TByL46IL9WiFVtpWzUXYDRep2cDfWVddqe+UlA5bW6mEkWnGqyblr6gbu
	 SJu1Iv584bNYG5zzfl3IiM0zLHaXXlmjTxq9aAp6YUCJsAvm3i12kv5xlYwxvRRlJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E278606A33B
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 16:41:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E278606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r4atkbMz
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so8887705ad.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:41:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797612098; x=1798216898; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=r4atkbMz6S+JXQkxxIc7uSlEo2qRYP1MAd4EDtQXjD7+O0A0dPtx4p41Ga2MmgpJio
         tGgAnOc2Qq0KtRiqvxHWB54DXAq8RCbwc/og+8nolsmeW5HvYEpKZjRAqOH83qXnk7qf
         UZuzs4vKFL/U6nlwthePNscEI+55xPGPFRMF1W2pmpvsTIdtBfO5LQvMjy8eEnVqKc6G
         xCukmCU1+5YyaSTSeX0ulmUnJz33Fh2vrjUcZh0PbgonIYK5zHe3QkyqvaS+ys9aTyhg
         vBoV1QKGr7N3R/tIM92TySn91Wpkhop+UVFkziflIXqEn3hse/qh/0bq0qRp+vEE4Z16
         jdpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612098; x=1798216898;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RDl16WB/q7RJLUztWqdBbm8xHBJcv9gW+Bt8xK+5l58=;
        b=mDE1VknEHhhrxLq86gl3JtkqfNil64XqWpS7ycOMNzNVWbHKD8n9aJrNqig5zyBhuC
         QicmXFKPyGtdbhKtkOGzcyIiVw8cmNB5In+YQEr3uZT1ipELbBN3+4ZeZZvEn7hdwraT
         B8S+y2m02Vp5GIDc2dkd73C9TQ9kgrz6JVQBCjGP/r3XB7IBG1qyI5jNJp+0dyBKlG2T
         auTm6/8oZnaaFR+IL9St14LoOPy7gH/8PLGpNgFCOBG+Fl9pb7pR8lOAvVp04wsZi7Rs
         ftmrX86pp2aKC5TVNd2I7lhZjfb26EV4eamPS50MJNkuYQNGD9iYAx/Wvx3/vyl9/hdS
         Y/5g==
X-Forwarded-Encrypted: i=1; AL+hErFhsPWNNrDO+bRX5T0KuUzm+cVQVIsAt6Ykrln6/LmKQWeTa4SvWNnnGKNppJfD5Ufw9YbXOpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtxtea3ceBzUo3q6U7D64yiQLMrSdGlB3lXGb9MApbuAmHcVsG
	wdk+Y2otFOGVbFtrtSVGOjxyaG3QyYcSeNJM7aRhfHZqaFMmxX4cpqF9
X-Gm-Gg: AZFdTZeToTF9rlzr/qPgYIVFT167Pno7ZeASHLctl7bVgfXswEgd5irl2reO6x7TsBj
	lgqaHFaNuI4nikbjoAacBw8uoN3kIy0su/qNOZiQSAPfAAEEGQ8utTPaBpB5E6mwEojmfVuggXZ
	u9o3qXREXUbrvM7yRVeDWoNl9G1/j4ksZaNGCJOMri4MSvIYNFYtiP7Em8YH2jQoUzqiORR4jmu
	l44pz1cMN4bzx3ovqisKuMk/6WY6ixFsYmi9vV4oFRnNLOuCi6L9y70g1ff7yWTmvXc7hqbu+aD
	b4GzEb3sOVfcB7AjnQGEZfGSywFdag7UUq2K0GNBIgTLRZQdMDZEnFSd0hxFquVhGqbQBflEs23
	FzT1/9sanlqtUC3ldMv8EAOkClo3x/v0xPFAzewjo/BHrwFNBqIsSn18vppvyPxWVeYvkVGAC+a
	2I4rOJfe54xc/acla1gAvQleM5o1UCyfcTWI0kapoWDU/1r7jQRPkKCDGh7YgdBIDp3g6CU5jqm
	xX+69b97BJXsR7o1KXikn+1VRa6EL41uFnoMbPgFUGwt3hzJ1LrhGv7u2yj8mcUn2AXdAvs+niD
	NjnVf8rb5ah7cauBwkoKrNcTEoyyTGBFcIkNmEKM0oNPz7+/uTSTS01YXJ8LGTQ+prVDDh3PJQA
	TCCVl
X-Received: by 2002:a17:902:ccc2:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f56b6c08aamr25094485ad.64.1797612097561;
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f525716aa9sm73442825ad.40.2026.12.18.08.41.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:41:37 -0800 (PST)
From: l1za0.sec@gmail.com
To: s.nawrocki@samsung.com,
	a.swigon@samsung.com,
	djakov@kernel.org,
	krzk@kernel.org,
	peter.griffin@linaro.org
Cc: alim.akhtar@samsung.com,
	johan+linaro@kernel.org,
	linux-samsung-soc@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] interconnect: exynos: register QoS request before adding node
Date: Sat, 19 Dec 2026 00:41:28 +0800
Message-Id: <20261218164128.4065204-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

icc_node_add() can invoke the provider's set callback to synchronize the
initial bandwidth. The Exynos callback updates priv->qos_req, but the
request is currently registered only after the node is added. This makes
the update fail and triggers a warning about an inactive PM QoS request
when the provider is probed.

Register the request before adding the node. If registration fails,
destroy the newly created node directly, since it has not yet been added
to the provider. Keep the existing cleanup for failures after node
registration.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 3aab264875bf ("interconnect: exynos: fix node leak in probe PM QoS error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/interconnect/samsung/exynos.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/interconnect/samsung/exynos.c b/drivers/interconnect/samsung/exynos.c
index 00c81b7..107f5a9 100644
--- a/drivers/interconnect/samsung/exynos.c
+++ b/drivers/interconnect/samsung/exynos.c
@@ -145,7 +145,6 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 		priv->bus_clk_ratio = EXYNOS_ICC_DEFAULT_BUS_CLK_RATIO;
 
 	icc_node->data = priv;
-	icc_node_add(icc_node, provider);
 
 	/*
 	 * Register a PM QoS request for the parent (devfreq) device.
@@ -153,7 +152,9 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 	ret = dev_pm_qos_add_request(bus_dev, &priv->qos_req,
 				     DEV_PM_QOS_MIN_FREQUENCY, 0);
 	if (ret < 0)
-		goto err_node_del;
+		goto err_node_destroy;
+
+	icc_node_add(icc_node, provider);
 
 	icc_parent_node = exynos_icc_get_parent(bus_dev->of_node);
 	if (IS_ERR(icc_parent_node)) {
@@ -174,9 +175,11 @@ static int exynos_generic_icc_probe(struct platform_device *pdev)
 
 err_pmqos_del:
 	dev_pm_qos_remove_request(&priv->qos_req);
-err_node_del:
 	icc_nodes_remove(provider);
+	return ret;
 
+err_node_destroy:
+	icc_node_destroy(pdev->id);
 	return ret;
 }
 
base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
