Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907200;
	b=ainyQx4ZHDWYBWAhPr9IMXc2GuErJoDR7VT67y6327K1p0v/j4sb2ELvcaRl8UkE7Uz0
	 EnofG2ToBJwV8J3fwzH5pjxGkH72EYZ8aYpddxlD8oq919kFlTyJDLbB+ZL5RasXIG3eF
	 jdOqYzL9z0VzGrWSoUy3ALtCahQZGbD7Iht1/ifvczAe3gbXuH7MhdjN3tz6/oTyWVTL5
	 xx63RuIo1M+uEEIgukZEpi0vhPTZc9ghZVvUJAuYPZ2gL1HXfTXphZQ/idzPGmPB6Ukv1
	 /+uw+BVsXwW44uT1cx4SFYzBCx4YH1t6y3a1ea5LG1tfxnn9CC/sTWOgvohp9vMDYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907200;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=eD7EPphE60HpQ0VhQ+5K/pVKrVevwi8biTD6GZ1LO5U=;
	b=WA7bfOqVtJwlZX7V9VIcCrkhAX2Xc7u7YvNwh42xBt/iGA/+pZMy6Iqavi9cwJksrbsL
	 3baPudashr3ERMNPRqhjwvgbC53RCvEvyOyvhAAYoyNtqA4AVAAV+WtlN8NrVjj+JwqsJ
	 7QJCyH3E/ex/g0xqJG3oF2RfTti6XhlR0+hoy06JgBMAy3CoDCNZBea5es0uHVeBrXI7d
	 8on0gmw/enQTyG6+EDbgqytEbIFkTBoXz0bTZ6t3K/l5Wts7X6g2xny6sSXKk3mBx1YgT
	 kVpgJz8MWGz62UJ9XU1e4tG2+ewVheXItVfTZbwkBg9NlUSOMZ2jmAzdYN91kKm+KTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZJRELXIG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03061606A325
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:53:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZJRELXIG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B13C1F0092B;
	Thu, 10 Dec 2026 12:53:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796907199;
	bh=eD7EPphE60HpQ0VhQ+5K/pVKrVevwi8biTD6GZ1LO5U=;
	h=Subject:To:Cc:From:Date;
	b=ZJRELXIG7wYxWYWTON/aZAanzh6r2/BtindrkuXL4yGgsD851fS91sFjoCKWpdMD8
	 0kQ1pAdviD0+spabyqQWIbhlXHlr5bmCF5YQchd279HtLeOi8i4RDUwiGilzfM/vO6
	 GP9p6AI4dObRgRMPc91cH3Haywt3rcOznRhSr2VE=
Subject: FAILED: patch "[PATCH] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms" failed to apply to 6.18-stable tree
To: heikki.krogerus@linux.intel.com,gregkh@linuxfoundation.org,manuel.knitza@googlemail.com,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 13:53:17 +0100
Message-ID: <2026121017-festivity-playable-8e28@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x b0baaf6cbb16bc773d0c76916aac17c44a6cd557
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121017-festivity-playable-8e28@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b0baaf6cbb16bc773d0c76916aac17c44a6cd557 Mon Sep 17 00:00:00 2001
From: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Date: Fri, 11 Sep 2026 15:28:50 +0200
Subject: [PATCH] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms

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

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index aae358f23268..9c14f93a9340 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -216,6 +216,39 @@ static const struct ucsi_operations ucsi_gram_ops = {
 	.async_control = ucsi_acpi_async_control
 };
 
+static int ucsi_dell_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
+				  void *val, size_t len, void *msg_out,
+				  size_t msg_out_size)
+{
+	int ret;
+
+	ret = ucsi_sync_control_common(ucsi, command, cci, val, len,
+				       msg_out, msg_out_size);
+	if (ret < 0)
+		return ret;
+
+	if (UCSI_COMMAND(command) == UCSI_GET_CAPABILITY && val) {
+		struct ucsi_capability *cap = val;
+
+		if (cap->features & UCSI_CAP_ALT_MODE_DETAILS) {
+			dev_warn(ucsi->dev,
+				 "Firmware bug: broken altmode details reporting, disabling\n");
+			cap->features &= ~UCSI_CAP_ALT_MODE_DETAILS;
+		}
+	}
+
+	return ret;
+}
+
+static const struct ucsi_operations ucsi_dell_ops = {
+	.read_version = ucsi_acpi_read_version,
+	.read_cci = ucsi_acpi_read_cci,
+	.poll_cci = ucsi_acpi_poll_cci,
+	.read_message_in = ucsi_acpi_read_message_in,
+	.sync_control = ucsi_dell_sync_control,
+	.async_control = ucsi_acpi_async_control
+};
+
 static const struct dmi_system_id ucsi_acpi_quirks[] = {
 	{
 		.matches = {
@@ -239,6 +272,14 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_gram_ops,
 	},
+	{
+		.ident = "Dell XPS",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "XPS"),
+		},
+		.driver_data = (void *)&ucsi_dell_ops,
+	},
 	{ }
 };
 

