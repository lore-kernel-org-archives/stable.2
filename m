Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885129;
	b=yZEuIFnMUI7gFiURevJZnTYs8qDiIGjmexwQOndpRcULgzpPwjx5RdXaWOiV46/UZRe6
	 7vvOwPyhdu4Pvj5hLc+20Wml62vDpACN1P8Q7reH6UDzgXb4DM4O7PWZH16DRIZbXoMMA
	 LUjPgWGZolm8HkVonFJC/bBcXeElNkHDsbAE2jhNHAXZp5wCprM9f0ySQxHbMuxJ0n/C3
	 VaJoVEyZ4Rtv9pSuJoviw6jAud4xy+VIHYo8yJyZUknfn+wpUGS4mIwAW5MtbZvyjAe2f
	 3rWPU5EWpJc12HPBruiv6Lg8e8fI+0huji4qrzxgsXeJ8zcSrgJuQWPe+Td01d+EGDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885129;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dTRuc98I52LTSsMlEIR8jfSfr6tKKr6OrWzyRf7IsrQ=;
	b=jWNcgrIBvRrWCpqYENJwJYnI3T/ozOBPNWWL5o39ungP7RgOWN/+onX1424D6Rj8t7Ak
	 4bP9XTi+udaTTHJHlWtr1LsoUQa/CdmKbCDYnK2l/ir7kie4X2ZEpyx4TP/jdj1QcM10n
	 rQbF46xStynEp8UFEUE7/EkeeJKSeE9CM7le6drWGlkm5EYT6k4/4c/ywF79fmaVAVVy+
	 miqVxOrEQtmad8Ia3QgQxUUtswFW7yx9Tj+Ot7jU6gNyto6blXSyvoMQIFtldbAGIvaBi
	 kBDd0bGGASAVqjhTljxMByabfDnkfIQmvCpzmVgUOf8uQIvPXKhXQOAXZrAzA3IGRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=A+GNM9la;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D856A606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 06:45:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D856A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=A+GNM9la
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso111182a12.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 22:45:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796885128; x=1797489928; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dTRuc98I52LTSsMlEIR8jfSfr6tKKr6OrWzyRf7IsrQ=;
        b=A+GNM9la0WY7l2D/+RLCXj1fT5PmbJk+fGXKpgqEmp+tiuxXwfSYDZQpGZWTbZ5Rkb
         Ox3KYKsrQGIPx4kErqOlPXcgYpm6s/bqMKtJVeIa6AQDSE3+LBhJX1HzwVk0wLrgim4E
         v0FGgrvxSBdkyP5du+2/jtGoCg3++Tqem/p4o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885128; x=1797489928;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dTRuc98I52LTSsMlEIR8jfSfr6tKKr6OrWzyRf7IsrQ=;
        b=YuOUeEl/HRPYVFsDO2ic253ldsGkcl+jtBU7R7xQCvVZMnR1nR/2IzpLN48e7okzXT
         APU+xTpJ1dA9F6lybqr3dk7iCTAwuyoyedrfkT/XwlfiNASI2atkxNUJFJWBdQwnv8/m
         CZ+DXiV8S7znOmzOaYj/dadxMA5X+YOwm00E+2cy6Lnl1kIZe0gY6gwl/05S6kkCRhWh
         Xnh2uXRU234nJtT/1Ru57z5MY3mAiKUJ6PYrg8D4qh3UxsSD5CngTLAr1JRvfSQFo8Gc
         AC1PV4xUnym4A3Fxvc9BFwlvgqf95ah977j329b57iadPxsQTYQDWmr832a3frwJEXjU
         yQgg==
X-Forwarded-Encrypted: i=1; AL+hErF7Yq+awQAbn1pefnudXlUeJirUkuGAImv5uf8AsVeKGxC5J/W1Aqg8Ki20haIAytnVDjTJIb0=@vger.kernel.org
X-Gm-Message-State: APuU4Z+zS8N1c5DvVVl+yy0GMCiKBL3O18Q/lGIDR1q3uvuR83OJpYsx
	YYvAehaSHllil91PGx4dmPU/Jm2uPDmfPXglBkGMNZBW9oJsLzA8NdsnyKKSoi46uw==
X-Gm-Gg: AZFdTZeplCTEWn9VjFhcQVAdLubopj7MHsq7ODjcgYKKvFKbhOfG2E3LOw8LtzGHXFd
	S2k+N8VsbyZWvCaRjTEP/vnj7bo8TexxsE+jE8J/ywreto0QbaN2InnN3OO6jCCNRp18bifdPuk
	6D20ADOKnelCBRdaE9v2C4vdv+8fpZkgSzEioQRTVwjWipbII4jww1f6lMqWbOGETk9TgMMWBOF
	Go2ppBPIPr2WnREKFFQQoIqKe+FzWxsYPodfbnzDmO+frzaF6ijIIZAzWFXbga3DsA0xwB1Oy5i
	QyEvqeO89a6o1BHO+2qZX4HmKc71BXagXyic7OhH6CvEnnMlK6xq1YVYM5PRTBFkkAmUdjsbzxK
	AJhdbpANaGjU/oDnrG+gxu3vQpVOftId0+NSAPr+518ags9zVKE3oCurk5YKQpoypPr2yj0vBp9
	Dzw16dTypJaHQHHLTI9uKXoMAtL1T9cm/fsN6smK1EMTbiKcgaIYRXjJGsYIVfWKHx/IoJYKaWy
	+IXUUMW0bg027ob/VNVEGViypdLqfJue/g+diQ/mAiEc93pdRayDCY0KzccsYuZg83nU+OJ0Bkq
	/wMJhaNCORAnmniGUReow7i0pqSubOk9mC7iZfcNSX5+4zWZL4YIbYTNovfejRwQTxIfW2KQox8
	7
X-Received: by 2002:a05:6a21:e01a:b0:41b:8232:60e1 with SMTP id adf61e73a8af0-41c5aff864cmr5399444637.20.1796885128178;
        Wed, 09 Dec 2026 22:45:28 -0800 (PST)
Received: from localhost (224.57.158.34.bc.googleusercontent.com. [34.158.57.224])
        by smtp.gmail.com with UTF8SMTPSA id 41be03b00d2f7-ce1746ea58bsm2980326a12.5.2026.12.09.22.45.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:45:27 -0800 (PST)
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
Subject: [PATCH v3] platform/chrome: cros_ec_typec: Re-register cable on late SOP' discovery
Date: Thu, 10 Dec 2026 06:45:17 +0000
Message-ID: <20261210064517.2061918-1-shivakumarmar@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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
Changes in v3:
- Fix typo (return rey -> return ret) on EC_CMD_TYPEC_DISCOVERY error
  path and compile-test cros_ec_typec.o.
- Link to v2: https://lore.kernel.org/chrome-platform/20261207074915.918809-1-shivakumarmar@chromium.org/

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
index b13b0914a2cea..43ba67f77907b 100644
--- a/drivers/platform/chrome/cros_ec_typec.c
+++ b/drivers/platform/chrome/cros_ec_typec.c
@@ -1078,7 +1078,23 @@ static int cros_typec_handle_sop_prime_disc(struct cros_typec_data *typec, int p
 			  disc, EC_PROTO2_MAX_RESPONSE_SIZE);
 	if (ret < 0) {
 		dev_err(typec->dev, "Failed to get SOP' discovery data for port: %d\n", port_num);
-		goto sop_prime_disc_exit;
+		return ret;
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
2.56.1.987.g2ec0ab4260-goog

