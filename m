Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797930007;
	b=iv3WIeMcdTqWyi/KeNlWXHAWnv0kpl023hJPtqwAYV1gnh8OebdHD84rIva8KVrlNhnr
	 klvUpUzUKEtyhZIV98E44u8fAyPFgKHw/shBVnZ/AxY757HRSvF5wH8X19+uB7no6nMyO
	 nmwjfd68wksSE5ovCoOl2IIfkhznWcWkdnTtdydaiZ7oNw96eyvdQt/kudPd7NX71GqlN
	 b2gth225a+XWGrgKKBSYYRtigDMkfi/shRtiA6lBhcdyTpnSX+ZuJRD1K/lyvE55DxqHQ
	 128mmsRLCOzWF1DWjQESPDcU5rgm7xnBQ9yVKGAAobLY3fQbM4zODUsdfqn7Y0tRsmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797930007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=F7MyUB4rqwTWqSp431i4slDsXV4QmRzQx39sy0zFws4=;
	b=BWWLGgvc8Ll/kyApTTzuLSlKqdTHjrRIg7ga5Khw/rE3uWcArv3dEsmP3glBeXuJZvg/
	 PhbgkRQPtJdNsgT8ZIC90otQ4+ZitKF9yTCAaSc6/U/Hu0GmO8e/NmQOARhjQIUlgCZ/5
	 70A6Q/A3s3tsJWA0lIXle5utsZatVpjrUo2qDDaEYZ32c0dxvjFSv4q15Tv3r8TObfTHS
	 ax/xjLjdF1KiacG0aL2E5r61ZB7SXHkEiP59lnFGd3P3Ii+cm3pIdpzkC6xne0WQ9RhCV
	 U9U0HW4uLQobOSpOHyLsg5m4SWIu98tm3ydnJ8jIaPHrTAuFoEIqV1O4A8hXYaxFODQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deJErF9R;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C62C606A680
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 09:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C62C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=deJErF9R
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so404079c88.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 01:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797930006; x=1798534806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7MyUB4rqwTWqSp431i4slDsXV4QmRzQx39sy0zFws4=;
        b=deJErF9RDCgvtTcSm+4+rFQmNqq73YkFDshGaM2SPukIwgnMLqNAzxLSa9yrI9eMX9
         JyHPDGQhIwrT7l0i8vkg2RfN2diJ7jofzaOVsc0aQJsT3B9og09xKdmVzny1p6yXc1vr
         pSvrYncrP1a/Wpmj/2UvJkQMZPug9uF0aTj4uWfR745sxNyIYhTagdpCfDUXLyoh7Vy1
         T572Eauf4rTpWLPnN3bHzGvRCp1d/BaLlWy90voGJnf6n7rvSNI/x0YVlT1xgyIZF5kI
         3wePlWyvHanmImYv0+J7IRdHqoVnkquoXrf3HS9GzH43xsTGr6JSzE/EQ6fNopZOlDQB
         URJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797930006; x=1798534806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7MyUB4rqwTWqSp431i4slDsXV4QmRzQx39sy0zFws4=;
        b=P/iBlhOrL+inkKTgjw+mQoYCDJZ4dhlzJjkiRq77IOioo1Zmfx8tltoDuKoMAp14H4
         5R/0xHwdPaiwYOqe5ORAFdG3Hqr/EWuARBFCN1z914Ks0SmWZijEhTWAKV1j1TwpERpL
         1Pr5gRJnYxkPtd9ZPsl3pAuc8WTPwcSk3gp3i68JmRm6Yv2OwrKixcmT5gI6HSwOYWk7
         tUii7f+JpYCsVNCJpyq9aGdnrnnZPZFYFDIE+OZypIIlbMiC6hawCFEWF5VLY3ceSVx1
         Dc/Kl6ajOsOieeK8GcMHOgthn7Jyow6+hBwfDlxOZwruVIIoPPs9T0F+MDdmGRc/lZlF
         Hexg==
X-Forwarded-Encrypted: i=1; AL+hErF36Dbw1HGfWXQFIRsQpVCLPt9TTp/Ips+LKOx90CX/aJMXwFnngsR+ODwpyxD6JmE99pZhUCs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHVgHOaIUE/mhDmPXbrbvzl86VEOGSGA93FNkncB0l+H+Yip5nC
	J++W+RHBgM2XF3fPjDZcMhn66CiLmRJMmyLWl5eqQgYTtgQ7TEjvZy4P
X-Gm-Gg: AZFdTZc51y3F4zd7yfGfIfXGTBVGcgIYrDK0yvyLJ2URglFWziTj1WI5akgOpdVH0ka
	GZghZWYOX7BJkQVcq9s+fQoAYLte8Kh8h6X2IDHhlpOJxaBTnx+wS6zj2sIydQODN2/HeezB3/L
	raOyt8rvCDIqqZQxUJ5xY7fOVnGoVhL1Q2BLRFL1mBmn/10R1GBYnggG915bBnpCnNSRuEBJ7ey
	7cedDZldnYmh1u9N8v7Smi/hXLcjCIcxZtNLnLiCC/0Pf0rg5u/yMtVah7RzTg7uN6G++nwQKfb
	Obqv0OQTI+jZXsV3V+swfKTW/J96mRvmNA6u/e/bSAJZXlKplgZ4yzfghMM1GuM5cK/X5xtCD9A
	MPt5pg0SXCHNXfDnxnsniId1sdwht//uZYReP3Nhou+jN+KEL0NOl/FWsmOEYwJDItPWIGTfMVL
	ufAi1GAcC9Gp2Prd2UjiSa4wcFmUvAewPUvQEYcwJIEENVJKgxJQEsqN77VEFLUFUoItMqid3if
	KxeMGw8mxqQmdCgTV6X+Ms151Q1y48D+f1XUvo+Qw/k6vNQz/TM99Fh5nLWhrrWh0cpcNLMNx5o
	NTf8hCZD6dKiEDw47+6kuINtTKIkMAZYySrOXO0=
X-Received: by 2002:a05:7022:b151:20b0:1c1:56af:d37a with SMTP id a92af1059eb24-1c9b75ff024mr1211637c88.11.1797930006054;
        Tue, 22 Dec 2026 01:00:06 -0800 (PST)
Received: from debian.debian ([2601:204:cd00:243::489c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm30349878c88.9.2026.12.22.01.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:00:05 -0800 (PST)
From: deebumg <d0b34y@gmail.com>
To: elder@kernel.org,
	netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	deebumg <d0b34y@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: ipa: Fix programming of QSB_MAX_READS
Date: Tue, 22 Dec 2026 03:58:57 -0500
Message-ID: <20261222085857.14297-1-d0b34y@gmail.com>
X-Mailer: git-send-email 2.47.3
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

ipa_hardware_config_qsb() builds the QSB_MAX_READS value from the QMB 0
and QMB 1 limits. When there are two QSB masters, the QMB 1 limit is
assigned with = and overwrites the QMB 0 fields, so the QMB 0 limits are
always programmed as 0.

Use |= to combine the fields, as was done before the commit below.

The bug was found while reviewing output of a static analysis tool.
An AI assistant was used to verify the bug and format the report.

Fixes: 62b9c009a862 ("net: ipa: define some more IPA register fields")
Cc: stable@vger.kernel.org
Signed-off-by: deebumg <d0b34y@gmail.com>
---
 I go by deebumg publicly: https://github.com/deebumg
 drivers/net/ipa/ipa_main.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index 14ac2d2faf7c..bf51f17bab86 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -317,7 +317,7 @@ ipa_hardware_config_qsb(struct ipa *ipa, const struct ipa_data *data)
 		val |= reg_encode(reg, GEN_QMB_0_MAX_READS_BEATS,
 				  data0->max_reads_beats);
 	if (data->qsb_count > 1) {
-		val = reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
+		val |= reg_encode(reg, GEN_QMB_1_MAX_READS, data1->max_reads);
 		if (ipa->version >= IPA_VERSION_4_0)
 			val |= reg_encode(reg, GEN_QMB_1_MAX_READS_BEATS,
 					  data1->max_reads_beats);
-- 
2.47.3

