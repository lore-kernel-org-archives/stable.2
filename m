Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630661;
	b=g2n5qgdfAFP5cbHm3YQD4L7nmIuIaeMMBBRsaELe8yRORGoffYDsdh+Qif3w5vKfX4rO
	 GzlQspz3CNPsU/XZsIGxqu9PGW87FqB0TkpJFP56BT2O7Ms1jmdJTrMMjqulFsmWH0kgO
	 ORtodcuUw4+i20NlwWUqq6XbiKg9PPKrc1N+gpHk3R6Ld1B/1/XQD+1sF/dmykVuPFegN
	 pc9pmWtWMQ2dwLk/cy1pEzLhd93dyaJa4s2mpHCp7/3swaiFOeGD4voWAUNHfr1NDICwu
	 /d0Cjm0QqtCrRMd0zP9+RBLiBK9qCUcSty6ERB6qvREihopEeJ4jZHX6NGyEKvuEEpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fa+G75o5PkXaqnLgjcwJIB7mqtj+J60DYfXjf2zI+XI=;
	b=hzeC3JfGvdEOvsfeNv2D6pW1pTFZYNJNLcN1tMlvk/A6JrlZILXRsJ8qQp02Ieq8leS6
	 Tk3+tFxQQzVYJ1FVpgodQ2Es5fd5+M95NHDpz441lDqU+L7R81PibD1AfTlpVy/FDPeKK
	 dLUOBNZEMYs94gx3GsEBZN64aqLkF7S5e4NtjBQ7Nm7axNFV6KU6e4BMD55uu4v21YbIa
	 F2lj+suN2czeA0iGXDk4Bcvh0ApRhdsxSYITXwlpXvWBg+m55COY9sZzHL3R3nHcltZm5
	 mRku2rhsHPx7c8aZUrnZqoPmw9rGE6HKsZ5xLwQRhK1q4+/Mht5QExCQOG5xuhiLQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5ejcJfv;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87378606A685
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:37:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87378606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K5ejcJfv
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso5519653a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 03:37:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630660; x=1799235460; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fa+G75o5PkXaqnLgjcwJIB7mqtj+J60DYfXjf2zI+XI=;
        b=K5ejcJfvQHfdYkhvu7ZX/lCaYs6y8h1VuFGJGn2Ev7mk+eX86rDYuA0ENdErPSrQoS
         vM3t83nt8hwnHmyrfPY/+O3DR9IFO1fnFNe9d2DYYz/TukGQbovWBoW+OradWozGt0Uy
         6RnWFueMOED/oa7m9Pevmr1lrekTCSJptLCYws3XHeFaORV7OCjqurVXCTrhXnglDPIN
         0awQB1/6edMFXcZtL63JFnQzny9/7/W05MXHN0tymxlXS1QN8MJh5Al//8oN6ex8TePe
         Cpf5nKpusIzqJGRRUXRdDZriBmxPOY5z+i4Qo9zKyPWHo4lLiMl10e0dQscgOfY9jufJ
         UdeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630660; x=1799235460;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fa+G75o5PkXaqnLgjcwJIB7mqtj+J60DYfXjf2zI+XI=;
        b=E+VXp1awjqG6dL6E8crDaLRaCfBaAZ7t7gBx2++rPffU8QEHND+q5ThCx5KNRoRvt6
         OmUowLJXfuV2DZ8/Z1XD4Eo8IVmE5lFOfX4em49L/Lalasoql/rJrT/zLhrGtUUoG9JU
         jOlimW7NCYcYEKPlLVUhK8B2Nh3W/MCvTuO6kqVbrSF1jXTvyYqpTBEtL8KYRvPRAdMA
         Ao3d37pnXivb5qGVpxsumzJyFfTjn5wo0Pr05bn0P0nDCgBASfHczINrVDsK2wlc0YIs
         JW7CxrIalR6HTOnwFwSeOT+sWv0Bb/P612TDA7KLUa1D8T2i1t3RR2RT2CUCMP8YcMWW
         d/Aw==
X-Forwarded-Encrypted: i=1; AL+hErEEhuFUXdI2WAhArVvRf2B/yXWbNfuWRGE0ajp2L8L08lgokh4Oendn0yjPwsnMHXcuAUSkg8M=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfnD05L7Oa8jpSNktD1oVFSDkLFaT2sJoIP2Ni1dRRsKyJjenh
	UY/NPDw7wVkb5tXxOSjI4/NbJnc2OX4Ebxev2lZJX2T8frUO0gvz+AV1
X-Gm-Gg: AZFdTZertUfGu5SvLQ32zDWiMnJjtwDiKx6ZoBqjK1iumKZyEsqcvnRS3Y7LYA5RCR4
	/zR8eggf2Wj/tIyhh3Wr1q4eCpz6Lnc5wD1b8zDDLOCqKkyx89KlCeYRyMH02BQFQp82XRnJQH+
	neMgGByWEPz+q1FNeo3/ICnaMzCNick57cSaLipwnRdIWyPuBGkdusclGN6N7A5TIIG8W+U9TJl
	V/gsZECdupS3Xlb8+sVzBz+cUomyk117wHmyIgGm1D2rZkbBejRfAjeL3Ze2SuW3v5a7vNZhwgN
	Ahoo8DKTSaDqBugRCaU1zS251r+Jlaeqs5VpanY/+9pGCnt4lkvmTXsKIluPjiQTpsQ4BVyDpcv
	VFmp7g9PXgTxu7KHfexM85JEX2neUMk3PjtpWvIbhpzkl1N7UEdBzqW1QGE5kuPbaazt+Eg1/89
	8VGx+H0zQDS9ddIQqDv6kKtyMW0/e1XtfBOb9yvRIZXjgmth8Cdz/jU9vOPqJt4xfh5r2KYt+r/
	EVu6vMfajT0rl6M6a5ulCfptfbqalEw/5HDj4/kKjW1jwB+32y3oYOeM0uzgUmsS/dnm5oHby1p
	/u8dG+MZry+IKYYqBz9+HUbio/L5fOuVTRMGZ8sFzMA2ZrFtbfaWEMwpTcT9XojsQikKK3wMVsA
	gCX59VYRXkIdzfaTZGK6QIfJQmHB0oF8KYJizA2DNGOscnw==
X-Received: by 2002:a05:6402:43cb:b0:6d4:f197:71ab with SMTP id 4fb4d7f45d1cf-6d4f1a6b713mr11777868a12.23.1798630659781;
        Wed, 30 Dec 2026 03:37:39 -0800 (PST)
Received: from odin.tail5b968b.ts.net ([2a02:a313:a1cb:ad00:28d8:4774:e7f2:5d76])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6e1c676151fsm39330a12.33.2026.12.30.03.37.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:39 -0800 (PST)
From: Piotr Biernacki <dorthonir@gmail.com>
To: heikki.krogerus@linux.intel.com
Cc: gregkh@linuxfoundation.org,
	linux-usb@vger.kernel.org,
	Piotr Biernacki <dorthonir@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: typec: ucsi: acpi: Assume UCSI 1.0 on HP OmniBook Ultra Flip 14
Date: Wed, 30 Dec 2026 12:37:25 +0100
Message-ID: <20261230113725.56815-1-dorthonir@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The HP OmniBook Ultra Flip 14-fh0xxx (board 8CDE) has the same firmware
defect as the HP ZBook 8 G2i 14: the UCSI VERSION field reads zero until
the first command completes. ucsi_register() rejects a zero version with
-ENODEV, so no Type-C ports are registered and /sys/class/typec stays
empty.

The _DSM READ function (2) is a stub. VERSION is copied from the EC only
by the method that handles command responses, after which it reads 0x0100
(UCSI 1.0). The mailbox is 48 bytes with 16-byte MESSAGE_IN and
MESSAGE_OUT fields, the UCSI 1.x layout, and _DSM function 5 is not
implemented.

Use the existing HP operations for this board, which substitute UCSI 1.0
only when VERSION reads zero.

Tested on an HP OmniBook Ultra Flip 14-fh0xxx with BIOS W75 01.05.00,
using a backport to the Ubuntu 7.0.0-56 kernel. VERSION reads zero when
the driver is loaded, three connectors register, and the PD contract of
the attached charger is reported.

Fixes: c1b0bc2dabfa ("usb: typec: Add support for UCSI interface")
Cc: stable@vger.kernel.org
Signed-off-by: Piotr Biernacki <dorthonir@gmail.com>
---
Depends on commit 3ee1e1c3fca6 ("usb: typec: ucsi: acpi: Assume UCSI 1.0
on HP ZBook 8 G2i 14") for stable.

 drivers/usb/typec/ucsi/ucsi_acpi.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/typec/ucsi/ucsi_acpi.c b/drivers/usb/typec/ucsi/ucsi_acpi.c
index e685b65d0..3febfd6e9 100644
--- a/drivers/usb/typec/ucsi/ucsi_acpi.c
+++ b/drivers/usb/typec/ucsi/ucsi_acpi.c
@@ -264,6 +264,13 @@ static const struct dmi_system_id ucsi_acpi_quirks[] = {
 		},
 		.driver_data = (void *)&ucsi_acer_ops,
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "HP"),
+			DMI_MATCH(DMI_BOARD_NAME, "8CDE"),
+		},
+		.driver_data = (void *)&ucsi_hp_ops,
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_SYS_VENDOR, "HP"),

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

