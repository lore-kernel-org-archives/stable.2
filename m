Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930566;
	b=Zpgnq3YoZSZ/NgB+Iucwr7+47E9bz8B8VVCZN9mWjIRpBz399hfPevmE2DWoZxSIgvrL
	 E3IIQTdDlIhT8d6/rc2KyCbnKtXEdCFp5iXFEsQg13GDX24iSvbMiknjKmkWuTKoBAYP8
	 7Lafyh1XhUMMU4GusjGIHsQ0nok1JnGVfV/T6DcPuMyQSgkHtqtQKXm66Ip6qfGRktK1y
	 ODN9DbBbm5jv8W+B1Grsi2oR6uY9n7og2/GoALbzqIRQ97X90Pk4/dIzLHs/1g7mtGd+h
	 bDqsvcXHdKakoKjHEYIaxJxZRb7ZK03iYwle22YIqAMVPxQuQAHgCqH0geRpKIeg72Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DjmJPk01baKYv1qQSAxWBxiyIRMeaKf6d7VGyP+ApVE=;
	b=rxhvuFxb8yUf+S5I0r5RWTtJrwVw6lcq/v5NgS3s4Pb2DByOd2C6FcjLNWXlT8386Fna
	 NNVmckeGGHmDURiSBpfWJ75HmWc1mbr3cfNCycn5qRBJOh7oq+/l+NVkAu5IH6l54Ntq8
	 ladczWDkR/asNehycJ02cKaBiQLh3P5x8Xh2r28BHEwLHRcTk5WCp3OdZIeUNlp9Ck9jm
	 JSHdVfy6F5+0Q3ldlZ2xcQ+mo00VCCRmwezYJUDKux3XMJ5qyjCJi8YkaQiqCY7qCZlwK
	 ntEozr4qIfTtnJXavgAxwy6uC1H4tsZukZYbaFvBkj53ycVnVZvvm9DwqV5Vx96RCWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G/KS1owy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F10606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G/KS1owy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 130C91F0092B;
	Thu, 10 Dec 2026 19:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796930565;
	bh=DjmJPk01baKYv1qQSAxWBxiyIRMeaKf6d7VGyP+ApVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G/KS1owy7DWOLUTWpHgVWt/Dj3rzHOP8gwkC1fbWmd50H7x22XfSgWoy58jQBEr1S
	 3KoWHsiN9T6PNUDK+h965xpAxptOqts1iD47CBcy+q2JF80SR/6Q4bFE83Wqw1C+GI
	 9pqodg4os3t7kY+lqxP17qzWJ0jVNz3bZGSPZ1MGbZU4oe5Fid5OQhhsQ0csta5eij
	 ta9OgBuBnBwSEo5UapnlxCVDlosFqLyQSDIIHsgPrPgagCq++U4M4WY9fwD4Y1KG0B
	 vyw5Dy/jz/D5ZcleD3MJCaT1vg3YjrXIWBSwAQvoRoXiEjxong1uw2EijqvnGXObyC
	 HTaMY7Tz5JpUQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Manuel Knitza <manuel.knitza@googlemail.com>,
	stable <stable@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] usb: typec: ucsi: acpi: Add DMI quirk for Dell XPS platforms
Date: Thu, 10 Dec 2026 14:22:43 -0500
Message-ID: <20261210191908.4115100-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121017-festivity-playable-8e28@gregkh>
References: <2026121017-festivity-playable-8e28@gregkh>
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
[ sashal: Removed msg_out and msg_out_size from the Dell sync_control callback signature and its call to ucsi_sync_control_common() to match the five-argument interface. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/typec/ucsi/ucsi_acpi.c | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index 0fbc13ce79237..d16746b9afa94 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -196,6 +196,37 @@ static const struct ucsi_operations ucsi_gram_ops = {
 	.async_control = ucsi_acpi_async_control
 };
 
+static int ucsi_dell_sync_control(struct ucsi *ucsi, u64 command, u32 *cci,
+				  void *val, size_t len)
+{
+	int ret;
+
+	ret = ucsi_sync_control_common(ucsi, command, cci, val, len);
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
@@ -219,6 +250,14 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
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
 
-- 
2.53.0

