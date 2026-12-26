Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798278321;
	b=p8JSJReLzvEhytKG2lMwzdqQqeewOUDvp+j6F2qmY3sxi+khkeMZ3CUr1uZeKRm39Evx
	 NP2LWuIBs/U/qbHdwkzWBcb1ehr9VxJMhI0F8tH+3SF8P21on0PJlZZ1owoKvME974EJ5
	 peYSiE27teUinImqhF8Dwyo2wV2HqnhC54V2G5KEhizrO7ulDLn+MzUtg1O9F3fDr7AU+
	 g0j3ZHFlm2ZLC0EoCigU8PDA7x4giTkjuyTQ6c0exmEkrsUkdI6zjegNnZMDl+5xucqcV
	 HqGWemYkOD/lAATQ2sOYERKvEcTvx2GKnuwubsZhUClXg/L/YJMbiR2HE2S3LzyQ49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798278321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
	b=rReHGTyF7nkSqut3Hh3eAH/6aztjMG0wZY+jyoZsN7i05M1tKHjkvMjU2VLvDiNMO/Bp
	 FjFO5+C3D8Hh2oToqcpcx33SNUV3sFyBgb57DBnfBIExEbUr/qyIX9kweAibemr+pPN2T
	 tWflGXnNXuK017VE38CqUVyJnt8lA6DImaUj2i0o1MACLBiSyKNGmhXjalkickZwv2Lc0
	 Jg9BNEum8IWT5Neg1esDH2WxkSNjUEai33/RbsVt2MTtOptxkPzOf3GJr6OCE0aMYLRai
	 KdT2OoPRmjLyHVBgewkgT0WorSce7Kg9p/so4kbT/UOXfmDk26xBeeQ75wv+XyIGHpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGpMm8P;
	arc=none smtp.remote-ip=74.125.225.139
Received: from mail-wm2-f11.google.com (mail-wm2-f11.google.com [74.125.225.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35C84606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 09:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35C84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJGpMm8P
Received: by mail-wm2-f11.google.com with SMTP id 5b1f17b1804b1-4bf309e4aa6so1928115e9.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798278319; x=1798883119; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
        b=SJGpMm8Pi+cqF8FGn5vvvPOkNgomaxeqVPCNAaaA6g7XekNC8bKPBXZUuUzYcbnYh8
         XC4VOj49ZIjG7Yf0JmzAJ6EAFj95RzsYmU47epsWwogPAhwg2yEF5m8hjrCyF9kTcJc1
         mPf6h1t8v1y3dzSidUFZ4uOx3X4mNECkKpr10iYz6l0CZSVX3kFXVtNI9Ck79TU2GE+H
         4CUgoe8pLlgM8FLEzA+iyznTRcOIYLj9GFUqBybbYSJGZ9SI6LtHRM3b8x4eVie0e+wW
         unCkP+C+SZQ1B3bdK+2u2y/LyW/YSWs/vOSkBkxjHLDjqjGgpdiD1zil0lYYZttzfQVn
         KkPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798278319; x=1798883119;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vR/po20TeZlfwZlXKJo+cEzOwEowIl3GBihPN1rmG5c=;
        b=V9/FD9dk25O0a4xLkE5vUJS3didzDurKOOYSZxVf7w2aBjGSX3RoA7gBckvtF6m9YP
         IAUc6lR0/Drs5d2p4wtBNLeSVA4KEOyn5JeIfYTCnpzRefg4xsVZmQwwOIRGH9ozvZ9e
         /q13vSjMbxKBlp7/F3BsACWYVHpti2AjRGF/7sMQWXeKwFKVAyy4X071GSPMI+NpHhrZ
         fpO1gy5uB3x0J7gXVtsd6hyQiRr0nUAa8byE0qCDeAnJJUC2yjmOD8hRV9E8CA0ngjOB
         NCR5ePvnr/LoTBAf9Z9tIpZYIJF8xS/9LQmynG9ecvWgW8JBrcVipXfmvXK7q58BxFJ5
         zPZg==
X-Forwarded-Encrypted: i=1; AL+hErHQw/gsLBZJ64O7Ve4fisxI1UPCHQSvck6LJXrCfPjJYYJ99CPDNvVJMu3sJEap0mXVDkfhdoo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHt8HuNXM6MwU8phA7wBCD7nY+qe1sSlCJEOJrlrR3chY1ktNp2
	fCUW+VOKzPucDs1U9ft2z59ihDC5N5+D+MbyeR9dZfAZyxiI7iL5Q4jU
X-Gm-Gg: AZFdTZdwp2iQZPDEw/fFumX9UyUpWWQ1BBLrxYfzTsBfZgHr/68TDlEprG/SV5CddAN
	ZvXY2Em82EwGX8VjruJI1/YuhDulPQqIpZrt178NwHWGNIqm6oGoH9yvapmKaqaJihFg1V2QiYz
	+b+iMe9L6QidarGmlYLo71dcZcFsE0ae9mlCgsScHI37mj2u3TiCkJZvXYuZJiSjn7r72dm7lJ8
	U4wMAVdk1leAqBtsaDQL7zmhzfGCY4OWxi4Un+5TsUoI1UGxmWV9VPiaMSno1RVs1ZdTEUqfBM3
	2sOnRC2IUYCZABWP8C5NNzCrIe3r3Kj5KHL18ZnuOipRbZIjOgk5539Q6lAE76L4ZT3bm7yVgjp
	XOabF0+ADhk9c0panBuWofXR+6TX/tBgId8kpp7kaLlVuRNbkhudVcDNcSlj2zdnmRM+yO3zuS8
	otbmn3W32i91AOmEDT3OGkf/hGZmHDJkn+N8g0wO2dBp1kO/de9mETS1u8XRIj5nrdYpDH3Hqwi
	qm0olRStkXvTAzcLPXK4G7oDprGSTfHTy0MUz4Xsh1WLBaOc9cw52O4wFfY1+IichLe/S78Vxp0
	8/Di8qx2kmaj8Al9P920ZpPEigeuIjgkNaoA0GN0vkw/6B8rRF4Z7wX34fWJgRqE6Itmg6OTr3a
	jpqltB1mzSPWnkCU/oUuT7AQDGl+RHPAMyq2cgVjftg==
X-Received: by 2002:a05:600c:474a:b0:4bd:c09f:8d95 with SMTP id 5b1f17b1804b1-4bdcf891592mr244336285e9.8.1798278319358;
        Sat, 26 Dec 2026 01:45:19 -0800 (PST)
Received: from bullo-XPS.. ([154.73.242.114])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f74adsm542675825e9.14.2026.12.26.01.45.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 01:45:19 -0800 (PST)
From: Matteo Bulloni <matteo.bulloni.27@gmail.com>
To: Mika Westerberg <westeri@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Mario Limonciello <mario.limonciello@amd.com>,
	linux-gpio@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matteo Bulloni <matteo.bulloni.27@gmail.com>,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	Nitin Joshi <nitjoshi@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] gpiolib: acpi: Ignore GPIO 68 interrupt on ThinkPad T14s Gen 2a
Date: Sat, 26 Dec 2026 11:45:09 +0200
Message-ID: <20261226094509.278691-1-matteo.bulloni.27@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The ThinkPad T14s Gen 2a firmware declares GPIO 68 as an edge-triggered
interrupt in _AEI, but it uses the same pin as an output to switch the
PrivacyGuard display filter: the HKEY SSSS method writes the output
value bit of pin 68 (field PLEN in the DSDT, bit 22 at 0xFED81610).
The _EVT handler for the pin only sends a Bus Check to a PCIe root
port.

When gpiolib registers the ACPI event, the pin is configured as an
input and firmware writes can no longer control the filter. On machines
with a PrivacyGuard panel the filter is then stuck on: Fn+D and
/proc/acpi/ibm/lcdshadow change the state that the firmware reports,
but not the panel.

Booting with gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 fixes it on a
20XGS08D00 with BIOS R1NET68W (1.38): the filter is off after boot and
Fn+D toggles it. Add a DMI quirk for the two machine types of this
model, 20XG and 20XF, which use the same BIOS.

Cc: Mark Pearson <mpearson-lenovo@squebb.ca>
Cc: Nitin Joshi <nitjoshi@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/platform-driver-x86/CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com/
Link: https://bugs.launchpad.net/bugs/2044377
Assisted-by: Claude Code (claude-fable-5-2)
Signed-off-by: Matteo Bulloni <matteo.bulloni.27@gmail.com>
---

Notes:
    Testing and limits:
    - Tested on a 20XGS08D00 running Ubuntu's 6.8 kernel with the equivalent
      gpiolib_acpi.ignore_interrupt=AMDI0030:00@68 parameter. I have not
      built or booted a kernel with these quirk entries; the modified table
      was only syntax-checked.
    - 20XF is untested. Lenovo ships one BIOS image (R1NET) for 20XF and
      20XG.
    - The same BIOS image also covers the ThinkPad X13 Gen 2a (20XH, 20XJ),
      and the same symptom is reported for it in the Launchpad bug. I left
      it out until someone confirms the parameter on that model.
    - Nitin Joshi has opened a Lenovo-internal ticket for a BIOS fix (see
      the linked thread).
    
    Use of AI: the ACPI table analysis, this patch and its changelog were
    prepared with an AI assistant (Claude Code) from an acpidump of my
    machine. I reviewed the result and ran the tests on the hardware myself.

 drivers/gpio/gpiolib-acpi-quirks.c | 32 ++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/drivers/gpio/gpiolib-acpi-quirks.c b/drivers/gpio/gpiolib-acpi-quirks.c
index 53bc3150a4bb..af0bb95d4d0d 100644
--- a/drivers/gpio/gpiolib-acpi-quirks.c
+++ b/drivers/gpio/gpiolib-acpi-quirks.c
@@ -403,6 +403,38 @@ static const struct dmi_system_id gpiolib_acpi_quirks[] __initconst = {
 			.ignore_interrupt = "AMDI0030:00@11",
 		},
 	},
+	{
+		/*
+		 * ACPI incorrectly declares GPIO 68 as an interrupt in _AEI,
+		 * although the firmware uses the pin as an output to switch
+		 * the PrivacyGuard display filter. Requesting the interrupt
+		 * configures the pin as an input and leaves the filter stuck
+		 * on.
+		 * Found in BIOS R1NET68W (1.38).
+		 * https://lore.kernel.org/platform-driver-x86/CAH1PsxNGVup1STj4+ZNSOP-2pruTTmQv7PwhM-i7oabpF50bgQ@mail.gmail.com/
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "20XG"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@68",
+		},
+	},
+	{
+		/*
+		 * Same PrivacyGuard control pin on GPIO 68 as the 20XG above.
+		 * 20XF is the other machine type of the ThinkPad T14s Gen 2a
+		 * and uses the same BIOS.
+		 */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "20XF"),
+		},
+		.driver_data = &(struct acpi_gpiolib_dmi_quirk) {
+			.ignore_interrupt = "AMDI0030:00@68",
+		},
+	},
 	{
 		/*
 		 * Spurious wakeups from TP_ATTN# pin
-- 
2.43.0

