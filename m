Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226882;
	b=mBQsmscUttdS46UfsqocEkdtM9PgX5J3ERdYEn03D6qYY38ovN/SecTQLPh/XVc5xGZj
	 917LX+mScabxHDpTD/O/Nmdm1fGEG1lgFtsolmZb4kghFRwQsxybMR4fceSyIyYoK5FUu
	 AyrpWQ1EDgAZxPXPKoXLFtepNQxmSQq4VUClOjuiwUYy4zezpgd4S5Tw/WCc9V/si24xE
	 bfaJ/17qRw5TiG4VhiPm7St8AocaU5OyQGaj99X01jRU1t5wkc2SvBq/H9Yh1ZmvIdYPU
	 A5lqSmEkbfGatQbwUO/OvAnM2TngrAdVGkRw4Rreiu57oslLwX02YBpUi2jtUAUEVtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
	b=Q30S5CHt1bkTJ/ji3ca9Yor3mpwtBCynbLKYqUyt1bsBNPqsKSyUEsTyJle/o0EzSmqu
	 0mm0X+JMWQkwTqhRhWMME4VYJYpY1PkOklt8S8YVV6HVyMuejojLehA003qLHH7crVdQ0
	 UWMosIdCLmGMLFrQhLpbsUmkqbVxy3kj0F3R3XWAKNxIj0hF/bL7yHRC+PS3IkT2X2o/T
	 fv7kFsl1e+7ZoUGVBHThUtXzm30M6Vhv+8Jpc4/FHx9xxyxFmcgLoopnocFAEOPAHmirO
	 lQJ6umQpvefhZkAAx9WUxNNfDlbLF7Q7UIydw1Y3/kgQTsbPLfb5rKzn1R1Y6EKHOoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NbAvW+tO;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4264F606A683
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4264F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=NbAvW+tO
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so11251752f8f.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:54:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796226881; x=1796831681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=NbAvW+tO3AyU/d4rMN5lzzxJP26DlwqanWH6q92c41ogUbLPDxxnumC/WBsJo5KEdz
         reOshSqHGII6W0u/X5EwCiN00Wrn9tS3xzK18/Y8XJbiW3OdIL1/Q9z4PxeVK18Q9xJo
         rNLRoPF7WeA9VcnHB/WhX+kCbykpznK2zL3Yk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226881; x=1796831681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iN/MSzvHVOlL4wzZnMdHRhiKpz8bw4hKxL3dwXs66Bk=;
        b=AoOLwuiNnSAbquDY583JGDlCcHZ11Tv7c8euFC8AgUplXhNfWIe+jgRW+hvILzcGjD
         rVJQH8bTTC4fFypaPh3c35LOtq4ukLy50BwY7E3b1UgQ2uhtX/OXHsR1Q1/xIFAZu7mA
         bgLVIf20/MYVnTA0Xc9qar2Yqe18RNupyt9kQlhMREBRIaXG60z+rTjqm9oMKhZ/9SBf
         XcVR984WIQF1f1O09FBuxYqCVZI2LKu5DfrkSJCZrSXs2/RYcx1FEKqvaSCwLpXYT5yp
         NiIljkBdpmoeXfpChdRBFokfwOpvqTRt3vIByLjiDvSTqRtg8hecvEyQYekTKH+vjV32
         XmVQ==
X-Forwarded-Encrypted: i=1; AL+hErFVoWQyZCriPZaOADDd7ZvHrw2G4yNEYaENq/jiLeCJnFpDLEJrBY8B4romwBnWTiSg8akNfqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/+SU6AYxzY2UdXrjx0ZISG61VBdmfgTV9Oca4YenTfs8GEJQq
	Yaxo8IVFxIQII3Yj/Zl8vuFsjKO5lx0Od98FfFpCEf4+fongU8L60C+ZsUuQQ1Az8nwo9Z/fIMA
	R8AFG
X-Gm-Gg: AZFdTZd8M21Tw2UjUFF1xBY/E7vrR9iPph+WVJqqr2jG8c8t+d0A/ogZ7wxgaBQ8atD
	i4l9K/Stp4E+EBODGz1pvP+zhYVQwwXUSEYcZPCE7U0qFiXiEtyhMKmTGkH3tDBWgm8miib7Ycb
	/OVDLBQKNXBkgyfbVbYHGOfyXIt2fGw46FgZXQGG8irqWUMSOAKTMPI+Qeq3dp2P9NwqtVfJZmG
	vIQdd7s7N8GeEzmW+y8fHiQIVn5oZPU8InTgpcrLQyovdKKlZnUU1xLmKFymeg2oyfuYnrBhAz7
	aCkAL/N+VI2aFWx9S6r+TgqQwsYf0RhD5XXoeAvIP59gg5GbOAbEMksHQ5YBLO55agNBHsiO1iq
	GOANS1VCBBi2KbCjDAmdt4HIIgo+49YWzpFZ72aft6LO/QIvyfi+nKghn8STjBG5E8Ymp9cj1qj
	Twc5dI1nxzIX+lDWQq2HIWGmoAmXEU7/SCGTsc8gIXWV5SLI1VwOHvsGk7fRKWCT+HhyZkoCYvo
	O0tBXyn6rHh9kjuPYCFsyofZ/tu6mv3sABlGJ9TlgkxW56dBvany3rmnA87CuJlFyrzs1MeXEqe
	pO/Vin8bAeC5rQdkPj80q51VifjUvRy7nOdIrN6MzfsroATNuVxTcd/bzR1cSfzf4dwgY2bPsMG
	jYip/VO4bI0Q1zhsXOGUK
X-Received: by 2002:a05:6000:29d3:b0:4a2:6542:989a with SMTP id ffacd0b85a97d-4abb4b85a5cmr49520363f8f.52.1796226880643;
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c340df4sm88736914f8f.55.2026.12.02.07.54.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:54:40 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Peng Fan <peng.fan@nxp.com>,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	michael@amarulasolutions.com,
	arm-scmi@vger.kernel.org,
	imx@lists.linux.dev,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	stable@vger.kernel.org,
	Sashiko <sashiko-bot@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Sebin Francis <sebin.francis@ti.com>,
	Stephen Boyd <sboyd@kernel.org>,
	linux-clk@vger.kernel.org
Subject: [RESEND PATCH v15 1/2] clk: scmi: fix SSC spread conversion
Date: Wed,  2 Dec 2026 16:54:26 +0100
Message-ID: <20261202155430.918884-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
References: <20261202155430.918884-1-dario.binacchi@amarulasolutions.com>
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

The spread_bp field of struct clk_spread_spectrum holds the modulation
depth in permyriad (1/100 of a percent), as documented in
clk-provider.h and in the assigned-clock-sscs binding, while the i.MX
SCMI OEM extension expects a value in tenths of a percent, as pointed
out by Peng Fan.

The conversion divides spread_bp by 10000 instead of 10, as reported by
Sashiko, so any valid configuration is truncated to 0 and the hardware
is silently programmed with no spread at all.

Divide by 10 and fix the comment accordingly.

Fixes: 77369b1e6a37 ("clk: scmi: Add i.MX95 OEM extension support for SCMI clock driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260901155657.6A5981F00A3A@smtp.kernel.org
Reported-by: Peng Fan <peng.fan@nxp.com>
Closes: https://lore.kernel.org/r/ZR6PR04MB375776A27E98F140534E8F7FE488B62@ZR6PR04MB375776.eurprd04.prod.outlook.com
Reviewed-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>
Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v15:
 - Add Cc to stable.

Changes in v14:
 - Add Reviewed-by of Peng Fan

Changes in v13:
 - Divide spread_bp by 10 instead of 100 as requested by Peng Fan.
 - Rename the patch title and reword the description accordingly.
 - Add the Reported-by/Closes tags for Sashiko and Peng Fan.

 drivers/clk/clk-scmi-oem.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/clk-scmi-oem.c b/drivers/clk/clk-scmi-oem.c
index be11d359b4ec..c1ebbdc6bbc5 100644
--- a/drivers/clk/clk-scmi-oem.c
+++ b/drivers/clk/clk-scmi-oem.c
@@ -39,12 +39,12 @@ scmi_clk_imx_set_spread_spectrum(struct clk_hw *hw,
 	u32 val;
 
 	/*
-	 * extConfigValue[7:0]   - spread percentage (%)
+	 * extConfigValue[7:0]   - spread percentage in tenths of a percent
 	 * extConfigValue[23:8]  - Modulation Frequency
 	 * extConfigValue[24]    - Enable/Disable
 	 * extConfigValue[31:25] - Reserved
 	 */
-	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10000);
+	val = FIELD_PREP(SCMI_CLOCK_IMX_SS_PERCENTAGE_MASK, ss_conf->spread_bp / 10);
 	val |= FIELD_PREP(SCMI_CLOCK_IMX_SS_MOD_FREQ_MASK, ss_conf->modfreq_hz);
 	if (ss_conf->method != CLK_SPREAD_NO)
 		val |= SCMI_CLOCK_IMX_SS_ENABLE_MASK;
-- 
2.43.0

