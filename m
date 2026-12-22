Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797917520;
	b=E7DVA+0aFJX1ALdK7hhWWS+q6VqK3bbM9BS7AfDbyM5cAo3B+e+A7pVeDhmW6zZTKouP
	 hoooI84V3c0gM6pood12tOpdK5DaTiPeVxZDH4AySc8HoBsfI8NlIhPMkMa0uw70DQvMX
	 xYummJT6zS9wuIeB+DqPDO4Uyz/hqks1EzoNnEyM5TszoE5QpGiV2rFaiK+tJIpxxxmgI
	 9CbrVX+5uQF4L+V9ztfpbKVPkIGae5LA53ubWLsfwsfzwbvkzJPIsdVN7q/N3b87QRnlv
	 C153SGq6erm3feYb/fSYOuHsENB1ylMpvHsiF/+SmxfC3bFfoLuGFCeM51y3FIC/eKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917520;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v4AzJyEZlRuIgf7vlIvgSdULG/jvdQ+G4ydS2V18K0s=;
	b=OaMZneniWImdDNJwP2RQsyF95mH0eYCjpOYlXD2G+sU4u0YQ702BiXgEFPn8GBtdSBqV
	 okXlbvY625F9wDnkz+gKQ7g9rehHN8rvIPdk5mDDtV38QnBg7jDkkAZ9Zd2FPgX5BPeAE
	 f9ea+3zkS6jwX+J559JWldjfgZhO91jsnlHsXvNGkMY6mgKVCfP0L0yj5wgn1QAMO5bFw
	 skoX3cjeQTn+LzFFYph8ST+2w2njG0m750PMhaaNT5NPLJuNkVTac/199j6LfuCzcu1q4
	 1R9Ha5BiHMFYnH3T61Fl08wKFAqzsAdlchSirHQWYNM9VIWoRixYbrY+1IGH3rlKk7g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPIsfSzi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799F8606A31A;
	Tue, 22 Dec 2026 05:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KPIsfSzi
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797917520;
	b=Q+oJHrgoqBB640PN5Wqf9f8YNHrGZnOdwxS8nsPAXMTXcPvLKfc0g1ynq9/pbYPazr67
	 jmo/vgSGV111jPwm2iDoqrigzM9vuCNbeg4t4VufSnLyqAWLtgw6tWCaO080d3D2aSCmM
	 sHK4q8eAcsWg2zKZnDX1za43bp8WMNpByGXAqEtJpc8gAwGENiZgJOlh8Sykc2wpMBK6B
	 d5MS86aTzpmhUftZq9pFrWxSsqqXgUOjXQ4ME88tIQuk+Cg+nidrCf2JDjYxyaT/BUPnw
	 tV0tB7V1SDrxxQwJzWUyXlfHOoj/W5Ny7Mn2GYIGhO6FSTq2CTMKb8xvtOoiulunwyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797917520;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=v4AzJyEZlRuIgf7vlIvgSdULG/jvdQ+G4ydS2V18K0s=;
	b=lL2NweOpBThCoEaAJJGqop8sHwzvPKneUbG28bHMRHZvthoxZ1cXObYva/50XbDv2s8A
	 Hiinj+cIMjQ01kh8SfRdOV7ckZ4rGx/zF2crbk04wrKwruPFj34buZkd/8+WxxfICBFVY
	 vJwGGk6TkN6O3pbT7QGSGlQz0/fN0x1+nLV/OnFW/nYDWmLf1JQVsguJIsrV4NOEseF2B
	 n1ag05HNClcTP9JDB2PkqCxrSslPBhR/JVtv0RbNvay/SyUM32QJR9Yb5mcrpXF7IGgdo
	 xU3NxYQsOrPrgkZOY0slxNM306SNDiQ6TfQmsvcVb9EpGpn4/yNMV52QXYOqnpdVPjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 892091F000DA;
	Tue, 22 Dec 2026 05:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797917520;
	bh=v4AzJyEZlRuIgf7vlIvgSdULG/jvdQ+G4ydS2V18K0s=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=KPIsfSziq+UPspzGyNBpsEM96QAXEGedg05EZQK+sA06TtP3IMFhZ5vuucUVZsBpS
	 41k8HZ08WKDcqpQnDim0njON55OE+X/ZqJfxqQdhjt73S5EqGTou2pRFrJ3HRRgVQt
	 vn27QFEPp/oTwXZBebwtcfyj7GnQYzTsaZBHuRRS5zSlIg/S0LwHKKFEcnJTefGtyn
	 DZXdUvyQ9u4rniDgcI10TXkX/LjvANVtl3gsHDPDPsflAF4cFoM7UgYQJDdSyhcHJ9
	 nWK/9+vkcIiYYByyRsRWA4JDhxmRB64BlipqxXhEqPdFjS2ReYlCXSFG1SWz+pTc9G
	 Mu9rJzDlmu/AA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EE3F05663F;
	Tue, 22 Dec 2026 05:31:58 +0000 (UTC)
From: Jie Zhu via B4 Relay <devnull+jiezhu.uchicago.edu@kernel.org>
Date: Mon, 21 Dec 2026 23:31:59 -0600
Subject: [PATCH] media: ipu-bridge: Add upside-down quirk for Dell XPS 14
 DA14260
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
Message-Id: <20261221-ipu-bridge-xps14-da14260-v1-1-9f10a89ed7f6@uchicago.edu>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBCF4avIrDvgDGkkvUrpQpNpHRcaMlUE8
 e5N2+XH4/0HmBQVg1tzQJFNTZe5gi4NxLGfX4KaqoFb9sRMqHnFoWiqy56NHKaeHPsWKVzZRxd
 8kA7qPRd56v5L3x9/2zpMEt/fHpznB94nP5x8AAAA
X-Change-ID: 20261221-ipu-bridge-xps14-da14260-19526c4969e7
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, stable@vger.kernel.org, 
 Jie Zhu <jiezhu@uchicago.edu>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797917518; l=1712;
 i=jiezhu@uchicago.edu; s=20261222; h=from:subject:message-id;
 bh=zmzQCMIody/E/MumSr/6Npg7xYAVn6Y9GnHQTTjX9hg=;
 b=DaRH7hIMBwq2DhmR5kzlNmRoPDfRzOCkVcBLylKPZunY0PKG0wPQbA72DB8GOpm4QY3Rxchcp
 m3vZcA8OkbCC5pRXecVhhCqhSc6nex8c/uLEKrmq2BWxd35zkfHHn3s
X-Developer-Key: i=jiezhu@uchicago.edu; a=ed25519;
 pk=V1+rwC/7ELE2PZ1776DQ2PDPW+wyeRcAqS/ys+gHLKY=
X-Endpoint-Received: by B4 Relay for jiezhu@uchicago.edu/20261222 with
 auth_id=1958
X-Original-From: Jie Zhu <jiezhu@uchicago.edu>
Reply-To: jiezhu@uchicago.edu
Content-Transfer-Encoding: 7bit

From: Jie Zhu <jiezhu@uchicago.edu>

The Dell XPS 14 DA14260 (Panther Lake, IPU7 + Intel CVS) has its OV08X40
front sensor mounted upside down, but reports a rotation of 0 in its
SSDB, so without a DMI quirk the image is presented upside down. Its
sibling, the Dell Pro 14 Premium PA14260, got the same quirk in
commit 010009ac5ad3 ("media: ipu-bridge: Add upside-down quirk for Dell
Pro 14 Premium PA14260").

Add a DMI quirk entry for this model so that a rotation of 180 degrees
is reported for its OVTI08F4 sensor.

Tested on the affected machine: with the quirk applied,
camera_sensor_rotation reads 180 and the captured image is the right
way up.

Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhu <jiezhu@uchicago.edu>
---
media: ipu-bridge: Add upside-down quirk for Dell XPS 14 DA14260
---
 drivers/media/pci/intel/ipu-bridge.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/media/pci/intel/ipu-bridge.c b/drivers/media/pci/intel/ipu-bridge.c
index 3739c4a2a8..4f16f138f2 100644
--- a/drivers/media/pci/intel/ipu-bridge.c
+++ b/drivers/media/pci/intel/ipu-bridge.c
@@ -191,6 +191,13 @@ static const struct dmi_system_id upside_down_sensor_dmi_ids[] = {
 		},
 		.driver_data = "OVTI02C1",
 	},
+	{
+		.matches = {
+			DMI_EXACT_MATCH(DMI_SYS_VENDOR, "Dell Inc."),
+			DMI_EXACT_MATCH(DMI_PRODUCT_NAME, "XPS 14 DA14260"),
+		},
+		.driver_data = "OVTI08F4",
+	},
 	/*
 	 * The first four characters of DMI_BOARD_NAME identify the Lenovo
 	 * machine type/model. For example, a DMI_BOARD_NAME starting with

---
base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
change-id: 20261221-ipu-bridge-xps14-da14260-19526c4969e7

Best regards,
--  
Jie Zhu <jiezhu@uchicago.edu>


