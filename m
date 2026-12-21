Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816202;
	b=1Rjenw14K1sDeqhq8OKibswVY2LjHOaRpr0B7sVupSk7Gw6oaMB+TkEClzhtSxZN9hwW
	 Dylm2m30IOEpmIxAugf9/x9TK7t1Fh7OGmuQO0K+8mIso9E63YYY0fsWBXa6My0EiCSag
	 Ce0cfX2ulz+rXeHX4jMPRtPP8FkXkQGBHqHPhmPHxI252MJtSy12JFIDNajslCGn5Ho5l
	 zCAMrGRwwtu2b3P7VBdspkqthub0DkcLh/qtPFniH6/1UrpXFOR7Nyof5NCffGrsPl41N
	 xsKqplRiFjKfRIMtiN6Z5+QG8vvncW4St2uoZh7GNNbTsLwPPzPINe5xBkOduMFBlig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wkWa8bih/Lavz5nXNa+VKOmRQSCB+PNYOTOhczGxHDE=;
	b=pcDuJUegEJ8wm3IsWkATK2gn8vW1dTKMSIv4bPBwawFvwyZRc2mi+TmHVQy2jnWhhdSO
	 AUUJ2KH0aKU8Aq/ZJAwWu0JHvmlSr7mUetS79ht+Zka0+YwHDBvtt87hGmkg5awhK6PGI
	 APBYSMZjbCTdswUw/5IarEit5AsBs+N5liaXv2u/XaZHqRXJGVvtdMEhsPEzwqnI2V7GH
	 Pty/qx19WCNF+fLizLCBxkrqVP3Kmz+inXq7kfyFRjHWqxcSacXu1+QIRSCCNoNWUkm5X
	 KnWkL9IAaMYESscKSpTxbrDbjagUUYLtTVN7KI1xv/388wHkof0cPnP6fl/mhOGB8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufE5JNrn;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78621606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 01:23:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78621606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufE5JNrn
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924892c0677so5514086d6.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 17:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816201; x=1798421001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wkWa8bih/Lavz5nXNa+VKOmRQSCB+PNYOTOhczGxHDE=;
        b=ufE5JNrnescOWw/YfB5Rk0dX4dzBIzSkReJWMlbsB+4mhRGduAKiMsLUi3ZBNDnNZh
         yDJlRjsH8zyNgOX1mrGKCHcuNlH2jkZF0SvIMT16pYxdIVXubbv7OFWPQBzVZ9SLA2rv
         95A3MxVHWe6LeAMBpT1nW3T1ByS90/SjDBB2idryrvlfknnEbMf/7GUq8SqT6wD5XY7f
         97xsV07ay8BBf5C+SkcMXGvU2m2oWqvxA+Puafh3cP2oYfFrokDoaXldNdNQnPRp0PYM
         0HnkdXXYEeLRj8zAPXi6rP7tN7f3TsS27lK6ioTcGjJktXZRwdsnAJvn8vEItG8W19VW
         NuNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816201; x=1798421001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wkWa8bih/Lavz5nXNa+VKOmRQSCB+PNYOTOhczGxHDE=;
        b=SXi+k6fVYdStROyLAqppCEu5lHAQ8E9S16Um3uuu0POP5K3wXJP6bxqas6ZyVa6Ktu
         TaYQybhUS+HIn1qh6Li1CUo3ab/pu0LN2kHxZrn+zCIlUx7ILLjnGtzzwj4c/6cSQmZQ
         O76/c6QkdFXKLqdqBciByx18HcaErlwlub9ZDLKFOV/4cHPYi47YXBFJkwEX0ddsXWkS
         ehCLe1CfmQoDl32kYH3kF1IhbWxnmBYWFseoDm9kB2Fy2wrv0AVxl+yrGbm5V+pagbEC
         58866Yh+vrc1mlpzyiJThR4JIgus+7pS7oYT7btwcrTfcdoNQWZLoFroc/D5cgURomJ6
         evgw==
X-Forwarded-Encrypted: i=1; AL+hErEl5kz6QxgViiE7g4aQHo6XeSE6PxO/CCjR3lgli3tlACE7VGEceCEPJk1tcQiuQPAm4uZGjug=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvafOSJS1k0F54L4QUpfeoNdegJdXHQLv4nueAaZCjk/P2LZo4
	S1Tcdf86PjHgXHgRFpQ/1UVIN9G9eYjsqBXWKC1irpndz8CxH2BnzfgzUB6p5g==
X-Gm-Gg: AZFdTZdCaGZ0lvhsf27pNSHpH7GWHSd01hyoTeg+PYYoNK5YPGaXvnQ6MoM2mW4IYcZ
	+d6H5CseLT3A7kf1d7l4SzP+09nhbPiAUxocKVcv6ixx/oyxd2dQ7XfOI4hNtbA/AvkS6Msrf7B
	9Vz/vUdJpjy7cS2z4FsiKlcoqLzHSPlTI5St1d8JkHJCmMc1hhhxkfa+Pbp8+LFwhrwrGiJ9fNl
	rOPvA+TcoWszW/L5eaRLNEPVtXSnGuMhjUMPnYq69V/TV0BJnEll8GmrvfTNPm1S48LCCRHDLh8
	otNSfWt8wvfuCvaj+mYTzuOeWewfARUBvXrNb3a6nTjMgyS820RwiAGjT+LEd66F8U+H/T3Lab2
	T52qZdYoKRRoNj6ShsxySRM2d5fN08zWD+2iNpIfI8tADghAgvCjD7LXxSxT+TjpVd2m1bMfyGG
	cF3FztIzeJu49l3YMX2ud/Z8fsXV3CvDTM2ItNxpAkcTlMLotJxZGFeLME7X3pigqCrxBRVVa59
	irHKtMMuWkQHO8PWGiLJx5v1m7UJzuBYmUpy21J8HLUzCKb7e+zR7t22URJJiYG0U6T8vjS4px1
	IayUSvXweddVfVgVYi8Cv6R0hPQC3Xd9AKgJT83arV2HbWng5/4m4y1uqowxpkss3tyOPus5SpI
	Zlter6dItDWtD78pxGpmXRfm7buZRzeEVg2KkWFQGkXe/s6qx140=
X-Received: by 2002:a05:6214:3d08:b0:924:8fab:cb9d with SMTP id 6a1803df08f44-9248fabd07cmr27126426d6.48.1797816201536;
        Sun, 20 Dec 2026 17:23:21 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247821802fsm37273506d6.9.2026.12.20.17.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:23:21 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Brad Warrum <bwarrum@linux.ibm.com>,
	Ritu Agarwal <rituagar@linux.ibm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-kernel@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] misc: ibmvmc: serialize VMC_IOCTL_SETHMCID
Date: Mon, 21 Dec 2026 01:23:13 +0000
Message-ID: <20261221012315.23719-1-gyf161023@gmail.com>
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

ibmvmc_ioctl_sethmcid() reserves an HMC and sends the open message
without any locking. Two concurrent calls on the same file can both
see session->hmc == NULL and reserve one HMC each. The first HMC is
then unreachable from the session, so ibmvmc_close() neither closes
it nor clears its file_session: the HMC is leaked, and a later CRQ
reset writes through the stale file_session.
Both calls can also pass the ibmhmc_state_initial check and send two
open messages for one HMC.

Serialize the ioctl with a mutex.

Found by static analysis.

Fixes: 0eca353e7ae7 ("misc: IBM Virtual Management Channel Driver (VMC)")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Not compiled: no powerpc cross compiler available.

 drivers/misc/ibmvmc.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/misc/ibmvmc.c b/drivers/misc/ibmvmc.c
index b31efa87e..7c9a8c0c4 100644
--- a/drivers/misc/ibmvmc.c
+++ b/drivers/misc/ibmvmc.c
@@ -26,6 +26,7 @@
 #include <linux/uaccess.h>
 #include <linux/io.h>
 #include <linux/miscdevice.h>
+#include <linux/mutex.h>
 #include <linux/sched/signal.h>
 
 #include <asm/byteorder.h>
@@ -40,6 +41,8 @@
  * Static global variables
  */
 static DECLARE_WAIT_QUEUE_HEAD(ibmvmc_read_wait);
+/* Serializes HMC reservation and the open sequence in VMC_IOCTL_SETHMCID */
+static DEFINE_MUTEX(ibmvmc_sethmcid_mutex);
 
 static const char ibmvmc_driver_name[] = "ibmvmc";
 
@@ -1222,6 +1225,8 @@ static long ibmvmc_ioctl_sethmcid(struct ibmvmc_file_session *session,
 	unsigned long flags;
 	long rc = 0;
 
+	guard(mutex)(&ibmvmc_sethmcid_mutex);
+
 	/* Reserve HMC session */
 	hmc = session->hmc;
 	if (!hmc) {
-- 
2.34.1

