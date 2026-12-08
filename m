Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743989;
	b=d3onWMV9d9dmLTXUwdcGDyGbVMig7XUJQ3MEH4lJSNr1IM6LUZJ8JmYdDblWj1SBRM6X
	 zz64paEZpg8Fce8ZM/VV6jBW0W7uPq0yD7Ir7rKcT6IQ2aBMaulVFc0RtAO87iw9yVd0j
	 RmUOlip9N892K6V5ndlT5dAe6WHbsMSjXfRYsyvvgnv8V0z4ku6aPHL+bmDISJzXCqJoB
	 vVQFn90qJdHV+blDJAR5lTHzq71OWq6oTCzuJgHbUoEgmd2uo766GLQriZ8FVdA2Dsy25
	 zorvquilOQtdN54ixIM0r1C3NxXnPsWydj8nEBNX35q61NOJcmsm4dsfqlQLgslK6hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7EiUVqTiyd0T47ElFal3AreKqQAE+JhVmyARd75QIbg=;
	b=z7JxRlWxg4RNz6LrbduVb39KNZRMLLtPb5QbWZXO1J8ZGxufOIviJQ/KEzx1607qw9Wp
	 nVQ4kh4QRayFHdCRMBWdVF+nTgsfwJIOQupQWfx0Dh6Vg1I93R5nwLV7BXSiycGC46VnM
	 RVJA/eSbTeLM6UG91ja5yYGu82bxYZOGMKSRlxHn7OHFkCD7ted/R4qBhEaZtVr4T8uJ1
	 HhEgbbXT30jy7S3+8GXha1pUjALbozHSIMO2ONeCbYzCmFhlvwoarzbcNGfHxIV6+XSY4
	 BUJ/kDUEedsSwDuTlNn0FIY3Mj+ngxvNChmF516Va5afkx7+1qhGJkFt0fS1N1CJkQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTOLJWhx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA39E606A32D;
	Tue,  8 Dec 2026 15:33:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTOLJWhx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E18D81F00936;
	Tue,  8 Dec 2026 15:33:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743989;
	bh=7EiUVqTiyd0T47ElFal3AreKqQAE+JhVmyARd75QIbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TTOLJWhxcLHdihQ7S9dZCB0BOMEevVMTYSim0pEp28kiB8560PLzdzDEtwND/5gvY
	 AbV+NpvFnOsCqGfBmL4rGVPXttkhKvLs2mtwQ10hC5YOwgOpe87wHXTfFIrhUYNQIh
	 is54ryzKvvW2GzdrJ7WUE57krOUXTMvuQIZgRFmvmynRiyU4/FMFN1Tq18+FUlwjys
	 idC3uY0+QETAnIU42KSZAgSbM3MTze9uGbD6GZHFb+XyaixOPrVlosaTlGyAg/LMER
	 uXhrpOmcmCNwjZoUT8vW2mXupLHC1ZuogVT7W3/6Q6l9ukmb9HAQLR32lKaaQu4kw+
	 NYl2h82cRxUuQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 07/11] pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
Date: Tue,  8 Dec 2026 15:30:21 +0000
Message-ID: <20261208153145.1241156-8-lee@kernel.org>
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

ma35_pinctrl_parse_groups() allocates a single configs array via
pinconf_generic_parse_dt_config() and assigns the same pointer to every
pin in the group.  ma35_pinctrl_dt_node_to_map_func() then copies that
shared pointer into every PIN_MAP_TYPE_CONFIGS_PIN map entry.  Because
ma35_pctrl_ops uses pinconf_generic_dt_free_map(), tearing down the
pinctrl mapping frees the same configs pointer once per pin, causing an
immediate double free and leaving dangling pointers in the group data
for subsequent mappings.  The configs array is also leaked on error
paths in ma35_pinctrl_parse_groups().

Manage the lifetime of the shared configs array with a devm action
registered right after pinconf_generic_parse_dt_config(), and use a
dedicated dt_free_map callback that frees only the map array.

Fixes: f805e356313b ("pinctrl: nuvoton: Add ma35d1 pinctrl and GPIO driver")
Closes: https://sashiko.dev/#/bug/linux-ec1cf664-4937-4cb3-831c-e2c7838a1aae
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/pinctrl/nuvoton/pinctrl-ma35.c | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/drivers/pinctrl/nuvoton/pinctrl-ma35.c b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
index c20350bc1cdb..b9b34b8b84c6 100644
--- a/drivers/pinctrl/nuvoton/pinctrl-ma35.c
+++ b/drivers/pinctrl/nuvoton/pinctrl-ma35.c
@@ -17,6 +17,7 @@
 #include <linux/platform_device.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
+#include <linux/slab.h>
 
 #include <linux/pinctrl/pinconf.h>
 #include <linux/pinctrl/pinctrl.h>
@@ -236,12 +237,18 @@ static int ma35_pinctrl_dt_node_to_map_func(struct pinctrl_dev *pctldev,
 	return 0;
 }
 
+static void ma35_dt_free_map(struct pinctrl_dev *pctldev,
+			     struct pinctrl_map *map, unsigned int num_maps)
+{
+	kfree(map);
+}
+
 static const struct pinctrl_ops ma35_pctrl_ops = {
 	.get_groups_count = ma35_get_groups_count,
 	.get_group_name = ma35_get_group_name,
 	.get_group_pins = ma35_get_group_pins,
 	.dt_node_to_map = ma35_pinctrl_dt_node_to_map_func,
-	.dt_free_map = pinconf_generic_dt_free_map,
+	.dt_free_map = ma35_dt_free_map,
 };
 
 static int ma35_pinmux_get_func_count(struct pinctrl_dev *pctldev)
@@ -1028,6 +1035,11 @@ static const struct pinconf_ops ma35_pinconf_ops = {
 	.is_generic = true,
 };
 
+static void ma35_free_configs(void *data)
+{
+	kfree(data);
+}
+
 static int ma35_pinctrl_parse_groups(struct fwnode_handle *fwnode, struct group_desc *grp,
 				     struct ma35_pinctrl *npctl, u32 index)
 {
@@ -1043,6 +1055,13 @@ static int ma35_pinctrl_parse_groups(struct fwnode_handle *fwnode, struct group_
 	if (ret)
 		return ret;
 
+	if (configs) {
+		ret = devm_add_action_or_reset(npctl->dev, ma35_free_configs,
+					       configs);
+		if (ret)
+			return ret;
+	}
+
 	count = fwnode_property_count_u32(fwnode, "nuvoton,pins");
 	if (!count || count % 3)
 		return -EINVAL;
-- 
2.56.1.987.g2ec0ab4260-goog

