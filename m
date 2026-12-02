Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203957;
	b=Jh5jApWr0iayUGTTsxiqi3yUO0WH18ur75EgRfMbmRW4ILBGpI5FnnKTB1QpuPtS1hH4
	 CTU6Kz9jOPZxadrHvxSbtoJXk9kgg3fiKh/qmPdXsoJ9iXieAaLJ+M21R3gqhDjkJU958
	 He6hV/KNwIu9yVOv+q9iIQrED4JCQt6uQCCdt2hD2/B+fZkcZ/B2B0+wD4RLU/3a65L5i
	 jxiwHhtbVl0f6Apv2gCPa2WW52nH/8ZDxwPrYJL3GQV1tLWoinzBzpVdt14aitCRVB/JB
	 7rRGyFT2/TECt6BaMUJgYumd/w3uJzcarb3fsP2jdXR9TVSV3Mo2kc8M0YfYvlTy+Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6X5DN7//PrBZc0JEEupyPb7RnQe/WcVAKQjKi0bp7dY=;
	b=vuYKB6YsbxkDVkEQ3iwakdhttfhlY5OdUc38qoVrXSBp4bgZZrJBUM1/UHg62/h2Q+9e
	 MZXcMbDNdHCTnvqAsmlpCxjpqXtmzzC+jdMA27UhY4bJqZcYZ2bnT7Vw6Z6ZTK7WWm9mt
	 tVZlPafjde92nFP1Vk4vHbtl/NqctePo3uPHIotfmi5LmzbVqd2Cmx9JnAfDwTtevVDhU
	 x64dsFMrfreeUGgrY+TW0x+fuCO2Cze5TMiOOJaHkLESGO7gOqx6xLxelUso0QRnDDuTI
	 cafNg+tmDlQHG/AHBPlH5QxRg9+Fs406p1Z5JchPbWu7lSQ68+CIqOACjs/zchUdJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2rEGlWe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8415D606A323;
	Wed,  2 Dec 2026 09:32:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G2rEGlWe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FFBD1F0089A;
	Wed,  2 Dec 2026 09:32:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203957;
	bh=6X5DN7//PrBZc0JEEupyPb7RnQe/WcVAKQjKi0bp7dY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G2rEGlWeUwqmyz2I6E6RIGUR4nx916lPVW96z43eNLOJCuQbs3pgNR7dD45riBzfs
	 CYO9f53mHLlfTJUmnWRqzK/H07G4GUKA6a3YdEeIXLbFLIsMwivjCwD+UaaoZHFQGA
	 daq8WEd9m3cblWptIitnXRFRcvYiztcFLC+Zh7ESdTaPMGkHU2cvmwrqJVmqkS7mde
	 1ShIZnCMaOViGkprQFf70hOMkS25G+L/+XfGGqDoWJqBxx34FQ6oDiox6R7voHMYKV
	 5FrZ/e3F3WToF5MeMncDZo6ALsFqobEgaed9ndlU31lXV1vqg79sVAnFVem6GiXOw3
	 KEYOefBg2V5Qg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 07/12] pinctrl: nuvoton: ma35: Avoid double free of shared pin configs
Date: Wed,  2 Dec 2026 09:30:01 +0000
Message-ID: <6d68d9aecee720a5782091b78b04d4bc33bee19c.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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
2.56.1.911.g883d8bcb20-goog

