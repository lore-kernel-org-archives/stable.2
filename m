Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798391203;
	b=w+s8NNSFnNUln9vIT3ECPxjWX6geUiEwwug9LcpZ6m9nwcZ+xmGwlnPREfQ7F2NB0HG2
	 ngxzj1hieRtniQm1k3TiPi/6XRQny/jy9JsRQE5ENU+nYbxtiEra5lGzuSYwMm/spidak
	 iUDiou13I0SmKvuLI53kiCeMog0EWdE90Mc1HMeUh3W00T0koz9lk9vGdJUN+2TJJbJIm
	 9ue1BHuS4tOKiQe43BlYK/tXVlu2wyGvFV3TDfeePX/4r5F6L3gy9oWPGnduec97epyiQ
	 CfwTcgpJ03K3TGMW17n02p4P54weqMegbe+JM/LV+92bICAHXVrslm/cccCej7y9mog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798391203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
	b=pcO6pyiEAc43dbm3Cb2qVk0ZyLzcMi3hwbF3NeGd6p8exbLriWOT2froQW2ZUfOaXor0
	 JmZ4VsVzFvp3QbzXHYcGeJT/HhBkMW7AY1cAJMoAnjD1LsgL+wWWXT19bKwA6R87hYC/F
	 LehsFw4l8X7ThpIkM75BuAu1IwUy/4l4/+R/wupB4HPZNcBxcFZhVvh+DcedwlS4EcnMW
	 PT7dg3d+SeVhMk40YQ6K7Mu2eydSSIoVmwcjSRuRQQV/QBoNkAWjeH+02GGQFxjzwvanW
	 rVzc9JI4TTrqnPDnkeE9IL9ccitflESONawu9ww94gJu6lrWTDmj5ONsLhCwq+kFuyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UStVa1R6;
	arc=none smtp.remote-ip=74.125.225.138
Received: from mail-wm2-f10.google.com (mail-wm2-f10.google.com [74.125.225.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39EFE606A31A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 17:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39EFE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UStVa1R6
Received: by mail-wm2-f10.google.com with SMTP id 5b1f17b1804b1-4bc0a1df570so10885915e9.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 09:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798391202; x=1798996002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
        b=UStVa1R6jhqUL4L0TqLdeG0qlJRDipxJkiJVsQgGPmHsAzMohM9xPvI13++Zraknzl
         +p6IXYd3udm339awGiQsr22wxZDbyl1jZ0OVFdcQu6Ccn7oNrxZpFRu2n9e1Tn7PCmL1
         f3MW4W5pnRhSaewjhcczQVgTWHueCbwjE6KTK8lOwIJ+M8gLtgwlskRnNLiR6lnRnwaZ
         BRNqSPo3C67Q5n05NVnrCI23ZjDD9Niflaav3v2RS3d9NNmHirpxMncvK8eZVTDhYGCj
         KrPSZktlMsdciGsYKSqDBqT8n+mArXR0AxiXpuJbNG2CPaS4UUBm3uCV0XvQS7r+Ekh/
         2WOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798391202; x=1798996002;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GqbXOIja7WimaN3BF/pkysILc6DbcjcrIFdjR8Uo/r0=;
        b=mMzS3DNP063SGK8XSeWPXD/Nwsc31G8atV5Q7FJLSbjLjn7hhWpkaSyHfJ9fDaL0S1
         ZNWT9hGwJVJvOmbYqKDzTELgfp1DG+p5R4pfJRbJC7urznYZJ8f3jYsq+WTxY54Ln4mB
         RYq9SJClH8HYj+QuilKehe9jBBueyppsYEwfhX4leSZgYyToGq+ouiq+sXR+E2AFggbh
         7pVGvf4uygFnuUf2/JBYfhFZA4tUARcgPjxgriHPgdQXRKJp74UulWYCz+/qGZXq6DnU
         DLCDZtNUYLi7ZzgS7CadOHxxAOEcGSYu688/feoS7YPpM8BQ5+tArIMRH2lWPIxe0FQU
         hNkA==
X-Forwarded-Encrypted: i=1; AL+hErFlsDZcVXDHf8MMPE+ZzMq4e6KUuqzNmtPX0GMms6WgGo/qgXWs6CHPsoz2rU5KBlSTsqYx2MI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHboozP/6k4QFf4jxbN6XbOpD7/HIrU/ngTRln49J3XUhDZPmqj
	StIh94WzyJw73gKoXn3+ZUuqiS+mvbYSbU7cT6lgnPiz+huJfd+E71Xn
X-Gm-Gg: AZFdTZc+WOd5jb4W1FUOCB9qd5s5c77EA8pELY/Ef2skBoDr0SalJl7xAUmG7zr8OSB
	sT81wJHOg2jOtPUwlh5pIgh/e900awcTu2kUaAwBTU5TUdXanZiDLBjQ9j+Y+2/KCQUAhbcqapK
	w1TD6Wg3SDLrHK5v2VY02Ox9eQDq+iJ8pmizkbcGS+Y5ldceyZXZiJACxEebQ73dbchlauR8xJr
	JhsD825dGH3x0tLeO5mWh2+cyRG04E9jIeJ5J1ryNo2fu0JtwULCOrdl8JKaRv6drBmbw2Opwqw
	J9aEa2U+95DhliKd0DHuMdQzJYUwl0fdVaOmEAM/YanvDOb+wtQY7D6XPuNCYNyKXlvX3Ya3XH1
	iorL1ThHvAnHrQwYkcqkJT1azSwuXJmGygwJDNRf9P4DLn7Ey9ZLsHNEhf8fTlgYeJ4VmwyNFf/
	9SYUU4RiCng2ZFLW+eg9BMhqo3G0/HAUEo2Vz20tms0sEHdd5TMOu+zE1xpFWBiRr+hO2wgSmS7
	aXLMF7g5CsRElMF7Vy+72Uvjk1oaILtNou+zic1WQO9AqrZqMG3rqN6Um+19IlZs1o3+1swECa+
	QWMQXjjnvOn+6yfonJtyGoo7baHXOL4b+V5sUFIoJfjTkYjhfyLhuGbB/Js8LfzFCiVoMVZK7D6
	hmkqgAoMtMDZJn1tpwaOf9l7/oeoZfiKePJk=
X-Received: by 2002:a05:6000:29da:b0:4ac:4592:19ab with SMTP id ffacd0b85a97d-4effbcc91b6mr19629882f8f.18.1798391201482;
        Sun, 27 Dec 2026 09:06:41 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm54788123f8f.44.2026.12.27.09.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 09:06:41 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: heikki.krogerus@linux.intel.com,
	gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alexander Grec <alex092lap@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: acpi: Add quirk for Lenovo Legion 5 Pro 16IAH7H
Date: Sun, 27 Dec 2026 19:06:38 +0200
Message-ID: <20261227170638.2888458-1-alex092lap@gmail.com>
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

On the Lenovo Legion 5 Pro 16IAH7H (82RF, BIOS J2CN61WW) the read
function of the UCSI _DSM copies only MESSAGE_IN and CCI from the
embedded controller to the mailbox. Nothing in the ACPI tables writes the
VERSION field, so it reads zero, ucsi_register() returns -ENODEV and none
of the three Type-C ports is registered.

Reuse the zero version workaround of the Acer Nitro ANV15-41, which
assumes UCSI 1.2. With it all three ports register, and the port with a
USB PD charger reports the partner and a contract of 3.25 A. The firmware
does not support GET_PDOS, so the voltages stay unknown.

Match the product name, because the board name LNVNB161216 does not look
specific to this model.

Tested on this laptop with a 7.3.9 distribution kernel and the ucsi_acpi
module of v7.3.9 with this change: unplugging and replugging the charger
is reported, and a phone in each of the other two ports gets a USB PD
contract and enumerates. Suspend and resume were not tested.

Found, written and tested with an AI coding assistant (Claude), which read
the ACPI tables with iasl.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Alexander Grec <alex092lap@gmail.com>
---

Notes:
    This uses ucsi_acer_ops, which the pending series "Zero version quirk for Lenovo
    ThinkPad T14 Gen 2a" renames to ucsi_zero_version_ops. I can resend after it is
    applied.
    
    Seen once: when the phone was plugged into port 2, GET_CONNECTOR_STATUS for port 1
    changed the power direction to source, although the charger there still ran the
    laptop. It stayed like that until the charger was replugged. The ACPI adapter kept
    the right state. The value comes from the firmware's reply.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65d06ab..2070375b8cff 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -271,6 +271,14 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_hp_ops,
 	},
+	{
+		/* Lenovo Legion 5 Pro 16IAH7H */
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "LENOVO"),
+			DMI_MATCH(DMI_PRODUCT_NAME, "82RF"),
+		},
+		.driver_data = (void *)&ucsi_acer_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "LG Electronics"),

base-commit: 190437dbf86ed6ae20b8d57d45f9c559c49abfe9
-- 
2.56.1

