Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798651166;
	b=VxciG+gTrPu51VB5KhXdLlihYy1sUEVwgd+ND3msOaqEmHCvJK981FNdhVuWeLMjxBaH
	 8fiGtcHZw6VCKxFonNYak3YLIZvOGNGjBov9jBnaTCoDepXYLYC1bWfXwUrUCidi+WLgj
	 8gpIPf8p9+rwe1uKNytw8UYr7Laik8yc6NBriULRFjcUDrZOn9bJX77lQjaL8ESMsbPZ0
	 W4U7BRJDIUxu4itZZkYAaUSNJYpiqr3SLDhGr+EK9nku9fxQargU8DJnV0oDLRzTzegqO
	 3CkBFBrFgU3lu982aAn+OWchkMNFhCRQMrfhM0nT/PpGyjfk5u3K+cN9lqG84dXsYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798651166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
	b=IjNe1l0EB5TAmPWZyduGnKMbBssJew1RIBKSLOevh0BwVy0b6GLfC2MVhutT6Cbyv4Ld
	 UZ15bAKj9BcSkZmpErZl9xF/erwrFLOqoPXDNUcW678jzCkGsl5ZY5GZKUH8aRok+cxW0
	 hxQC62Coa8DpYfdlt87NG6AN4QrHz4z2ik5TUMLpZ830/WWym4plxfN6+HKr46pnjrqYq
	 HeKoJRI+JbiUxULugC1g28+JkPigYi2MSbdXR5Rl1WmU+tLB7zmbXjmryXq2IfgimJe9X
	 OTfD0s/Vmw3Pv8MsartVwS43tiZ4s/2vqvz7dN5TA/9n3G4CUPypesshm1jha35xNZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4GRqsoz;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD5B606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 17:19:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD5B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4GRqsoz
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f87a29ea46so4509255ad.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:19:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798651165; x=1799255965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
        b=W4GRqsozCYMJb6ZRmvVgKstAKTFYTtJX3QPTfcCaZULJmNfXvlIt6ANP1kVGyJYFqV
         DZkeVVOwqVLR3teTu7Zp28GsJDwH0z4ZGNQTZ6DmhIChjwL7s1fuuvWqqDQjdPC+t6/L
         5KEii97e7PTm+XG21XkFLq69AZZPpJqFcEgIeyR7ITmHAh2WmXWpUfKw5viXr4lwfCUX
         BiP8rMI2Ea/380D5qXtSYD/aOXRo6yeX/wdnsK+N1kf1XPgq7IOA+iPKvF09x59u1TVF
         OS1Z96PtMzLB50sXpQNBwASRpRwgc3MmbUh2lCyMuoiP/l/LAJX1uEwb3tZB2BN6U0i8
         4muA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798651165; x=1799255965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfsCxa878ivAbzYliMbcMRbFphXbS9gq040U63ywqFM=;
        b=wHUdlmLT+jKOpFIuBD93UOue6xdfilLt2hA57LVb5pBOL8XMFOSw/eBOfdLkBGsbgU
         iYJIvgyPQYHdZxwbfLn3JZ/W+aJlBOoLb99IVkKcuYnflWcGimL6V1UL9SyuaWUNX/KV
         W7Ou0YltnQkME0FhgOSn4HVNuO+Km8UmU+1hjZ3biFVOVKbLhQKTKqO97JRrW1IlWKCt
         Jg9Dk5RX6bm0YTHk39Sn82q5ubgnLUK5ZM749f1qv18zK+LBAzNu36lTgIMb1vjZZvpn
         K5gybpsamC4xwA4i3SScYv2weTlK05k6scCPClJLlX3bd5+7eDOQukt/EwfKyxGT3bd9
         cRrw==
X-Forwarded-Encrypted: i=1; AL+hErGgGA1R1CYtOB3v+/aHRs45ZXqVdGJzs8XYKyxMFoyVuzbu8WbsFVNKLBXnqGoxVn2QZWlZIAk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGRfbUHyheJqrHfus0BsbSgWoqS0YGDFq5j2WNnrxqF6Ggg8X3H
	a/AfXaZERiY5uaL77/lt1haAD4Hr0hO3UYv+TYmmte86igsm6iDbvngF
X-Gm-Gg: AZFdTZe9GrgCCoXBg4JIyC7LsEv6VuBpoQIb6ztp/Z4QhSX2OEXC0THYUdwteI9HX6I
	jB5aBuJ60RW0Zt/je51INhrQ40c2iwD+AgeeFhb7IIs7ZR/iJPnyQUYLMabfY4qV4U4iBATqasC
	OM11rjnFfktE+iRfM6ej4Q0DCQY9wmLQJ/PqKMoJ0Jpffzfd4XfhDqo855VPQ3I9Rk5D76ewliz
	C+6FSfApdmCGCjBEJTBHeEU7QYbTESNeNFExTrLlbciUWn6vkH6D7/B1EMlRJAV4jpQZN9uEqpy
	yEFcWacRJ6mOgoCUyXUZwb2WQLgNRicUzdJM3NPJDo3RfBZBO+Iuz2Z6dyd0vgorHnxHrQsWjIP
	oXPCJqEnAwGE9PGSFAVJNEyeU5c7g9wg4KeF7RrHiNAJB7YCgXDyow2jLeH39xLQDblcOalJPuq
	QpHkwgkK9TjBmM0VxadVMBhhUcEVqbzthAoJEKUFpy1YSnGq2c4Qk6BwSxWqDP/jgVHNPCO8u8O
	V8jBFaNPiD/MjA6Nz14WmUpg88VwP2egMUOG5F4FnQRzmB1odVZ8O9VzX3QtuKvoCjuI97X46dX
	PYfRRCNQldvQerAoSZyyd/k3HViSaASN9imGM0zBITD00aTuF2t66mIgJ1SGzsXeIIDiO10rajO
	6BwOzFfGPYvTcW35dk3Vpb8cPsnB49dCi7XP0qCvWP0viINvE
X-Received: by 2002:a17:903:2acd:b0:2f8:8b37:5190 with SMTP id d9443c01a7336-2f88b37522dmr6573065ad.2.1798651164963;
        Wed, 30 Dec 2026 09:19:24 -0800 (PST)
Received: from inan-pc.www.tendawifi.com ([27.124.71.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f598647f55sm225205595ad.72.2026.12.30.09.19.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:19:24 -0800 (PST)
From: Inan Ahammad <user.grinch@gmail.com>
To: Mark Brown <broonie@kernel.org>,
	Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Liam Girdwood <lgirdwood@gmail.com>
Cc: Venkata Prasad Potturu <venkataprasad.potturu@amd.com>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Inan Ahammad <user.grinch@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: acp-config: Add DMI override for ASUS Vivobook S16 M5650GA
Date: Wed, 30 Dec 2026 23:17:20 +0600
Message-ID: <20261230171720.12144-1-user.grinch@gmail.com>
X-Mailer: git-send-email 2.98.0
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

The ASUS Vivobook S16 M5650GA (ACP rev 0x70, BIOS M5650GA.315) reports
acp-audio-config-flag as 0x10 (FLAG_AMD_LEGACY_ONLY_DMIC) in ACPI,
causing snd_acp_pci to bind instead of snd_pci_ps and breaking internal
audio.

Add a DMI entry to acp70_acpi_flag_override_table to override the flag
to 0 so snd_pci_ps handles the device.

Tested on an M5650GA with CONFIG_ACPI_TABLE_UPGRADE disabled; both
speakers and the internal mic work.

Cc: stable@vger.kernel.org
Signed-off-by: Inan Ahammad <user.grinch@gmail.com>
---
 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index 1db71d575..a061a8461 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -202,6 +202,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "Claw A8 BZ2EM"),
 		},
 	},
+	{
+		/* ASUS Vivobook S16 M5650GA */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Vivobook S16 M5650GA"),
+		},
+	},
 	{}
 };
 
-- 
2.98.0

