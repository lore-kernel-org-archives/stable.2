Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797085259;
	b=3oeFzXHY6cQJUE6po6/d31ZzFTftZl3cKJOyA4PBf5YbNItGzpWmDzoyex+eOWWskLi0
	 cJdZ7RxqGruWGFOD4GZDWkRSlOeegtQcnlbxdmSBdAY2eQdesVBF4oTxBl0fGK/8RCbog
	 WTzGuf0120X6A7bBm58ij6vNuojHxrOMYNLngmFZL9NcN+JF29BB1uwmz2G4dpnV9laWW
	 3PkJ8JPYUHxfmMrQm7Sf+cusy3zaxr4XFiJbLZKQtULRLlTY3ur3+UlWlGvzthzZ1C4o+
	 QorV1yDkomrrIcVMkKvqPEOBPkqJIPME+12yHZSCGsCaRO//ewZGWUHgkbIxhbOf/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797085259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/xcmEr9Hs5CfXmzRMy3rnmKplbWS92rHdhPpj1/4pbk=;
	b=AYMV5sUpcSkwDwSCUoKelPAA6h3yFM19sMBGSsma5S4uxnj+ZbFHG2zt3wqhgQqslnlO
	 Nxywgu952mIfN3o90cttBjqxSKWurFbZOS5EvZ1amEsU+A1ydEGvKEi9+8gCvyMMwkIQv
	 TB6zGicM5g1NiCHPAKa5tEqm7iFD0CCzBo0RGxn2vAtzSZJ/pe6zSQmvdOwL/HGPkt+W4
	 LV87ZA3CjJmy4ar9nu9stXJX0YPrfknSjt3ZNBT7kJheLBXXR8PPl/mQSi+y78b98RwTs
	 gj1n1Hcoo3Y2YcI7FiHVeuv+4vbGQ3F8WD6l9FJYyvWjLI2UvXV62QoWPNZ/4JSd1bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=usp.br;
	spf=pass smtp.mailfrom=usp.br;
	dkim=pass header.d=usp.br header.i=@usp.br header.a=rsa-sha256 header.s=usp-google header.b=XIVvyNGr;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603A2606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=usp.br
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=usp.br
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=usp.br header.i=@usp.br header.a=rsa-sha256 header.s=usp-google header.b=XIVvyNGr
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-389b2887035so1970002eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 06:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=usp.br; s=usp-google; t=1797085256; x=1797690056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/xcmEr9Hs5CfXmzRMy3rnmKplbWS92rHdhPpj1/4pbk=;
        b=XIVvyNGrQ0YrPfLaADyw6481DiB28R3DCnYlUa69h8W0I/EIcfWUyzmV52OTAyZCHc
         OguG1F32BX4n+zxMlRiEWuKynRYx+jtmGvyuW3UO7YaLcTXOqhwEYT59QbPpYzD52wVA
         vE9mXouTirC+R1O4iscZLmJT/5+VopFsSJOuUJ5IW6KugjJPEWsPz9f7/20CInOZ66gI
         Np9BfU1bKA0dAG+gwCZZMue74L+vcsNoz8Yvi++xy9lIPIKoBbZ2pZ7vjzq2CUvZlsT5
         DkX5SOzX2j9bTMbieMtO/0vrV2s0q2b9lQFPGw7lnzlcd4YkT6kgPFJxFRDc699p0OwQ
         C/Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797085256; x=1797690056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/xcmEr9Hs5CfXmzRMy3rnmKplbWS92rHdhPpj1/4pbk=;
        b=1W1J1+ywnR5CLny/y6EOmt6sLCwdYKMHNYinrv0LiPAfsS+KGhOLoHlNyOUZDmCl51
         SyBaNszOli4eaDq+q4Q6f17rdPSV8+eRva/ZrJNfUsyHNrNG2wAgPXyPR9ppg/A5D+bv
         8CPQlP+zdsZww3SbT+h5EfMMQLc2TmDB5UD20AKX2nry6w4YIrOGTufITsqucw4E51ay
         x9Q93Itg/HSmIYrluy/8+Fu278HSua4S8d6SW5GizF2rAgcfJZWE2//R+E7TvlT/619o
         H+ZuVuP34rjfKZ8W1xRtiPJMMdduSnv3V6Q3hHdrQ0xGrmLPB9kL8DAGMbYqA+fhWHfA
         lUtA==
X-Forwarded-Encrypted: i=1; AL+hErFdPVafWKydJe7zu/Qo9WuIeEm21n9I1jeCwxeEaG01ybktKhwPXUzMK7Cd9BJ++Ea0rjjXBMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMqN7wUoRB19fiUtnIFBeNh+HtQOdXbpDn4Q69XXajrBG/XbY5
	oZTxaqSDX9QYxuifu0S56s+3wUR/5mA6495dBoYcciAyJtJn4/b6bI6i2BYOOBgQfVpiv+wJoSS
	1oB7IaV/Jag==
X-Gm-Gg: AZFdTZfUztSWzce9K7mrZDV/0dzI/eEGF7e+4j8q5u7c6J/QVCzk6yhvwLX2KHO71hB
	dyrc6mvEJltT3lyqT0Wcl+96Xa1BH2XYra6ztLC9iB2B4kDims/9sRRn46e3wh7OYetYdWQmN/U
	jEqYh/wOOvBPagXbEy7Xc+4PXfeoLKV6SHadrRJsmT2pNCqg6ywjGYvjAI7Ti7ehxNKZaklKctt
	ue8NUXZT+EkO1Pa88HadINQEMAyFBu07pbYnzcrjmuq8E4RSnLhwEsJhO95ocIDWpcPEagxRSnE
	uOXwtyO+/NbPH3M0uBOjqtXFFx0Vk/fmEg4IePNVkVv+phsVNFcRIVPBbUllAxqvvrZuFI3hBCa
	30GOm/W+toxUcneqh+r8iRuptETr+LuGcmLErfj/KU5GFBR6Zl41r/U1FKOuMnZQhI6tlTgdZb4
	f6loV5xhrEtQUy9F9dyBphiGU69NB5/9Yeokvlwm1J9LyWBrzdd0QwkCdxe2kVlGiTejHeG7u7h
	7M1zgL6NgDIFQIzdDxlO7rZSN21xs2nkXk6R6FsA6k17r0ugyd7oc/OoDS18jXmGcWRLxCDqkWS
	xwslmgfLxHCJMw2Fl4BebQoDvyw5pdaR4FUnF/0rM8myGwOcuyGsuVnZnpY22TBdi2tu4YSwd7l
	bhQ+O7mVzD7r5Uc8YfnEJqlVar9WE6gkdu0rHg4H/ou5gqw==
X-Received: by 2002:a05:7301:9c95:b0:387:13e7:d0bf with SMTP id 5a478bee46e88-389fc9245eamr1024124eec.12.1797085256166;
        Sat, 12 Dec 2026 06:20:56 -0800 (PST)
Received: from gabrielsWorkstationLinux.vpn.internal (189-46-101-204.dsl.telesp.net.br. [189.46.101.204])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f6b3385bsm8499609eec.0.2026.12.12.06.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:20:55 -0800 (PST)
From: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
To: rafael@kernel.org,
	lenb@kernel.org
Cc: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>,
	stable@vger.kernel.org,
	linux-acpi@vger.kernel.org
Subject: [PATCH] ACPI: EC: Honor DSDT GPE on Lenovo Ice Lake (*IIL*) laptops
Date: Sat, 12 Dec 2026 11:20:45 -0300
Message-ID: <20261212142050.1157446-1-gabrieldesouza@usp.br>
X-Mailer: git-send-email 2.56.1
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

Lenovo Intel Ice Lake laptops built on the LNVNB161216 board ship a
broken ECDT. It lists GPE 0x6e for a non-existent \_SB.PCI0.LPCB.H_EC
device, while the real EC device (EC0) in the DSDT uses GPE 0x43.
Because Linux prefers the ECDT GPE by default, interrupts on GPE 0x43
are never acknowledged. That triggers a level-triggered SCI storm
(SCI_NOT) until IRQ 9 gets disabled. Once IRQ 9 is disabled, brightness
keys, lid detection, and AC adapter events stop working.

The current ec_honor_dsdt_gpe quirk only matches "Lenovo Yoga
S740-14IIL", so other affected Ice Lake models still fail with IRQ 9
disabled. The Bugzilla thread has reports for the IdeaPad S145-15IIL
(82DJ), V15-IIL (82C5), and IdeaPad 3 15IIL05 (81WE).

Replace the Yoga S740-14IIL entry with a match on LENOVO and the
"IIL" substring in DMI_PRODUCT_VERSION. This uses the same "IIL"
product_version match already in arch/x86/pci/acpi.c, so each
Ice Lake SKU does not need its own entry.

Tested on a Lenovo IdeaPad S145-15IIL (82DJ), which only works once
matched by this generalized rule. IRQ 9 stays active and EC events work
with no extra kernel parameters.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=207749
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Monteiro de Souza <gabrieldesouza@usp.br>
---
 drivers/acpi/ec.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index b896a77d9f..aa86c686f2 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -2009,12 +2009,13 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
 	},
 	{
 		/*
-		 * Lenovo Yoga S740-14IIL
+		 * Lenovo Intel Ice Lake (*IIL*) laptops with broken ECDT GPE
+		 * https://bugzilla.kernel.org/show_bug.cgi?id=207749
 		 */
 		.callback = ec_honor_dsdt_gpe,
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
-			DMI_MATCH(DMI_PRODUCT_VERSION, "Lenovo Yoga S740-14IIL"),
+			DMI_MATCH(DMI_PRODUCT_VERSION, "IIL"),
 		},
 	},
 	{
-- 
2.56.1

