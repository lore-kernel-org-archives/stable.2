Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744004;
	b=V6DzzWinDulGylWX7yWHNkEoKnh5vQzL0E1BdlqnCRRtdOVTKEEJAuFI6OfO2ljuVIa8
	 gqK3Ge3i0J42SnEBfcr03eeHKqizGzBxNBtTA+4baYx1yWwPqBa/VYI0BakM/53VMcKE1
	 ZitW+vaPQzuOZyGKy7qCBdhWLLrPZNMniyDPQjC2pIUn3s3pc/kWm0Hi53MyCOBmP6QN6
	 dGpTc3yplKFK4vQQ50wxpcYzgApS+Hj7OTw8dYdN1s7DkEJvxXWixCL4BMc1bK4B8USnK
	 edQpMsUt8Bx668cOI7J/vGND+tQX+Xog9ZfIjhux3H42L5T2gYIuWNTStzhMW0Lh9Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+KknL/dbX0w9TIutTnLHA9WXHPi3zjnu4FVuKk8s+Ds=;
	b=OXMs7LzM8P530b5D3bGeWLZ3LZ11Fc/k1bWz4cMIihx9q6nmMgFR2nlZb8C2+dGy0u3E
	 S4rZCOhuScSt2EglVc52yMSli5a1k0TlgsxwRIx9q3SFfv+DjxrIm/W1FvSEnoPig2B+G
	 ZbLnd+8A5Vg2Tph9gvvKEWfO4pKxUJJHdoTdXbS/iiDGaBNIlFLL0Bb5EE9x1wZ2UiSpM
	 YD4L6TPxr4pRiDzxicnOUhqWzyCPspa+F/Unrb+U62wowhBjJX59FU5Tpi2rLirKKWEEo
	 AKcK7IjeGb9wtMZZK+n5vNbzkgJnTxLaVX/Uw52Nn4qu2sMIR5SFiG/6Gtynhh6YFNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nacY76Q6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE04606A32F;
	Tue,  8 Dec 2026 15:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nacY76Q6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A6921F0092B;
	Tue,  8 Dec 2026 15:33:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744004;
	bh=+KknL/dbX0w9TIutTnLHA9WXHPi3zjnu4FVuKk8s+Ds=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nacY76Q6g4ccswN5lPEhXMc6lnDJh6JiXExfY+s8lBO/IUelXXsAl8zQcLg3VQQ6X
	 rJ+SAp7qQx1joaM2nO5agEtTnwTYhwQp65PkgLJyRLRqVt5OjMgKX8iZcDVFvVVl3Z
	 U8mW/nTkFb1ERep0GhYdCYNtMvoOkaTQu7UtcFtiOyasDbLj3LEhrj/LvUFYaZ2DFj
	 b7xHDxqe5Wa9350+MlTi2u3Q64TlQXjiJPhQgq1WnW3Rdd4wyCYc944JaH1VHl3FMV
	 fbP2YzpJs0nyhmvd6m84WhGNqZq7xXHlmAD8+MHGGMvTQkwlTdpXpMcfghxNMa3jv8
	 XVW+f24UmrY0w==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Kees Cook <kees+treewide@kernel.org>,
	Nishanth Menon <nm@ti.com>,
	Tony Lindgren <tony@atomide.com>,
	Rob Herring <robh@kernel.org>,
	Lokesh Vutla <lokeshvutla@ti.com>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 09/11] pinctrl: ti: iodelay: Protect generic group addition with pctldev->mutex
Date: Tue,  8 Dec 2026 15:30:23 +0000
Message-ID: <20261208153145.1241156-10-lee@kernel.org>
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

ti_iodelay_dt_node_to_map() calls pinctrl_generic_add_group() and
pinctrl_generic_get_group() without holding iod->pctl->mutex.  Both
helpers expect the caller to hold pctldev->mutex to serialise radix
tree mutations against concurrent consumer probes and pinctrl core
debugfs readers.

Acquire iod->pctl->mutex around pinctrl_generic_add_group() and the
subsequent pinctrl_generic_get_group() deduplication check.

Fixes: 003910ebc83b ("pinctrl: Introduce TI IOdelay configuration driver")
Closes: https://sashiko.dev/#/bug/linux-3aaee4c1-6bf8-47f0-b590-fb336372c247
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/pinctrl/ti/pinctrl-ti-iodelay.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
index 4a48cebbf2b3..f52d0af0794d 100644
--- a/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
+++ b/drivers/pinctrl/ti/pinctrl-ti-iodelay.c
@@ -13,6 +13,7 @@
 #include <linux/init.h>
 #include <linux/io.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/property.h>
@@ -550,9 +551,12 @@ static int ti_iodelay_dt_node_to_map(struct pinctrl_dev *pctldev,
 	g->ncfg = i;
 	g->config = PIN_CONFIG_END;
 
+	mutex_lock(&iod->pctl->mutex);
 	error = pinctrl_generic_add_group(iod->pctl, np->name, pins, i, g);
-	if (error < 0)
+	if (error < 0) {
+		mutex_unlock(&iod->pctl->mutex);
 		goto free_data;
+	}
 
 	/*
 	 * The core deduplicates groups by name and keeps the first for the
@@ -566,6 +570,7 @@ static int ti_iodelay_dt_node_to_map(struct pinctrl_dev *pctldev,
 		devm_kfree(iod->dev, g);
 		g = grp->data;
 	}
+	mutex_unlock(&iod->pctl->mutex);
 
 	(*map)->type = PIN_MAP_TYPE_CONFIGS_GROUP;
 	(*map)->data.configs.group_or_pin = np->name;
-- 
2.56.1.987.g2ec0ab4260-goog

