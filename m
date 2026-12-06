Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541052;
	b=YqsIeU3kNnGork7cbQJejFeorKsBocsZ8cw37GxjSkipY2nzk42XzS97+5BIgXcSQAOW
	 pXqB6UE4ct2/vre2IBvftQly7PvaakfQuA94/oqeEiVcC6tGuzrzX2OnULDIyDJ91zlkI
	 tu5Lp2tz97rs9cEuMOM76QC8vubjLR9cUK9LqYQM04iC0yVI1IVRTmRzxqOMsA2Dx6C9N
	 uUXTmI4u6w+1Inw5L+r5RDu5D2WrKifnOfcZiqvwDEu9VgRIan6AglNw9lOJBV4kIyiNF
	 Limj0yO7S8EdDOBDkf0X59skQRQepNXBflP/vLJYQIBONrcaJx9P+ld/eJXGK+lkMZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
	b=OsgR5op2IZxRHm/IpHYsq2fQXjjr48LSWNM64ErcSjuiKI9GZpGhE9XbAf7k8mf60oxY
	 eGIMUuYDrtab+wiVMDhlHfxE+uX7CBF6zp/7UH964ABG4cFQQLzCJtsVU72Y0u2EiR4AZ
	 lidrMISIDZ1C7yoehPEHgiHoMONTXSQ7sCcsbAx2xHK2OE/Wy5TiAE3+k89XiEXIhX3Tu
	 SQX5q7mWvQYav30LnUJoi68uHtzgYs815EvxRN4JFLIKFPfCUd3g2pRpzmhIgrpK1eHbo
	 afztkI4+681GyYoVNgM/5VWeTYgLvyTYSODH/uUFj5ZWoq6XubytUzHMHKFc8u/U/JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuNSkb1O;
	arc=none smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D09BD606A335
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 07:10:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D09BD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuNSkb1O
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-70b875f6f13so1937423eaf.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 23:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541051; x=1797145851; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
        b=VuNSkb1OEbOggeB+3gPMxtprBgTrrJq0Z+ePUr2mntV9SajpX1VaVSG3WeulYdPmbz
         5bOJSAI6Uo9LLwZwwvmPp7PU2qKYAatlIF9gQw1rfHg8x3Jj3GlvAfGoe5VyvauNhFJL
         lmCLpVMrPuSKEtt5e+8d8qtSZq3VCFc401yZwgVc9yTZaCjwsQ7h2ZTJJSmMJJu8Wbsa
         q6tb+oMiMF0B+mcPkQAgsFPQVbLBN0+UdlDtnhVOBoGklaCJUf5sMkQzL8sy1b5o6jJn
         g11dQI+1q5nbjxN5qyZ7rwWz6kCelWwWyCQa2ni6FjW2u0RabEV0hlArH6XaagYVQgED
         YZqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541051; x=1797145851;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rWT71xjvGxewsWLAKfPuEN+E2TaI6tkjfVbWEtnGXwQ=;
        b=DJgZZSkFgk5OFsm8kehjiHIMLLwudV+epNDwciYyhu+DKee1XdnfqOwIjIBweB2+qe
         WXUMG2MPy2CBh5oYXUzP1WAZRSfL/KBitGxhoiIIebdusED5aZq509FPHUMsUHQ6orcY
         9u04rlFMCRQeEL5Cy6MyRvatMetonZC/cu9NCF92ibyKnoA8JWfHNU1N1YVT6teUH2Ud
         oWgybC0eMq+8+aNJvqiMvkKzt7rhWeds0qlKoR0VM6sCtdfbR7y2IBj6K+ziyTAO6//B
         GGrSn3YXm66eoWYJ0mdmqGIcVmcyKHpo2T0FbmH6BFfHiokQo0MHPJxbK3KfaQ8nXDwu
         zy7A==
X-Forwarded-Encrypted: i=1; AL+hErFEaOroyOLSgojuTOGOfLsbcsN54DWDK+arlOIxlBQ6GqzsCwipmnHBtKuHd6xux/1FLRtLJ+I=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VVSHLYG0zOkOy1pmL43aFCc96KZZT9fnCTditqnZwPGMY+zyL
	UWZW7+OYNMtcIbQ0gU2nNnBHWHBREKWJVhJey8t77BHPgMoOUOK0egzx
X-Gm-Gg: AZFdTZfG9HjXilHEs2rYhYFkMLKeakzGGlVbUowi0qSgj7uCkhsZaCczHiQZzLyPzcx
	x7CXnUs1Cs9Shu9x+axloMCj0mcmvLcWgcAQDuPA3XcUgHUGHjL/Nhu+3Herb3wY46QmMHW4ajk
	3ioCSVV3dVAIYVESxjgnG/LYjfsPnTOtMpoy5B/m+bw6zHbi90fY09yM5eIveQB0+ER4ETgLaG4
	qb6WnO2Yb9nUui1fqXTZa1Z+q74clro0drI5OQm7EOEMhYRT2B3xzfh51hzCiy3oMT/7vgvOzqJ
	b/e4EI2NZJh2xXocRZd4bst2RboukkZnS9sozWYmr9Cp2xpUKFLzKcGUVPxJiG5rGsBBSqorKjy
	e3buD4KDE2NN2vzMknZRFIFemMBYXeydx4DnVngo28729O+dGNBm8D0LTjzolL8MUZdy+t8r4J0
	kk8CCjKS0hJp/9YNDZFpRt1Yn2AO5TIxMB7ktH78OHO+k+QwgyKqMr7frweQRMwsFVb0vKRu4EG
	gRGaP/zf9J6DlVVGvq2JjceuzXV3yUrhIlPCHGYUicQ0HDTpYrHrtrK63FFUQl9otNyNeTj0eQz
	oidyF6WKJT6/qsU2WQwHAiQCjWU+etoz+IBCBmOMRkU11lVDVHgGMOLiQwMNs4XVXi58gkCUoGK
	2CMVxsaTFuHAfdc2tQAMYC10z3yAGNtObp7beyph66YGQr99QgKHMSTWWYlzTf+gp7H71VMCMRv
	z3sBWX9qd6CwQwhcLC2a3RbMBom0FJItzp5qHVICjhlJzvCrXnpEkrWss=
X-Received: by 2002:a05:6820:1518:b0:716:c04a:4771 with SMTP id 006d021491bc7-71bf203da86mr5905492eaf.24.1796541050740;
        Sat, 05 Dec 2026 23:10:50 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sun, 06 Dec 2026 00:10:38 -0700
Subject: [PATCH v2 5/5] mtd: docg3: report the maximum bitflip count across
 read pages
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-5-3b0c523d750c@gmail.com>
References: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
In-Reply-To: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A clean last page can hide earlier bitflips in a multi-page read.
doc_read_oob() tracks the maximum number of bitflips in any page, but
sets its return value to zero each time it starts checking another page.
An MTD caller can therefore miss the indication that the read crossed
the device's bitflip threshold.

Return the maximum after the last successful page. Also record it in
the request statistics so a later failing page does not erase it.

Fixes: edbc4540e02c ("mtd: driver _read() returns max_bitflips; mtd_read() returns -EUCLEAN")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/devices/docg3.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/mtd/devices/docg3.c b/drivers/mtd/devices/docg3.c
index aa43f4b9862b..4b2d635616ec 100644
--- a/drivers/mtd/devices/docg3.c
+++ b/drivers/mtd/devices/docg3.c
@@ -861,13 +861,13 @@ static bool doc_oob_mode_valid(unsigned int mode)
 /**
  * doc_read_oob - Read out of band bytes from flash
  * @mtd: the device
- * @from: the offset from first block and first page, in bytes, aligned on page
- *        size
+ * @from: byte offset in the device
  * @ops: the mtd oob structure
  *
  * Reads flash memory OOB area of pages.
  *
- * Returns 0 if read successful, of -EIO, -EINVAL if an error occurred
+ * Return: The maximum number of bitflips in any page read, or a negative
+ * error code.
  */
 static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			struct mtd_oob_ops *ops)
@@ -960,7 +960,6 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			if (ret > 0) {
 				mtd->ecc_stats.corrected += ret;
 				max_bitflips = max(max_bitflips, ret);
-				ret = max_bitflips;
 			}
 		}
 
@@ -989,6 +988,8 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 		from += DOC_LAYOUT_PAGE_SIZE;
 		skip = 0;
 	}
+	if (ret >= 0)
+		ret = max_bitflips;
 
 out:
 	if (ops->stats) {
@@ -996,6 +997,7 @@ static int doc_read_oob(struct mtd_info *mtd, loff_t from,
 			mtd->ecc_stats.failed - old_stats.failed;
 		ops->stats->corrected_bitflips +=
 			mtd->ecc_stats.corrected - old_stats.corrected;
+		ops->stats->max_bitflips = max_bitflips;
 	}
 	mutex_unlock(&docg3->cascade->lock);
 	return ret;

-- 
2.53.0

