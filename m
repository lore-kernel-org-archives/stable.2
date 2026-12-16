Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797443666;
	b=eobjp7gIq9M0jocXmwlIq7nqsFTyq9zTdqPXGP08fjRRYopdsQkF8mW8O0qFLQS7TWO3
	 ZJC2eteSuoR8zaxfWxLw51QeDEtT0AEA61nciWTx6FVbKDDqSWAWJQ3gcONHMORZFzbmF
	 qYujRtSa6QXpAMLZBMHumLWYB4mkf4qeLZNz03Wwh+/TUqfr5ul0+RF3ASSGpUvwzdwCs
	 eF7XUCkOICKcjZofv1Jz/79D/jnuFTj9kN8m9f7BWG/XSxwItjZ11VkIe8Wh2ZOs4M4CH
	 WoQu3qwUu0afhoN1HAd3nw+pwTH8yEWc5XJESOSA3OZoVdUz6uFK6fB/xYt/q7e1n7g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443666;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=NqYkxvsVV5oLA79+FNUPCTLya083iNTUVXaPZRtF/II=;
	b=emnvEB8o8KEQkqOuEIXO8+7A//SiNwJhbjZZ6z/hrCaKqCxPZvpeARhPyz+Igkxx37F0
	 9w1fB0a22A4MKaXqUj8yhyHRDiBNVsv9DJg0VcNFZFfe2sYGmMbHj+Q8ab09FqJq+c/Sp
	 Dwv0xw16kUuz2YnUXEtfPUe1Cd/Vg5csH4GJplPoUiKPDpLUF3MXiSE7pRTiXcdk/72pZ
	 zYmKnSn5japxaltgJKe+2w+Ssqm9YwkSPwvu74iU9vtOoo9pqi1znZGPuLtDVT1r2CU8F
	 punHMb8T4RQQpwlWKwiC9+BzAyAXH74KzP5Z4IHdaF/tX8f1pU1IeNYFnv7990eE+6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PABENhSz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B411F606A31D;
	Wed, 16 Dec 2026 17:54:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B411F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=PABENhSz
ARC-Seal: i=1; a=rsa-sha256; t=1797443653; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=GuT+Xe940zmBZLKM+Chz/pWjaxYnuyu0qGGehusLBUZ6jxgqzmEd+52efBdoT2vapqYAuA7LQ4gzToMcIdrzS882bF1jR11B0xgk6mzhO+t9NXLuL+phPuGTd0ko7CePf1GSV5q7iUPLWDAxkD2yEhDV4iv9U5yqhhMc0JCzULA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797443653; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=NqYkxvsVV5oLA79+FNUPCTLya083iNTUVXaPZRtF/II=; 
	b=E9YUa5oViUrdl2RwdTBhU7bWIVHv/4CYY6DreyFrR1jB9zqtdD57Cd1EsoSxU/B+lzQz+VoblO10CLkmVMhs8G66IYE6VXdLSMXdybeRJ3IAqfat9iikkw9BcGSLoXVpG8PTu6mWQnmybHgu9BuirlGul15XRIMdrx65056hInE=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=PABENhSzW/Ow1nWE3Q9OHbSY5+T6PekcBB7irxfD2SzRdPXTuWhbLaoNTh3n+6T1hTFEVRMhCGUeUHzqdctGvbc9WPtnzPM8vZ8Y9N56qInfPdMMXD0ban+DMRWz75yq4b7PGsU5yu0wDNu2Qind+yNM9AgyfWoDUetuKgdzhIPiNSqPc8jOJlcYc8cCJQRJ45Cf6q47bvQ1qszgdTUH79q9mki2c+KjlWhu3CJ+HtJ2e1UOqGbsIykv/v949FhV1bX0lFX/kKiY+qW/Fd/KTTbKXHwznHRVCaoRH7W3yD4naidbhSEN5CJ5wimVZQ8Z3CrsuYgddqaRgXFbwhttdg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=NqYkxvsVV5oLA79+FNUPCTLya083iNTUVXaPZRtF/II=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797443652038224.4805206623871;
	Wed, 16 Dec 2026 09:54:12 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH v2 0/6] platform/x86: ideapad-laptop: Report battery
 temperature and manufacture date
Date: Thu, 17 Dec 2026 01:53:40 +0800
Message-Id: <20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22PQQ7CIBREr2JYiwGUal15D9PFB34txhYE2tg0v
 bu0denyJTPzMhOJGCxGct1NJOBgo3VdBrHfEd1A90BqTWZS1kZBKS8ZETwYqiAlDCNN2HrKQIo
 TniVozUmu+oC1/ayz92rj2Ksn6rRsLYnGxuTCuHoHvuSIYKLggh//KwZOGYW6EKXhKJmCmw8uu
 a4F+zpo15Jq3kQB332+kX72ef4CFNmQ2OQAAAA=
X-Change-ID: 9fdba958-ideapad-battery-temp-0a524e75acc1
To: Ike Panhc <ikepanhc@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Sourajyoti Basak <wiz28@protonmail.com>, 
 platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Rong Zhang <i@rong.moe>, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-a1972
X-ZohoMailClient: External

The GSBI ACPI method on some IdeaPads reports battery details which the
ACPI battery driver does not show. This series exposes the temperature
and the manufacture date through a power supply extension.

The leading patches build the battery power supply extension per battery
from pre-defined feature descriptors and merge property lists only for
supported features.

With them, call GSBI with the battery number parsed from the ACPI
battery object name "BATx" to probe and expose temperature and
manufacture date per battery.

Signed-off-by: Sourajyoti Basak <wiz28@protonmail.com>
Signed-off-by: Rong Zhang <i@rong.moe>
---
Changes in v2:
- Take over the patch.
- Add new patches to build per-battery power supply extensions
  dynamically from feature descriptors and track registered extensions
  per battery.
- Parse battery indexes and pass them to GSBI.
- Probe GSBI per battery, instead of only extending BAT0.
- Reject zero GSBI words as stubbed.
- Probe and expose GSBI temperature and manufacture date independently.
- Validate dates with rtc_valid_tm() instead of open-coded checks.
- Reject years before 2016.
- Link to v1: https://patch.msgid.link/20261213-ideapad-battery-temp-v1-0-af629d1e50ba@protonmail.com

---
Rong Zhang (4):
      platform/x86: ideapad-laptop: Register battery hook after checking features
      platform/x86: ideapad-laptop: Initialize ACPI method arguments during declaration
      platform/x86: ideapad-laptop: Use switch statements for battery extension properties
      platform/x86: ideapad-laptop: Allow choosing battery extension properties

Sourajyoti Basak (2):
      platform/x86: ideapad-laptop: Report battery temperature
      platform/x86: ideapad-laptop: Report battery manufacture date

 drivers/platform/x86/lenovo/ideapad-laptop.c | 393 ++++++++++++++++++++++-----
 1 file changed, 331 insertions(+), 62 deletions(-)
---
base-commit: e3a6a03b2eae1417a60aaf995e16191c47390ac5
change-id: 9fdba958-ideapad-battery-temp-0a524e75acc1

Thanks,
Rong

