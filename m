Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796811865;
	b=fv97CIbVV5JlpmiwH0QfDXLam1fMvEPmtNAQRCmSmQqjPabwdWX3fvsxQi6iLy0WlM2R
	 /cB2ZF1TVf99T6iGBwlK+BR95oZpSGfAmWIJiUzmg2tGxfZ/Ab1qm7jjF6LcRp2w8hFlI
	 c2N+2wPIWK+VlbSbEtchB8IqZL0usry2X8aMbEi9z1ilYFD1aApR3hQ4i7Jp4voC4vbDW
	 NPMK6rhdQSof+x0bNh/GSuR6rLnTFsdGYAIqNduUlqmcczxgfNNLBpGO2wk+TS3/U2w0E
	 zwcXpjwLNWXwL2QSSTEJzPY9MgIzIpEf1RmUCXBkIAuOf6TP3utwfsoObbUfnurz6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796811865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=QiO8RqQlOd9K9Akx7XXZkCZXF1oApIrzj1Q2wwamzPo=;
	b=bEv3XFYJThvJ2sltbgOjZP5DCLqoDBxyMF1FzguDAFMQon+HKdUBzsmDECaQrSbGmr1C
	 lypwKTtTtTZ0zzrw+MrLyj/EtX6bPIMjMogoPysYQDo/1myRw1vUK97CrqaoaSUZ23OPZ
	 wr26uAXegCIo8ICswjZX2Sjk/DAHYFRaAeV8ddxqDDpi5yySsiQ+xJnefZe1K3ctW207f
	 2YMsMO/ValD6vrhql9CYo6k9yqlmNIullLWSZwS6Aqq4D7vXfE9pO9etYj4QFxTAA2Kmk
	 umiSccAdBq1d9Yze0cEWAm9bGxzl+Hr9t0aJ8UDP00Q9Uks1EfSJEOi6vjlORUxjFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGUST1Vm;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E10A606A685
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 10:24:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E10A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AGUST1Vm
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso1062057f8f.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 02:24:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811863; x=1797416663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QiO8RqQlOd9K9Akx7XXZkCZXF1oApIrzj1Q2wwamzPo=;
        b=AGUST1VmICU9cO9dq5DtD53p16Rw8WsRSA2zC7/roRdXkZEe1yF7j1pQnXLW1pgWwz
         xzA5ir/M9ZZGvOIH/nZmqnwT+JosogptBHxJcuD2m0Xp24XjFaeWI9TFduGM3Gsw3BBx
         hocoEO87sx/rXnJ3kIqbMyh3zfIFCmko8AR72tl7TsydDlX67IJSZoUZMTDT3HRaz4EX
         S8Yh8GsdKxkgpDnyVj91c0PNcxi/l7yhWk7lRKNNJAuuMMqiU1nA2B54NmCTGBpGlSbX
         a9k/Kt0z/puN06Uy3V8CwHvGF6VkbMjWAP06RhDaq5V2GK93nbnEBaBZ0rfhqHkwjHHr
         SYbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811863; x=1797416663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QiO8RqQlOd9K9Akx7XXZkCZXF1oApIrzj1Q2wwamzPo=;
        b=hJR6+Ssjo1xWMThZSE0UdBQMMgMJbVZ+ngJdoelwYZmCdrL/v/n5Pe7KZaMtU4ECny
         SZSbzt114cboAgpUzdrG5fnHZpZCWHkcph/Nz6qrfTCxXL1XNlspUre845hHZbtfezHv
         +22fuqsPe/LlDimHkAsvYTZqhakMONVrQvCNiWv5DR96pzcpOyempqLWn3Dy02YvUBmN
         HYnRWamy4dLIiQW+NRz0G52MjX9Et1WXCNu8atdUvfimic4mKEZ0IMVv2NYcUOckkhmQ
         GGMgaK70+sRcgcORx55Eat4yJY3/AYerkwfe01QwZHmP07oA6B4VutiMyYEbIW5Qn6Oo
         pocg==
X-Forwarded-Encrypted: i=1; AL+hErFySNNH7xgzL88GmOC4o2t4RtuFfPKq8GCx3f9YJCw7AewagfDge5ziGSCr3tWe395tM0ARPfg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyEFMogYmILbrInrEI3abDfmIMdtd4/Gb6sgZUJl5JBKwCL3kZ
	AO/XcNYB3koOWi0FyeXpZsoqVqrwNBL6mn62SMCeG5PGARvP4sOltqGX
X-Gm-Gg: AZFdTZfzKAjz1z4amqm+J9nhc4DB+voCRiIXDovNpO4n9ylJwrfC+lLp2BdJzH0mNMu
	2vNcUBlX/6gaHvlw7zS6k2QQYwahpoWBlwLO72865NCguk3AbIgASO5lcNpPQ6cwmAH4DnMJALC
	qSGTG24wD7nCVpEDxO38ELUjFmWSDYnRkaK8twJLiyFtOK0qng2I+5FJcZCMHwkQZceQdH7DsXu
	qxZupz6rdWO788pPwRpSoc2vp5Wsio+68/Pv86kdp52nRqgYf80Q+lX3RuuYnek53y715lPxKsF
	AmBNPAl7PstK+a/Q0tFZm7oGWaxEqHB8A+LehrOyT03ntSMJqs7JznVXBf2C14ElpHDcdBL/dlh
	YrbkjalSoGRrCz31KyG1FwcAGoRULhlNxjjV9cfbU6+9wAxvLmt81ullrS6f+2ui5ZCPzuXz9to
	d+y2vzZ2wBIy4M9fjC4Zv87JMyMNiwHzH847ohHbnRRF92idCrLkMtaEtd74h0O4SfzBX1VL3Xl
	a9p0TZDQ5yxMs3Gjx1WlV7xpi+z7agLM7ZGyfeuDUaiWUHRHziOoDv2pIMSVB/i2FTAdzlEK049
	oPPjHnsiIIwzOBCkrCj2oJmU/4tUV0knwemL/6LR4+xhGD+vMiS+NaAywOBGE2RNp1S+6OhA+ag
	b0yvwCocMFGstsupnmgfpY37VM44I
X-Received: by 2002:a05:6000:420d:b0:4af:e519:cce5 with SMTP id ffacd0b85a97d-4dd7a539dfbmr11647729f8f.3.1796811862785;
        Wed, 09 Dec 2026 02:24:22 -0800 (PST)
Received: from ernest.hoecke-nb (248.201.173.83.static.wline.lns.sme.cust.swisscom.ch. [83.173.201.248])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298adfc2sm5275704f8f.48.2026.12.09.02.24.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:24:22 -0800 (PST)
From: Ernest Van Hoecke <ernestvanhoecke@gmail.com>
Date: Wed, 09 Dec 2026 11:24:16 +0100
Subject: [PATCH v4 1/8] of: base: Fix stack overflow in
 of_parse_phandle_with_args_map()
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
Message-Id: <20261209-fw-devlink-nexus-ready-v4-1-f3b591e01f1e@toradex.com>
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
 Ernest Van Hoecke <ernest.vanhoecke@toradex.com>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

From: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>

of_parse_phandle_with_args_map() reads the #<stem>-cells property of the
provider referenced by the consumer into list_size. It then copies that
many cells of the consumer's specifier from out_args->args[] into the
on-stack initial_match_array[]. Both arrays hold MAX_PHANDLE_ARGS cells,
but list_size is never checked against that limit. A malformed
Devicetree with a larger cell count therefore makes the copy read past
out_args->args[] and write past initial_match_array[].

Reject a cell count larger than initial_match_array[], as is already
done for each provider selected by a <stem>-map entry.

A plain reference to such a provider, without a map, now also fails.
Previously it succeeded with the specifier truncated to MAX_PHANDLE_ARGS
cells by __of_parse_phandle_with_args().

Fixes: bd6f2fd5a1d5 ("of: Support parsing phandle argument lists through a nexus node")
Suggested-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Link: https://lore.kernel.org/all/aq1CSswlo57jZpMH@monoceros/
Cc: stable@vger.kernel.org
Reviewed-by: Saravana Kannan <saravanak@kernel.org>
Signed-off-by: Ernest Van Hoecke <ernest.vanhoecke@toradex.com>
---
v4: Check against ARRAY_SIZE() and add a BUILD_BUG_ON() (Herve)
v3: New patch (Uwe)
---
 drivers/of/base.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/of/base.c b/drivers/of/base.c
index f63a9486b130..b7c2a5440269 100644
--- a/drivers/of/base.c
+++ b/drivers/of/base.c
@@ -1587,6 +1587,12 @@ int of_parse_phandle_with_args_map(const struct device_node *np,
 	if (ret < 0)
 		goto put;
 
+	BUILD_BUG_ON(ARRAY_SIZE(initial_match_array) != ARRAY_SIZE(out_args->args));
+	if (list_size > ARRAY_SIZE(initial_match_array)) {
+		ret = -EINVAL;
+		goto put;
+	}
+
 	/* Precalculate the match array - this simplifies match loop */
 	for (i = 0; i < list_size; i++)
 		initial_match_array[i] = cpu_to_be32(out_args->args[i]);

-- 
2.43.0

