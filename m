Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907214;
	b=y3h2cG/SkkX3NUJgQMyzvIOeAdVc33FWTDYKO2XBWQigOdkK62fFygRE9ewf62wDAuKp
	 ON/Gf9fY5A1oOblLbwEWnLbKEGI5R2z4p3/CvOaH1k372txwyQWc8s+Z12zMp9GQN4krr
	 criWs9Syj43me1nhVVUhpbT/2trFbsp1QWhxzALP9qDDXJAQ5Luuur0/khNse6dNoljDI
	 lb+CURGcFLEsqITjzZRbTL0zL7+Hz6UpY/Njlr/L1c1F4Pim6PmTXm6BfiXaV3rDtbNBa
	 0qEFd4rOwJOOd+jV0a+dzKmzDXV+cVjzDR1CHQ9jqJW01Iir5xiVycdzGvzKSp/rKyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907214;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=otx7Zf0Wc0S1Lima6KGkD69ep9k3nxtyNHFYVEwFgWA=;
	b=s6uFhx9HUpJpDHZTcRm454ZTJhn7kmAlR+54VGtbs+7q7o/UVVH6nB7vQq8sF7e++BDY
	 gcR6CJAO+SOn+Vtkl/D3jila90CDLOfnOKAxmkO1+yo/UlV7lJCd1t/9H2vQo1b9VmTtw
	 MhqpLkEyhd4FUr/8cN6nccjREHD5j5oe8EOQmrHV90tE+sF1dLLPdwfwc2Hxby+UuqKQJ
	 qB799wcaTou7uzMYg85WOncTujJ706lYkxSl9EztnyGZvYJIvHwV1LasDq6oXrmFpr6V+
	 Ash9dC/Ay01a3Cz26LmrkwrGacIuWb8FVPAEwW+0JZkvacV63gEtJJOECXv3iU4FI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVqC0Lqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3F9606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 12:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VVqC0Lqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7299C1F0092B;
	Thu, 10 Dec 2026 12:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796907214;
	bh=otx7Zf0Wc0S1Lima6KGkD69ep9k3nxtyNHFYVEwFgWA=;
	h=Subject:To:Cc:From:Date;
	b=VVqC0LqzkGdN0Moh32qcI90BgciI2gNTd4TGGy1lfi9CH8kiEpfHbNhCIDPTF4NoD
	 OXefKrYLAkANwKZhC/Y8RYuNOgabx+3zADcR83emyCuiXBB1D0cnHCrx1eyUwbF+lj
	 FdwKMzAkyWwqktZ6NYTQVIkKRk/zXtZ1XDFpduEU=
Subject: FAILED: patch "[PATCH] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms" failed to apply to 6.6-stable tree
To: heikki.krogerus@linux.intel.com,gregkh@linuxfoundation.org,manuel.knitza@googlemail.com,stable@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Thu, 10 Dec 2026 13:53:18 +0100
Message-ID: <2026121017-goofiness-astound-602e@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x b0baaf6cbb16bc773d0c76916aac17c44a6cd557
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121017-goofiness-astound-602e@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

