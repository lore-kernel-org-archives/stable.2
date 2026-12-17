Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528994;
	b=0Bcz5I6XAim5c7dMuvUAlT5i0hZAp/NH/HNGBWJYHVeHDXPFNSiBr8+kFEBgzLUhmKql
	 ZtolUBTgvln8hUguEMazOWv2/vQiOgnjFgvMoKiFBX3PALCi0YKRLLV1uFf/0C8x+Kd+M
	 TnaLMZrfNkNgvgUbxueotJGDiOpFKHPaxO7zNfQG5gGp4Q/odk8mRtqTD9GejovhoXdwj
	 w8tk+FnIR87CL9+LOeqOHt4AyDssi9hNSkLhH/GQ4iW2NyawxxnVOTgLMmUZTEIQVe80T
	 xamyg7oWYKaxJTaCRQYPeH3/Y604gUR+bSdvvw8/p4To483PkntbOF5rsM2sotMuw6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528994;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=1Z3SA60V2lHJn2ZwoMhPAGUyYIsC8ZmKBetdhKf3sA8=;
	b=35hYDpsXRXy5C8Ez4RIN2pSv+bsdnO/ATWcxFzQOVgH1KVuw2rW0PlKb/QgFsRr5QOIz
	 sSHfqehA9sRHlV3lXP2QWE/pkSIWXyAIfYhNYtZwVtrmIedMUtmpZZBwraw5DtxxYPKEV
	 6ocjjcC/8bbIOXTQWL8OdyZ+jVsUxp0fUFiJfVZo1ir47KlJ020v5yueePfkTUgddb7X8
	 +bDGh4uDd94yJFuIHpD0br3t99vA7/uERNg8vVpVHdE7eeQX8i8tEfvGsJdn32GzYKUlI
	 8fvDxIz9BwoiMMKPHwKpxHFMsmaK+Hz6UwPSwfR/V8iAX6PwKjDUO8tt02QMW6t6/RQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bq32nQC1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F695606A31D;
	Thu, 17 Dec 2026 17:36:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F695606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=bq32nQC1
ARC-Seal: i=1; a=rsa-sha256; t=1797528983; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=XTQzq7hhFjGdz8Fl5i94pFYSsM5Cevdj/IC5DRCxhUSSpEQwityzTfeGVb/Nj3EfCAV8n6pFViVqti+qe6/4ApfQ2SRm6WcyUvceTDN/dwOkY6vme9i7QlEvbfxO8WF2+g/7IvPG5w+7GFiU7QzqcCdpoH7r70uCu0fDZmPIRes=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797528983; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=1Z3SA60V2lHJn2ZwoMhPAGUyYIsC8ZmKBetdhKf3sA8=; 
	b=NFnkJMO7p1DLv5yJn/bMm1bHbUGG/q8KjmeLhzaKPWK7tNj4fKPIHBmibLkKN+dfRy3mKXNZH0SFX3vU1omL2eC3sKGAxROFa+A7QMBY6iDhN7Zn6VfgB5rquV4tSBU3IrIg4ujmmYnmyosr/SOBXZLyMEGp2+kRluG7j7dUSEk=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=bq32nQC1EDVsI+hJwYkhAeybakqMzcx6WPSx3gpfzCxom2rh0P579fWLI3/Su+4ovtqWRER+hLkQ4UhJYdSHoolJ6BpGIm5QS1xhnmzvL85fafhFlzDHKOVnl5zY74BcDSv66TW5hkhDoqmv1t0Sl8h7RMMGFNAmvsanSC+VwE/2AusAcR8SJ4LVmA0xWPDC1UunRh1z3Hen9ephUKW3adl4sGz5zU+NgDGB2nADrUTsD5veTFpGw0S1XBRtKnWwOw0fyxfwarTRQLNeitpu7J/mpFWos0pCsN6NG06Mj6kA0z8nbtkahctkSShhhCic9TNW3PPd9T+fdijm8xfMQA==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=1Z3SA60V2lHJn2ZwoMhPAGUyYIsC8ZmKBetdhKf3sA8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797528980543289.57349191808066;
	Thu, 17 Dec 2026 09:36:20 -0800 (PST)
From: Rong Zhang <i@rong.moe>
Subject: [PATCH v3 0/6] platform/x86: ideapad-laptop: Report battery
 temperature and manufacture date
Date: Fri, 18 Dec 2026 01:35:32 +0800
Message-Id: <20261218-ideapad-battery-temp-v3-0-b6f5feef30da@rong.moe>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WQQQ6CMBBFr0JmbQkt1oIr7mFcDGWQGqHYVqIh3
 N2iLlzo8iV/3p+ZGTw5Qx72yQyOJuONHSLkmwR0h8OJmGkiQ9k2NZayiEg4YsNqDIHcgwXqR5a
 hFFtSErXmEEdHR625v7SH45v9rT6TDqtrTXTGB+ser96JrzkQmdhxwfPfFRNnGcN2J8qGk8xqr
 EZngx16NJdU2x7Wnkl8m9Qfk4gmrXJVYNHmUm0rZ4dT2luC4/Je1tH1Fl8RPhcsyxMpcXzOKAE
 AAA==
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
X-Mailer: b4 0.17-dev-106ec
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
Changes in v3:
- Fix trailing backslash on the last line of IDEAPAD_BAT_EXT_PROPS()
  (thanks Sashiko)
- Adopt DECLARE_FLEX_ARRAY() to fix build failures (thanks Sashiko,
  kernel test robot)
- Link to v2: https://patch.msgid.link/20261217-ideapad-battery-temp-v2-0-c7378a8f3574@rong.moe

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

