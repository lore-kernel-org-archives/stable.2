Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287459;
	b=MiJGWDZuIugPEbdxlNzzan8ZyZc2sdCiuACfZz5xvo+mBHTQoW+ccvWuvuVtW7bt8rno
	 Y6ZSyDz1K+I6HB7jGNwitTc1mQ9c4re0KTwdcZMa26+09W+/SmXMKQQEWOtRYUrwZI8P7
	 E0/CvPHjU8sTCmx+g7og9lHSx/D7+8GQEBR35H3HILIwMp8YBd0B/7HmMsVfwT7qPBu0i
	 buLZJWFI67W4dN5GQIZB+yvo/MX/05GLarymWa17cHK4jkI8qfDQd0F7ycWpHNYu/wzOc
	 WDWAshQCIVAAujulmGOwJM4Lg4uAJDF0nAkNgjO788ZDp9N1yvttDnd36fGQ4z0h7Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
	b=ffupvaHXnxrm93xeYtCo2qE63qiXIleaOISmWiwv+3nDOpW8wrTdwDeuzp4BQ/6i9A/T
	 Xxh0z41eIv9Fku/SltBtTzc4pOfK+aewkYx8rY4NKHuHqyv+6Yk2c350f3AKB7ugZKicR
	 +b56e42CwpAUXcmmzRWjiXzbnRd0hMYZvacIRtMV7Y6AJ2Qa9OQ/agYVGC4EudEOK0+76
	 cWIssMzDWXkzjqLnY7tpLAsys/yEs2tb2wmUTwAKHDWoCuhjdHdOK1ZyCR3ofgo3+3jKj
	 XGoglfECPNALh6zOYpbDvVbNJmwYNchuB2G5xG01vU7xQCmaMlFd2+n0iaSOvhtwsKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7029606A31F
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 22:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7029606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iUby11nT
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-57e3f40cc16so72880b6e.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 14:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797287458; x=1797892258; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=iUby11nTGeC9LKhvs1cB6+KIpujwNkQrM52ykpYb1vexyXn0MKH1c4ZOASkuaKcopP
         4/b9keHjQSIs3E/iWKJTsqdwjC/lYRyTn1hBSm2z/mi7p9TllK1aOkeJtqnUUBqlBGMd
         f/Y5s1cc2mb/5fe/iHkG6Xxa1xR7TWvnjjdKtldU3f2V23Kz+Vo/GQGpxVZIC32xfVR4
         dfMaHXVXSrDwrK2AfPapLLOpgnxS/296ICVhX3XvpP6TKU7q2Ke8WgYcsXfyrDzfWStd
         CdrZOWi2HZRiMjmWkV57NTp4YfZuaOzPcGY0YBMgZMR/SuqAeJVnNyav4A2rp6Kw91GA
         N6dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287458; x=1797892258;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5kbqGPDfR9yTTTX0P7dSWB2QmpGTSImcYSpIBcFzQwE=;
        b=Ee6pBGtLgr9kRlrkePkICywOsginEV1TFmcBGCW5M3hKkIwJ5fpe0ySnvvj+o1D4Yg
         WpEFBTK9W6mOv74a3hMxhSCfom362U3X7BnthBGmHXi0L6F6cRiNp5Px+r2IIdkyx8rL
         PZ/ayzzXG2/lPKWDSpRFm4PC+SGPca1DuLh7RWbHdFShkplSZVtcPruFhgPe3kmAHiZf
         yOktuj7wPpvg56P9wJ48jtd1wtdIBsrEGai60cmS3xDlPNpLuoPF5s6T79LJ6mo0hPMx
         2J8ta72Q6SfDz88lW/Psju5hlTgEd2FUFI/u9E5mfHitSPfhKjIkYsUheOT9RYIFcVB/
         OYoQ==
X-Forwarded-Encrypted: i=1; AL+hErG8YbRzGdUuBtQEQXZSHRzrcdbUaINR6f6lOvXuBdaW1pgY9aP/nTN+lAv3kz7QgiUGMASi3qA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+E/NaHgWaUYYqYQXynkRdhSzLq/h3YQ/9/Z7tpzII0HuljGXJq
	cTsM+NLs41wVV2V6LOyd73KVUnjGSyMxcaT/IYiHPK/KzFkTSmP5QxPQzOK8VcljAAHh4+oHBbE
	vXA==
X-Received: from oobcw3.prod.google.com ([2002:a05:6820:1d83:b0:71c:3bb2:2680])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:c3d3:20b0:71b:16dd:fc29
 with SMTP id 006d021491bc7-71dfa1d002amr84093eaf.68.1797287457688; Mon, 14
 Dec 2026 14:30:57 -0800 (PST)
Date: Mon, 14 Dec 2026 22:29:53 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214222953.2480329-1-elkin@google.com>
Subject: [PATCH] PCI: j721e: Check IS_ERR() on optional acspcie syscon lookup
From: Elkin Cruz <elkin@google.com>
To: Vignesh Raghavendra <vigneshr@ti.com>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	"=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?=" <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>
Cc: Siddharth Vadapalli <s-vadapalli@ti.com>, Aksh Garg <a-garg7@ti.com>, Rob Herring <robh@kernel.org>, 
	linux-omap@vger.kernel.org, linux-pci@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, llvm@lists.linux.dev, 
	irogers@google.com, linux-kernel@vger.kernel.org, 
	Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

syscon_regmap_lookup_by_phandle_optional() returns NULL only when the
optional property is absent (-ENODEV), and returns an ERR_PTR on other
lookup failures (such as -EPROBE_DEFER, -EINVAL, or -ENOMEM).
j721e_pcie_ctrl_init() only checks if (!syscon), passing an ERR_PTR into
j721e_enable_acspcie_refclk() and regmap_update_bits().

Check IS_ERR(syscon) and return PTR_ERR(syscon) to avoid passing an
error pointer to regmap operations.

Fixes: 82c4be4168e2 ("PCI: j721e: Enable ACSPCIE Refclk if "ti,syscon-acspcie-proxy-ctrl" exists")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---

I am trying out new Clang static analysis checks for kernel bug
classes, and they flagged this code as possibly buggy. The findings
were triaged/fixed and commit descriptions were drafted with help of AI,
then checked against linux-next (not runtime-tested on hardware).

Thanks,
Elkin

 drivers/pci/controller/cadence/pci-j721e.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pci/controller/cadence/pci-j721e.c b/drivers/pci/controller/cadence/pci-j721e.c
index ae29ab4194d4..961674ba3231 100644
--- a/drivers/pci/controller/cadence/pci-j721e.c
+++ b/drivers/pci/controller/cadence/pci-j721e.c
@@ -334,6 +334,8 @@ static int j721e_pcie_ctrl_init(struct j721e_pcie *pcie)
 						"ti,syscon-acspcie-proxy-ctrl");
 	if (!syscon)
 		return 0;
+	if (IS_ERR(syscon))
+		return PTR_ERR(syscon);
 
 	return j721e_enable_acspcie_refclk(pcie, syscon);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

