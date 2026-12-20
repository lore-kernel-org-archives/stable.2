Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761410;
	b=QTGHuw2xshZ/ZzKycs7n2MCauuAjEcgn5WMN4gQPicNwTaKRBcRuzH75N8C7jBp/pdOH
	 uzUuWSAKgj4i0zS5VSfyZujB/UWXsOnO3BBSaV9Own4kq59ZLowC078SVYHmrknW31cFQ
	 pPTrpxhPLTLx8cVhK5zX0a3+NBByFAK/sPjceZC17f6WhoDlQ7LZYIpgnLp4Cf7n/1ptf
	 U9N56BuQM13nf7g/WEOhJaSM1pGsVI3j2ME7Pz98L+MtIMvmWi/fKs7TpLQZdAAVQ91gm
	 qfT4UhOpRZNK91Vmc7Zvc4uV6LMsqWETmBMVlrlcgg0bQ4vVc0KBNEdekA5lKz6zlxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4CR87QRS5GEt1KwMiwRlnHaHmn7BDpVMXkWnddm7KZA=;
	b=HTXAXu1TChLh2bn2MDkGHDJKKqPB5njzViMucAefvfjoi68Ac+2nn4GBS46a2TklcpA+
	 ArKDVMEiy3IvbgJv+IH6av659Op5zVTxwOwimw98AczIeBMB15alzq7YOHhbk1ljJOKft
	 K+9ZuE6IqOy1ZWzm89L3JZpSTq2b38nxbzQSbHKM3RdgpoTVMPDVzpFEsG1PDrFNH5p/l
	 TIT7sLWnh22WQVKlzTnP67YJ3gc5gjxWCIPBjdwr4kTzdG7PUuab6jokmPlbrv8R//4ja
	 myDCoUmlptUDoPGdOw3j8FWXfHyVIgxpZGawWbzgg044p7jZhvetJCj2qlHWA3lvEEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqTp5Xoa;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BBA606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 10:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2BBA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SqTp5Xoa
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1945849f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797761408; x=1798366208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4CR87QRS5GEt1KwMiwRlnHaHmn7BDpVMXkWnddm7KZA=;
        b=SqTp5Xoa8EhPoovvGJxWI48O9L7APLQI13UrCxECcSIE0lMe+QQhL7bY2wqEylBl8T
         g6oebrBxe0hsCHxCwybgdKFC8AuNc7dMa0FJtzxz0YzJIHnQ3CbE3qJxu05onUEYmwBO
         d0EKw3myc9zaZObqixbR5EXnKhSEwj8LA4S3j7YlGrENsKzvQGKXbsMe3imkYwBGwtzC
         0IR1FP/Vbs4pWblW/ZBdxedocnlX0M1cXv8PdniLQHc2NP1+e6CH7TPALMXGeuonxlds
         zdra4z78uLGZfUoUFQOgHAlEJx88q+u8xCAILGuV6MZXv7SwDxbNx8z66VD2s88ytqTD
         J9ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797761408; x=1798366208;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4CR87QRS5GEt1KwMiwRlnHaHmn7BDpVMXkWnddm7KZA=;
        b=2YhX1Ut4K/PScGZXHrLliqtKLDkhLzF9qdpAtT+HysMmhO89kaXYgjVZRZ7eYsV/4L
         /iG5rhRKKKgujJRBWG+FBB9N7ZNdpj82eCuhDE2p7hBpSqp1xbfEHGDfA8ejW1tkib/t
         tTAjaKUyauIIHbyPf+ehgIDBIB70A2Aj8Iaqo+Uil+5e1EmkaAhs/i8v2bS3F8JdYi0Q
         pBEyWPEmI4OlIbZNbrLIwfl0HY6/znYWN7hdxO2xW0WtlRwFHqF5kctR6gvr4dtp0KaN
         cjGtU5wN1CETHLpJ1ePaRan1QYUx0ZffhEtHHHso0te7HxZGpJLy8VLNK+6c9pGIuMLb
         HuYA==
X-Forwarded-Encrypted: i=1; AL+hErEgJCKZb3GvFQMFJN1sJcPqg1rVbrE14d9cDBqOxqbiU9wMfFfktaT01gAheYtLRp2XP5ZlorY=@vger.kernel.org
X-Gm-Message-State: AB4q+uExlGhTvkXJwtUpwvnD3tKQxa16L2/FvbkH8Be9DVjdwXc34DJW
	Vi+6dICL01jGpAd2/NqYhV81c5/dSK4/zlIYfyJj8R36CjxD7RXm14+Q
X-Gm-Gg: AZFdTZf3jYMgGN5wOEuM7W3mbviOveuaiQnt8Rk5LI8Bb0drqUNFElMRLb/2+zrRiOC
	Q+nGX3okS/XXpdInDpAiaM17rFXeC+xBIGl4ksMlLHNcyE+38axwqOtjFxl7woXzKk1wiRj3g7G
	juVh/tZMDzgY1jQf7JNlXZCloXH6TL8MKh6WPA3/s1lAVXWyz8xYNkGbeJMZG2LKbPcCPSNoS70
	qtdGoXUxphjwQysazpBimXzsKg+d6QdWiw2iTEsmHQwY386ds2a1ETgsEuxYOJI+wDh5+JIB4Vw
	wUnBCDPkaKJ1XmLRXFmnvaBUTnu92aEdM0hXIAz4lU/dnhTREh7XvPgodBweem49H43+29wbHwr
	6ppchcT9PdEXnaqUR56pgmnO2otinLKigTG9czEx1+N9P7fBEiypA51qt2vC9H4QrOYpr+vqmwk
	XC0On1P5KE/4Dzn4MS62suuZPdRfPeT3p+4n4TXKNqjIy5WbwmuHbQeJnY2xxRsTQwbJNUaC+5M
	mmuuGdmJzbGLCInVwvJj8h5nc7cAJumoaMpIOrf5KrQ5iqIvZ3+/mmouaWo1PxFJWJzh02tNTMj
	6PAcWJLJDXfdow1l839DGhFFUxqL4HEyYgzDFCyL+bxXfEzMgDHyR+Ftzaf6obRhpCBLYwc=
X-Received: by 2002:a05:600d:f:b0:4bd:b317:22e5 with SMTP id 5b1f17b1804b1-4bdb31724cdmr51117765e9.3.1797761407799;
        Sun, 20 Dec 2026 02:10:07 -0800 (PST)
Received: from localhost.localdomain ([95.43.220.235])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm3973896f8f.58.2026.12.20.02.10.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:10:07 -0800 (PST)
From: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-mmc@vger.kernel.org,
	Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] mmc: core: Skip power class compare in mmc_compare_ext_csds() for EXT_CSD rev < 4
Date: Sun, 20 Dec 2026 12:09:58 +0200
Message-Id: <20261220100958.58271-1-ivo.g.dimitrov.75@gmail.com>
X-Mailer: git-send-email 2.25.1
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

mmc_decode_ext_csd() saves the raw power class values into card->ext_csd
only for EXT_CSD revision >= 4, so on older cards (e.g. the MMC 4.3 /
EXT_CSD rev 3 eMMC in the Nokia N900) the raw_pwr_cl_* fields are left
zeroed. mmc_compare_ext_csds() nevertheless compares those fields
unconditionally against the raw EXT_CSD bytes re-read after a bus width
switch. Such cards do report non-zero power classes (the N900 eMMC has
PWR_CL_26_360/PWR_CL_52_360 = 0x02 and PWR_CL_26_195/PWR_CL_52_195 =
0x06), so the comparison always fails and mmc_select_bus_width() gives
up on 8-bit and 4-bit, leaving the card in 1-bit mode:

  mmc1: switch to bus width 8 failed
  mmc1: switch to bus width 4 failed

Skip the power class comparisons for cards with EXT_CSD revision < 4,
as those fields have not been decoded anyway.

Tested on Nokia N900 (RX-51): internal eMMC now negotiates bus width 8.

Fixes: 60443712195b ("mmc: core: Fix select power class after resume")
Cc: stable@vger.kernel.org
Link: https://pastebin.com/QZy6eULR
Signed-off-by: Ivaylo Dimitrov <ivo.g.dimitrov.75@gmail.com>
---
 drivers/mmc/core/mmc.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/drivers/mmc/core/mmc.c b/drivers/mmc/core/mmc.c
index a02b04938e1a..0ae489e587fa 100644
--- a/drivers/mmc/core/mmc.c
+++ b/drivers/mmc/core/mmc.c
@@ -772,25 +772,28 @@ static int mmc_compare_ext_csds(struct mmc_card *card, unsigned bus_width)
 		(card->ext_csd.raw_sectors[2] ==
 			bw_ext_csd[EXT_CSD_SEC_CNT + 2]) &&
 		(card->ext_csd.raw_sectors[3] ==
-			bw_ext_csd[EXT_CSD_SEC_CNT + 3]) &&
-		(card->ext_csd.raw_pwr_cl_52_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_52_195]) &&
-		(card->ext_csd.raw_pwr_cl_26_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_26_195]) &&
-		(card->ext_csd.raw_pwr_cl_52_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_52_360]) &&
-		(card->ext_csd.raw_pwr_cl_26_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_26_360]) &&
-		(card->ext_csd.raw_pwr_cl_200_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_200_195]) &&
-		(card->ext_csd.raw_pwr_cl_200_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_200_360]) &&
-		(card->ext_csd.raw_pwr_cl_ddr_52_195 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_195]) &&
-		(card->ext_csd.raw_pwr_cl_ddr_52_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_360]) &&
-		(card->ext_csd.raw_pwr_cl_ddr_200_360 ==
-			bw_ext_csd[EXT_CSD_PWR_CL_DDR_200_360]));
+			bw_ext_csd[EXT_CSD_SEC_CNT + 3]));
+
+	/* raw_pwr_cl_* are only decoded for EXT_CSD rev >= 4 */
+	if (!err && card->ext_csd.rev >= 4)
+		err = !((card->ext_csd.raw_pwr_cl_52_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_52_195]) &&
+			(card->ext_csd.raw_pwr_cl_26_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_26_195]) &&
+			(card->ext_csd.raw_pwr_cl_52_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_52_360]) &&
+			(card->ext_csd.raw_pwr_cl_26_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_26_360]) &&
+			(card->ext_csd.raw_pwr_cl_200_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_200_195]) &&
+			(card->ext_csd.raw_pwr_cl_200_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_200_360]) &&
+			(card->ext_csd.raw_pwr_cl_ddr_52_195 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_195]) &&
+			(card->ext_csd.raw_pwr_cl_ddr_52_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_DDR_52_360]) &&
+			(card->ext_csd.raw_pwr_cl_ddr_200_360 ==
+				bw_ext_csd[EXT_CSD_PWR_CL_DDR_200_360]));
 
 	if (err)
 		err = -EINVAL;
-- 
2.25.1

