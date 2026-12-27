Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798369282;
	b=Fv6TGAZKBZ5ALvNjLue6zJrkU4AMOkbI3ZNzhAZprcxBuXmN6jCWxhjuKBW/V0ukIWIU
	 5C6BHthqbPZWKG/pweudSc1MQsCDzGn+wVHizDrPOYCcwwQcUOzFX7Tnl4LS3q/Bk5b5j
	 KN/iC7rpQKVnxllJ65ywV8Vcp79J83LaNrEA/T7jzC7a4aJASulwGTHixqCe0l+B0gqCC
	 ucYGKSoVk9moA1GGjMVL+BbkB6roCQVr0fOx95jb87sAqFcDTnAfkB/G/nSG9zJrERr01
	 8HY8jaRAKMrfnoixpSDSP4VJEXLlMya4k6iruv0QhY1Mku9SEqGmS1aGHglJVzhjT7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798369282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vSlWD9bx7/LadXLDHOobViUtk8CznIgnSpKjaF1tYrE=;
	b=BcsekNTtedo9WKG2laBPtrJfiaZz5HCp5oDEMJq9pWd6LGwROxH5vorHqsl+ZgqOSmf3
	 5pK9tbI46jiiQ4kfRHgQzeAgUv6OQ78+Pv4BhUnxfKZX4iws12nl2detIMrZF9f0hiMEw
	 KzKuc1xzCNcFuOTf20K0UF7jv5HZxIZ6j/b01Q6UccGaYrMiKVejWlwygRbkkuMhuVrQy
	 fvLeMwgorw2IwocYKvpdQW/8XB4qJVRyjMPdguS1Vzg13eN4vRBPEtWgxB3aYPLYV2MRz
	 deEaLNHT5mZWv/cBiFrN5H6LwpmPP9udn6ERY+zzLSHb6CXAr+5+miY3MvurXef7GrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYPSjb3Z;
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99F50606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 11:01:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99F50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nYPSjb3Z
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c2cc9443fbso4300291fa.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 03:01:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798369280; x=1798974080; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vSlWD9bx7/LadXLDHOobViUtk8CznIgnSpKjaF1tYrE=;
        b=nYPSjb3ZMkfiN8dRfLf/pqNxEYH0tI3EFDDuw174ikhIHtyLNB44qRkDq3A4j3Lcgn
         fL63hxfQDGTgRiNGs8zvHxIUHRSAltwdQ3y88YhglUYD14o9a7PFMXiNhwM96AEW/4xb
         +FaXnjazARNqHQuifkhwEJn9vW3znRcAcecAcjTr1YPjyJGFImkSzTlxqFPTZi3iz4ru
         OY50/ruFoP2D0RHrxYcOac7tiLc197QXfJaJTV1XXB9LiO+0mHKAWjbmxSfKbRWbrEf7
         i1lGrd2OCEFcDE71OO7m7jUyjG2hBLJoqcTljaeYOGiP0bSgXcBgiuVeLXcY/nBDR3L/
         QsmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798369280; x=1798974080;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vSlWD9bx7/LadXLDHOobViUtk8CznIgnSpKjaF1tYrE=;
        b=DF6xuEuOPeg8vi2idgON+18TdK25ajsfzgxMSV8/SisVO9JQh8zUXyBsMWxjXY+C/Y
         8iAeOn3vm0mrEivr+b6fnZBKximto046eaymgLjpOnjZshDG14kVWWIDRQztStnzRa3U
         TJ9JGyhnM8dgZxaZhaKEDzPChcynLkz2Yq1q3WES+s0LnXLj+iLhgAEYDdQS+IE6FN3F
         DpUItTFrbK03Eyu1b9ilaIW7TLK2rTx7vXOX37GQgkatFkwHHpCEXkwF/jVQGJQKgNKl
         7ECpGeTrJNhIrXKYm+rMsAYXy/iWGg4j7eXJYnySqVjP16R4TbipYCUWPMizgLbt/vdf
         5AUQ==
X-Forwarded-Encrypted: i=1; AL+hErEnb5QNIjMpEEZyE9H/3JoxzXOxZttbPQcaCKUXGJ2EaKSlPlyYrv/LzOfTsBMT2X93TufORmo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqMVQATrXoVVAUpH7IlOiXsI6glR/k/nGoqKd+pYjMbaEYiOiN
	eRbIV8VlfGwEDKYh/NNlu8IE7TRMBfeynwofmnq0xiO6laFjGp/QpASr
X-Gm-Gg: AZFdTZc3nqtTa7dmsdhOmn25Fqks+nJaVwPThXG0zk4MTFizg50OySy6jl3A7i2fZqF
	rSvmD7Dn3MtM58St4fimChSy8b/XQSsy0AeU/GjFWgHD6LWqvdTvXo9ZbI1IjaH4BFIfc0+aCNC
	iHDbjcRF3ca+t3sRBH04IJGugsOy6FwJc0bzQQ4LGg63NkcECE7I0fiK7brZ4v7CcDOlYREAhHY
	njqbksBqMiEwhBIE9y+g8ERBQ7NuF01/7bNfzxHpye7VHu6XsXwPBwGwqJqF15wZ5lD6OMtCCJf
	cE6lxTtLLtiB4OjKkl4jlXOXWx7R2ERfs0YW4xJ/WmIs/8lixC7jBB9Svhwozh61GwwcZl7GWzA
	tjIEFl2D8qkFjJoambRCqcOvdtdL1hUPLsIXDTP0rQWTQxTd8JO14RWoal5pIr+tAVMUJA+c+cE
	ZXHTI1Nb0EojTOP15/lpT5FwBgrhL4qMnhGoUqDyiFfX1qlRFXn0Qs4YuCD6mYBdDjEE7IYjpaP
	TsMhIH0vR9XzUhn0dB16pwieH++yOstlHtMlI2xM58yEooCiFUVf+ojhuhJ1dVzAy/upiQLVHR1
	VCxs0a31r/kfvzsHNziDR6xSO/1gHqtpxpgtAcRwgeqXGh+KF5Ilq7CITmGyTUnWnOa5Tx/vVSy
	YzGTtdgHmiXnE+p+7zefp9CMHLZzw4rKQ8oVY
X-Received: by 2002:a2e:93c6:0:b0:3bd:3819:4d75 with SMTP id 38308e7fff4ca-3c24ebfce4amr30479421fa.0.1798369279372;
        Sun, 27 Dec 2026 03:01:19 -0800 (PST)
Received: from arch-huawei (95-27-121-144.broadband.corbina.ru. [95.27.121.144])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c6a0bf3dbdsm17791481fa.25.2026.12.27.03.01.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:01:18 -0800 (PST)
From: Yaroslav Bychkov <by3kov8roslav@gmail.com>
To: Mark Brown <broonie@kernel.org>
Cc: Vijendar Mukunda <Vijendar.Mukunda@amd.com>,
	Yaroslav Bychkov <by3kov8roslav@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: amd: acp: Add quirk for Huawei MateBook D 14 (NBM-WXX9/M1020)
Date: Sun, 27 Dec 2026 15:01:08 +0400
Message-ID: <20261227110108.79532-1-by3kov8roslav@gmail.com>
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

Add support for the M1020 board revision of the Huawei MateBook D 14 AMD
(NBM-WXX9, Lucienne, Ryzen 5 5500U) with an Everest ES8336 codec.

The existing NBM-WXX9 entry only matches M1010, so on M1020 the ACP config
lookup misses FLAG_AMD_LEGACY and the legacy ES8336 machine driver is not
bound. Even with that entry applied to M1020, the headphone jack stays
completely silent while speakers work.

On this board revision ACPI _CRS GpioIo entry 0 (speakers-enable, GPIO 31)
is active high, whereas entry 1 (headphone-enable, GPIO 30) is active low.
The driver configures the headphone-enable GPIO as active high by default,
so switching to headphones drives the enable pin with the wrong polarity
and no signal reaches the jack even though codec DAPM paths are powered on.

Add an NBM-WXX9 M1020 DMI entry to acp-config and acp3x-es83xx with
ES83XX_HP_ACTIVE_LOW set alongside the DMIC and 48 MHz MCLK quirks.

Tested on HUAWEI NBM-WXX9 (DMI_PRODUCT_VERSION=M1020) with these quirk
flags: speakers, wired headphones, jack switching and internal DMIC
capture all work. Prepared with AI assistance (Kimi Code); the affected
objects were build-tested against this tree.

Fixes: fd10c1c1d506 ("ASoC: amd: acp: Add DMI quirk for Huawei MateBook D 14 (NBM-WXX9)")
Cc: stable@vger.kernel.org
Signed-off-by: Yaroslav Bychkov <by3kov8roslav@gmail.com>
---
 sound/soc/amd/acp-config.c                    | 14 ++++++++++++++
 sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c |  9 +++++++++
 2 files changed, 23 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index 1db71d575..8a24987ee 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -313,6 +313,20 @@ static const struct config_entry config_table[] = {
 			{}
 		},
 	},
+	{
+		.flags = FLAG_AMD_LEGACY,
+		.device = ACP_PCI_DEV_ID,
+		.dmi_table = (const struct dmi_system_id []) {
+			{
+				.matches = {
+					DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "HUAWEI"),
+					DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NBM-WXX9"),
+					DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1020"),
+				},
+			},
+			{}
+		},
+	},
 	{
 		.flags = FLAG_AMD_LEGACY,
 		.device = ACP_PCI_DEV_ID,
diff --git a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
index 0fb36be56..3b6212839 100644
--- a/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
+++ b/sound/soc/amd/acp/acp3x-es83xx/acp3x-es83xx.c
@@ -376,6 +376,15 @@ static const struct dmi_system_id acp3x_es83xx_dmi_table[] = {
 		},
 		.driver_data = (void *)(ES83XX_ENABLE_DMIC|ES83XX_48_MHZ_MCLK),
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "HUAWEI"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "NBM-WXX9"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_VERSION, "M1020"),
+		},
+		.driver_data = (void *)(ES83XX_ENABLE_DMIC | ES83XX_48_MHZ_MCLK |
+					ES83XX_HP_ACTIVE_LOW),
+	},
 	{
 		.matches = {
 			DMI_EXACT_MATCH(DMI_BOARD_VENDOR, "HUAWEI"),
-- 
2.56.1

