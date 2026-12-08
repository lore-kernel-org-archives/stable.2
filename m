Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701752;
	b=0xynBbJiXMw2yJCjLdWQNHAIwKVnxbILdnbBHX9REInOjUkT/tzKYzeyucq9saAFhP1Z
	 XdvJPt++kq8B0dph0U3F0B2lLlJ0bLplCwkK9swVvHjUALgCP++OE1xLYgljpdMQtXJI8
	 QoAkPOBEUMOVdOgAazU/zCk4tKwdz4NyhZbvefV0iwEOO5piAiNGJX8NU00kTJbROzJVv
	 cj1tMVr982qsKKpDQ2MFyDCUcZjWNUCt7xTa7HzM9D6LL4HynjyMgHbANQG7BWZgiieeS
	 urBuN5GK0tVw2snIrwv/n3TvpfBtLfLrFSZIiOFjDUEgsT/h7yUWc/96V686+28hVBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701752;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IyXmZb29jdNkHIvXLeRBSyzO7cjLXeObqolFvDnscs4=;
	b=UZnPhsZKbgMsw0lhWTiwMYwE85/mO/jlHbFw3f5/oYBvZMHeFEUImv86MOX6tc7yKMQ7
	 kvrFVBoGwdyBdz5Dmmu0cHIbyN4rYFO9oV1tWL9RD1Ng/ny4FRpKHxIUVpidd/GrrOYQw
	 pb2XxoWMHVT/IbaC3HwDKeVEHoKlE42NPHhFAqYDhWjc8BAYl30eV8MW2XV5aMxFg7ir0
	 6V3WRz8o7rhNE3kI12ldP4ykP7ySOkzJCt4i6LlwflSPfzX9UdKdkweKCYWutn849h+5X
	 ybHFuqfQLaLoFW5sT07ASa09fKGD52DVlmi5+IIboKO8vHxM8n7f+vfOh/DPbZzKypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=dCTdgQoW;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46090606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46090606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=dCTdgQoW
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so27329315e9.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 19:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796701750; x=1797306550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IyXmZb29jdNkHIvXLeRBSyzO7cjLXeObqolFvDnscs4=;
        b=dCTdgQoW/txnBthE8KqOTjAyfT3mVYJzzwU61fn2u3krb0UmuKTl7jYMx2mE9JR3We
         WK+cduH7l+Prm4dkQEKvA1ZRMBurv1B3bWtOj4YkF8AfI2Rh4edEIc246pjYXIqWchCL
         hAD2nyDOhGD7LR5x8NwTg4Pl996dY86ksIkFyGTnJUd+QJDLzFMnIDa6infWHI6YoA/Y
         vFhWG5xZ4psAW84DrescGptJ1FyGgbwjwYN3A8owGlll4V+aSIi+QvHBAc/vjAxHidZt
         YGVtRVlhk+5Cp7mvVISF6LgAjNkDlzQdiNSJCkK7IuHldGzhDGN22aSr7jQCIfscdb6Q
         isDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701750; x=1797306550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IyXmZb29jdNkHIvXLeRBSyzO7cjLXeObqolFvDnscs4=;
        b=kib+HWqPpcZZiAgDmi3EGceCQUBHD6HFyh/BZ4WG80ZjpxjwVy2q+n0CNS3jQ5VEh8
         Uj5TJE5Qs8oJtBU/3z1ATluDj+PI/CBEAPfFeT3CyrXBikm4RrVLm1WKoZd23b1y+qeh
         occCPpTSmY2ggNxh6sl7KRL+7lldIkTQIrECc5OQA4KWpjW885Qwv5eyzAsXuyi644St
         FYb58UJRpE/N8vD8aSZkvO29zXh2sSAYru0P9jR5agYnljymEzN4WDX1YSenokxXV+TF
         ch3Q8u3p0epp0yjcnls5GQPYcrmsKRx+hQI1b4r77bCB0Ays0uv1C/zFXFiQBkRuibgn
         aTSQ==
X-Forwarded-Encrypted: i=1; AL+hErEBk4g2vlWbCSxVPkjwlY7H2coOdrCyy0F006RHKH6M90HgYH/+pqSgQoND/xpnKM9VaYNcybs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aD1u1F7CLyjTfEZt9QOtdUMF8gpF0Cuqhdx8YT4FLZKFm93yL
	dTPMUuFZ8nGY1i5+lQW/k3gWrA36zqS/p1s8UR7Fg4fWqePtbsRgP1vk3/f94N4bt88=
X-Gm-Gg: AZFdTZfHVnn584grY0zJeejmjmD+puMsb5sccQcpY5tAMKqQXIh/2cpw04UwkPw6Cjs
	QxLWFYhuzvewwaPhxHVI2LkikYbWZb9YYShmkO/nS1YWBGPHpJRiOUA8uq/RAzkM+r01CKlxfqC
	xMImHGnH3ycnna8KoFVJymFpszARArxuB24F/E3xLt+LB9z0KZREt58CgQ0tN6FthCD8BWkaXeG
	RKRJO9LQIMSrz0g/vlnxeSRhMB6rL4bVpA7NDAiK2U0qXTu0G85kEKPg9IkiiZUSbzSEgo0fNrl
	H6MOmk7fjKePLXRFEUe4FuXnIgKRQnHL8cIeqlRUz5MPcXbO0eNpgHLFCYmQNwiI2heOoJ/pMdO
	ZO+NLD7T/yHJUgJNrFil9A6nEy7kf6dsN3KsJNCC7JEwURMO59dZFTM4wllfpPayu2aGqyE7/V4
	H82LVBKob+PJiMh+7Ggs7DeMj0ZXSGtfiDuK1lGq82zpejD1SAPrDs2OJKYTHcD506K1BqZdO3b
	Yzu48TjWilRcEVuFoKxrz1MdTkJqUQMmBK2f9VFH12eipYAfwqOTJ2SEu8K4OART9ufIzzbZg7J
	ywrWV6mXQjuf+Qfg3eXgKWqqTw==
X-Received: by 2002:a05:600c:c8c:b0:4bb:e7e2:ad1b with SMTP id 5b1f17b1804b1-4bbeb8bda06mr259701125e9.6.1796701750611;
        Mon, 07 Dec 2026 19:49:10 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07bf4d26sm12809955e9.1.2026.12.07.19.49.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:49:10 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
X-Google-Original-From: Andrey Misiurov <andrey.misyrov@gmail.com>
To: krzk@kernel.org
Cc: thorsten.blum@linux.dev,
	linux-kernel@vger.kernel.org,
	amisiurov@cloudlinux.com,
	stable@vger.kernel.org
Subject: [PATCH] w1: therm: restore kstrtoint() parsing in alarms_store
Date: Tue,  8 Dec 2026 04:49:05 +0100
Message-ID: <20261208034905.894692-1-andrey.misyrov@gmail.com>
X-Mailer: git-send-email 2.43.7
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

Commit 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in
alarms_store") fixed the overflow by dropping the strcpy() copy, but
it also replaced kstrtoint() with simple_strtoll() on the sysfs
buffer. That changed which input is accepted:

- a leading '+' is rejected: "+25 30" and "25 +30" no longer work;
- a bare '-' is taken as 0: "25 -" sets the alarms to "0 25";
- junk after the second value is ignored: "25 30abc" sets "25 30";
- a huge value wraps: "18446744073709551615 30" sets "-1 30".

alarms_store() returns the full count on a parse error, so the write
reports success and only the kernel log shows that nothing changed:

  # cd /sys/bus/w1/devices/28-665544332211
  # echo "10 20" > alarms
  # echo "+25 30" > alarms
  # cat alarms
  10 20
  w1_slave_driver 28-665544332211: alarms_store: error parsing args -22

Copy the buffer with kmemdup_nul(), which leaves room for the NUL
terminator, and parse it with strsep() and kstrtoint() as before.

Fixes: 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in alarms_store")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found while reviewing a backport of 761fcf46a1bd.

Tested on 6.12 with a small 1-Wire bus master module that emulates
a DS18B20. Before the patch "+25 30" fails with -EINVAL and
"25 30abc" is accepted as "25 30". After it "+25 30" sets "25 30",
"25 30abc" fails with -EINVAL, and "25 30" and "-55 125" work as
before.

 drivers/w1/slaves/w1_therm.c | 25 +++++++++----------------
 1 file changed, 9 insertions(+), 16 deletions(-)

diff --git a/drivers/w1/slaves/w1_therm.c b/drivers/w1/slaves/w1_therm.c
index d8751b29f420..e2e6cbf3fca1 100644
--- a/drivers/w1/slaves/w1_therm.c
+++ b/drivers/w1/slaves/w1_therm.c
@@ -1852,17 +1852,15 @@ static ssize_t alarms_store(struct device *device,
 	struct w1_slave *sl = dev_to_w1_slave(device);
 	struct therm_info info;
 	u8 new_config_register[3];	/* array of data to be written */
-	long long temp;
-	int ret = 0;
+	int temp, ret;
 	s8 tl, th;	/* 1 byte per value + temp ring order */
-	const char *p = buf;
-	char *endp;
-
-	temp = simple_strtoll(p, &endp, 10);
-	if (p == endp || *endp != ' ')
-		ret = -EINVAL;
-	else if (temp < INT_MIN || temp > INT_MAX)
-		ret = -ERANGE;
+	char *args __free(kfree) = kmemdup_nul(buf, size, GFP_KERNEL);
+	char *p = args;
+
+	if (!args)
+		return -ENOMEM;
+
+	ret = kstrtoint(strsep(&p, " "), 10, &temp);
 	if (ret) {
 		dev_info(device,
 			"%s: error parsing args %d\n", __func__, ret);
@@ -1871,12 +1869,7 @@ static ssize_t alarms_store(struct device *device,
 
 	tl = int_to_short(temp);
 
-	p = endp + 1;
-	temp = simple_strtoll(p, &endp, 10);
-	if (p == endp)
-		ret = -EINVAL;
-	else if (temp < INT_MIN || temp > INT_MAX)
-		ret = -ERANGE;
+	ret = p ? kstrtoint(strsep(&p, " "), 10, &temp) : -EINVAL;
 	if (ret) {
 		dev_info(device,
 			"%s: error parsing args %d\n", __func__, ret);
-- 
2.43.7

