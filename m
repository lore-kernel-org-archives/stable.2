Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629764;
	b=zP78IsLSKD1GzwM/ogmrqbNfpCzUZ9CQdHIgDWW/l/7CaFx29miBZHOF1+FsaOT2dCJ9
	 DxMIZvA1TPpffTdBIXY9zYuLEeobcEcGbqJEgv4t3nd/MsIgsuqGlTh1wgiDGWEqxHEfd
	 L0eQvIc+QUuMRvH9OKUKPKljtHX+HM0/x6nQrpFzxto32l+IxSOU8usYZ8Vtw7oJoa3Lf
	 Gh+owRAFxoEAf1arMorbsV/pf3VmzrG171azMMP/WGrTdJJK/TPHf+RJ/pLApS16UZ/80
	 jPsqUyu0TXgnhMagmAkj1UVrEtrkNDya/nMKvS1M5TOtJt4jV8U9GIjdLovpsVWr+BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
	b=ltS5QeMUVZpOSq7d8wx6cnqpzdSR8S+3UfAUxydZIYtda2g7+anEOHkDhDAhoGnzAvVa
	 HOp7XJSJ+f8y+I5e/ZMtad+/lZvRfvYGMzSQuoebbsreTx4PQJUkBRF/AuTHL7LMcG3a/
	 VkGUJlBXUubiYl8gk0bdxvrXOqHcdz3BkXL/124k1L0EeYv9o+DCru1jafvj9NHzMZs9F
	 QkQVm1eP5J1W1NexXjo7QtzF0AuLfLj/n4Szf/KPrys07oTPATSFsLZqMkfUcL1VaSK69
	 HpDSP6+KtmhEDnfDryAhiDq4sEj/Mlfcc4OQbvNl5Niir8quoh7uHjc06oyaN6yVqvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccdUzZ8Q;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E29DB606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 07:49:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E29DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ccdUzZ8Q
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso1416623a91.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 23:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796629763; x=1797234563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
        b=ccdUzZ8QpZM0GT2EwYElBqYvoxVrnkhM8erLUMXAvswnyZv6PjK5i6OWFVfpvI4FXZ
         HUgzb7uejuNpNXW3NwyjuOO35V1En++CMWPPwD5btYdYZ1QPq1+uGawRJJ7rVbFJ8jQU
         XRzZAn45bjlQacEb2VP75SJ6DpIJ21pnx1Xr0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629763; x=1797234563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=laPwZLXNorjwAa5Oj7T3IDFWinNjN36qeCGtrh4Hu5U=;
        b=RHZNqL47920zHWCeg9wmqYDhbNofDhfDfQ9oClcRFybYa7VkWFPA4npwOnUF95j8lY
         Jukl+goASow29bR8fWKFJuAAYbCEhQW6jTNayWNG9R75UwjBWMLX7UkNpZnGoBKu8lMG
         g2ZAclSGHU2d27SRBqQVQqtlF9NVp/7dsUWH4BEXAPkqJToRNoL3/pzh44V1QO1riwJk
         cMjpXLQKuPe6HtN0Xl2mLC8FDufMqgFhHCcy0TnLcGcQecWyNnr3GnSbgQwwMx/s45+2
         MrD95FZL7fjRS7QuOq6tAbOhnP3o9Q96p7G7reFyTi/HajXqJoC2cIaUUy2sEbWWe5gn
         CJ2g==
X-Forwarded-Encrypted: i=1; AL+hErFlZQwZUvnHWMB19loDHTS4plj2N2Ogd9qVpJ1ck6ocJZYeBBYcHC46s4zAp2YqbyjZ6XBreBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbRS0RuU4UlCrZjJV2QakAEBerqDn4gg7Chgw6Cs7wN0aJKJJ/
	BWeflHdZa6wc4IJ+o5+h9g7Ab/H0Cs+VkHfheVIfZDgktM5tST26aqxZWWfFbPT9aQ==
X-Gm-Gg: AZFdTZc3zMxKfYXaoqBg+5Ir7rehqIGy3y1hkihImtaS6eza4kEADt8mitVwtKrUMDL
	1NZ4aLY70s1BUN/g6+JEcv3wU726NGjbWQr//UgOfFRDd9rcdnsF1Jpws6rMkcZ5v9RTQl5Zx3N
	JJ4NK4SToDUJ+gT4XTlde1WxkfZ09yyPKtgD+Brm5ah+JojegYP5mps9/2RdgxLvSbFehJJHKD1
	qFdHbo51jiHPNPGHtumPxLXFT78k48pU7SX23b/2u6d5Hl0Coq7GQ/Ebf8HEDwd8jbu8noVcFXt
	lOAcHjRO/asuwvLzjoqUqbu4LolfzGZVtIRKkQKZvvLMWK7vUwUCAUE7Jgp0fg+oxNHwNUkDAnb
	VuD90QzWa57b5ZP4VPjMAWbNOsBsNcAoTTzTDe3QXnv/wwNHmqhdiIXkHyV+4hxSoNbgodd25k7
	484XF9jXfl7XGBh5agIksEZ4MJG/NAsqANt+1LQloXTyC0M3/4jkRR0HNOx2tBC2eUSayI3hRoF
	9ttCTcjPnIGEBSNj3zNWxW/fXIDSi3G1dBQngO6IB0SgUl8erf4vBr5yIMyZfytwWk8l9GMzaV2
	veJ0hejCs9/c/Moz1MSuPK09E9nUrdVvpBVlj4eS/VJ14N6wjwAIeSx1OwA57UvB5HWB6dKCmOO
	f9oE=
X-Received: by 2002:a17:90b:278c:b0:3a4:ad5c:d48a with SMTP id 98e67ed59e1d1-3b5e06a6c00mr7821989a91.67.1796629763206;
        Sun, 06 Dec 2026 23:49:23 -0800 (PST)
Received: from localhost (158.137.197.35.bc.googleusercontent.com. [35.197.137.158])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b5c7d78d88sm21634068a91.13.2026.12.06.23.49.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:49:22 -0800 (PST)
From: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
To: Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>
Cc: chrome-platform@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	shivakumarmar@google.com,
	shivakumarmar@chromium.org
Subject: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Mon,  7 Dec 2026 07:49:15 +0000
Message-ID: <20261207074915.918809-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261204093848.3212079-1-shivakumarmar@chromium.org>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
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

When the EC negotiates with docks that trigger repeated VCONN swaps
(such as in DRP Try.SRC mode), SOP' cable discovery can be delayed.
Currently, cros_ec_typec registers the cable sysfs object early with
blank (0x0) identity VDOs and marks sop_prime_disc_done = true.
Subsequent SOP' discovery notifications are then ignored, leaving the
cable identity VDOs blank and core cable descriptor properties (active,
pd_revision, and plug type) stale.

On systems such as Brya/Redrix connected to a Thunderbolt 4 dock with an
e-marked cable, this blank cable identity causes userspace (typecd) to
reject USB4 mode entry and fall back to DP Alt Mode. Simply calling
typec_cable_set_identity() is insufficient because the cable's active
state, pd_revision, plug_type, and plug alternate modes are all set
during registration and must be updated cleanly as well.

Update cros_typec_handle_status() and cros_typec_handle_sop_prime_disc()
to re-evaluate SOP' discovery when a placeholder cable with zero
id_header is present:
1. Allow cros_typec_handle_status() to re-invoke SOP' discovery if the
   registered cable still has a zero id_header.
2. Keep the existing placeholder cable if valid identity VDOs are still
   unavailable on a subsequent check.
3. Once valid SOP' identity VDOs arrive, tear down the placeholder cable
   (along with its plug and altmodes) via cros_typec_remove_cable()
   before parsing the new identity and re-registering the cable cleanly.

Fixes: 8b46a212ad11 ("platform/chrome: cros_ec_typec: Register cable")
Cc: stable@vger.kernel.org
Signed-off-by: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
---
Changes in v2:
- Return ret directly if EC_CMD_TYPEC_DISCOVERY fails so an existing
  placeholder cable is not removed on transient errors.
- Expand commit message with hardware impact (Brya/Redrix with TB4 dock)
  and explain why full re-registration is needed over
  typec_cable_set_identity().
- Add Fixes and Cc: stable tags, and rebase onto chrome-platform/for-next.
- Link to v1: https://lore.kernel.org/chrome-platform/20261204093848.3212079-1-shivakumarmar@chromium.org/

 drivers/platform/chrome/cros_ec_typec.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/platform/chrome/cros_ec_typec.c b/drivers/platform/chrome/cros_ec_typec.c
index b13b0914a2cea..5378cc1707ec8 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
 	if (ret < 0) {
 		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", port_num);
-		goto sop_prime_disc_exit;
+		return rey;
+	}
+
+	/*
+	 * If a placeholder cable was registered earlier with zero identity
+	 * (e.g. when SOP' discovery was delayed by VCONN swaps), keep it if
+	 * valid VDOs are still unavailable; otherwise tear it down before
+	 * parsing the new identity so it can be re-registered cleanly.
+	 */
+	if (port->cable) {
+		if (disc->identity_count == 0 || disc->discovery_vdo[0] == 0)
+			return 0;
+
+		dev_dbg(typec->dev,
+			"Port %d: Re-registering cable with valid identity (0x%08x)\n",
+			port_num, disc->discovery_vdo[0]);
+		cros_typec_remove_cable(typec, port_num);
 	}
 
 	/* Parse the PD identity data, even if only 0s were returned. */
@@ -1292,7 +1308,9 @@ static void cros_typec_handle_status(struct cros_typec_data *typec, int port_num
 	}
 
 	if (resp.events & PD_STATUS_EVENT_SOP_PRIME_DISC_DONE &&
-	    !typec->ports[port_num]->sop_prime_disc_done) {
+	    (!typec->ports[port_num]->sop_prime_disc_done ||
+	     (typec->ports[port_num]->cable &&
+	      typec->ports[port_num]->c_identity.id_header == 0))) {
 		u16 sop_prime_revision;
 
 		/* Convert BCD to the format preferred by the TypeC framework */
-- 
2.56.1.915.g69d5ec7298-goog

