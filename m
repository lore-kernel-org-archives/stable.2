Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797046435;
	b=sBsIcTzWPUFMQFnQ39z8RmlNmsTzuqAfRMvkVTcgCtLLPheBGEaDHan8+bClyayJ9Qu7
	 Qw7oypW/IN8nUaPWSI+TQVSxntt2bQe+Ly5iO2ei1vFmcMwH7zwtmtkLbmlC9WsBfgdOc
	 cQbGLQcAfBgaYQv7+HFn9+TQpMrck0Kulw39ELv6a9jdaAUfyW/tUKruIMt6/iUOlYe1p
	 DLRA6QijR3UejPB0tQKTJiU2JxRF46z9EKHMewiJc3SuU5rhbT+EgPutlO6dPkLpzzD2Z
	 rK1FWNqhxT1++rZYO+afEYW8yjyjGAqW9wiI1A19rbg6hLIIggpW0f4/bm+0uQU+6cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797046435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
	b=A3CmhDzSi05OhzsfbjjzhTd6/TkGsCya/C2nZnxdLGZneW3r44nF83dqJeMnq3TrKmJS
	 qIc7MphSeCft8tz9y8sxjkKVweD34YnpwyerBwq4p+/31BMseF5X/XLFCN3JyLQNitDK4
	 dWSCckVeS29WYK9y8cgbqZ7hNAWLYzRl2gaA1UPlDxhIUBNnhHfA4z1cXT6oqb0jZIGxW
	 ah12zY5BI4+gNya5NJeugTiERYwL/kkqu5FG9+IqXK9+j2L6S9hS9H8u+2tpd/S2vTA53
	 1QSEppGQP8SZXq3+Ka3wdbHcPmXLTA6BQi5hE/JrdC1V1IjwyJqD8wqeGxr9rCW1dig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9iwi3d3;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD60606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 03:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD60606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T9iwi3d3
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so975742a91.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797046434; x=1797651234; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=T9iwi3d3TmbzID9hV+dDm+7SamHgOMMjyM1ZhBFZC8hc4ImwfpC2NVhDB/Ls+m9vO9
         cpMXaTFAszjZQhPReJirWLTdirVGtZ7gpMfNKt4knFP+EyMghnwlIpaGXKbMITiKb2ZN
         /TK4uXCbPIBvxqz2XRjAfWZwXQmd8w/81Kq7NO5IHJUYoAWkmYc1dJ+hCchCA1HDNnWw
         QXELCuP4tQCr5dp+e9W/hn0xB+OeGyLk5/W85PFBgZCDHY5rkpjaf3BWRErMFqFmQi9e
         mlfsbGdmvUP0SbvYsU3H7StttkMJe3mCN5Dy70gck3v45Ih1FX9xwjH9Ql7qVLg/V2eZ
         jIXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797046434; x=1797651234;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5W+EnDrumCoWwzdwBqmKnz/sOWiNPYE5lN8uCkkB6r8=;
        b=riU3By6+An9tJbnGNiBBh1UGNgOTa4PZZSan9SjEE8S7r0QOWNN6i9Jnxm32rjd8Eq
         pUUsPiYXZIEYO+syCxb6uxBJMXwebfUsHa6mv5RGaewB9vkleb8owsFZRB08qWJcpasw
         4k5kIEFzjE6C+L8Btw28TWKNhAwi4GmUfN1q8QvwMQqYvOu/rdSOpvVE2j2JZfCjE07E
         wGRorGvcXhDAYYYsg2vB2kfDH5oN4Ld9FfmCMqCMZVm4VkgsziY11Zxav/rK04dRf4be
         jKGdGnjApj8TX61YJwF4X9dHeN7z8kEvjJL0GgIvbxjFvkhOXitgXgJ4z+rnOv/jXGTN
         FEaw==
X-Forwarded-Encrypted: i=1; AL+hErFqR/JCUuwh9KB3jNfxQStAzu68fG3Z6wSnFP0Fas4lOJbrLGyJUV4zzqbfh1NPaf/TVuepFE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHnxyfYiQGLTLCbngPrpN2d+Pwrmm/XtNS3PITalIhmeTIqT6db
	TbJhtNQRrXARCCcq68xu3DJZEbsGZO8vMY9WIkhRA66OG8yFzhRNpYuv
X-Gm-Gg: AZFdTZdjzNhKfcvlv52BOH2xplgfHAWUZ49xJmiIHpLSK9VNjnS1BefptFt/cOQILFa
	aggcUp5MK3juCt7CnE89TTz4thLfG0EVhaAnymUHcwooOnEE83k8ZERWiN7IagQl8QbyeytvS0x
	QnBVIJTZWv5NfJTSMK3RmCig/+8sUjSe3ptr9p/EJeXvM2tesR27qrMzEPufRkkwhkq/jaaX6sy
	qFaJ4X/pcO5mhC76ix9q6+s/REiMZtfSr6CEzms2QPYx8Taxkf7Syz6mzp92F/F3x2yWNM9S2q8
	NFubAw9sPtjTfUtfa5Na+QoZ5hGTJZ/xw6aDKZDkaeqbDd2m1o4bml95GApmZyzwQHQBZBNb5Is
	xVXqsUxQmG6YrBeVXyZ6uExSflbJEmC/iWyu9yQrzaX6lsC44NebU7qMuM1deL309YkVgBOdo3z
	gYbNr267UKkMb5vd5A5uh9+fnBXN2vXiYlL3u1VCIGZ/mjN7lfQ8hswHNAm6N4KzakOvFnsSXTZ
	ATnkhXIRekvEYEphvvtO+rz7CaNz1pDcD6vHgU7NF1gyVOGYVIFml3nXEFa+aQQrayIXsIQPQIl
	5y3t1mjXEGzM8Wlpv1lBGBQAW81vMbJZm3Rd6MkgjaBZXvxqpltHGRzk+YbUUgU7FR8nOKBFupV
	s7t1iexzryh1PCURv4AyDlHCom4O+Ho4tvI/WpugRJQPW0eZqe6gRThOLFYZ0PMCafZ2E8MzzIO
	TgFtvb+9d9Ains5W/+uyt7LSNRynEUVWDif9i0NX5hpHoRa+mIPyMvivsmUFo=
X-Received: by 2002:a17:90b:2d07:b0:3b1:2237:3c93 with SMTP id 98e67ed59e1d1-3b8e0625ed5mr502504a91.18.1797046434204;
        Fri, 11 Dec 2026 19:33:54 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d99247bsm29707945ad.40.2026.12.11.19.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 19:33:53 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Timur Tabi <timur@freescale.com>,
	Kumar Gala <galak@kernel.crashing.org>
Cc: Wim Van Sebroeck <wim@iguana.be>,
	linux-watchdog@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] watchdog: booke_wdt: do not reset 4xx boards when stopping the watchdog
Date: Fri, 11 Dec 2026 19:33:41 -0800
Message-ID: <20261212033346.1029423-2-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212033346.1029423-1-rosenp@gmail.com>
References: <20261212033346.1029423-1-rosenp@gmail.com>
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

TCR[WRC] cannot be cleared once it is set, so booke_wdt_stop() "disables"
the watchdog by setting its period to 0. On e500 that selects the most
significant time base bit, which practically never toggles. On 4xx, WP 0
is the shortest period, 2^21 time base clocks, 2.6 ms on an 800 MHz
APM82181. Stopping the watchdog therefore resets the board right away.

On a Meraki MX60 (APM82181), a magic close from userspace

  ubus call system watchdog '{"magicclose": true, "stop": true}'

resets the board at once, and TSR[WRS] reports a chip reset forced by the
watchdog after the reboot.

The 4xx watchdog cannot be stopped once it is started. Leave it running
and set WDOG_HW_RUNNING, so the watchdog core keeps pinging it. Ping it
before that, as the core's first ping comes half a heartbeat after the
stop, however long ago the last ping was.

Fixes: fbdd7144cead ("powerpc/watchdog: Allow the Book-E driver to be compiled as a module")
Cc: stable@vger.kernel.org
Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 drivers/watchdog/booke_wdt.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/watchdog/booke_wdt.c b/drivers/watchdog/booke_wdt.c
index 1224d1737e87..e47427f35f67 100644
--- a/drivers/watchdog/booke_wdt.c
+++ b/drivers/watchdog/booke_wdt.c
@@ -154,8 +154,9 @@ static void __booke_wdt_enable(void *data)
  *
  * This function is called on each CPU.  It disables the watchdog on that CPU.
  *
- * TCR[WRC] cannot be changed once it has been set to non-zero, but we can
- * effectively disable the watchdog by setting its period to the maximum value.
+ * TCR[WRC] cannot be changed once it has been set to non-zero, but on e500
+ * we can effectively disable the watchdog by setting its period to the
+ * maximum value, which is period 0.
  */
 static void __booke_wdt_disable(void *data)
 {
@@ -180,6 +181,19 @@ static int booke_wdt_start(struct watchdog_device *wdog)
 
 static int booke_wdt_stop(struct watchdog_device *wdog)
 {
+	/*
+	 * On 4xx, period 0 is the shortest period (2^21 time base clocks), so
+	 * the disable sequence resets the board within milliseconds. The
+	 * watchdog cannot be stopped there once TCR[WRC] is set: keep it
+	 * running and let the watchdog core ping it. Ping it now, as the
+	 * core's first ping only comes half a heartbeat later.
+	 */
+	if (!IS_ENABLED(CONFIG_PPC_E500)) {
+		booke_wdt_ping(wdog);
+		set_bit(WDOG_HW_RUNNING, &wdog->status);
+		return 0;
+	}
+
 	on_each_cpu(__booke_wdt_disable, NULL, 0);
 	pr_debug("watchdog disabled\n");
 
-- 
2.56.1

