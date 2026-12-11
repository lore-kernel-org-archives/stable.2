Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015808;
	b=wmzOmU+USMw4C/tBNHVwGjmA5gPs9/Fq2RgzAtaXo5yFFTs6UbUcpsMrWXKoVFflKkax
	 WZvgthWwrdWMssij8M+uINiAgknvH2oOZ73XVcTpsb1cHu2SLSqb58BhGdvm40v7Y27yU
	 2pUQdb88hBkz47mYRCFZdAJchubu399crSgY/ADvNYBsX8lYlhRmfTJqwvc5CuDxfsqVf
	 K3kTiNh+KU7+Dx/aKFLPi3sxanDamzRWd6y9gaCE35E2SArtW5maT6O9eEZUKxmhd4rmf
	 cHifueVoDbX+CVowm40FYbzf03bWZBrcdUraF5Vr70Ns3WuCRn1j7mJ+cJ0PfSPE5HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3XlZhJ2S0aYvoUrg+MCxgiZToWnzUvJXIpfTgoBdkDk=;
	b=DlXQ4JgVMtQaDPgZDtVL0MWTlPElBFG0dFO5NeUDsdgyup2AjrksYic1BG2Bkk/KSJxO
	 2klAqjW5HC1ga+AIMJqTie48Ic96/R3S0njr9mtn9hsFx2LmcvUdzarECsJGlMhPjfpwi
	 OXG6DX5PN/xMlWApBn4e8SmIJl/M+kbQiz6zviIp+4T+PTK7MWRNc+zH1WYea7r8RKneO
	 +DbVFYYfCg24BWt79pA8nnZ8jEBBGDsmfspdnOEFbItWaqT8zdhv8o4c0kZP7OcWlXq9G
	 7PMYvrjdDCdKor3WBU0gV3HvNrUNykzp6UJUWzSQ6bGXFBHTuXu+dIpMeltt3TiNvPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VCS/u5/h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8BF606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:03:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCS/u5/h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C9351F01562;
	Fri, 11 Dec 2026 19:03:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015808;
	bh=3XlZhJ2S0aYvoUrg+MCxgiZToWnzUvJXIpfTgoBdkDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCS/u5/hNv1wwUjb94U2/NzNpKM1u6tUjAae1vZW+KUaPdXs1T70xG6fNjrwTQOhL
	 iUs5sa9khzYROGLYkQlXGJRMgCMaE/6t3tqiOfMu/sTIA8Oh3edPEvVHoY1SwROhZg
	 QnGSOtEeGG3ZuABYc51jJkIpy5aN4MVP85iKNhUTDysLJWo2N/bvVIxltyCgH8TkfN
	 S8ZimD9AiFlRdOXbPavIJjBNpZI5lv87+NwlcA6kNAjrqCqONKImxHqsDqdkY9Ukgs
	 7MvQtq2ulz1pSN6CNrWWXlgICznHHARg4/ZMDuuRsu1iwwxAtEtez2c96Aldh0OY9/
	 yrV6+S3rblEIw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Fri, 11 Dec 2026 14:03:26 -0500
Message-ID: <20261211044104.159601-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121017-poach-affluent-cc2f@gregkh>
References: <2026121017-poach-affluent-cc2f@gregkh>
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

From: Heikki Krogerus <heikki.krogerus@linux.intel.com>

[ Upstream commit b0baaf6cbb16bc773d0c76916aac17c44a6cd557 ]

On Dell XPS systems, the UCSI firmware incorrectly reports duplicate
or extra DisplayPort and Thunderbolt alternate mode entries with
conflicting and malformed VDOs when querying alternate mode details.
This causes the kernel to retain an invalid VDO descriptor, breaking
DisplayPort Alternate Mode functionality during hotplug events.

Work around this issue by clearing the UCSI_CAP_ALT_MODE_DETAILS
feature flag in a DMI quirk matching Dell XPS platforms so that the
driver does not attempt to register alternate modes on these systems.

Reported-by: Manuel Knitza <manuel.knitza@googlemail.com>
Cc: stable <stable@kernel.org>
Closes: https://lore.kernel.org/linux-usb/CAMRbua4xZfsQ0FXsrfq=SCbyZa1n=Aw5UrD3bEaU41d+J3KmXw@mail.gmail.com/
Signed-off-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Tested-by: Manuel Knitza <manuel.knitza@googlemail.com>
Link: https://patch.msgid.link/20260911132850.1580669-1-heikki.krogerus@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Moved the quirk from sync_control() to ucsi_acpi_read_message_in() because sync_control() takes no reply buffer. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 399a55c7d524e..5ea06c722b5a5 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -77,12 +77,35 @@ static int ucsi_acpi_poll_cci(struct ucsi *ucsi, u32 *cci)
 	return ucsi_acpi_read_cci(ucsi, cci);
 }
 
+static const struct dmi_system_id ucsi_acpi_dell_xps[] = {
+	{
+		.ident = "Dell XPS",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "XPS"),
+		},
+	},
+	{ }
+};
+
 static int ucsi_acpi_read_message_in(struct ucsi *ucsi, void *val, size_t val_len)
 {
 	struct ucsi_acpi *ua = ucsi_get_drvdata(ucsi);
 
 	memcpy(val, ua->base + UCSI_MESSAGE_IN, val_len);
 
+	if (UCSI_COMMAND(ua->cmd) == UCSI_GET_CAPABILITY &&
+	    val_len >= offsetofend(struct ucsi_capability, features) &&
+	    dmi_first_match(ucsi_acpi_dell_xps)) {
+		struct ucsi_capability *cap = val;
+
+		if (cap->features & UCSI_CAP_ALT_MODE_DETAILS) {
+			dev_warn(ucsi->dev,
+				 "Firmware bug: broken altmode details reporting, disabling\n");
+			cap->features &= ~UCSI_CAP_ALT_MODE_DETAILS;
+		}
+	}
+
 	return 0;
 }
 
-- 
2.53.0

