Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508194;
	b=ZgLJXIbTysQ0J38EqgzcYgFuFAIpSQ1SpGx9UiFtz8F1UtDcsATjgk8yZ+SmiYgU+TFJ
	 X67FWNH4HEkrD4NpHon9k3pRCFmQZb6OrQR7QKTJMtfYo6jCnQQ+M/Hqd8g/2ZtspjMAm
	 RbkaVLcsir8aD2YQwrrHWIFsrfkmv4R4C6SmCLA8K7r3f3xelGXyEyFQDkfYYWtHk23Qu
	 falCXrTAmbVZ9DdGND9Sht4NmA2BsS8Y/rUoeu/Ue2vScLPOCmuc6B262qW6bDj5crdBQ
	 rBVCwfiNxg161CjKKh0yxwLkYhLkCJ+mm9scrpgAKq6vIww5zHkUgBpYI2SSY+hvwzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UeNAxO8tFP1uLsXKTd6grX1Zv/ZlVsbQBheRe65Pfzo=;
	b=Csi6ZVao50FmPgLsA078zh7nkRzKCQ7+YbiteCSw5JoPNal8ON7XysmxBtiSs3o6sMqB
	 RajjeY/boSJBPZtYO8NwvLTu6qv1Xhat3SvPV9577rs6m3fXbs+QrONl5yGFqYEMehdR/
	 Br/lrU8ay6B6dLeGc/+ZSFelZIoxgDZnBFpBLOLqyIryNLYXtnALOOosaZzEXFT+fKdbQ
	 IxxXzT9Czf8wTaL7q/aDsGV8WTYev1rwTD3l3dw86e+Qx4YiXw1ijw45uEa7TE4lobDMW
	 oowklJhygx76IpvBBxYtMou0GgokkqjLInLC+HtkzDUtN2tWflHtF+mQMCvnanUh18Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qw2S3GkV;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 496EE606A31F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 22:03:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 496EE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qw2S3GkV
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1379d236149so270803c88.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 14:03:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796508193; x=1797112993; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UeNAxO8tFP1uLsXKTd6grX1Zv/ZlVsbQBheRe65Pfzo=;
        b=qw2S3GkV7mmOmccvL67P52LT4sYQ8shG1gTMz5nrpHjrnHOthjaiawWW5wWbeu9o30
         /X9TeTU/Nt6KQgL9Drr3jSyzgn4O1Waj8j1WdVQJHcJEuUST494BuERHzeil8SQUk8ii
         88REvzfolAylSe5rel9whORwX1Cr9ejSmZtShYPmJv9aLbVWGK2Y0ijwha9cvOO+ew/P
         783OCDKuxnE6f11/HbMpwQuhyqBkQM+j6q+goHAqkiE61uPO4/jHhknDSHFu0WXNjlEI
         +o5eHUOvTwZa7z4B0HzEBWddDZJzUeMRbLOI3LMI+kyKEFrhnp4gLl89x6E7PvyCAkJ/
         0AQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796508193; x=1797112993;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UeNAxO8tFP1uLsXKTd6grX1Zv/ZlVsbQBheRe65Pfzo=;
        b=CRBpASOdIHGxzQWHIEPf3EsTKStL8or67TjT/AU2nu2AX5qk2+DrnV30voWDW2ZE6N
         731gTXG8vFQC7vX1qAA9of1wmMlx3Xk+AH4WnJrbm1O+Kkic7I3lmC/kzmMJ4pczXIL+
         DV3WHYO7W3f53+RiFboYdlXE4/TI3AfbB9Jx8bzLFdSfcEozmdyWa0WtXXGfjVvjDZlt
         Jzq0BbGbZIxA1QuO2mZxPtsK8fAma0CKbzus6kxN1JMf2vuiRjNzLKhjYL18bXwrK2B/
         ymXzbgoPeobud/uE2DDIXuGQ5fo3//79/pcLs8R56rYY7pJXO3UdyTNrQQGeEt30mV1B
         VjPw==
X-Forwarded-Encrypted: i=1; AL+hErF0Px4d4Y7JG0WBXg1UrHV7Xt56hL185TLo0BNIRufpS1OlVmliR7jrjN+TRUMZPzv3hyP1C58=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzaFvloEIrU6qBnQdGoQdbJsLcovqpqpFRYdVDgFLPLoWyrObv
	aV7Zg6BUxXSRqc82fy9XK74NIX0q4izC09UHGHcxcQ/oOozftRylJZCS
X-Gm-Gg: AZFdTZf6SHrEpoxp+1dd7nems7WttGwWZR9e+ttkohLVon51HB/FPKPSduB5l/72A14
	NL69VSzPeoZ9Z6HqUd/dGF/6MoCZfpZnFAi5zES63vZQ9iENvECUN+i+jiKZWv9M8sSj5Pn3O6g
	3N0lLa/n9z7IL8Jh7ZME5DjeHGInoWZXZqdrK3vk2K6dY0XWooVxL+Y2PFnjy6Ju68EvcPELQHv
	oVqaqdWTmsknIV46ArcWRQweSOFJh44j89ySao7XAIK6hJ/7+E2Xlg6upC23JMODAIj+CwPpfov
	6z8m1h7paDLI7g916y1yc/JnFzDTtvLxdENpvBtzvgvcLvqkQsMrSVen/TO3gICa2py2v+MqUMv
	PbSwm4BH5Cfc2sFGs2F5lGqCo/pn4WQSFCbuaUIQapnYrL0ibSRAOw9ee8fTrWx1JN+4e3JPrO6
	FJ8YuwiSvZHndlw8OVut1ZsOqTBAUpHK/iLYYPGto3SMQdIF8V/cRaQ8zToGsYwkIT+yKwYU7Ih
	OWYF0w/YKMNA4aqu7P+qyBdU/cK5j6102JjuBIg22aHBdKra0CBfNx/qvKlVk9VhNLnOTva5aa8
	lF8hAX2hFKA0SHYWUNv8S9tGuG95oA6VDSeOaTWGeeAXyIAYD3j4tNBFftIVt3kzqekb664LgaP
	KpjukfQuZx7Qn4L7CDDPF3lyo+dEix9tzp3RIZwQRsH4z8ShyxSs1e6eUQ5AsWbTgMcDLvG7Mf9
	1bc63q4MdQ0HoXsc/PfdI=
X-Received: by 2002:a05:7300:14c2:b0:386:b12f:c693 with SMTP id 5a478bee46e88-3875221805dmr7049914eec.39.1796508193066;
        Sat, 05 Dec 2026 14:03:13 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm26460934eec.0.2026.12.05.14.03.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:03:12 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: netdev@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	stable@vger.kernel.org,
	Michael Grzeschik <mgr@kernel.org>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH] net: arcnet: fix packet length calculations in capmode/rfc1051/rfc1201
Date: Sat,  5 Dec 2026 14:02:57 -0800
Message-ID: <20261205220304.399676-1-enelsonmoore@gmail.com>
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

Two off-by-one bugs in packet length calculations were fixed in
arc-rawmode.c by commit 52edc17f94f7 ("bugfixes and new hardware
support for arcnet driver").

From its commit message:

      rx():
      - Fixed error in received packet lengths; 256 byte packets were
        being received as 257 bytes packets.

      prepare_tx():
      - Fixed error in transmit length calcs; 257 byte packets were being
        transmitted as 260 byte packets.

However, these fixes were never applied to the other protocol drivers.
Do so.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/net/arcnet/capmode.c | 4 ++--
 drivers/net/arcnet/rfc1051.c | 4 ++--
 drivers/net/arcnet/rfc1201.c | 4 ++--
 3 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/arcnet/capmode.c b/drivers/net/arcnet/capmode.c
index 7a0a79973769..b566313dc87e 100644
--- a/drivers/net/arcnet/capmode.c
+++ b/drivers/net/arcnet/capmode.c
@@ -51,7 +51,7 @@ static void rx(struct net_device *dev, int bufnum,
 	arc_printk(D_DURING, dev, "it's a raw(cap) packet (length=%d)\n",
 		   length);
 
-	if (length >= MinTU)
+	if (length > MTU)
 		ofs = 512 - length;
 	else
 		ofs = 256 - length;
@@ -153,7 +153,7 @@ static int prepare_tx(struct net_device *dev, struct archdr *pkt, int length,
 			   length, XMTU);
 		length = XMTU;
 	}
-	if (length > MinTU) {
+	if (length >= MinTU) {
 		hard->offset[0] = 0;
 		hard->offset[1] = ofs = 512 - length;
 	} else if (length > MTU) {
diff --git a/drivers/net/arcnet/rfc1051.c b/drivers/net/arcnet/rfc1051.c
index 46519ca63a0a..b8e558366682 100644
--- a/drivers/net/arcnet/rfc1051.c
+++ b/drivers/net/arcnet/rfc1051.c
@@ -129,7 +129,7 @@ static void rx(struct net_device *dev, int bufnum,
 
 	arc_printk(D_DURING, dev, "it's a raw packet (length=%d)\n", length);
 
-	if (length >= MinTU)
+	if (length > MTU)
 		ofs = 512 - length;
 	else
 		ofs = 256 - length;
@@ -224,7 +224,7 @@ static int prepare_tx(struct net_device *dev, struct archdr *pkt, int length,
 			   length, XMTU);
 		length = XMTU;
 	}
-	if (length > MinTU) {
+	if (length >= MinTU) {
 		hard->offset[0] = 0;
 		hard->offset[1] = ofs = 512 - length;
 	} else if (length > MTU) {
diff --git a/drivers/net/arcnet/rfc1201.c b/drivers/net/arcnet/rfc1201.c
index f2ec58d06fc3..f8c0d7e125ee 100644
--- a/drivers/net/arcnet/rfc1201.c
+++ b/drivers/net/arcnet/rfc1201.c
@@ -143,7 +143,7 @@ static void rx(struct net_device *dev, int bufnum,
 	arc_printk(D_DURING, dev, "it's an RFC1201 packet (length=%d)\n",
 		   length);
 
-	if (length >= MinTU)
+	if (length > MTU)
 		ofs = 512 - length;
 	else
 		ofs = 256 - length;
@@ -448,7 +448,7 @@ static void load_pkt(struct net_device *dev, struct arc_hardware *hard,
 
 	/* assume length <= XMTU: someone should have handled that by now. */
 
-	if (softlen > MinTU) {
+	if (softlen >= MinTU) {
 		hard->offset[0] = 0;
 		hard->offset[1] = ofs = 512 - softlen;
 	} else if (softlen > MTU) {	/* exception packet - add an extra header */
-- 
2.43.0

