Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415497;
	b=N6h1b63N5fzI9wx8GUCObt2eH5POBlw4eJgcchig8Sv5cIvMS4YFUaHp+EnA9vtRuehX
	 j3Ijfzq5IUIGcPYYRThDM+9unfyXqVodxWLLmO601kzibbefmr13ZaBBHqtEq052atwVI
	 OHJ/qfA7VtNQfQzVavr1ecPndIL4DonVRrDGKJE33xWne7316W/JtNZsknpY24MPIKqht
	 +qdOogOIBJmrjKBVYmxgBdhR9sY9HJeOSDYjt+DltmuO4QPQPBjuP7bhZiN4r8KDrDzS9
	 Q+veqpLXn2bzevYjVgOU4qAflwB3DMDmK2kZCW0H1h5jkrjIrEaV0v6PtbuI5Zh6nkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=thKBequnanEx4LtTaacZIwKbKcjHO+v1zsOmmoWtMiI=;
	b=TPzluATP+cuzx8uofAyJv+sYzy3BbKfiMqByZ8e4qy3Vso//F7xV4ns6uLLjdD87NzX3
	 r6FkjrXOBSJIzJLknyN0CGQuDqvaRGObSzizAVLAyzGo1+YxbcJA+7kNSEmwXPggweuIO
	 oysBQzyMu/Vo3H/nDYbwwScgKYePu+EtcQ27RKlemqfmigUGFT8OiovF+1KDsDTiJWwrA
	 GMBZIiQSC6KEfIRGWNzq+99RXfIM2tWU/3K3VnDBHxaoWTS+otlWDtQGjshYd45J0k2cQ
	 tyKVs2YS/xsT5zLERS0HVuvuPWZPc+LC05LwYVzac5r8gjpeJ/wbnPFj8aOIoshvv4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZuWIK+h;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D36606A32A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07D36606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aZuWIK+h
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38ab8092b33so7471215eec.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798415496; x=1799020296; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=thKBequnanEx4LtTaacZIwKbKcjHO+v1zsOmmoWtMiI=;
        b=aZuWIK+h7lG2MLkxdKajZNNdy6CGx5oeHPI1dUgoWjNxneJr+8CV3ueoS4IZieKi3k
         LYbIpoaZuz07kNfrO6xFbA4sCDOkyNldEriM7ucBQsqHKsNhbEpS4ooF58N49YZQ5m3a
         YkNM+DXQJ7ra6i3bny95t4qq6LNelcr0qy2yWG0bT03WnzeUamBW+7GtFUN1xEh1Sof5
         eRdqD10OCf7ZxXZDk6BdbLQzNvYG1BT1oi2mpDmPKkJ2WGm0K9suew0OmEtKHqnmh24g
         8wJXUUmSxSLzBKkVeSefhmC7v39k5x0QI6PSbx/DYN88fN3MudbhYsVSNBz64ew7Uz13
         Sm/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415496; x=1799020296;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thKBequnanEx4LtTaacZIwKbKcjHO+v1zsOmmoWtMiI=;
        b=ZRoCBtmkWhpQuX7QxPgGpaRWQIEQu4mFQ2m7NSlNN5OkdTWqn3NeEAM0mod1Lbi3Bx
         BjmgP+nU/VD4BAovKs6rV19FNDfsdp46/kwrfWE/MqJ32XKaVPGflI5MN7ZwtdXlLXQP
         hDBcjUtrSHpdgEuyWMyH8TMDnf/Eu9Pr/6mot6cynPTGVPxdlvo3winf1xq1e9zS/gyu
         hN9uJVczpGSPlp7iT1wEroXB/iYWrgX9dytn3FMWPG3VwCvK+5ZVn0vEIu6TsKIJ1nIG
         egf6BpWH2GhCct6ZmLq3YE98QpPp3W2F8O93LfX/V5RRiScOuAYtWGvWnMqk95fZjaQW
         mntg==
X-Forwarded-Encrypted: i=1; AL+hErELgENf2cGt+h+puQOT07kGW4OEcXj/W+N7cgiJGgm92SP90cE7yD0STGo/iKTWWb7PJSaKYE0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3KbodBjfIRx7nDy6JFC9/LiBSpkqKSe9XCkI2wT9tP9W5Q4gS
	H632YY/JkhYpyNkrpssSYA9Vxq+b6hYKh5sCpA4zvkfGtXtiYnIlLzlv
X-Gm-Gg: AZFdTZdz8EuzsEEmozlzWbNivd9wskQKr0Wdbv7F2+BkfOu6xnpO1FQr7rjJ0nx+vJ7
	rsJens3pmlIvR7q6IWM9PXu5QY6bDWk7z6/66TGiSiZtWBXI1qcs4XhfRZyKdk8uev2BbDZ5ndT
	JGPLZQHZ8Cb7600rVfRLpMIvZQCMKz+jM0SgNjxwtyiWB6Cdv9NwOOHPiExVliK2m+5r8qmxfZp
	pbzrcnuAWhrodJIFUSrS/2k53PP1ikougnp/RSTxSWOeGaL2SWw7/vcZNRrb4PKFFDbYXnD6uWE
	lH6iREf1QiF8FTi+JNmf3FKHBM81RzdtlVegviXZgIVOC2GiXjPiZjpBqRG6JkcdZysgs4oyWiG
	UCG8T1fEssrlANVgfgjo776cAV/UTYLKzL6P7SblS0Aoq4j3n2QJyeVcoJgLG2OJz9bIcpbKxwQ
	mv7W7Kv5ymo7qdNyG57U76IXldZgrW+QJKrVOCJzs4x6ktLhEAs+8Ivy/f9dDB1D5tDiQa9EJn+
	LL9JX0yBce2d9WPDbBqZ2Snfj9YJPhl5ZzJDxiDanHrIw+OnhxsUTwFuusvPw0E/17LXYpWOmzU
	lWU79dg2j3TC1Ag2m56CEKyLgY2/ThO7iX3PaP3kEOat1CA08MDsyibXJSe988WS4k7c4DMYeSS
	+VsxhEWcWu3Jg2812Rd1M6s7GV6gEfrwlopNY9/ST47UkkDAM9ateoBOe7XBZ447PMg0YW4HNbf
	O9V1YHnudhoEBXWoWypemynH4PdSc=
X-Received: by 2002:a05:7300:4349:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38b278aff55mr25353979eec.12.1798415495897;
        Sun, 27 Dec 2026 15:51:35 -0800 (PST)
Received: from cachyos-muri (pc-31-49-86-200.cm.vtr.net. [200.86.49.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm78092779c88.7.2026.12.27.15.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:51:35 -0800 (PST)
From: =?UTF-8?q?Mart=C3=ADn=20Murillo=20Henr=C3=ADquez?= <martin.murilloh07@gmail.com>
To: rafael@kernel.org
Cc: josh@joshuagrisham.com,
	lenb@kernel.org,
	linux-acpi@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ACPI: EC: Skip the clear-on-resume quirk on Samsung Galaxy Book
Date: Sun, 27 Dec 2026 20:50:02 -0300
Message-ID: <20261227235002.8396-1-martin.murilloh07@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
References: <CAJZ5v0gHuStZ8+rWVGNDEzFBf77Xa_g0P-LvmOU+efgTC+KJkw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ec_clear_on_resume quirk was added for old Samsung notebooks whose
EC stops reporting events when too many of them accumulate during sleep.
It matches on DMI_SYS_VENDOR only, so it also applies to the much newer
Galaxy Book laptops, where it causes two problems.

First, acpi_ec_clear() sends QR_EC on every resume, but the EC in these
machines does not respond to it when no event is pending. Every resume
is delayed by five 500 ms timeouts:

  ACPI: EC: controller reset, restart transaction (5 times)
  ACPI: EC: Command(QR_EC) stopped
  ACPI: EC: 0 stale EC events cleared
  PM: resume of devices complete after 2511.998 msecs

Second, it changes ec_event_clearing to "status". On a Galaxy Book2
(NP750XED), a key press or opening the lid then wakes up the system from
suspend only after 11 to 45 seconds, or not at all, in which case a
forced power-off is needed. With the default "query" timing, a key press
wakes it up immediately.

The quirk cannot simply be removed, because the old models still need it.
See commit b6a3e1475b02 ("Revert "ACPI / EC: Remove old CLEAR_ON_RESUME
quirk"").

Add an entry matching "Galaxy Book" in DMI_PRODUCT_FAMILY before the
generic Samsung one, with a callback that returns a nonzero value, so
that dmi_check_system() stops there and the quirk is not applied. This
also skips the drain at boot on these machines.

Tested on a Galaxy Book2 (NP750XED). It woke up immediately in 11 out of
11 s2idle cycles, using both the keyboard and the lid, including on
battery with the low-power platform profile. Resume of devices now takes
about 153 ms. Brightness keys and AC adapter events keep working.

The problem was analyzed and this patch was written with the help of an
AI assistant (Claude). The tests were run by me on real hardware.

Fixes: b6a3e1475b02 ("Revert "ACPI / EC: Remove old CLEAR_ON_RESUME quirk"")
Closes: https://lore.kernel.org/linux-acpi/CA+Qax5=+tC_Us4sZ=QiKxVzYmYZ-W1+Sm8Abnderck4LNcnudQ@mail.gmail.com/
Link: https://github.com/joshuagrisham/samsung-galaxybook-extras/issues/104
Suggested-by: Joshua Grisham <josh@joshuagrisham.com>
Cc: stable@vger.kernel.org
Signed-off-by: Martín Murillo Henríquez <martin.murilloh07@gmail.com>
---
 drivers/acpi/ec.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/acpi/ec.c b/drivers/acpi/ec.c
index f5e23e994..2b34c0777 100644
--- a/drivers/acpi/ec.c
+++ b/drivers/acpi/ec.c
@@ -1929,6 +1929,18 @@ static int ec_clear_on_resume(const struct dmi_system_id *id)
 	return 0;
 }
 
+/*
+ * The EC in Samsung Galaxy Book laptops does not respond to QR_EC when no event
+ * is pending, so polling it on resume only adds a delay, and wakeup events may
+ * be delayed or lost with the "status" event clearing timing. Return a nonzero
+ * value to stop the DMI table walk before the generic Samsung entry is reached.
+ */
+static int ec_skip_clear_on_resume(const struct dmi_system_id *id)
+{
+	pr_debug("Detected system not needing EC poll on resume.\n");
+	return 1;
+}
+
 /*
  * Some ECDTs contain wrong register addresses.
  * MSI MS-171F
@@ -2040,6 +2052,17 @@ static const struct dmi_system_id ec_dmi_table[] __initconst = {
 			DMI_MATCH(DMI_PRODUCT_NAME, "82C5"),
 		},
 	},
+	{
+		/*
+		 * Samsung Galaxy Book laptops, must come before the generic
+		 * Samsung entry below
+		 */
+		.callback = ec_skip_clear_on_resume,
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "SAMSUNG ELECTRONICS CO., LTD."),
+			DMI_MATCH(DMI_PRODUCT_FAMILY, "Galaxy Book"),
+		},
+	},
 	{
 		/*
 		 * Samsung hardware

base-commit: 7161004595a766697526af856704f9cebad77ff6
-- 
2.98.0

