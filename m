Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743946;
	b=Xy99aG/wYF/pzPmxFDhPt0pwTqsuC6z+/NuzDUwCbh6QgnNocQm5es4LvrN3EJAK/VKP
	 x8IOjFbQFOWtLhKXESoQKB/UqF+LFdn2/7QdSPeiAl5h2ZomPlbiPpo6uqNocLxs+rVTF
	 i/h/ffC+lWxaWdPUWr6GX7vyjNrN8HXlICBSMM4aknILbVYXtNYdGd7DbJjLmIlWT5GZ7
	 oTovEHn5LX53j3LtLqiK1A1tPvCKqVC+p3MvBcbbwkG0q8TazEbL5p3K8WkYzUJrUIhrv
	 7IUzLKWRiuEsfXup9vGRu6hKpWzavfod16B7n0aDCEwo7Vo1ptvqb0O9yOs5p764awQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743946;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bl+wLR5FFqIgJAe5FiqM75ILZNAlUP2c0rBedSSTAPg=;
	b=Flg1wnAz4xTbRd4pmBSLD3A8w1zOCicBNLjH1yyljxIbaVvfpJtabKMeID86pJ7S8tOO
	 s/sBIpSF9BCpHXGx05/bnORcjD19tYutItjD7f5Gh9vLtUxdP9m8zYfuQZsGEezpolDo6
	 lGkAlfEwJchQ9MKJglWtRLbKNzsVMy09viV+uJ1FJrRn0jdvQIU5cQfBG5LbDjsylQme3
	 ycv9UnnO78uS0bB/GGHTPn4ml2w7otfCguKrnZcB5FQQ6fQNdIQOOJcqsjTk18dnDE75W
	 XTsP/oHw6jGxA0J+aR11jldItP8nGO9PH4y3yrETDm6LxVF41tP2gr1gmlShdwCL9sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfRtuoLo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97FA1606A31D;
	Tue,  8 Dec 2026 15:32:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfRtuoLo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1A4E1F00A14;
	Tue,  8 Dec 2026 15:32:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743946;
	bh=bl+wLR5FFqIgJAe5FiqM75ILZNAlUP2c0rBedSSTAPg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UfRtuoLolNShb9kRk+t09QhW/galeZDo+N/861Y0CFjL1mPExJgvjqtD9iqhzkGs2
	 pE22yBfow6wagAx7rmpxtYz4dFlB5bZ3KcQlFpa1U75JBDGAMTh1ghCfs87I9qjfxN
	 0ObVf8tmHSPOl/mS5Ym0xL5u2tUiFZihgxEsb7AQDuOgydF4sDPqttzLxdqjh/m352
	 XI9yW+ZAGj7wzF3/s2eDLL3cjhZB9nVq5396gfSzFm8RCCu6MOh3K48EAdk1ZUXgjM
	 xxdneqFs0U2sjl21yNyeEUGP+lsRAnFq4VLHuPCbsMIV/1h1FoyisgYx+hE1jVv9nI
	 k5wLc7ZM+l65A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dong Aisheng <aisheng.dong@nxp.com>,
	Fabio Estevam <festevam@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Jacky Bai <ping.bai@nxp.com>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	NXP S32 Linux Team <s32@nxp.com>,
	Linus Walleij <linusw@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Gary Bisson <gary.bisson@boundarydevices.com>,
	linux-gpio@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 04/11] pinctrl: imx: Avoid inserting uninitialised pin groups on parse error
Date: Tue,  8 Dec 2026 15:30:18 +0000
Message-ID: <20261208153145.1241156-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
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

imx_pinctrl_parse_functions() inserts each newly allocated group_desc
into pctl->pin_group_tree before calling imx_pinctrl_parse_groups() and
ignores its return value.  If imx_pinctrl_parse_groups() fails early
(for example due to a missing or malformed fsl,pins property, or an
allocation failure), a partially initialised group_desc with NULL
grp->data or grp->grp.pins remains in pctl->pin_group_tree, causing a
NULL pointer dereference during later pin group operations.

Parse each group before inserting it into pctl->pin_group_tree and
register the pin function only with successfully parsed groups: abort
probe on -ENOMEM, and release the failed group allocations while
decrementing pctl->num_groups on malformed DT entries so a single bad
group cannot leave a broken entry in the tree or prevent the rest of
the SoC (such as the serial console) from booting.  Propagate -ENOMEM
from imx_pinctrl_parse_functions() in imx_pinctrl_probe_dt() as well.

Fixes: e566fc11ea76 ("pinctrl: imx: use generic pinctrl helpers for managing groups")
Closes: https://sashiko.dev/#/bug/linux-70c60bc4-5868-4c94-b1bb-7073f7a3316c
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Preserve commits 5e13762cf8e5 and 7ea46e0f9df4 by aborting probe only on -ENOMEM and skipping malformed groups (freeing failed allocations and decrementing pctl->num_groups) so empty or single malformed DT nodes do not break boot
 - Register the pin function via pinmux_generic_add_pinfunction() only with successfully parsed groups

 drivers/pinctrl/freescale/pinctrl-imx.c | 46 +++++++++++++++++--------
 1 file changed, 32 insertions(+), 14 deletions(-)

diff --git a/drivers/pinctrl/freescale/pinctrl-imx.c b/drivers/pinctrl/freescale/pinctrl-imx.c
index 0a825f58448f..1f127b1b91d3 100644
--- a/drivers/pinctrl/freescale/pinctrl-imx.c
+++ b/drivers/pinctrl/freescale/pinctrl-imx.c
@@ -664,14 +664,6 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
 	group_names = devm_kzalloc_objs(ipctl->dev, *group_names, func->ngroups);
 	if (!group_names)
 		return -ENOMEM;
-	i = 0;
-	for_each_child_of_node_scoped(np, child)
-		group_names[i++] = child->name;
-	func->groups = group_names;
-
-	ret = pinmux_generic_add_pinfunction(pctl, func, NULL);
-	if (ret < 0)
-		return ret;
 
 	i = 0;
 	for_each_child_of_node_scoped(np, child) {
@@ -679,6 +671,17 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
 		if (!grp)
 			return -ENOMEM;
 
+		ret = imx_pinctrl_parse_groups(child, grp, ipctl, i);
+		if (ret == -ENOMEM)
+			return ret;
+		if (ret) {
+			devm_kfree(ipctl->dev, grp->data);
+			devm_kfree(ipctl->dev, grp->grp.pins);
+			devm_kfree(ipctl->dev, grp);
+			pctl->num_groups--;
+			continue;
+		}
+
 		mutex_lock(&ipctl->mutex);
 		/*
 		 * FIXME: This should use pinctrl_generic_add_group() and not
@@ -688,9 +691,19 @@ static int imx_pinctrl_parse_functions(struct device_node *np,
 				  ipctl->group_index++, grp);
 		mutex_unlock(&ipctl->mutex);
 
-		imx_pinctrl_parse_groups(child, grp, ipctl, i++);
+		group_names[i++] = child->name;
 	}
 
+	if (!i)
+		return -EINVAL;
+
+	func->ngroups = i;
+	func->groups = group_names;
+
+	ret = pinmux_generic_add_pinfunction(pctl, func, NULL);
+	if (ret < 0)
+		return ret;
+
 	return 0;
 }
 
@@ -718,11 +731,11 @@ static int imx_pinctrl_probe_dt(struct platform_device *pdev,
 				struct imx_pinctrl *ipctl)
 {
 	struct device_node *np = pdev->dev.of_node;
-	struct device_node *child;
 	struct pinctrl_dev *pctl = ipctl->pctl;
 	u32 nfuncs = 0;
 	u32 i = 0;
 	bool flat_funcs;
+	int ret;
 
 	if (!np)
 		return -ENODEV;
@@ -743,16 +756,21 @@ static int imx_pinctrl_probe_dt(struct platform_device *pdev,
 		pctl->num_groups = of_get_child_count(np);
 	} else {
 		pctl->num_groups = 0;
-		for_each_child_of_node(np, child)
+		for_each_child_of_node_scoped(np, child)
 			pctl->num_groups += of_get_child_count(child);
 	}
 
 	if (flat_funcs) {
-		imx_pinctrl_parse_functions(np, ipctl, 0);
+		ret = imx_pinctrl_parse_functions(np, ipctl, 0);
+		if (ret == -ENOMEM)
+			return ret;
 	} else {
 		i = 0;
-		for_each_child_of_node(np, child)
-			imx_pinctrl_parse_functions(child, ipctl, i++);
+		for_each_child_of_node_scoped(np, child) {
+			ret = imx_pinctrl_parse_functions(child, ipctl, i++);
+			if (ret == -ENOMEM)
+				return ret;
+		}
 	}
 
 	return 0;
-- 
2.56.1.987.g2ec0ab4260-goog

