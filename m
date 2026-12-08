Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.82.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796703154;
	b=2Zs8FvKwAcitRYDjLg/ncZD8yFHvhEBZstoRcHSOn6lKxhlqTON3MlzLrPcGbPwrOAwN
	 Tp7JPfHmWuh42k28DbSjnvac+Vyek0PCgI5RJZ+631ntxQHKbigiXF41NdDZXtRdax35v
	 OlaHNHsLRW+TqaBuOIkyMyrWnSxBA6ROUaCRZcl9F0xT2MnTdSGa+NIShI/UKeQyJ5pRY
	 A2l0Uq35Z+qQcK/qFkbxXsy8gjXE37MnDfpdfM2U+fIfmDuUpYrmM17OWz2Ia97X04hXW
	 FLlyn7ZAF8X7yujl5XI33kgm3dG0WQt2bdQV6kHFozDqLj7khZgiQKxlPxRq2wPx2Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703154;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
	b=THGQvnuzKDeCM7aNbyd4052ohfUte7xINRMKxvkELz+GzA6geIUCaWMF7xTDXOM0KKKe
	 LpoLai64qMZCMPDBNyJjJ3KsAAGApEtLsFPjbmkb1Lb/8M0S8kFz/lL3cpvu3DsbbtBlk
	 i6TQTx2yZ7kta/6pKmhuk7N2n56477bVPPenl9fvKv4qUEG46A2ep02pEdG4Cz7RN5oMr
	 21bNOUH68yL//Ym5LwGwQlvjLshXC5lRl+0YpFKgF3LGWooedB7cUJWXjNFyZOAlIfg6p
	 DHIzXNy/RUeyMpNzp5lqDIw6MGkzKA1eWGJ7ysJPastmnxI3SxuA4qFQ/Ez+JiljqiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeECCHty;
	arc=fail smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50BFF606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:12:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50BFF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eeECCHty
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385d8a00598so5705803eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:12:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796703153; cv=none;
        d=google.com; s=arc-20260327;
        b=lATS8DOjgmCJt//BjcGkgAzmqc2WJejw85kRqeMbV9agubij9hRSkdBUPs+sb8MkoM
         SmqMPt7NJ1tETmx6zi/4UWhAuH1ijMGdKkPucrAZBjq3vjrKAnsKuCucR+W8ZogLd+ZM
         7jr5VplvP7qPBv09OI65QfvNqwlJpJMahJp5SbgrvCHmf6jnrFK3hzBTXYeEZ3kQQGxM
         lkIPGYHDB1nAVwP3VgzjGn/d54zrtArFrRtTYkqlrDD4DFbk9CxNoXJSgKpbkiiZztjw
         npsgf7SxaBVZb2PKF2HiqC56SSR3XOInhGtihNkEJTw1quMnfcJFHPutozdpN68ddXw0
         SO6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        fh=kuXgxTB+iklcHfe7UVJzes4osqRd7S/LV6dpbRttCmE=;
        b=XMdMWNIyufIp5GkEAh26vbP9eCU8YU0BA3Aq23lYAxNa4hVBlQnvOWJshWKQjaibrF
         2oviIQbh/4wKrN90vPAl7dskwxIOfP8iUbZL8qdF+ZFny4YOjddaxZyZ0DxFhdHpTXV4
         l2Fh09SCThC6Eg3jXw3ujFPiKBVwuxq+SLzatEUmnhl33SXr4y5w1woS9LGE5l6tje1j
         ItNPrd/BLiNL/JJoIv3mAOd7GA1LQK5/uGQmO2AAvRLpudffvziLUYVGLIkHUGGHWmpY
         Kn7GBnZdlPumKJcpvKjLacVH0aRe09dkL/0Ye06+/OLnsJfbuIAZTHyjGgIEiwWgPOiU
         4+jg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703153; x=1797307953; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=eeECCHtyYZnDYvRPWmemciWenHXAt+MciAldOcMU9soZfn/7HY6UMfCPIrl0eLVQLc
         ufSqvCTDdzLGRPaLqy2eTBMxsIDR25KIlYxt/LJCv/CoevcTZG7ll1zhHk6pDsNRA3U+
         FiF0/69W83eDTbUW38FPBy8h62KxxgxjdIS/7+EVQrmIxhCk+5LIxrOS7MUzq6KMGNOt
         PD1UYv/1xLPZ7rk9tj7s0pcr1TX5YjsTEfbJ8FZ4LoAFExNJa9B676LtOfUe7vKnxoRq
         SDMUOHKq90hE0ZOSzY4hLlK9prA5equ2FB2pLdh/KbagNcEMq+FUFEVPR6JB9CVZCPWB
         toBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703153; x=1797307953;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gsKRBEPzX0vWoQTXtltpuuDYng9D0lmL38+RBs8tmRc=;
        b=UCagPCtLiP+rigKKqBV6YJ0nxunkDEgA4ZqYalF1y+4ogtS69Megu2PH3eQJNO4LzP
         iBvkhHSAg/BuJD2z2nH2Gxjxkxb7i7Qz1UnMHqHuBzazN/OLj3VWbNpOw4HmxxYvNt7c
         lE7/Dr9Djz/GWXNn3QatfHF3pUEz50c88MfZylSwKULyWHzGkzyIZMLMliQ83QGy7xlh
         JPrSSJJ7Y6fjztSbK31yUoE4j3KTycrSw8p8kWbVJ3cWck+vsXHJliRR70db8VZ2MyRL
         CDdfQ+hdIaUU9TTMszZYErpd42LhozcYk+YPyRDvTWh6W34lJawP5ZsUTipIgj1EF50C
         gP0g==
X-Forwarded-Encrypted: i=1; AL+hErEfnsFlb5a74V2HgG5IiymWBGmy711htV0Mqli8b+SCENw9syJIiEOI68hp3l3v5n+q4HIkLOs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS92sgdW5/7Nm1upR8klHjCqqlhzVGYTO24oXKdW7OOeV5uGtf
	wqpS7jX8q9a109Cv7CfKvnpd+I90UBVt/8x1YQL3cU+f1pp8JiToOXBaGWXEfyIWog5xnswPAuE
	9+oC8/30EANI9iFHo7lgnfOudCahU9Jk=
X-Gm-Gg: AZFdTZfxstQHhFMq8JuA8wm5DErPwMQr/jbc9qT5vYD+Kznh7zpjAN3i6z/k02gIbhy
	FDE8Ml+A7DLA2IAmHD+bkyVy7g3mHVWoHs4TB2Ds5bR4Brsb/qANL8SUGCvHTZZD3XwJEKsua3n
	lTP4+tCbVDSSSTA+reJ/R30HQwTzWvZF26ze4nvk/bthdztOpZUPNDj+vAx99wpnHurB1e1auZr
	Aar/Y6Sn0Q5TWBTDzfQ/wIq7tLCgJOhU/1CgfsrfCu41FGqtd4N3xpY5AnZT9z7qW9NP6Vyiwfe
	8v0h6XeiLFXPEyqaoX4Bdw/yY3Kf2GENr4yuDT4XlBLpBUpPN01fzk1XF8/Y20Qezg6f9kFhSyo
	/gekcnplQokI9Uc2poSG4LUsPyIUUbIlgNgfm9Bxy5A0fAgY7R1noohAQhta+smIKAJSEhA==
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id
 5a478bee46e88-38752139e71mr10865524eec.6.1796703153308; Mon, 07 Dec 2026
 20:12:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: R H <rhaag71@gmail.com>
Date: Mon, 7 Dec 2026 23:12:21 -0500
X-Gm-Features: Aa3M54o80eAOwf3QDzi2wGTnRcH6UPCuhnmzb_deh_Qcf8TE51yIZoj8FOu-VXY
Message-ID: <CAC0=j05ND84d_Fe_FoFcKGVSK=oE07rBr7nQPnLSQWpb0bPmKQ@mail.gmail.com>
Subject: Re: [REGRESSION] 6.f12.119+: USB-A ports on ThinkPad T480 lose power,
 EC.PUBS power resource left off
To: christian.poetzsch@kernkonzept.com
Cc: rafael@kernel.org, linux-acpi@vger.kernel.org, linux-usb@vger.kernel.org, 
	regressions@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I can confirm similar symptoms on a Lenovo ThinkPad T470p running LMDE
(Debian 13 base).

Hardware:

Model: ThinkPad T470p (20J7S0LY00)
BIOS: R0FET61W (1.41)
BIOS date: 2023-10-10
USB controller: Intel 100 Series/C230 Series USB 3.0 xHCI
PCI address: 00:14.0
PCI ID: 8086:a12f (rev 31)
Subsystem: 17aa:505d
Driver: xhci_hcd
Kernel module: xhci_pci

Kernel versions:

Working: 6.12.118+deb13-amd64 (6.12.118-1)
Affected: 6.12.121+deb13-amd64 (6.12.121-1)

Observed behavior on 6.12.121:

External USB devices fail to enumerate.
Connected USB drives show no indication of receiving power.
No kernel messages are generated when inserting USB devices, as
observed with dmesg -w.
Both USB 2.0 and USB 3.0 root hubs remain visible in lsusb.
Internal USB devices remain visible:

Validity fingerprint reader (138a:0097)
Intel Bluetooth interface (8087:0a2b)
Integrated camera (04f2:b5c0)

Rebooting into 6.12.118 restores normal external USB functionality.

Both kernels are distribution-provided Debian builds.

I have not independently bisected the regression, examined the ACPI
power resource state, or established whether connecting external power
triggers the failure on this model. However, the symptoms appear
consistent with the reported regression.

I am available to collect additional diagnostics and test proposed
fixes on the T470p if that would be helpful.

Thank you for your work.

Rob
DIM8 Labs
