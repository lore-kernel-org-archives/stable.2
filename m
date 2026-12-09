Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844949;
	b=wbuCzulxbRq1e86cBlzps5DmarjHISNQSodFl6xnp1skLTSej5GLVVwuWxd3Uh/chlMq
	 9bHEfZjUx3lMDDyJ2yyMgRlfZkslbwK3WoNZ/L2nrHWvK+beV6hKqyjlO5y46O/v8x6pl
	 lGWDYJ1wrhhmIJMQJuHsX/XCphCSX2Woqa7kqizIe+sW7U9FdooxiE3hvGpNI4NobdwmI
	 ADKyXoZ2pyQUgqqA1mhJnzifV7GDAYw9SFhe/ISF3q+3N09YbA09oDK882iBC98wQXdB0
	 RbQt+ulU71tT1rbnj6PNuh1Ni/tthUOjzOLBcVw1/WcxcIIb5jZTwQKm9te772+Q4lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
	b=Yf110NB0fUosynMh5RTMKweM/Y11Vrppt0oE3I5TsCdtirjdsaU440bH4Ek5XLY/xDEo
	 3Az/6o4JrmdZb7TPtS1X4CT2EeO10PK3veVkM7RVjuE1ZCwXodQISmLZkUWxw/Q0FQ7EA
	 J+trEwsIX7NB7cO5pgiLmqDPWXhfO8jUNvuh9ix9iJzrxvAZJp/JUQ7hj5sCRTbGdo55G
	 J2fqrQXfimY4vs9wtXfrCbAoumIN6o0XbWowlpsugZ2bkJhjN/si70XOmlmT2kUJ3XoVV
	 IBHdTJvazHp8uvsp7PNeplzKMXx+Y1PY7Y+kyVUrsVVgJUHDF++TffgCHPUV648SQCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PigOv39t;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90AB6606A336
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:35:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90AB6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PigOv39t
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-84a248254f4so803144a34.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:35:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844948; x=1797449748; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
        b=PigOv39tj1onhTIx2KYM98dOPltqxDDGHzLCOp7FajLfhQGGuj9IBg8Sz2SgOgMTN0
         OtDSGpq3YiGo7XuiF/GGZwBDvtHtX1WCVemibedXOGRSdnQoWVteMz368819neVk3RDU
         +XWe8X5jVAp6pX+CH2tEUcxBLmeJtwEGy3aJUIDHbWKiA04UJvq/Md2SibgSDgYARk+r
         xhXD9wnT6ykxVo83MUC1Z/Eni2DEmKh/W5oK+AvEvLniSYISHRiUoaOWw7+Ehsuk+ymI
         kKmabJzYFMzh/xbDe62A4a2UuhCM3m/1qAzBc/xPMAXX7VOf7THGXgJ7a1UXNVX1mxGc
         P6mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844948; x=1797449748;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+jCu/hnq3nsTS+wlMbekmj7pg5FBACCbTmvyRefNIo=;
        b=Finrt9TjBQ1dphfiajHRApA3mp8mArChwiAWnRXr5BWVWpuSeiPLtI+nF80Fs8AOjL
         bOjNdQ8oSHFPPMmsFAMdgAI5kz6dUPTL4u9KzbAyzrib9A2zrN4q0qhZaQrztzCkXYLC
         1qJTfcmez3IsyqqKJrwBm7uY2R2EKYjloVz06k9xrHqMYO73wtQSAj+lwzt3KgbY1aOS
         XC1xaSP3yY1YucEmpuW+vjz7oDYptNgNY1mVH9MNApsy81MMz9VbdsQiU9pCzexrK+RR
         eNAn9Y1lHniU0UyGKDNC5xtKFq0elhcSIG55mezpZtMjc8+ys7IYEeHkmBl+mE8E+pIZ
         vEjA==
X-Forwarded-Encrypted: i=1; AL+hErEwJ7JcYYga2cCINOK3FZOmu53pHK6WLQcmDUDUId65TqlqPGLT3YlPQky/NWemdZWisrEEVH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hBXhLE/k8VjM4I2/Q2pbAzNDHtQDdDDF4pujW7jnUYlFiR1ak
	ptGEsjuWh6fS1ddfxgJb+ptwidvTB4kKOn7PIagaBnIq9CuoWV8qvq7y
X-Gm-Gg: AZFdTZeVDL1fQ4i9t06yA0ZXVk+t74llmjVYW4n0ZcEcwEyvQb0fKbSOqh0DttyYldQ
	1jSLQZaD+UUYwb4PJaw5NVTlmWkrokQHXYGIZtwecnMn/oo/dUmUjQgrUQXNh3oqwH7yfPQueTa
	scOM4I9h66fnqiULdOoG8fMSfrOQ/DXEQVELyFwdbz3npkkjDw5KCfpo2iyuwfvgD/ilxVUcuqd
	KT9NZZvvemh0dhjVQwlUBnrJOj9DwrOqOGZW8fiMpUn2fXzXL7+B5LuCb+snV+29izJQDq7scqZ
	KNxDGNwy+B5s/yKqiEd7ahmKfyGuWrAYrjHMoDa/IcnUZwWjwVY5gWaVkazfYVqGIhVMJeUqYnC
	dOepHip7cQjXYqnC4NHHrc2uRycadMGWLiEi+z52Kj+U6vAEyklLpZpMcGYNcPt7ycFIvvcK+fz
	AXuOnyrl8FGMrNOB4YWHc6SdLnjthpRaI/e4wDC2rmG9voE9Ighc9M43EGd6AsWSiO0j5U4zKpS
	a3o7laH/TTUhQlGjFcAOUJUbO1+N1KZpsZl4EdnGXomE3g8BD/8L0DaO626mIfo2LYIhruRk8gT
	OEPwzMxC7XUt0dIm/yFMj5GYXLehCSV6HIxZDTDw8s+Kmhx+w+BUtxPglfaqtfe4IHvmquYYEji
	2OYCSbl9uOzFePCpnXJg0eeKYQ8/G+j30+JkikMAbwe1So0CQxUsl4LfN6+Hb4liYs9FFGvMaHU
	iFK1D6/PBIxvjzmGWOP1gvO3A95CwFeUl6bQ/cOgdhFpbT6xxstYrZzRto6xSXELTS3fPV1Bfti
	Ac=
X-Received: by 2002:a05:6830:2e01:b0:862:88c6:1843 with SMTP id 46e09a7af769-8643c4feb42mr3165996a34.19.1796844948418;
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d936f4csm3178192a34.6.2026.12.09.11.35.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:35:48 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Wed, 09 Dec 2026 12:35:38 -0700
Subject: [PATCH v6 2/5] mtd: concat: keep the ECC statistics of every
 member read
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
Message-Id: <20261209-submit-mtdchar-page-chunking-v1-v6-2-1889f63bba04@gmail.com>
References: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
In-Reply-To: <20261209-submit-mtdchar-page-chunking-v1-v6-0-1889f63bba04@gmail.com>
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 =?utf-8?q?Micha=C5=82_K=C4=99pie=C5=84?= <kernel@kempniu.pl>, 
 David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

A MEMREAD on a concatenated NAND device can return success after an
uncorrectable ECC error, and can under-report corrected bitflips.
concat_read_oob() passes the caller's statistics to every member it
reads, and each member's mtd_read_oob() clears them first. When one
mtd_read_oob() call on the concatenated device spans two members, only
the last member's counts survive. MEMREAD derives its final status from
those counts, so an uncorrectable error in the first member is lost
once a later chunk of the request reads cleanly.

Give each member call its own statistics and add them to the caller's.

Fixes: 65394169bdae ("mtd: track maximum number of bitflips for each read request")
Fixes: 7bea60569277 ("mtd: add ECC error accounting for each read request")
Cc: stable@vger.kernel.org
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/mtd/mtdconcat.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/mtd/mtdconcat.c b/drivers/mtd/mtdconcat.c
index 5f53bebe3629..6251468a8014 100644
--- a/drivers/mtd/mtdconcat.c
+++ b/drivers/mtd/mtdconcat.c
@@ -269,6 +269,7 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 
 	for (i = 0; i < concat->num_subdev; i++) {
 		struct mtd_info *subdev = concat->subdev[i];
+		struct mtd_req_stats stats = {};
 
 		if (from >= subdev->size) {
 			from -= subdev->size;
@@ -282,10 +283,21 @@ concat_read_oob(struct mtd_info *mtd, loff_t from, struct mtd_oob_ops *ops)
 		if (devops.ooblen)
 			concat_limit_oob(subdev, from, &devops);
 
+		/* Each member's mtd_read_oob() clears the statistics it is given */
+		if (ops->stats)
+			devops.stats = &stats;
+
 		err = mtd_read_oob(subdev, from, &devops);
 		ops->retlen += devops.retlen;
 		ops->oobretlen += devops.oobretlen;
 
+		if (ops->stats) {
+			ops->stats->uncorrectable_errors += stats.uncorrectable_errors;
+			ops->stats->corrected_bitflips += stats.corrected_bitflips;
+			ops->stats->max_bitflips = max(ops->stats->max_bitflips,
+						       stats.max_bitflips);
+		}
+
 		/* Save information about bitflips! */
 		if (unlikely(err)) {
 			if (mtd_is_eccerr(err)) {

-- 
2.53.0

