Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847150;
	b=33AIcjW+TTwyRuVuKE+ZspceE1kpblJUFTnkbF3V8PuA16QSgxzwMMo9Pp3bbQ8UzD06
	 j1Zag397kXrA8DGKa3yJeZI7l5BDMPdwAPhLRV92OJ+IGHPDI2i7c8IxvzJIZFXex/zgr
	 R2FZOBmMNwfMI7SQonW0RmaAX4Qmx2nA6uLNQ5sFftd0v1PV+qanIeWRk2v1Q/GIvRiq4
	 s6yBjMOFGChmzdPYukNpybvSEg0MJcTaapnLk4J7GsXJRemMOdimNHE4319tlSufr0l+9
	 xA96cydxJ0YtWxCzqjehfT6Bf5k0aP0PIACVdHWHgJaS/afAMqxHBfLBUnxyO2BwmSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=irOmzIWT9bU638eQ3eYlhOSiAhHCh4qR3AYleJsy+S8=;
	b=VFX4G+qZm279c0kJURq7ish2BBFid4qJ1gEvRoz+RDVyhSSbNebtrf12DV3Ds5YjRb7I
	 G6SDYl6VxvVv8zqgPjL6Pf4VcG3nvXILui9RiR3tr23qIVfWurwH8+baxTBp4ygaTwE8W
	 QBWWMIXzHAJKEi375mZH0syIXdvv/JxytA6ThwMWXDh0Vf5Ai5EoKeY4pP10Q45gBAXTf
	 kct7RaSWhGA8cGebilJdF20Svogmjidc2vP4CSWjRPW3X1IQfKCDkSVIzbjHI/hL4K3kJ
	 c3XCVIO4Fhfw+4enAHAbQ3nxG0xisY0wd/g2ZIeyjEMY5mJFo0eC/rrZbcb2IMcHXaQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6oeT2Hn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFBC0606A327;
	Wed,  9 Dec 2026 20:12:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B6oeT2Hn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796847149;
	b=FF/04A8xYHgxJ7gE6clYBh4QqImY08sL0As+dleSVUnvoHMuqD2zXX5fNdlAYD7xoXyu
	 9LC90APWO0xPW2pdtMIqfZqo6XUN8/TQ+dn0k3wtj3gGF8YZuINeVIvUj5QqYQ6pueIMs
	 eNIQ4/f4oKp7PkoXI0y4J0/1r3twsogw7OwDUo22Sdu5m7ufON/Q3EGS/Nug+9+KgSFiM
	 NilywY5bZhEAB7wocHLQf9kzPBNi5IZOVjNKf9LV4d7/5fzJ8YRTft0HA0ht59aDrLV9Z
	 UZCmHY3tPmJvk6MIz8G6a9ihJ8A5psktfvTjaY6n0Z6oxsiFzKIpzBVhNV3R5mcKLPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847149;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=irOmzIWT9bU638eQ3eYlhOSiAhHCh4qR3AYleJsy+S8=;
	b=UOWsbYfqG4FOSbbUbHyrQaMo8WnNpbg0NyM/+5cA8C4pGiisFBM29FE1Ax7E45RXiALJ
	 qeonww1RjHw1/rt92KHKjxiZx4r6OjWqnDDhLor/FyoWOTbigYt6xRGaTLfU1vvXztAok
	 h5Q65T1RqqZ2PWJcSK3CRusU8a2Cnr0fKA6YMhQfBWgNsXEgP+FuXqaLMwDSTejAYC7+f
	 IZ7kgiawBXeRaf4vYJRWi39Jg1pIKPZjpA8MikCVd/ANYfb4Dvh1Eh/YGO0wc2bDTv+nP
	 x/OZFrjS+GM7OydL50dvT7GZ3fTbab1mJLlHw6ST1AtuNwxuxcpMTLuSD0gJgI69WQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2213D1F00A04;
	Wed,  9 Dec 2026 20:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847149;
	bh=irOmzIWT9bU638eQ3eYlhOSiAhHCh4qR3AYleJsy+S8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B6oeT2HnDbymGVrEVnOlYobLLNyXxN7FwPheShswHJ8Ed5h0Zoc31r6IMd98F/4kp
	 2fYJs5lUVxIhaO3CyrmtJ8dgjSCdJQeWnVboQOhRs2yDe1Cpn/ySBnT4VDjS35Kd64
	 EGNSz8WSgGAPQUHNU9Bv++ncXfz2nZPJX2mb8Wl3HKEf1piqO1M2vlqZdgslInOO3f
	 i+eKfC89XBTr/YnhVOh9wtesYxiCflB5LpXYjJaBqYZnxNCdmafjOcxVbvya+P6E27
	 TKecbBQvOMUccZ2bSSpWUC1n8K1KLdU7TphMmh43kKc7venChMEnTaUSmdIRE1bt57
	 7Ygb5xqIQQLhA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A5AD251B78;
	Wed,  9 Dec 2026 20:12:28 +0000 (UTC)
From: Andreas Paul via B4 Relay <devnull+a.paul.paro-it.de@kernel.org>
Date: Wed, 09 Dec 2026 21:10:56 +0100
Subject: [PATCH 2/2] ASoC: amd: ps: Ignore _WOV on ASUS Zenbook 14 UM3406GA
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-um3406ga-mic-v1-2-97c74a00ea5a@paro-it.de>
References: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
In-Reply-To: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Andreas Paul <a.paul@paro-it.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796847147; l=2825;
 i=a.paul@paro-it.de; s=20261209; h=from:subject:message-id;
 bh=Imm91Kj6dne6PZz8RjvJhQLHdyaB7AeAnx9nwQSiAfQ=;
 b=tmrcyzNGoUWhvgCO9bsUmTdO6si21fgKX+ZyTDgvS2HpnNSbcT4KY/ukAVOmtAxBHwtGeUseq
 nuk+irlDE+fACXR2OJzOiQlpdbKZMVQ95hluOi87oxcsNpHCn9Q6Fdf
X-Developer-Key: i=a.paul@paro-it.de; a=ed25519;
 pk=KG07upv+LR2MEemqgVSnOGPWu0JR7Myy8ga0suQL5UA=
X-Endpoint-Received: by B4 Relay for a.paul@paro-it.de/20261209 with
 auth_id=1815
X-Original-From: Andreas Paul <a.paul@paro-it.de>
Reply-To: a.paul@paro-it.de
Content-Transfer-Encoding: 7bit

From: Andreas Paul <a.paul@paro-it.de>

get_acp63_device_config() only creates the PDM device when the ACPI
PDM controller has acp-audio-device-type PDM and _WOV does not return
0. The BIOS of the ASUS Zenbook 14 UM3406GA (version 305) describes
the PDM controller correctly, but _WOV returns a constant 0:

    Name (WOVS, 0x00)
    Method (_WOV, 0, NotSerialized) { Return (WOVS) }

WOVS is not written anywhere else in the ACPI tables, so the internal
microphone is never registered. snd_pci_ps probes, skips the platform
device creation and no capture device for the DMIC appears.

Add a DMI table of models on which _WOV is ignored, and list the
UM3406GA there. Together with the entry in
acp70_acpi_flag_override_table this makes snd_pci_ps register the
PDM DMA device, the DMIC codec and the machine driver.

Tested on the UM3406GA (BIOS 305) with a 7.3.6 kernel: the DMIC
capture device appears and the internal microphone records.

The root cause analysis and this changelog were drafted with the help of
an AI coding assistant (Claude Code); the change was reviewed and tested
by me on the device.

Cc: stable@vger.kernel.org
Signed-off-by: Andreas Paul <a.paul@paro-it.de>
---
 sound/soc/amd/ps/pci-ps.c | 24 +++++++++++++++++++++---
 1 file changed, 21 insertions(+), 3 deletions(-)

diff --git a/sound/soc/amd/ps/pci-ps.c b/sound/soc/amd/ps/pci-ps.c
index 7490bf253..48cc006f6 100644
--- a/sound/soc/amd/ps/pci-ps.c
+++ b/sound/soc/amd/ps/pci-ps.c
@@ -10,6 +10,7 @@
 #include <linux/module.h>
 #include <linux/io.h>
 #include <linux/delay.h>
+#include <linux/dmi.h>
 #include <linux/platform_device.h>
 #include <linux/acpi.h>
 #include <linux/interrupt.h>
@@ -409,6 +410,21 @@ static int acp63_machine_register(struct device *dev)
 	return 0;
 }
 
+/*
+ * Models whose BIOS returns 0 from _WOV although the PDM microphone is
+ * present and described in ACPI. _WOV is ignored on these.
+ */
+static const struct dmi_system_id acp63_ignore_wov_table[] = {
+	{
+		/* ASUS Zenbook 14 UM3406GA (ACP 7.2) */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Zenbook 14 UM3406GA"),
+		},
+	},
+	{}
+};
+
 static int get_acp63_device_config(struct pci_dev *pci, struct acp63_dev_data *acp_data)
 {
 	struct acpi_device *pdm_dev;
@@ -437,9 +453,11 @@ static int get_acp63_device_config(struct pci_dev *pci, struct acp63_dev_data *a
 		}
 
 		handle = ACPI_HANDLE(&pci->dev);
-		ret = acpi_evaluate_integer(handle, "_WOV", NULL, &dmic_status);
-		if (!ACPI_FAILURE(ret))
-			wov_en = dmic_status;
+		if (!dmi_check_system(acp63_ignore_wov_table)) {
+			ret = acpi_evaluate_integer(handle, "_WOV", NULL, &dmic_status);
+			if (!ACPI_FAILURE(ret))
+				wov_en = dmic_status;
+		}
 	}
 
 	if (dmic_en && wov_en)

-- 
2.47.3


