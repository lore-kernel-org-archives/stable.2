Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798025088;
	b=HE9vP8BSpEs4ZdIWO84n8cAGyC+V2PHf9/JPScUwGdN1otgB74wWQf+hksWgfuKpURhr
	 dum3MevGKTn/ovOSDOupqDP94v3Qp15DNDsiJ4m624Hb+ThTStH0T1iMO8/eqZTRbIAmu
	 B0nGOTnIZ9687+6Y1TElAD0qN/01LdO6Yvgt0duroeyK9UEf0a8zUj4395CCugN8TrOfh
	 BifrwCCmDFVjzrfhpYYpgSot1tLOenGRpMh9QGI7OLOKEYvx/GW8rMKlQRduMrNES/ADf
	 yJIlHj+vNtBck3CYn4JUvyx3Xp/XNAtlU46OFtZ2jPUTTICQzs7Fk1evMNkGLN9dd0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798025088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
	b=wDMR9ldMXGeD4FzWaJlQjbvCAXsjO+0/51eNYlmiuEVarHOqXXzymIwhbumG1xPkHNwK
	 CstyVdgwv+J3WKZgcJ8V4S5P4NsGgD/S7cviLsCbux+iXFeBYlAnftBMfTUzSDWRv3tcH
	 N5dLUSlOboAjUpX2muwhp8BLdMS8+hdFMWScHg3S0s3cIxppDlzpn0I31QQ+eIDhx3xhE
	 NyaTtYfSTZjf5Ft+RieVHeh+Bgj36s8yXxJtIYhrMyrvThtt2Hnq5yeKyKaX8157CrkL4
	 QKwd3szrDDAqEiYDEw65K+D520qih94NkLPBPzCnqxXQHb8mWaoJTP75m/ItMempzcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzzzv4yn;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3022F606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 11:24:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3022F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uzzzv4yn
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c521de65d01so262507766b.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:24:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798025086; x=1798629886; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
        b=uzzzv4ynAHRmmy1IYrcggdnvBozccHFQ9QXiHDbL8qOLiPAHnOVc1Xau70M2yRGyO6
         /Nn8WKEQDFNqoZiRKIr/J4oZeSIxEQECCOW0T4oOvdD+wQmo3/B3r3lxFAqMMRN2Je6o
         MhOqkIn4srWHDrKTv42jgaRvQmkXCvo1gjAFGHL1BaaZIbd0WQ/qTlL1YrdwmcDfDKMN
         ufF7ufx/3z512jI2f5p+7dRNCvr6m4Asj5+pxAs6PlLx1f997y3gGuSiI9OOeg9q74qn
         kEuw3Y1AiePgIbkilbNjL+thf6EdE1BeIyFLRjyaSoqhEPkI0fmBHr7L3G77dRNrIRAG
         z39A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798025086; x=1798629886;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XkkxzbuC1GHJlIov2M/o6f7wA0yZFVBpjFW6OAYgkPE=;
        b=VmJj9pbgQIi1FjrTwxyBaCQ44VAw4touxJqQXeehl3GvbA9PXj+QGZkV0LiQ/WYSQ5
         X+K8RHliZfh7oN79+nlp0gjuAPnKD6Xe9R2F4slEjtp6kTnLaEsFX+gXaE7UCwetc3n7
         YH2Sv5yDoNSDrc0PtU29VQxvd1sART6AA0MyfvUia8c+BUArsi0WpPaK2mXXGZwXcDhw
         fcV0aGcqQRXuRg9dQdVozSq5Uv411IrpcCnLvfnU5nzElz0j+wXtQEoHINUGekLhDChq
         P637GtHnugnXrawZtwfd5i0G6qe2Yp+MQJQT87gwWjtYSI+jPpxvhuQHdLnAA4O8/DDc
         1VGQ==
X-Forwarded-Encrypted: i=1; AL+hErF9kOtXYEf/cTfBxSLJk8B61TurhjtqGffVXAdvlmzaaFY1jEePsYd3crOdBW0tZ6DfD5G3e1Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uEyOPj/OBoQd8YMC4ONxVSura8os3Y85DaAsNumo7gWfbKinbDZ
	YJgknaZkGflO9A9dZQgFG6qVVss/OYVWuiHtBn6teeWSFDBWBU3Lc8De
X-Gm-Gg: AZFdTZeMKNZ4flotJCUD5Z5TaD/FoHjYIlonABDctyzZtnFlLMhTOUpW3fzC0bUIgO6
	xdF+TI9eNpJen1KA2ZoN86RKzoPK+kyWiZ0zX8v8dZ+HhUeEOOFtbykIhJ2lYtcUgfqQWDo5JSF
	Hp/OjeVF3RJ6v80pxQ40cfkkOu5UQTEuvDoN1vIx3uoWeWlOW2rUfMG7H9hqfCQd8f8gdp4NIYI
	cg+3GfWoqB1sQaGLVjZ/nM6oPijQN+FcjWP1Y98pw7ks/tiEd2Xtu/tLqJrCPymB5URoI6eIx3X
	B30gbpCZlOWifIEPvoA1A9rb2kuUiPaxv/+GaU6G7pH3mS6MgXWEnqw5lNSfhndS+bDABaKhf3T
	0cLo45cfq6QYPhq1vZq5In3yJe9jGUPkVBepTLzLFsNH0f6hX07QdtKcbddmLVdYMN4O+gxUMQ0
	ZyEFyCjuPd3i88u8pErDwyxF3w2wNBa5BzJwZ1TKoMMxtxj61R/+Rdk3vvKXgFM9jZ3cKr9IZ8o
	aXrqQOKKYcJIahOQv7zspLNPiLZbmqmgPSEdsBth82eVqnTnbYquSwEJxX2gBmWOOHWltCcLaUu
	CmlxSJmatHa0IodtZgkou3epcIlY7eqEDe9KqbedRSb0pX9OJfh8FuxxIibJkc4Yxsik1VsrDMn
	9ky4+XkOaIS134Ym4UJZcjhqM5eFddOB956v/7yiziDA=
X-Received: by 2002:a17:907:3e23:b0:c59:91cc:a651 with SMTP id a640c23a62f3a-c59ea948a99mr349524466b.40.1798025085386;
        Wed, 23 Dec 2026 03:24:45 -0800 (PST)
Received: from MacBookPro ([193.69.138.50])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a7739e0sm323733666b.86.2026.12.23.03.24.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 03:24:44 -0800 (PST)
From: Vegard Hagen <veghag@gmail.com>
To: linux@roeck-us.net,
	jdelvare@suse.com
Cc: linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	yahoo@perenite.com,
	jerome.tollet@gmail.com,
	brian@bmak.me,
	Vegard Hagen <vegard@stonegarden.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] hwmon: (it87) Lock the device while checking the sensor type
Date: Wed, 23 Dec 2026 12:24:09 +0100
Message-ID: <20261223112410.48011-1-veghag@gmail.com>
X-Mailer: git-send-email 2.54.0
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

From: Vegard Hagen <vegard@stonegarden.dev>

it87_temp_is_visible() calls get_temp_type(), which reads registers from
the chip since commit 6593eac89920 ("hwmon: (it87) Add support to detect
sensor type AMDTSI"). It does so without holding the lock and without
disabling SMBus accesses. Other attributes can already be read from user
space at that time, and the driver accesses registers through an index and
a data port. Concurrent accesses can therefore end up at the wrong
register.

Take the lock while reading the sensor type.

The fix was written and tested with the help of Claude Code, an AI coding
assistant.

Fixes: 6593eac89920 ("hwmon: (it87) Add support to detect sensor type AMDTSI")
Cc: stable@vger.kernel.org
Signed-off-by: Vegard Hagen <vegard@stonegarden.dev>
---

v2: New patch. Sashiko pointed out that it87_temp_is_visible() reads from
    the wrong bank without it.

"[PATCH v2 2/9] hwmon: (it87) Read temperature sensor types in probe" by
Brian Mak fixes the same problem in a different way. If that goes in first,
this patch can be dropped. This one is included so that the series works on
its own and can be backported.

My ODROID-H5 does not show any tempX_type attributes, with or without this
patch, because all sensor types are disabled there (register 0x51 is 0x00).
I could therefore only test that nothing else breaks.

 drivers/hwmon/it87.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index d0bfc8e..822d59a 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -2544,6 +2544,7 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 	struct it87_data *data = dev_get_drvdata(dev);
 	int i = index / 7;	/* temperature index */
 	int a = index % 7;	/* attribute index */
+	int type;
 
 	if (index >= 21) {
 		i = index - 21 + 3;
@@ -2554,9 +2555,12 @@ static umode_t it87_temp_is_visible(struct kobject *kobj,
 		return 0;
 
 	if (a == 3) {
-		if (get_temp_type(data, i) == 0)
+		if (it87_lock(data))
 			return 0;
-		return attr->mode;
+		type = get_temp_type(data, i);
+		it87_unlock(data);
+
+		return type ? attr->mode : 0;
 	}
 
 	if (a == 5 && !has_temp_offset(data))
base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.54.0 (Apple Git-157)

