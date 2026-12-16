Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797387262;
	b=BFWLsXbr9vWn0HsXd0ISIbPMfkiLc4B0cq0XKPYLQhjVjLxLpqej+22wV2hPX0kj69Qf
	 jZa55qr10XjHL/9UhYazExyS2RNOva3ez5STrGaL1AzBOo1VnuMUA4EepSBsRJIQi808+
	 Y3PDS/E4BRLq2wAEWxKPFmQXu5XHoVs3wj9ZUVR/xGeW+L/SWZzNM1yRFELtMa0YdpLwI
	 gUSCZkQNhvrEfsxe48ZG1HSXTHZupjEb+u3zcKtSpV4HzDiuOZogxcMnj6zK1okgY3ylB
	 pt356klFCMdKS3l72upTH04B4ObsAiEvT+IgYYYw5fp6/aab/VclWkjj1L+xC2OdNWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797387262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
	b=I4XrgjHeO82Qc9yRpkcdSh9wHYPlaXtstUIuGJfJH4xjE4d5XOf6eJTGrtaWsB8nrmry
	 LZ8ok9zMevsnMRvxKgm1hL6a2uku8qvwOUbjBAX2ZXpNBeR6VGUiBznJ//JeaoHSJgPyV
	 fYfp0vvHsXLERvccWmrkhY+S+zCrtH7CD21YcIomztvjwTXAISCFXYBC/bf1XyJXqn1gP
	 33bxV7caBrg0rHuh2y4WogDP/aBJ3gjnbLswSL8xCbs8NiTyS+EOWAvPorqFc4NTQUUjn
	 ci7WMh4wuqbEFEQDQhu9GgYB8nd7mX52I/Q0nO3Q6veNKUnMSAiM8CNtoNJPVSGrmeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOHFFxGC;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB18606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOHFFxGC
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4fb5d96b3so18095627b3.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:14:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797387261; x=1797992061; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
        b=SOHFFxGCw5a/pVSfqx6D0Rv8aJ0H6wesL9LQfOKASvk1Nz+5sgF5D3aCmAmb2dNC0O
         AmJwdnalKdrKdlIt6FecW2PZymHpphoUudbjpsO1O0XSRfFz/Srfh9Lx5UifFZNIrncN
         CmFZsH6+6tg9PX5F4FluVYXtZ8z8hG28Bw8zaTdncvd7OGcM8SgVECbiK9to2ZDoCcc0
         ArYaCrdmJm8Zug7SNFp3Bgx20icPdTyxmlUq3gew4ETvhiEnH8ztvrNdPWhzPycJ04p3
         SPV2o3zxCqbsMgYW6A5N3FbmZahlLcJZ7xyRH+KNrIT0TiMJ2qQkQfswVte/TW9YONqe
         EAWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797387261; x=1797992061;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDETF8r9nxsGTN5SXXT6bJon8vwVOKZDrF6v7JYoGck=;
        b=sl0k7j70A+/nKRD3Nq6ClHVx91fPQnR/M377wf2aAmEG/ei1ZrQBtCrDGlQYpK1pmD
         dm3/XGzS+4ITQgZU93V26bPukak+pgjJ60lZa18GSM0MAgb/9vbcE+12JYZsDJhRcyAS
         G8Yy0Z2wsyz9/loEYv/PvUoDs/xMFA77eJwzoqVeWbw0z5Vxc6YWo3c/OVU14rCXaztW
         oqzaNJNkM00rJr5WQ0DMv3maBVASqZjCkSvGOD0q3PQsXYfCSkCYiINoqeMJALXOtElY
         JqrXJ5TgrGrxddcxNEIXz2JOaAvZfRW6VlK/8YQYmtrcXyjjRPtWPFDi6bnHJ2kU4u2+
         QKag==
X-Forwarded-Encrypted: i=1; AL+hErGv3W3HsWnxOCbUKNGnRyq86afA5Ed40U+5hkx2CEUXunb0LrJU4kOMsyW/dnsFGUHQo5AlHDQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNNU25snil/VRdhRy5SQbzWcsR6zjQJudCE4bA8TWDpDsb0UXu
	kVwm3amJHqXBIZhpnjU9jTKIWQDdvVqd/+pDejbfn/t67c6wRDJxN2gg
X-Gm-Gg: AZFdTZc/eqfXQ39xUTj6dFxcdZMSsWEw14+Jfh5SbVx/HmC8d/qxSO2jZmz6qg7Ixwl
	PEkbqaSmi1X8C0Y7DrqmwWtzSsVrs3cE2BO/Rz2vjsFoGUegmpCXeLSpNyH3PDeV+dC3LgTzp2C
	yzQPsp1vGbpYcbCbC/AbnLj+sN3yLvJ+AIXK5IcpxubsrVXrDbxBZ1/Eht9ccaROt9dybsN6RPj
	ZPiOLXqlzoH8MEqrL5kcXYCPjEefcEjq6gbr9xPPb9NPWquRlF5dzitoHT+xc/PEg2Q3JyaRZ2I
	BD2IQxzlkwxs+Hfjd5oAUEeWCaJF9RcEngE9QbGhROmFz88xv6NJUKTpeTEZ5PHXjkuuq6Og9KP
	P8uV17oBpYYh40V7qZpZiKZBvkSFWisqVswj4FNQ9spXevLZjJgAb5lLeetCbDroqYF10YvsVuu
	etcDdpQ11gha7m2MzuMu5ROPP1IO/xZuXLwsW9A+8shHxpT+aSUbSWFPhk2V86UG7dVre6WQo3n
	XR36jHrFAqiTpWtFoSBuJGTMBHleirMXNbxHnButeHlJ4VcrZKJzT/0HkU0Z3MWHc+Rt4SPxZAp
	fnEqOjstn+0C6SMDGebQrw9MhokTk73R5fnTqoNZucIghg00V4MxKDjvY/dTGm7mtxRhBD2E5dh
	M2xfWFPuG9u2kSsoc14W++DJRzNcADmTJgGeZ
X-Received: by 2002:a05:690c:698b:b0:8ae:b617:712d with SMTP id 00721157ae682-8b7bf567129mr2297947b3.13.1797387261329;
        Tue, 15 Dec 2026 18:14:21 -0800 (PST)
Received: from cachyos-x8664 ([186.32.200.69])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8463192sm17653717b3.31.2026.12.15.18.14.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 18:14:20 -0800 (PST)
From: Snider Calvo Quiros <sniderquiros5@gmail.com>
To: rafael@kernel.org
Cc: lenb@kernel.org,
	jarkko@kernel.org,
	linux-acpi@vger.kernel.org,
	linux-integrity@vger.kernel.org,
	Snider Calvo Quiros <sniderquiros5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: PNP: Do not claim MSFT0101 CRB TPM devices
Date: Tue, 15 Dec 2026 20:14:14 -0600
Message-ID: <20261216021414.9895-1-sniderquiros5@gmail.com>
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

Commit 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
made tpm_crb bind to the platform device created by
acpi_default_enumeration() instead of to the ACPI device directly.
Some firmware, such as the Gigabyte GA-H110M-H (Intel PTT, BIOS F28b),
describes the TPM with _HID MSFT0101 and _CID PNP0C31.

PNP0C31 is listed in acpi_pnp_device_ids[], so acpi_pnp_attach() claims
the device and acpi_bus_attach() skips acpi_default_enumeration(). No
platform device is created, tpm_crb never probes and /dev/tpm0 does not
exist. The same machine has a working TPM 2.0 on 6.18 and none on 7.3.x.

Do not attach the PNP handler to MSFT0101 devices unless the TPM2 table
selects ACPI_TPM2_MEMORY_MAPPED, the only start method that tpm_crb
rejects and leaves to the FIFO driver.

Tested on a GA-H110M-H (i7-7700) with downstream CachyOS 7.3.8 and
7.3.9 trees. Without the patch /sys/class/tpm is empty and MSFT0101:00
stays on the PNP bus with no driver bound. With the patch tpm_crb_acpi
binds it, /dev/tpm0 and /dev/tpmrm0 appear, tpm_version_major is 2 and
tpm2_getrandom works across 11 boots (cold boots and reboots).
drivers/acpi/acpi_pnp.o builds without warnings with W=1 on mainline.
Not tested: the FIFO path (no hardware; behaviour unchanged by
construction) and suspend/resume (the out-of-tree NVIDIA driver aborts
suspend on this machine).

Tool use: the root-cause analysis, the acpi_pnp_tpm_is_crb() helper and
this changelog were developed with AI coding assistants: Antigravity
(model: Gemini 4 Hydrogen) and Claude (Claude Sonnet 5.5). Antigravity
read the kernel tree and produced the patch, starting from a helper
outline proposed by Claude, which only saw the dmesg/sysfs output and
code fragments I pasted. I asked them to trace why the device stays on
the PNP bus and to propose a narrowly scoped fix. I reviewed the patch
myself, built and booted it and ran the tests above.

Fixes: 48fe2cddc85c ("tpm_crb: Convert ACPI driver to a platform one")
Cc: stable@vger.kernel.org # v7.1+
Link: https://github.com/CachyOS/linux-cachyos/issues/1200
Signed-off-by: Snider Calvo Quiros <sniderquiros5@gmail.com>
---
 drivers/acpi/acpi_pnp.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/acpi/acpi_pnp.c b/drivers/acpi/acpi_pnp.c
index da886923b008..f3d5a4e8be4a 100644
--- a/drivers/acpi/acpi_pnp.c
+++ b/drivers/acpi/acpi_pnp.c
@@ -339,9 +339,32 @@ static bool acpi_pnp_match(const char *idstr, const struct acpi_device_id **matc
 	return false;
 }
 
+static bool acpi_pnp_tpm_is_crb(struct acpi_device *adev)
+{
+	struct acpi_table_tpm2 *tbl;
+	acpi_status status;
+	bool is_crb;
+
+	if (strcmp(acpi_device_hid(adev), "MSFT0101"))
+		return false;
+
+	status = acpi_get_table(ACPI_SIG_TPM2, 0,
+				(struct acpi_table_header **)&tbl);
+	if (ACPI_FAILURE(status) || tbl->header.length < sizeof(*tbl))
+		return false;
+
+	is_crb = tbl->start_method != ACPI_TPM2_MEMORY_MAPPED;
+	acpi_put_table((struct acpi_table_header *)tbl);
+
+	return is_crb;
+}
+
 static int acpi_pnp_attach(struct acpi_device *adev,
 			   const struct acpi_device_id *id)
 {
+	if (acpi_pnp_tpm_is_crb(adev))
+		return 0;
+
 	return true;
 }
 
-- 
2.56.1

