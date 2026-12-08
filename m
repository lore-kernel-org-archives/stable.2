Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796700982;
	b=xsyt+EF1O6DwlsVz+qpOyOfam+X0PJrucaaLn3lYp5viMF2O9v++eFZil4XdE/hb+V6u
	 W9xAaOraV4ohG+p3zZZBzwDOHd+CqK7TjvP86f4OHqxbk6L3x0HN5Lr4TcV2hpWVtFkJX
	 tayGTrV34IWgnksf6AvC8PDZxlhdiUObLYhZngsbCgNGr1mm2fNo+p4SrFLD1C0GKb1lI
	 HhppFrwMl4/8BGImHGI5qAUOoNSyxegFwDJXm++5zFf8NtZplbBtXzihoNLyninc3bQea
	 VKIrB7dVhslAzSADzeqT4j/ezMlVsRGqLXyCIl5S/EuxUieXlDW+MWusXFwKc1J230w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796700982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
	b=T8flYKkPf3uXN4Hga5XaT63yzNelAvRwyGIXN2RCa230UI4+l3VMabjqNBM34W9cTpsr
	 jC16Lv0PJ0/NGS1Et5sUi1B1GI1gWlEgk51vleSAZSSkf1heZGRYOBCFzXDYUtILfTtll
	 1ihB4K0wUQZaaHxplYpQ8LAI6a564w3UQZuhI1KV5vCpxc4N5K+cLPPO9yKA3GN9rFdhi
	 KmhsLYpnuPFMnuhgM5xf+vYxBIOUT/4YUwKQ8jKk25v3BOIhD1l1v6FNfy3t2MlHuFvlT
	 znPT+1Y7C32abdjruOTXj/Syw0JXVncfTNfVvIXH+bcMW4SYp62iu0lvsC1wHLq6FJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMJ651pU;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734A4606A689
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 03:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734A4606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMJ651pU
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-389ac2a1c91so237629eec.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 19:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796700981; x=1797305781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
        b=aMJ651pUEY+b/6Hgm3VdcfDYQs0bdHgoboVULJDdBoSbQtHGnd7EM2kjVOrx6Tm+yN
         XzCbneR48kYOgrv4YYK+VOnfmUcE9kl7AKiaEvmsbPhoFJPcZv/sMePucinaDm0Nu26C
         J/MSqqVFvpYwPJKo7PSZGZIpZr1jGqGOMMKS62ptpVfntlacld8E47aXVyTlPvBO9EG7
         m2pSIW9f5nYGD9RTDMTWU8M7a06qmBMZ0FObpkb6GKSaO0B41Ks0+BLDn/EC8LAOgtaT
         Co1MaS+FKw33I0FSnJEPdxuML+y0r3xf6noSYO2gUDrYxhddBRcTcyJjPio55Mbh37k1
         Vy1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796700981; x=1797305781;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4XejPzgc1OM5+ETmIhhrvxG8MbwTccYvTRDtF8rduTQ=;
        b=AUWPevUPKrmkjlDR9H03qmZC/2HTHGrss3oQN/H5+QK/kMPideyQMi6QocPAnxrhWc
         rEfhXf7xQ6xDRUSBOLLecFc/NmeCbccCGmYdMvs+/gsoEiCZwFDrWFYPTBnrJe7t5H+k
         5i4wivHQPjnizJZl/I2ZOwrdTlwfPGc92JLEwQ1XCk4ZLbL/WJzLbORl6klYDNBL1jsS
         rAYTQPEa89C6s4fyvmZmf3lxXm6douE0cRymJM06hGqPjz6Ig2QIZNd4wMbqYURnf44V
         1i8gwjI88sLRS4+ztZqFt6I3Edb2eqsDS/strCxaPygD/sAIr9xal1zwxrjPL0QfInEJ
         VySg==
X-Forwarded-Encrypted: i=1; AL+hErGl8vvHzbY71BS+EN4VH4XdJ6IuWD/xwgkeKFvsqQjq5cFsDy4SYgG8XG1Onqv28ySTFh6gIDE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+KB+jDX8Lv5s4lt+Hc6fzSFnIVcl0lDDVossjQxoL5U5ofeNXC
	i1VX9DMZ7p3nvTq2Ti12ZpuCCU8HWwykdTrQdI8LqIIyymhiJUOVQFZJypdILcXU
X-Gm-Gg: AZFdTZeEEzMrtq2leVkU9/Hh5sv4CIlh/9l6PhGTXVtS0x+7SS7J5mNklPYV5tdMMSd
	o2FpScbFlJOyo4RJeFMZhKmgPA/Y/KluJ9qvk5likzTEuHyw9njcGzzSDl0h1d5xLktqZ03mzRb
	vLIB2nQBr1wT8iVaih3ag0JNK2Ye9rRROi1LtyyLz1CQmIn/035k0z3r3VGm8nuVL2BienG5yT2
	mip7RefBn8Fo9W8swIHx2JIzqlES7d0tsrNJG1hdDxbEbNLP566o3r9V5Wag2yGr+CN2uaQ1AIX
	uEa/1LZjIxCkOrIUNweuR+zSXHZz9KWAHk72UmSXEoA3w1JTs0TsULG61kAwQuLVhzEk0Ww9YU8
	q1w5Kz0zA6KFqvH51e7A2YqRK2mbeMxVsys8IOnI3ElQKwZTjdNu6t9P8wpDG8lWHyzqqLbUDs6
	vMg/wyORs+FbITPztufGYCZ7RwHHBcYd5LIcTvb/zh3nrS+hp1lVHG6DAn5mvf7vYdo/XO1G0wv
	qpuRFIvJ40isc/OLUdHzUuJ32y0hs6UpjRcH9fs8Rf0qVoRGjzfkkE8xZCHAr3AWg8vyR9lAAhj
	9qH8UwPawAp2TKlxIuO8ofbXV0y2wL949ebD5cm1XLIaospn9Fautk+byWwu65kNriso4YxkXMh
	Am3A73ic3/Ho4oCYl4ie/m5yyGV4Ar/VrpCmiR/xVOZ/SGE5GUjckZtmgVixOFhISjRlFmXy9Ne
	GI8t/cVukB6tvkCus7S1o=
X-Received: by 2002:a05:701b:220f:b0:1b5:330f:6232 with SMTP id a92af1059eb24-1b5d7104ae6mr11494617c88.12.1796700981391;
        Mon, 07 Dec 2026 19:36:21 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646ce0fsm37345803c88.12.2026.12.07.19.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:36:21 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Wim Van Sebroeck <wim@iguana.be>,
	Guenter Roeck <linux@roeck-us.net>,
	linux-watchdog@vger.kernel.org,
	linux-doc@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	stable@vger.kernel.org,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Jonathan Corbet <corbet@lwn.net>
Subject: [PATCH] watchdog: it87_wdt: remove documentation references to removed module parameters
Date: Mon,  7 Dec 2026 19:36:11 -0800
Message-ID: <20261208033612.54289-1-enelsonmoore@gmail.com>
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

Documentation/watchdog/watchdog-parameters.rst documents the parameters
nogameport, nocir, and exclusive for the it87_wdt driver, which were
removed in commit 1d7b80394c48 ("watchdog: it87: Convert to use
watchdog core infrastructure") and commit 893dc8b5c978 ("watchdog:
it87: Drop support for resetting watchdog though CIR and Game port").
Remove these parameters from the documentation.

Fixes: 1d7b80394c48 ("watchdog: it87: Convert to use watchdog core infrastructure")
Fixes: 893dc8b5c978 ("watchdog: it87: Drop support for resetting watchdog though CIR and Game port")
Cc: stable@vger.kernel.org
Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 Documentation/watchdog/watchdog-parameters.rst | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/Documentation/watchdog/watchdog-parameters.rst b/Documentation/watchdog/watchdog-parameters.rst
index 348229ffcb43..140cae872cf2 100644
--- a/Documentation/watchdog/watchdog-parameters.rst
+++ b/Documentation/watchdog/watchdog-parameters.rst
@@ -267,13 +267,6 @@ it8712f_wdt:
 -------------------------------------------------
 
 it87_wdt:
-    nogameport:
-	Forbid the activation of game port, default=0
-    nocir:
-	Forbid the use of CIR (workaround for some buggy setups); set to 1 if
-system resets despite watchdog daemon running, default=0
-    exclusive:
-	Watchdog exclusive device open, default=1
     timeout:
 	Watchdog timeout in seconds, default=60
     testmode:
-- 
2.43.0

