Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796963086;
	b=xy4V7sZJeH6QO7T0AwzFb/0GKjgUEq6utI0/XuKAOlxBq9sylDc5xaSut2IqYXTiHYD0
	 JZ/RKqGkQV0hRmd/nTWJzODyOtEol+CWtzue+tHdFyFPGn/gjXCCbXqsS/TgDuLAWdryS
	 uof7MQd1Q0D/3ZvPHV5WdoHSSk71SmFd/jFQjCIccDW7n9bigYRtHHCLY4Y7ICXq44Yjk
	 ZzIOmAeeHmnJjx72BCxxxWjOmA9vDoZLF4s029NIdYlAX9VTnF2UlMHIDwuJnv+jiIk4s
	 2qxfARO4Lqn+RLiAJeeKXhe21JcVVIuYyYqxvYDGvL3kX7UkEgejqNfTgiQg+Oy8gng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796963086;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TM70KEjzMzgnzy2Ra2xhCS8eikTSpxbe3vvysw4g7tk=;
	b=tGg5F8kNFj0SKsWFFJ+z4tpDhXexqeZGKxxOp4GJGXMovaDi33SCJEB5LwyPxwCpl+Vg
	 a1C7d6KAR1Yk83PKrE5FTYtNUXRF9DzvOnRQoePqyIcSZgMQGhyFo7CbvTLSXyMTdBnG0
	 tdA27HQuz/g6eg/n4YHAPVFe3FR7Ed0dzcxkORtLOy3EY0pacn5OqWhdAj3i4ipY3dmE+
	 VjYBWOhOOCxM/lwgwJwUY8C+tll8iC6g+P+uSFdoNJlW0LIK0J4ApotvZtvUOMkEHYpju
	 t6qZk+nT0lRQwqqtlHta/qzinOaXcjDImF+SqzfspzOy4voI3LRMUjVup+vqMIEtcxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vb7Wn+sw;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D842606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:24:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D842606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vb7Wn+sw
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso171663c88.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 20:24:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796963085; x=1797567885; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TM70KEjzMzgnzy2Ra2xhCS8eikTSpxbe3vvysw4g7tk=;
        b=vb7Wn+swcMWNkwPWJNgSWmPNjoOYJnkqEQc+fS2HrFEGwXnu4yE/lHKZLQ3gAotW5T
         xM43Zt6lrn6x61LNR75iaGGgQq0jBZnj4eypp/yk7zgUBRQnzyMFo375hsWjYmBrNK75
         ASrQsUuEiatAw5TzSnqdpZ8DfUWGYiiQ+xQffJrBvXq0rgp6s1PE/zWQ4SvCeksG9IMf
         X86puWiOAyAFwbcHo4x2R0M7gGFf1PvIDVCsz/eMZcFApZfd1JkGb1wRCuepfXuwVKv9
         DZdex2hf26gatKawdlFNGC+bhcw+giSuYKKgTmL21Vapjb0FWsH5wo3meJtnquYKNMeo
         H9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796963085; x=1797567885;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TM70KEjzMzgnzy2Ra2xhCS8eikTSpxbe3vvysw4g7tk=;
        b=kDwOZ5p1AfN6KMvfmZ/fWJ52t00x6Vzg7m5EgzCS5Ny4cjABi8Kcuxy3qWi0rIc3jq
         TN4wE9Ja3e42mhzVXVn1JKChM2eSWNt843yfeSChHTICp69ZsiZexMX5C6AUJEmgDHVf
         moQBeJP7d0g54mPDLG3Azt5//CLIpf5rskoK1zKiamScrIO7fJwgcCtfV4w7m1lQDE2N
         tR9ywN4J0mOoRjvRV5VVEV5I1kqjHuFQ66oQEEq4K1phTfuFyNsh2/bCCGuqG8F5Kw7y
         AnMBRGay+txNLMeYFeDBlby5yBPzUqW3k+pmXtsTz54iaiu56/5pHA/+m/BQKwpLU0df
         vuKg==
X-Forwarded-Encrypted: i=1; AL+hErH5KlsMgBiZ17rqD9+ehQyecLFtJtbyMB6EucrwUuLKoX+hyCUUm5TfUHFtlwO3GT8iAvrDn3c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZfbmgLiDvlBE3bcbkmF7huHpG6txNiOl5Utx3Yt9mjbpBuz9v
	h+xu0kPP1s13zENLo/tbdwGmDRLMK/E2amrftszgmoPNB/bv25361N2I
X-Gm-Gg: AZFdTZcSJM35toFjkppUeDZDtOu+6cddIxIN2xFbrWYzhCPAORTOKJUM7DqFiPr474V
	OkjfLCyGs9FvkFYTH9jwHOXj3voQksErnGu5oFNGs3v87hiy8nT/I6rRMykg6vTM3d7l2dym1PL
	UQ9vauloxHKOBnOjaUkZfxMK5mN2cpSDoPi3/VwjkdTh5VB42k4pDeD91WLIak0h2RYS5cG2Q3s
	oNAdsIl8EY3uqEMswaQ3Ns611KUTgeoGMaqHFhO6p3O1KGiFxh2agPWCrMQjCSTVsa/cB+oRcYe
	MQdKNV1CriDmM06CeQjObAH+de8g6qI5F2ITXvFiVeuWQRvhBgsxnqgVsskAy8q5qLZ6wppze9x
	Bdf+3oGslp5J1C7+NHxI5KhhZKfNTsBG+tHTO4mzJw6gzcyhpJthj4FwRRYX4cUHegMwhh+QvMO
	a95NNHK/WxV1UoJv2V6PP075rN8JnjZaUEm31XuKKGX5S+ZFjb+43DJ7kgBneWZ1vtknMly3epX
	Wd3tfyyYGiTMqHK/tdFXwWA2g/QtdAh13eZ6kUUmuapyjsN8eMpAy5c2ICL6egMUb9lBVVx0AsP
	hNnaStnp++SkoNfTQr6ExmAa3FwhvW8B/9x+ZPJoa0E/8vR5f3snUC8nCjgaKywgB6W8GZOeImP
	2bbBIkUqWWbrhcrraGtrHnMO/JqY5ielTRY8tFdLxOb55rrGDIYv2+ec9k4UhwqyfSjV8OfHSIB
	CcFAh0VfN+UXO3qwHbxBblxy7JRPSFhOOFSKCB5wyK5OyOVx4K9H023MPqaUU=
X-Received: by 2002:a05:701a:cc06:20b0:1b3:be0d:696c with SMTP id a92af1059eb24-1b618d8ae03mr380633c88.1.1796963085098;
        Thu, 10 Dec 2026 20:24:45 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b618c3c391sm1370765c88.14.2026.12.10.20.24.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:24:44 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Jean Delvare <jdelvare@suse.com>,
	Guenter Roeck <linux@roeck-us.net>
Cc: linux-hwmon@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] hwmon: (it87) Fix the pwm4 to pwm6 automatic fan control attributes
Date: Thu, 10 Dec 2026 20:24:31 -0800
Message-ID: <20261211042431.787217-3-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211042431.787217-1-rosenp@gmail.com>
References: <20261211042431.787217-1-rosenp@gmail.com>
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

The automatic fan control attributes of pwm4 to pwm6 have two bugs:

- The auto_point1_temp_hyst and auto_point{1,2,3}_temp attributes all
  pass channel index 2, so they read and write the trip points of pwm3
  instead of their own. Writing pwm4_auto_point2_temp changes the fan
  curve of pwm3, and the pwm4 to pwm6 curves can't be read or changed.

- pwm4 to pwm6 have no auto_point4_temp attribute, but
  it87_auto_pwm_is_visible() maps their attributes as if they had one.
  pwmN_auto_start ends up on the auto_point4_temp slot, which is hidden
  on chips with the newer automatic fan control, so pwm4_auto_start to
  pwm6_auto_start never show up there.

Use the right channel index, and skip the missing auto_point4_temp
slot when mapping the pwm4 to pwm6 attributes.

Fixes: 2cbb9c370fe3 ("hwmon: (it87) Support automatic pwm control on newer chips")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/hwmon/it87.c | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/drivers/hwmon/it87.c b/drivers/hwmon/it87.c
index a692b612d673..d0bfc8e3fa08 100644
--- a/drivers/hwmon/it87.c
+++ b/drivers/hwmon/it87.c
@@ -2203,13 +2203,13 @@ static SENSOR_DEVICE_ATTR(pwm4_freq, S_IRUGO, show_pwm_freq, NULL, 3);
 static SENSOR_DEVICE_ATTR(pwm4_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 3);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 3, 1);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 3, 0);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 3, 2);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 3, 3);
 static SENSOR_DEVICE_ATTR_2(pwm4_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 3, 0);
 static SENSOR_DEVICE_ATTR(pwm4_auto_slope, S_IRUGO | S_IWUSR,
@@ -2222,13 +2222,13 @@ static SENSOR_DEVICE_ATTR(pwm5_freq, S_IRUGO, show_pwm_freq, NULL, 4);
 static SENSOR_DEVICE_ATTR(pwm5_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 4);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 4, 1);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 4, 0);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 4, 2);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 4, 3);
 static SENSOR_DEVICE_ATTR_2(pwm5_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 4, 0);
 static SENSOR_DEVICE_ATTR(pwm5_auto_slope, S_IRUGO | S_IWUSR,
@@ -2241,13 +2241,13 @@ static SENSOR_DEVICE_ATTR(pwm6_freq, S_IRUGO, show_pwm_freq, NULL, 5);
 static SENSOR_DEVICE_ATTR(pwm6_auto_channels_temp, S_IRUGO,
 			  show_pwm_temp_map, set_pwm_temp_map, 5);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point1_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 1);
+			    show_auto_temp, set_auto_temp, 5, 1);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point1_temp_hyst, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 0);
+			    show_auto_temp, set_auto_temp, 5, 0);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point2_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 2);
+			    show_auto_temp, set_auto_temp, 5, 2);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_point3_temp, S_IRUGO | S_IWUSR,
-			    show_auto_temp, set_auto_temp, 2, 3);
+			    show_auto_temp, set_auto_temp, 5, 3);
 static SENSOR_DEVICE_ATTR_2(pwm6_auto_start, S_IRUGO | S_IWUSR,
 			    show_auto_pwm, set_auto_pwm, 5, 0);
 static SENSOR_DEVICE_ATTR(pwm6_auto_slope, S_IRUGO | S_IWUSR,
@@ -2779,6 +2779,9 @@ static umode_t it87_auto_pwm_is_visible(struct kobject *kobj,
 	if (index >= 33) {	/* pwm 4..6 */
 		i = (index - 33) / 6 + 3;
 		a = (index - 33) % 6 + 4;
+		/* No auto_point4_temp, so auto_start and auto_slope move up */
+		if (a >= 8)
+			a++;
 	}
 
 	if (!(data->has_pwm & BIT(i)))
-- 
2.56.1

