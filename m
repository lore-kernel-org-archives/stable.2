Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811871;
	b=Mnoce8wQWieMLFLB2HiE8+41wt7bQEhHAubQFipTFM570FQ39P/CGCTQUuFn997SlP1K
	 X5vg8oEqL8F/zmPYWGfZK9CGeAfawPtxEEB8xrq0ucCgw6lZD0A/Gn9zC/SmySvAnGum1
	 Zye4J9ErlJgUhscfoF1Bgv1logSdQYHMtWat8klOBdzxlGAADKdwmwmGTaeslHFr2QEf8
	 YWF3YcY21/YrsL8RFMZ62YOHDeavIQyFmaQYQK1oPE1C7UahyU+/i+lw63P5HECg/ea2t
	 vrB/f7Cnn5oKUa7hkQ6SSMVDkk1PYE0HHqptybczIkhXss7Cxh4J37/iFDmDQOE7ToA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
	b=NRks1UTi3ONDWQq0bmS4o2Lin62O13hRDa4Ywbh6+CzhKrKQZE0q3SR7Wtdtgs+F1LKy
	 ZgYAzetK476GWwIHNEbX1ht5eGQqaE4rIOYuCnPf7wRbaDudMLbQA+RRXzru0dzOtswre
	 Zz5qDYmiQWuJuYj4CXBYkIDetCq0YOxypKXCsGyEoHUVvkpHiBuPi5b2si31pAJK6p1AB
	 prFNQGiFXg6vstNBRwZYR8LMYCxIcUammPvE0un0ZWSyy9+kpdp3OcBY0c+tVetwR4fnc
	 qGaFCK8oWdFcTvsKzwVYkxMtp+UNTSZatUxQeTb4yz0oBQIkh2pkX3ixZLzHA1B55VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06BB60A2629
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:24:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E06BB60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cy0tv9Vl
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so542076f8f.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:24:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811869; x=1797416669; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=Cy0tv9VlkCBt5pIqw3wjmV22Ik9zSp2WZYXVImb9jvKIthrXjLOuZsx+N39yDTP9kF
         ZgAAtEJy7qQ9uY3Q/VDpUvF7wOF81BDaPLpudNZ1yCCsaCeo/PgiwnBxsthvI4ESDUHl
         a4wOlosgTXKnrSaWbYKRnvKCjxz6J6WkXdCRUfUG7kcLcJxC4D47GZS+FpEFlWlmY3fQ
         J/yhxQGqDOtL8PLM/mjyapxbSo6LLa1iP61p23HBMPtWIVVo8+tY4dTNaXBpCZ2SvVvN
         YNQexVQEgKeNz+LqPdBq+d5JxWCboyr+PljajY6qQYFOz55TOrTMb1UTChQyQEmHXoY6
         acDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811869; x=1797416669;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xG+mv+oxvyAw30b1ofamsCX3gJusSQBYqkAI98UH0Ho=;
        b=g+DBB8zc/LZU5IknXtzG7jpTZ+nDpcGXUx6FSgH9G7bNPhExNioTNamjXOKqYLJxz/
         ricNthefIg7nXf8tGgk2ant4stXkHBtpM7EgE3t3/KJJ6AXjBYvePQAOstRR6yYGLBhk
         qHz21RihR+J9T72i7qE6i5+QyjTCoYk0UkoSdHvL0KyllZeTj1EscicQgAV8h2ZQZNZJ
         arNsQ1A529CHG/TzO2XO1NEl/bLMsLORLYXPxJ6ra41LKmNJzFaucqQslBnOJl20GAp6
         1rBtL8PUpt5l9+Bbyl6sv4QA1fk8BBB+75e2ipjzEQAl2E3/ylGoR5mvRerd0bRfp2Yo
         O5CA==
X-Forwarded-Encrypted: i=1; AL+hErH+DsyfI8E6ZJyERaYp85u4meApU0rmsOD5BTBabhVP9ZbPTCcb3aSgGXXCXCy1PhyfcnYiRlo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHmTlZoYaRZdX0JXNcaDvpv4hGulZe9kVuptvvUE5kgWgRy0AiU
	Fp1bcvtjxJhq8AllahKMf0I7RrUu++VhFN8TbO4ebhJaFKSauFA9ri35
X-Gm-Gg: AZFdTZfr0ujfTzskYL/qabIK6zidcjIYsQ5h+A+cAeBXw1eeTa5YV07AzBX2hdoVbFZ
	f48Y/ua9c2zymuXAwn/p68rxmpkJJ60K/JdgJbC/1lEF+tNCs5A1jzMQlmprMfxMQp8eAtHfpnK
	PiHShH8NR9A+ILRzPEJVGw4j6WridfSZ8a3t10lawL9LDuuUcCOlp43If+Y0pFAH3FQlzTtx9AB
	4P8mfdYwFsKr4SnVjmAcfkV/cM4LtcLIJ1CgZx9CjYokGV4W7RckvsfOXUf/U7OD4DVbeD/8FIZ
	PJfbr/qN76mU/E9McVje7fDTUVO3LnlmM11KKNSbwAxwdQwiHe8j9uivedTtt/i5NdwOw62Tn/n
	yPJiWIi67bayEqtW9KPQvikRSEJ7piiN86rGcqCay8SxxtkUzuIlNBBWadsMdm0Lh+TNBjqdruZ
	0SPL9nzDaGj5oiDev/tK2LwLsTD0pvDlsJ+m3B+HPWcm3LN0XYD3U3jVJQ9PQc5CsLjELDTwJIr
	ATyD6G5E8n7wYdHIuWVSLsaGCf2xpO4GbVvKaio/TwqlyFS5CsbcQqgPDT7PCc/n8QBLDTqDRXh
	MTBbxirCRSnAjac2/v+YneEoCdGbYNDMoAUpQRzPtISYwHx1qeEaip0qKDWCqbT+qCoQSBKRXNf
	r8QZ2xP4zRRLf6q68tup+CFaGI+bla7D6Btg=
X-Received: by 2002:adf:e8c8:0:b0:4b4:2ce4:6dc4 with SMTP id ffacd0b85a97d-4e04b2b637fmr3064164f8f.48.1796811869162;
        Wed, 09 Dec 2026 02:24:29 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:28 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:22 +0100
Subject: [PATCH v4 7/8] of: property: fw_devlink: Follow clock nexus maps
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-7-f3b591e01f1e@toradex.com>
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

Clock consumers use of_parse_phandle_with_args_map() to resolve
specifiers through clock-map properties. fw_devlink instead parses the
clocks property as a direct phandle reference, so it records the nexus
node as the supplier rather than the mapped clock provider.

A nexus is a translation node, not the clock provider, and need not be
populated as a device. The resulting fwnode link can therefore remain
unresolved and indefinitely defer the consumer while
device_links_check_suppliers() waits for the nexus.

Use the map-aware parser for clocks so fw_devlink resolves the same
provider as the clock consumer API. Direct clock references continue to
work because the map-aware parser returns the original provider when no
clock-map property is present.

Fixes: aacc54c67869 ("clk: Add support for clock nexus dt bindings")
Link: https://lore.kernel.org/all/20260807-schneider-v7-2-rc1-eip201-upstream-v5-0-8785f9531cf0@bootlin.com/
Cc: stable@vger.kernel.org
Reviewed-by: Herve Codina <herve.codina@bootlin.com>
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Use DEFINE_SIMPLE_MAP_PROP() (Saravana)
---
 drivers/of/property.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/of/property.c b/drivers/of/property.c
index 7b1bbc04ec1c..ce7c914a8344 100644
--- a/drivers/of/property.c
+++ b/drivers/of/property.c
@@ -1422,7 +1422,7 @@ struct supplier_bindings {
 	u8 fwlink_flags;
 };
 
-DEFINE_SIMPLE_PROP(clocks, "clocks", "#clock-cells")
+DEFINE_SIMPLE_MAP_PROP(clocks, "clocks", "clock")
 DEFINE_SIMPLE_PROP(interconnects, "interconnects", "#interconnect-cells")
 DEFINE_SIMPLE_PROP(iommus, "iommus", "#iommu-cells")
 DEFINE_SIMPLE_PROP(mboxes, "mboxes", "#mbox-cells")

-- 
2.43.0

