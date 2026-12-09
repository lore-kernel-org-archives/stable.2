Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796847150;
	b=qT+1uRO+VE4pWoUj2ZfGSXf0o8AvhrtosSdjCpToW8Ze5aIgKxK7UaM/wN+Q1qKPUN47
	 edAX0qYC9hOovgyxbiCjjFd6AtWCGt0vq2PVz3P97s08TbejS3HSu7EEVieIwZLBG+GxZ
	 EZZ5tAGreF0HmuKVgkKKg/GZYkuEHQ1sSG5Z3ddowJMDj7xNsBfsQQLNGoklkJHer0a8R
	 assw51Y7kLK5D+mZ8YwXpWCFAquu41xC3hO7qzmagAc5f7igRilPxyhbIC0PZxaiN1pR8
	 00ybRs5gwUeVO1u1/0LWtRc44OUJ1o/WjWkFAxbnYnIfRzns+h3z2sdR8MdFeJiH9Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847150;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eteF9lXDFMWpdEQDYTeDBiKio7byWKfq9WUnBBPziNU=;
	b=Ev9L6KmLQJOayMkW3ZPT4e+0yG3n2dZYRcLJCYAsD8rM4cOkC0Eik3BD/qQVxtvFUfQa
	 QWNAkrUUbsF1jeEIXWgEM8mFcRgB792EylppGyhHbZPJeKqESjweWJjZ+cwK6ENyd2nlM
	 7I56jeSsjvuGPXjq1ZuWaKzp7Ic/kdGy5o6eqwdsOnC4TpeIUPeNKTGF2CMndB6czZB9v
	 JfnSxrn+80OHFNDjctEAwztWaUXHEHYo2dvENvNEy1rksVDHwDt4gdxA4c6738O3yrABD
	 U025rmPDUZKZNlHU+mLcuop/6mvb5EvSNvHp8fIdIGCZwkufn/1m/vBa2FnYPdZLHwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFrsxJMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32062606A31D;
	Wed,  9 Dec 2026 20:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bFrsxJMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796847150;
	b=FR5XOFqfbI87Knk1NRJTHCkNtQ9w82w8NvBvSErRazijbDmpdg3wl7Cloc+Yj5mpKmTe
	 1i8+/n/UyMxtVCpj6+wvjT4jWai95QdfBK7zcoXJdGopDIt/WAB5dnFf9Tb850vwWiGJ4
	 8YlUoC1UYggiWJNdCNJ9YXZD7HOCcRj4XsZzwarB6QW9DWBW3WPTRZXmhno89teg9JhkE
	 I1C9XOpotqtiSDsG1yMPeTAwYhhHVlE6HQ8+pQVtUrWbcS7KQxa+/OWr8HObXEjn2IfZL
	 ihW5H+OeLkAkECbpr2Tu0rE6PlRvnlR9n9et0L1Q3IUk+HuUsKcZYgFmXIepBVO3SsQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796847150;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eteF9lXDFMWpdEQDYTeDBiKio7byWKfq9WUnBBPziNU=;
	b=RArlYqAAPaGtEXh49fQG7dmxZptDI3yT9h0679rG2wtLKKkjTpNKBTOF5X4XWACme0Dz
	 /GARaljmgxzUqlSQw+k6L1HzeaE5jwRtvqN7G76UOrO3R30OW7NSJs49x2O4Qj4cE3vhB
	 gLJtDPQiBqxHsjoiBEgIAyo3Rwq1EVkOWQ1wX/euNDyqIdvHbpj1r5sbLEsM+YmyIB2p2
	 iovcb7UJnXun+vnryzdRMFm4Vg/Qq1p7u6+3E9TPQAltAQPJtGoHFGQFp+ouUoq1sKHli
	 hsp+fM6K/w/a8+VgnM4eiPFDDgWxtLA/mfJHsQ0KmVY62amLy2+symfRr0gwGvhskrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E92C91F00936;
	Wed,  9 Dec 2026 20:12:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847150;
	bh=eteF9lXDFMWpdEQDYTeDBiKio7byWKfq9WUnBBPziNU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bFrsxJMs4yO0FpjOe/wZSp9Gw40h7yh7zG05tUFfPipRV8ubDGMRB5Ags4qM86ydH
	 xyhRIIT/L5rxsf5Pr9Dq6Kn3/54ZmYUvS7icZ/NlR1lFdh6EdDQ2HS5VHYd2s1GTEu
	 dRwhQtdgHnAzdlFGj+DBCiCvgl0gtYeZ4+y8AcsQktUJEjo7s8YwAKtjkjtUknWQjT
	 eCgGYm+Qn9WhWT4H/25MDNWYetYhxFV/WytF6/0NJnRkrUi5to1j/P2W16y4GbdLU8
	 p4zM034xBIn6UU93pRLf7hEnnpBKk/j7e08kyG27m1MR8vzxV/0weGb0QbXbtqFFo3
	 iqAa/2fiQpfTA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7754C51B72;
	Wed,  9 Dec 2026 20:12:28 +0000 (UTC)
From: Andreas Paul via B4 Relay <devnull+a.paul.paro-it.de@kernel.org>
Date: Wed, 09 Dec 2026 21:10:55 +0100
Subject: [PATCH 1/2] ASoC: amd: acp: Add ACP70 ACPI flag override for ASUS
 Zenbook 14 UM3406GA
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
Message-Id: <20261209-um3406ga-mic-v1-1-97c74a00ea5a@paro-it.de>
References: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
In-Reply-To: <20261209-um3406ga-mic-v1-0-97c74a00ea5a@paro-it.de>
To: Vijendar Mukunda <Vijendar.Mukunda@amd.com>, 
 Venkata Prasad Potturu <venkataprasad.potturu@amd.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Andreas Paul <a.paul@paro-it.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796847147; l=1551;
 i=a.paul@paro-it.de; s=20261209; h=from:subject:message-id;
 bh=ZSSZEHD6sebWs3MFMMpgaIPN+s6/cgvXFBvMdp7fTxk=;
 b=nnd/7RdK8DQ/zgtSsnkbHyqxzA/k4oiPR8atxNAEfy0UuA45s2GfRNudBSeAkWiHMyGlHymui
 Q87939wXyaTA7AWpBUgj0B/xJ2zJAUBPTzacl+RpL9XsArNdsrCU7GC
X-Developer-Key: i=a.paul@paro-it.de; a=ed25519;
 pk=KG07upv+LR2MEemqgVSnOGPWu0JR7Myy8ga0suQL5UA=
X-Endpoint-Received: by B4 Relay for a.paul@paro-it.de/20261209 with
 auth_id=1815
X-Original-From: Andreas Paul <a.paul@paro-it.de>
Reply-To: a.paul@paro-it.de
Content-Transfer-Encoding: 7bit

From: Andreas Paul <a.paul@paro-it.de>

The ASUS Zenbook 14 UM3406GA (ACP PCI revision 0x72) sets
acp-audio-config-flag to 0x10 (FLAG_AMD_LEGACY_ONLY_DMIC) and returns 0
from _WOV, although its PDM microphone is described in ACPI
(acp-audio-device-type is PDM). snd_acp_pci binds the ACP without a
DMIC, the kernel logs "No matching ASoC machine driver found" and the
internal microphone is missing.

Add the model to acp70_acpi_flag_override_table, as already done for
the Zenbook S14 UM5406GA and S16 UM5606GA, so that snd_pci_ps handles
the ACP and registers the DMIC.

Tested on the UM3406GA (BIOS 305) with a 7.3.6 kernel: the DMIC
capture device appears and the internal microphone records.

The root cause analysis and this changelog were drafted with the help of
an AI coding assistant (Claude Code); the change was reviewed and tested
by me on the device.

Cc: stable@vger.kernel.org
Signed-off-by: Andreas Paul <a.paul@paro-it.de>
---
 sound/soc/amd/acp-config.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/sound/soc/amd/acp-config.c b/sound/soc/amd/acp-config.c
index d98b0c16a..00d6d1531 100644
--- a/sound/soc/amd/acp-config.c
+++ b/sound/soc/amd/acp-config.c
@@ -188,6 +188,13 @@ static const struct dmi_system_id acp70_acpi_flag_override_table[] = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "16U55U"),
 		},
 	},
+	{
+		/* ASUS Zenbook 14 UM3406GA (ACP 7.2) */
+		.matches = {
+			DMI_MATCH(DMI_BOARD_VENDOR, "ASUSTeK COMPUTER INC."),
+			DMI_MATCH(DMI_PRODUCT_NAME, "Zenbook 14 UM3406GA"),
+		},
+	},
 	{}
 };
 

-- 
2.47.3


