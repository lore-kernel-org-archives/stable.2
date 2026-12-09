Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811869;
	b=BlrDkhUaRq0UPtLuk5UcyPyiLAdgZ4KDcejIZHUin8w0uiS1LYQxGND1s/KfCZHInt3I
	 YlnftWCHi51kTPyFqMSUDMpXK4GvMKgsKPmhhDGwIrqT8G7yxJRqctvfksy1V59MEdOU/
	 L7H3OyhMQMl2YKCnwWs3go/Mc9MixetzAWkxCa/CZagh+ynl2xRvSi/Cz57vCBxmW/8dl
	 ZaiyYKj8ed19t2HpxTSO2JK1mBf+nOz9B6bJx/AZfru3yH/60i0VKHGKp1tzoRcynDv83
	 rCIX/ZoupiIjDfVIYvD95/tGN0oVFhbYWpMEsJyac06ZQhq4K0OHm40a/dRIQZZypnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
	b=3YIdEnLmmBmB8XQGwc0dv/4SEJr7k/gK4u16JpU6DZk9W3PUiI6GJKOcP5sxFKJzH9qN
	 uPLO7RjV14IJfgdL3PFwPwhesjmD3JBCHfQiQHm/ufbpOjsHuaaipvikW4lcclu/gqJJS
	 Zu0I4OPSj3rFEYprWAT0NZjYTIBGgpK6mR/NDRuYTIQqNdBn2w53z7bF5SfPXIo4Hi7pO
	 A8BmT3kayy9YpX0e8MmIsfjMnm8lH/qMj2XQURQ1FzCjCn79E4nQJJUeDX7G/+TBattLO
	 FdMbZ2ejFuH5ioqbZRTFdzVIeG/13JhEJyQJbfIYXy4uwNW2CQjYo2S7yHjzgioWnYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzEpUNBQ;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B497360A2604
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:24:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B497360A2604
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EzEpUNBQ
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so5064315e9.2
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:24:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811867; x=1797416667; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
        b=EzEpUNBQ+JA1MJacbmDdoMeHuU2cYm1l3FCgsh0JZIgrMiAPfHNrfCQk6evUVspaxs
         IzATLG016ceBMur8Ze55NhGOepbE/rofIpzwedEGE8I9jaAeRARANghO2K/FzSaNtXkt
         Y8XYW8LVSdv9x6+tr5C6jQFrjBEupWh3F+IA+S8OF5me7yQQiHvxjGNlnkNYuE4Dc3cb
         w+84UbhBQbWfweUWEUkDVW/4hxS3jL8M4mhC7+hnVuAWX7uEb3MdRSWPtSt/cohdvFQK
         hn3WqqP/KpBIiLaleWvTgPbiPbRgFQ2J8CDozXPmKXE7+LVFFFDgc0X7lbYcSCVs5dzr
         ONiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811867; x=1797416667;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XZPJ1cfyWKtd1vaQEqXpqFBAPB2SsuQy7/W7/JNxysc=;
        b=NFHwE0Rc+eSvsTatrfSwkqX6m3zjBfZxsyCrCkIUksR+LmtUfI8KoTeNzsNduzoVW2
         K7EN8zBNQbgcRvPagBiA6HRQCeUwn5dlDrpe+yMV7asrd7ym/PF9Li0JjE2ZraR95i1A
         KTf/dNiUIqw3W7PnNosUHKmSgrEIuXjPa4pkQjigqxv/LiyQGdwlXPDzKTJ9a7gqXpQ5
         puYSrchOXVlHqleA9gNa2ZII1YuRBckomjtF7EMFYn7123h0qmIOJc5lWwgsOE5odocT
         lvCrg3i2GYD7jyrMxg07U124zFu1IVkBzAXqV7t2/ok9hKQANXOfKUmg6IR9ONJYm5ts
         idUg==
X-Forwarded-Encrypted: i=1; AL+hErHTt8aIejFSWFmdnSOhJiSypefvIl0WO08JLg8Nay18Ji1oa391t7ZacrKwClsduoeuqV5TKsk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9IyFKJJbrw1Yk1fTeXdRy2L9l0byAkT1LnYZyeJCwb0XCqr9Oe
	YX1n5rl+F3Dph/P4po7a6ueBdy3dyTAJS1+su7V8a16WLlHoVjNaEQOh
X-Gm-Gg: AZFdTZc5RA7J/jI9B+DRSfrmLmq8IzDfrAQGlMUCnKr2z6uiFfEMRBtXtBnfjLX3JRP
	vFdSkKMpOEXp8t7NIg42QJ5E5w4mfjfXOx7HYVDrWgCArCXlAtmuCiF3Gn9BajYYgulEZb8xucN
	YbKlXZgY0jEZAmPsvo97ovcsXiMCGx+GFEVt3gylgNs0TT8lw66Sm3SCefUP0aLQ1DTEOV8tiDW
	InFZWDJCR9UqIJmx8zjcafHqhpN1c7iYK88ZiaJ89egr1PYYS2RSoB0rwjY3boN26pY7/I8+3oF
	9Wf0KCQA3kR/qCBUtp7MZG81DIN+h8dvUJkkLNuZkFtQ0BEwKA/TWCPNEl3TxFTIC5Ps8UZbArh
	jcGtTd/XvgUR32sEgsmYWG0Zb27jBDiU3F6/gx4hfQN2ZY/ZFYN1iywxge1455GS09vMXFvdfPw
	eBYUlzOP/HChbShUJfVPBGLQYdoYvXk42lVDSvT47pWgQl3tFjQA7zd44jinMzB9FgrBQO2fDmG
	fxC8EKjbqXthKl6+pYyHsbUeVetxmQctlZz9HuEz4h7WkYUuAZ1+jTW7Wq++lVNV/58LbS2aowM
	bvI7j32xM+LNNbQG/z0H9rIesByqqnKT9jp2+skXUOp+DffaSUwADMXutLzWVd2r9BJb4cqGR7m
	yMas1JwGWdx9qcbIF5UlzqftXJpQV
X-Received: by 2002:a05:600c:4e4e:b0:4bb:6118:4f57 with SMTP id 5b1f17b1804b1-4bc0ed2950cmr43080145e9.18.1796811867070;
        Wed, 09 Dec 2026 02:24:27 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:26 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:20 +0100
Subject: [PATCH v4 5/8] of: property: fw_devlink: Follow PWM nexus maps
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-fw-devlink-nexus-ready-v4-5-f3b591e01f1e@toradex.com>
References: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
In-Reply-To: <20261209-fw-devlink-nexus-ready-v4-0-f3b591e01f1e@toradex.com>
To: Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>
Cc: "Miquel Raynal (Schneider Electric)" <miquel.raynal@bootlin.com>, 
 Frank Li <Frank.li@oss.nxp.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney@redhat.com>, 
 Linus Walleij <linusw@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>, 
 Herve Codina <herve.codina@bootlin.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Geert Uytterhoeven <geert@linux-m68k.org>, 
 Leonardo Costa <leonardo.costa@toradex.com>, 
 Frieder Schrempf <frieder.schrempf@kontron.de>, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org, 
 linux-pwm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

PWM consumers use of_parse_phandle_with_args_map() to resolve specifiers
through pwm-map properties. fw_devlink instead parses the pwms property
as a direct phandle reference, so it records the nexus node as the
supplier rather than the mapped PWM provider.

A nexus is a translation node, not the PWM provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for pwms so fw_devlink resolves the same
provider as the PWM consumer API. Direct PWM references continue to work
because the map-aware parser returns the original provider when no
pwm-map property is present.

Fixes: e71e46a6f19c ("pwm: Add support for pwm nexus dt bindings")
Reported-by: Leonardo Costa <leonardo.costa@toradex.com>
Link: https://lore.kernel.org/all/juuc4af7ndbajcl7gzf4tg5qz2q2j5tt3rvql4jbauradujrre@gc5nbdhhixaf/
Tested-by: Leonardo Costa <leonardo.costa@toradex.com>
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Acked-by: Uwe Kleine-König <ukleinek@kernel.org>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Rename DEFINE_SIMPLE_NEXUS_PROP() to DEFINE_SIMPLE_MAP_PROP()
    (Saravana)
---
 drivers/of/property.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 34609b8339a4..7b1bbc04ec1c 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1331,6 +1331,15 @@ static struct device_node *parse_##fname(struct device_node *np,	  \
 	return parse_prop_cells(np, prop_name, index, name, cells);	  \
 }
 
+#define DEFINE_SIMPLE_MAP_PROP(fname, name, stem)			  \
+static struct device_node *parse_##fname(struct device_node *np,	  \
+					const char *prop_name, int index) \
+{									  \
+	if (strcmp(prop_name, name))					  \
+		return NULL;						  \
+	return parse_map_prop(np, prop_name, index, stem);		  \
+}
+
 /**
  * parse_suffix_prop_cells - Suffix property parsing function for suppliers
  *
@@ -1426,7 +1435,7 @@ DEFINE_SIMPLE_PROP(extcon, "extcon", NULL)
 DEFINE_SIMPLE_PROP(nvmem_cells, "nvmem-cells", "#nvmem-cell-cells")
 DEFINE_SIMPLE_PROP(phys, "phys", "#phy-cells")
 DEFINE_SIMPLE_PROP(wakeup_parent, "wakeup-parent", NULL)
-DEFINE_SIMPLE_PROP(pwms, "pwms", "#pwm-cells")
+DEFINE_SIMPLE_MAP_PROP(pwms, "pwms", "pwm")
 DEFINE_SIMPLE_PROP(resets, "resets", "#reset-cells")
 DEFINE_SIMPLE_PROP(leds, "leds", NULL)
 DEFINE_SIMPLE_PROP(backlight, "backlight", NULL)

-- 
2.43.0

