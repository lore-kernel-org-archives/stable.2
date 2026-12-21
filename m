Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837792;
	b=ajoU06mDhpLJ2HJ3/uLoJZQutQHBIQ/xU2NXLrLukUzDkj5KNQz9bhqGhpqRfdQ9hjuT
	 OK942i10hfFppVouk/v0z5alpHNkZ07dEmAeN6wwVKzBQk9vrQM+XzQrDGUYqN1+bx50p
	 1y2vuk3dIMSaTarJ2ExJ+rkdkFEUQaIGeh9uFDzoMyhgNcXn+JxsBvdsUZHAq4BnS/wtg
	 rmCrSGtW1TE6lkOkjqkM/fcAHyr86qQ+POY4sqHizQ6ek0sAgMvAkIhd8XTqKsV+nxtbS
	 iAWhn1mNHCygvKhf4omOoHTRRKGvjzJ62fn3vJiZVyQjxjzRhUUNi2kZ4XBVzhHyosA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837792;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kA5nj00cCHyuzjsGw1dspOHYG9P01FKHTfgKmZ/AjLI=;
	b=HP93RzcmXp+81EcfjcScmSt5Hi83tBjRx7lSPUj5/7GRQZsa9aQfVtGeJUxMIqL7Duhd
	 hq3Sq4jmO/Pl9Er0wQK1lMd2Nj3zjSPgEW6XDBn2aOAjr1DyZ4Z4u+7bHpkRb5knv2bBm
	 oahRivkaVPa1KJqaJT0QLl5K+FwOlR7b1lNml5TgPhEFnaT9xgqau2pg5sOpLn+2Xj35V
	 dvF3Ahe5QE1bICvBMhJ5LODG6eAaj7U2S6U9FVkzf/eUo2RZC9Jqt6CNGry7iajSRa6Vp
	 IQzk1fVGGMOk/7yso8Ozbjx9UnGL2WBFTqS3o9atzu7bTJFeAUu0t6jAd7jiG7boOdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsrLRa6J;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5BF606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:23:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5BF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bsrLRa6J
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f5a104417eso7602905ad.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:23:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797837791; x=1798442591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kA5nj00cCHyuzjsGw1dspOHYG9P01FKHTfgKmZ/AjLI=;
        b=bsrLRa6JleCtjmWIcDRnxV6qEw0CwgkZCicQlxjdXCxo3Z+V3JixjdlobTOU0/YB3h
         7hb9VHB7gr/voNNH61rH203plm/MGgfQ3ebuTR3ufwoQD6tBL+xXF5xzjCx1d0AtcdvD
         SY+vtYDhdHMFfGhSko5MZRZ/qW70sy5ZG1riieBgcP7qE2jeG2POT2SaTFzlC/ESKmyI
         057e6bIqtn8W2XW3yfpwokw1twz8fi4XIpZR9/dalNUUM2ByVS+LZOYetDJH/ozw0wKR
         f1aNke6eXVov4f3X1oTwIJhwo5on+mPld3ZlcClFo+qP0PH1zeuQqRy0xS/xo9Zo6Zia
         cOJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797837791; x=1798442591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kA5nj00cCHyuzjsGw1dspOHYG9P01FKHTfgKmZ/AjLI=;
        b=V7Mf7gJVCf7GCe/BAyR7zgc9aFlQHCYUnbltvyVH1Yrbho/hDRG/RB9VAgUpFp4gOV
         Je4QIy4tQTNOcz7Nj8LAgPCaW9oClVvFevILrvO7g3Eio7zxdCYAMktw2e4XJGZaxAdp
         oCg/s/lR/eVadgAoNZybc9Ys9W2sV1d3z46HQJi8D3c+i7lPeA4RqD51Y4Ap+DM6pxyx
         bcFLLwGDfAxmDslUI/UlW/qjYIiKtF7DdrRTenvn6rS81qo2kWSGtijS0s+m8pJBlp2A
         cCrDkBE/VYQPJsP7Un0wjTlee0yv8FGK140oAEmVmKnGicWK6tKbyKfQIYZQntqeWK3I
         tRtA==
X-Forwarded-Encrypted: i=1; AL+hErHz6FIaxCC5f5fbMVRzDgfj16b0052bJsNGaycVTRMuPsPyQxmotL7bzDlKASHd+DhyWMYTldo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLnS1DJzvN1wyWuqOu7DxnmxvNwHrw9t8EIg9z1w+FW22Qwotk
	TnK4UEuFZ2QLBnGwVBT+7qeBA6ER0+8T+vVWN3iuY6f8PntXmV9vGJHM
X-Gm-Gg: AZFdTZeyNlG5jF2z6hvzGGKx9kwNNDKx02Q6mwL6KC5/brvhqj/IEHVRBRWlxKtTslP
	i5sZNmyLPgyxBLCimecaChzb6j2dV4Psmj3fQEZPBzPaml/Ieee809BoK5LyyhoFy1hkiekrCsk
	xdkhPEFfYlRAT8ZYfdGoi+XHBvvoJw1op+crGkmB7vIRxpAq1NUhy4SmkcxOqc4HKyRTcROkMaw
	B0H2o8ZJa99HecD4lMu/g5v8mNnHwK+lAvVJq6WfdWFQ1qnBACSSfOLJkMGpurr9rBvHmEZujwG
	HNq6xO2V+ievwwZ7zgO5xFXGiOn/RU4nb7GgHWUa+LdKX+eyFGAyNFckzyeB99bZA4+jze+CfDs
	zhbv+/Nn9Kz8WfDRjgV54ttjA0dBmWW+PqIqPF+DvM93yE1duCDAY7GdBNVmo6m+XWiNiPjOfav
	U44nIQTX2tTbTznOOiLLiudQSAMnaV8dQuK+G9Yf3nJzOAdEJN8J9dyK4JfDzHom1oVWKd7vZVl
	yV4BUdnXI8FWr+fFAQlNfnsEsQ9T2ktdVTdoQXqzg5AgH4AGBfjIQeRN33Yh9ccEAKfD5eMfAiu
	bk4KyuQQ7b3Bo3ZFGaglJtIR8SeVbgOrTWZ+VZSvSt/Cwu1uXvSJUmcjykvZaYt1JodQ4eY=
X-Received: by 2002:a17:902:c947:b0:2f6:8b60:aef with SMTP id d9443c01a7336-2f68b600d76mr30470755ad.8.1797837791270;
        Sun, 20 Dec 2026 23:23:11 -0800 (PST)
Received: from zzz-VirtualBox.. ([94.243.13.32])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f741f30a02sm9301655ad.63.2026.12.20.23.23.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:23:10 -0800 (PST)
From: zzz4android@gmail.com
To: "Rafael J . Wysocki" <rafael@kernel.org>
Cc: Daniel Lezcano <daniel.lezcano@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jacob Pan <jacob.jun.pan@linux.intel.com>,
	Boon Leong Ong <boon.leong.ong@intel.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Zhang Rui <rui.zhang@intel.com>,
	Lukasz Luba <lukasz.luba@arm.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	linux-pm@vger.kernel.org,
	Peter Zmanovsky <zzz4android@gmail.com>,
	stable@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] thermal: intel: intel_soc_dts_iosf: Fix uninitialized use on MBI failure
Date: Mon, 21 Dec 2026 12:23:00 +0500
Message-ID: <20261221072300.4000-1-zzz4android@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Peter Zmanovsky <zzz4android@gmail.com>

The interrupt handler ignores the return value of iosf_mbi_read().
On failure iosf_mbi_read() does not touch its output parameter, so ptmc_out
and sticky_out are left uninitialized.

Check the result of every MBI access in the handler and bail out on
failure, so that a register is never programmed with a value that was
not successfully read.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: bc40b5e320df ("thermal: Intel SoC DTS thermal")
Signed-off-by: Peter Zmanovsky <zzz4android@gmail.com>
---
 drivers/thermal/intel/intel_soc_dts_iosf.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/intel/intel_soc_dts_iosf.c b/drivers/thermal/intel/intel_soc_dts_iosf.c
index 93773878398e..c79950ec6753 100644
--- a/drivers/thermal/intel/intel_soc_dts_iosf.c
+++ b/drivers/thermal/intel/intel_soc_dts_iosf.c
@@ -264,18 +264,28 @@ void intel_soc_dts_iosf_interrupt_handler(struct intel_soc_dts_sensors *sensors)
 
 	status = iosf_mbi_read(BT_MBI_UNIT_PMC, MBI_REG_READ,
 			       SOC_DTS_OFFSET_PTMC, &ptmc_out);
+	if (status)
+		goto err_unlock;
+
 	ptmc_out |= SOC_DTS_PTMC_APIC_DEASSERT_BIT;
 	status = iosf_mbi_write(BT_MBI_UNIT_PMC, MBI_REG_WRITE,
 				SOC_DTS_OFFSET_PTMC, ptmc_out);
+	if (status)
+		goto err_unlock;
 
 	status = iosf_mbi_read(BT_MBI_UNIT_PMC, MBI_REG_READ,
 			       SOC_DTS_OFFSET_PTTSS, &sticky_out);
-	pr_debug("status %d PTTSS %x\n", status, sticky_out);
+	if (status)
+		goto err_unlock;
+
+	pr_debug("PTTSS %x\n", sticky_out);
 	if (sticky_out & SOC_DTS_TRIP_MASK) {
 		int i;
 		/* reset sticky bit */
 		status = iosf_mbi_write(BT_MBI_UNIT_PMC, MBI_REG_WRITE,
 					SOC_DTS_OFFSET_PTTSS, sticky_out);
+		if (status)
+			goto err_unlock;
 		spin_unlock_irqrestore(&sensors->intr_notify_lock, flags);
 
 		for (i = 0; i < SOC_MAX_DTS_SENSORS; ++i) {
@@ -285,6 +295,12 @@ void intel_soc_dts_iosf_interrupt_handler(struct intel_soc_dts_sensors *sensors)
 		}
 	} else
 		spin_unlock_irqrestore(&sensors->intr_notify_lock, flags);
+
+	return;
+
+err_unlock:
+	pr_debug("PTMC/PTTSS access failed: %d\n", status);
+	spin_unlock_irqrestore(&sensors->intr_notify_lock, flags);
 }
 EXPORT_SYMBOL_GPL(intel_soc_dts_iosf_interrupt_handler);
 

-- 
2.43.0
