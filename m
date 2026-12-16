Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420234;
	b=CBF9atolD8vFbh8/bgD2mOwwsOBqH3OG95/NoWEs18THITQxBB0WzF3XGEv1O4qno5Ig
	 KHwjJ748E81U96FeMWha4zMS2GnZFSSYRDe4ft/iZwTl0OSY+80F/icDZLIlAcm2/qXfF
	 s7/frpfj24izMHNrfJFxwZ2oJJ+SXQFHXPcYOzXH+qOACAZjdc4EHTgWTlBWaytW4OpwO
	 MQTrENx2PE6KKStBFDrFmbsjXFl6uWsISGiyuGwPwb+dF5inGEcbQX0P46Grfbd2Ghzhn
	 yg7BIOvStfOdpAUiTQraK7+cxDvekitwKeZAZosnLwqXNh7iGlKFX8D4vTilf6F7mRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420234;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
	b=4eV9hEWTkiMlrITZkzM7tkhjGHIc/I5FFx+jIkmeel0fTAMEDROkgq2vXIkBj4mqibnA
	 Du2Z63lpiUr8GEpA4gkNv2pHrog2umGcP64BAUx2lQ3pNDoV7eSpHYkhNrfnMtdP8PjpD
	 d+bWA6PpzOT/Kn0APcO9ZxCnN4bhFo/oXd4Tq+j4oD+Dyx+w7jGcfviQWAP48AUgZhmx0
	 HcuXi9oExloTUEV/uztmsRvE0m925+ffoPBn6HKmE4ktfQKJ9B3W3/Q8h8/R83bIgEZku
	 IMews7YbkmQ4NrUlpvwz8H9MBCwdIhniwaZa8sWaemLX/6b/U891xIkbsNYyBTUC96Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=E4Ug4KBe;
	arc=none smtp.remote-ip=209.85.222.98
Received: from mail-ua1-f98.google.com (mail-ua1-f98.google.com [209.85.222.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C244F606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:23:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C244F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=E4Ug4KBe
Received: by mail-ua1-f98.google.com with SMTP id a1e0cc1a2514c-99e740a7131so692272241.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:23:53 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420233; x=1798025033;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
        b=g2zFQdYg/4NRARN/x9qKYMlBqDFOoTGcfYmujXskeQgdmVxBrJ/cloo65kQeFcGRlm
         mpyaDmyAycXI7CiCAr6cF/m6Jtz7S5eyaMFL4synAfJNuuxqj3JMLZqwKcJNux8QEJti
         qJhBlkHMmTvu0OuL//G1DNLCvxUO/P2mlRoNxovXyPHdB03WzFZX+XcrfRvnw2rP4WUJ
         fQAZM8KNzIgPVD/7+DfBUPF4nW3u5Kw9uMISqNF6bgIy0/HnoMlb0qy/rSx5wG/1dHhH
         YH9tsOX0pfBjSJG1rAxUND386aTPClWP0Dug4PkR8lUnBakQcTJFdMcKAoTakN8tX0MA
         gBcw==
X-Forwarded-Encrypted: i=1; AL+hErEw1hZod/BYehMVYxBo5vvGFlCTJiSIIvEnljs3d/VliDgVeUu0esUBBF2plPEaC/v2/19ppuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJHSYfYFLdpIhFcZ4UT/dvUlbew1+P70ysKppr39aVmS0qzOhw
	qkJsxMh6nSVruYaWwP6QUvWHGKIPtQMzBl0G9mtDCYA7HCULu1p7v0Ar1kcCvlNuucBF2hJN8Fv
	KJOcNInKURxFwS1QT+aOqQ/vUUuMHyU0lABfakmA6HbU8OofOyAkmSqZrzRKUJu59KPxZf9jH6q
	ARw3IyhtTk0Ilwwrcp/4fSV76arMUUS5ocGzXe2FKjL9EOKCpYAFbls60z1i8o60gMfOgws/Hsy
	yVNmqzzyT4YbM8W5g==
X-Gm-Gg: AZFdTZdKGf7kuF6/VY3Yimof8TANEgDA77NQmKMZCicrvru7DIX7hqnVkDUF3tlCJ83
	IZ3T0Y0Hf2nqEkBlslv7CPthLupAIU28tU9vNued0CYgs+k78QuPEugCN19tSHUmPZwFCAYgmGd
	qNpfN54M6cNoMCIq5yfpxebXchFqhVi6V/ApClSW6jB0roXD5btS5IYZR0vS05Bzb/jPo1TBLol
	g3Sr9bxHb5OS6A2fV5+i2v4rRlEkkFX7wagDbFcdI6WUFaLV8y2BeaoS9Zv+TF58W82LuPoGjnX
	75R2ODQujfoc1zvGXtAmgURbCPCIN8aMnIlZaJXa8qyrhvs4QN1V775byPcGo8FNye3Ro5Ggvd1
	D4XSC7sUhfxtB9hxQPKYy+tyPGmT7hCmXWPrsEs9PLzT0nECU2gUC71KCxqo+o8xGzoqqghBLQi
	KQdm9m9Q2c1Y66JwvwVQDSrrm6cpv8LjWEXLME/tVQ8gFzI/C4yA==
X-Received: by 2002:a05:6102:54a1:b0:7da:c675:10cc with SMTP id ada2fe7eead31-7dbd25a24f6mr736872137.21.1797420232729;
        Wed, 16 Dec 2026 03:23:52 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a16ffdb0e3sm287411241.4.2026.12.16.03.23.51
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:23:52 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so2235736eec.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:23:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797420231; x=1798025031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sir25CRZOuwAyrzy+jRABua4EVtoz0uc2FBfGN1vlhM=;
        b=E4Ug4KBewOaO0OIqArfXh7gb98MBmx1xGSL45pJiCAOWBXJU2tUlNKTmbrr0qLkVxu
         eEjXylzx2N8gN23KJTb4EmC44Kob4j1T4IRYnJ24e84YOB6tD2HDNYnIMbNEawGJ53+c
         X1lsRk5K+/LsDTamqGSaDC+qTXehbhtyo2ebI=
X-Forwarded-Encrypted: i=1; AL+hErHWI/gVP8zXo0bVPcuohorez/uPxK6DTESToq2loWISlgp6AR19wzptnZfCy7745culsUqvaAc=@vger.kernel.org
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2142354eec.25.1797420230515;
        Wed, 16 Dec 2026 03:23:50 -0800 (PST)
X-Received: by 2002:a05:693c:228a:b0:36f:4981:da16 with SMTP id 5a478bee46e88-38a577dc502mr2142316eec.25.1797420229805;
        Wed, 16 Dec 2026 03:23:49 -0800 (PST)
Received: from bld-bun-02.bun.broadcom.net ([192.19.176.227])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm858890eec.2.2026.12.16.03.23.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:23:49 -0800 (PST)
From: Arend van Spriel <arend.vanspriel@broadcom.com>
To: Tanuj Sharma <ertanuj96@gmail.com>
Cc: kvalo@kernel.org,
	linux-wireless@vger.kernel.org,
	brcm80211@lists.linux.dev,
	stable@vger.kernel.org,
	Arend van Spriel <arend.vanspriel@broadcom.com>
Subject: Re: [PATCH] wifi: brcmfmac: clamp SSID_len to IEEE80211_MAX_SSID_LEN in BSS comparison
Date: Wed, 16 Dec 2026 12:23:44 +0100
Message-ID: <20261216112344.1996677-1-arend.vanspriel@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130212446.85622-1-ertanuj96@gmail.com>
References: <20261130212446.85622-1-ertanuj96@gmail.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

On Tue, 01 Dec 2026 02:54:46 +0530, Tanuj Sharma wrote:
> Add a check rejecting BSS entries where either SSID_len exceeds
> IEEE80211_MAX_SSID_LEN.
>
> Fixes: 89286dc94520 ("brcmfmac: Update connect setup/handling routines for multiple bss.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>
> ---
>  drivers/net/wireless/broadcom/brcm80211/brcmfmac/cfg80211.c | 4 ++++
>  1 file changed, 4 insertions(+)

Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Regards,
Arend
