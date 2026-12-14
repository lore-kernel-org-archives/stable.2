Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268704;
	b=aikuDjRFvLlN9t4e+DthbeitINPGKR2Hdyyj7RBzgoE7Hk40uCqTf0dt/Mnl7SIGuI5i
	 ntImZcjEjjQgHb1KDMixLhDFSKIapD1p9Dbt0lbPVgw79KyO2EgRh7/s1NaQsg6WckMo6
	 uC9QkxDZqdsdu/IbblVPO2oaKsBl7sVlh8esSExQDLst2I9lOQulHcdsJ8yeUXnyGTk51
	 bQXDvxtrBYKQ20EhXFTzXnejBp/7VxVgVXzv/+YbmhMQEzIknlrKAGYinkLsGg1eBofm9
	 AD/z1z6YTTgxnFDla7g+4BbRe5PJ55yfigoDr3Uifh8p7S9PEYGb0wDw4eIKnxqJECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268704;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
	b=qIM0VVJUc5xUt0anXoUYTbfUiKp0G5SfuidCYY4kx0x8OLUg0QbUSV1j0NqUtvpRFR1q
	 uHXLah7kL31v4wpZZ6mm6ntou3kayriNipcfSa6msRyfUCOzpZWgeVa3FdVSXxJ9Ivqt5
	 3H4rCYKOUt4wqEqB+nkmrhfU5ObeMKWG/LiPUh2tzC0+WP3/uZcCxR3QfPXHctkz0W4nQ
	 sWQqqUhDAEKAaGzdlv73SpuwkALoOiP0PdxCjbYYYtndZz2jgJX5CCbfLEU4C+wMBewiD
	 7qmRkdtXilwrd7htvga0uBADPwqdG38qnCRyQTiRSn7TubBJHxhubr5Fgg7hdmBoLNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utv4WrII;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF54606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 17:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF54606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utv4WrII
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso2346446a12.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 09:18:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268703; x=1797873503; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
        b=utv4WrIIj1xdt8Lk8MdV11ABrY9/BAvMmNPRle7H5uz/Pwxa7UwFIJorGfjQ62c4ze
         uRYqS2AQCFgR5KUjm7FJebfQvM4XjLsin/Cy0IDK/TTT0L3lac91D9cN9gESiasv67uo
         yP2xTDul/7FhCMCwyLKrJmgHYhgQC3sEmpT4B61/aRzVYeMFSBiECvI1GYbGrAqBk/kE
         Fj+ntJpc3KTvtebfWq5L0lAS3LgjncEAXAyQ26ehrXY4HD0d7GD2nuWKDtjfOhDyV3+i
         GQ7mwieRlaKLtS2BnfRM6csOBwf0SO0fEdlkf0duBEipRoSo4vXGxrRJAl5ZOrynAqd6
         C+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268703; x=1797873503;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oPSUd4luxXQc3k/JiJmaM3f1iNcLAjb4GXQeNZGKPuA=;
        b=YykGYe9+jj6DBmJLr2nWMAol49y+2/+JWbFY5hz3LHN9StsGMg6owyI70ALVasv0eQ
         2t6s8L9acaoxB2z6vTs7jEZN5sWBjz4YlmoiTpdiI+miF4nj/yM+ID1nzYg58SeMpZTO
         XIn+stUn2psL0LbS3NpNOJlTC9XPghUusmAeLBPCJaet0MJpSl1P+x4LOxqyxjGZ5fvb
         vcefbV+kwNtpaXNKIomIzqs0Zk86kSd8uu4Oc9J0EY9jEOCzNy+EestHMfd4U+kW5RGM
         uUe4OWv4lSK1Tc8M4Y4xhA4wDf/N6ZswxLFyaHvKvAI5V1HSTg+sqDvpep2bcljZNgTA
         429A==
X-Forwarded-Encrypted: i=1; AL+hErFSV/q2v8K6e5BYFksGtYQiN++fOkk7fv6SZWIHcv4BGpRuJCTT1o8eLR7VY+f4JHTHQWiNq1o=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDjBFgM8Twc1H0SQGAYjNpWbQEYdFKpRzUIknxkF6I67FSwz/F
	wzC7BBT9h0hCn8nlIzYvsL5iYcx6U/bDD2lBgZ295xIeoO9d0X3aQkYj
X-Gm-Gg: AZFdTZcgI8bqzH00bLUtsR7Vfc35Cf8pffdPJDZp5JovZ5NUDE0TPHu4RMBHUDBgx1u
	xowe2Hip7of+jK9sxvaOHzYfOWFdcXmRQhneSGE/s6A/vXH29XdH8XA1lqdd3lRfdvI/S8WcVdy
	4hCsRbkWl/8Tfr3Sdobw5uznpJEwT7lkxeJOP3qwsFPNgHEOtsCDj/3HEscH52TNygwD5NzR1X3
	05C7RBAIHuCF5fjtYZ0mqP5Gz1TtehFcgu81b+2zjfM/Wq9mRb3J5r1smAbPYwQqaXTb5TIg4I1
	4VJ1Us+vHq1oWjnb/T4OyMMhDx9XSDpJjvN7ZvMGsDEnsue7wSR+TxJ6Kcs+jVfFdRIkiN4gOjD
	JXG1MbvK4o62lVKPkhsNRyaGpuFK3squywqnXAEU3AbwSBHHdP7NWIrM+c8jCRL0vI0ksqiiAPK
	75jMwRpE59KPUYBuvErCrKkh4WeF8OnF0+vx82i4JsH3vwWJCTsieTrg5YYfiZoHDaKqQAHmlhW
	7pIRsVInbTKt7XN2S+RlUClnUN1XI3YpmEpRAntvMvAs5FhQNsmCXFhNDB2ojRob9eZ2GhY4I9Z
	s3gYtyQ114yi0pU=
X-Received: by 2002:a17:902:c948:b0:2ed:1cf0:4cda with SMTP id d9443c01a7336-2f4a91f5c37mr60526685ad.8.1797268703118;
        Mon, 14 Dec 2026 09:18:23 -0800 (PST)
Received: from dell ([185.220.238.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b581bsm48836975ad.38.2026.12.14.09.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:22 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: wcn36xx@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] wifi: wcn36xx: Clear DXE control block pointers on free
Date: Tue, 15 Dec 2026 01:18:18 +0800
Message-ID: <20261214171818.68072-1-0xbeac@gmail.com>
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

wcn36xx_dxe_free_ctl_block() frees every node along ch->head_blk_ctl
without clearing ch->head_blk_ctl or ch->tail_blk_ctl.

If wcn36xx_dxe_alloc_ctl_blks() fails after freeing a channel ring, or if
wcn36xx_start() fails after a previous wcn36xx_stop() freed the rings, a
subsequent wcn36xx_dxe_free_ctl_blks() call walks and frees the dangling
pointers:

  BUG: KASAN: slab-use-after-free in wcn36xx_dxe_free_ctl_blks
  Read of size 8
  Call Trace:
   wcn36xx_dxe_free_ctl_blks

Clear ch->head_blk_ctl and ch->tail_blk_ctl to NULL after freeing the
chain.

Fixes: 8e84c2582169 ("wcn36xx: mac80211 driver for Qualcomm WCN3660/WCN3680 hardware")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Notes:
  Compile-tested with `make W=1 drivers/net/wireless/ath/wcn36xx/dxe.o`
  (0 warnings). Reproduced the KASAN slab-use-after-free and double-free
  in QEMU/KASAN across two consecutive cleanup calls, and verified 10/10
  iterations pass cleanly with head_blk_ctl/tail_blk_ctl NULL after fix.
 drivers/net/wireless/ath/wcn36xx/dxe.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/wireless/ath/wcn36xx/dxe.c b/drivers/net/wireless/ath/wcn36xx/dxe.c
index 801f1218ef8..4899fb82195 100644
--- a/drivers/net/wireless/ath/wcn36xx/dxe.c
+++ b/drivers/net/wireless/ath/wcn36xx/dxe.c
@@ -64,6 +64,9 @@ static void wcn36xx_dxe_free_ctl_block(struct wcn36xx_dxe_ch *ch)
 		kfree(ctl);
 		ctl = next;
 	}
+
+	ch->head_blk_ctl = NULL;
+	ch->tail_blk_ctl = NULL;
 }
 
 static int wcn36xx_dxe_allocate_ctl_block(struct wcn36xx_dxe_ch *ch)
-- 
2.53.0

