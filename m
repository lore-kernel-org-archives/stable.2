Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449781;
	b=d32FyiUFQ1WZXP+HAkoHoqsdjHHsIsezDcEuR+wCnpQmcT70CJyjmIu2oT0ZsDq6Kjwb
	 N2y6jINne5/ORMHHggHZpDwm/j3JOmnPUzq369mV1el0CcWYTq+fPxJeZ6c5XUE8629i+
	 4m7MVqAKyqU7xwZ3oes2Nc2GJ8x+LDJMgpuCC4Tqr4dJgSS+MpPVIWG8Tj25KAE5VWSkI
	 qPmdPKNnAV3rfBpSJWGkzT06si7dpL+Q285DDjGS9SY8C4/5neo0VYz+2gDssllZGXVpO
	 AZ91j1kLF+BNxPGtEPQFciLexJ2WZrQQ12a2r68O3PBK+p6lNvSUA8fbScJL6SDh2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
	b=zasv2c75UtSS4lCCJaO19JkiG+qtPuovCgv2ext7Ai3dhHfVO9UoAiKGx+4S9sIxY8v5
	 HzYvkf7lJB1HDbhP6PSredOHfGFzUEPXe5uaqHp2upFJfDm4TognT8hwqCs7Q47kUJ62q
	 vMwPnAe1v5c/ZueaRojrBKg1GUWsfjLX4ZLJPKb+0csg1gBiiiV6TQ70NwZhkzbHJXzd0
	 +V+Ta1ebake8jsUo0HLYhvo4oyYZr0PcuxNQftiOsak8vlcoXeAnhRwvPgdhyndtbWEGe
	 EStm3vCguIudJLyNzKPAb50X3v0k7ALqaaHM/RDcwy2Zi6T3lNM/+FRzvlYVMdn7TJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CB6sKChz;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F223606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 05:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F223606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CB6sKChz
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-863fb92df84so637951a34.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 21:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449780; x=1797054580; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
        b=CB6sKChzMeBKCF5PoOpSLwYm+DscfhQPVqezIttgE0oeHbk1HF4XAlwsb5eWS6R096
         HXu2NrINWmcMFQYDiBRvDRzunk54OmydiBCMrpoIyzlUUQu5DmyCehkmpRkZ9/vWLwQT
         Gg1W6+R8sfszaoaW1mk3dwcrgraqJ4ddl5VNwy2XIlqTLmVz+zUxGNhyN4btuJGN5No8
         svnTlIPAABLVqbk3IJSzbIK5KNMkPQI88nmJ3s2aXUaRSl43jSgRRjgYzJMdCYZn1Jda
         ZyhwqCSfypv51zXRuxhRChU2snfpx2Kddr9MQjQznkHhdmWfQ1WmRa/yr6w4AOAXcARv
         XyXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449780; x=1797054580;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdhQJWcKwwOiTasn4ld0tCnGb2Gmb3QZZECYfJKL+4c=;
        b=ufvIqP2H9pQ7AGfyqpoxksp5SIFx5xUAxfq+aHQLsWaVrOgHI8o6nipFXBC2O2AYxM
         xdMzWtCCw3dtB1jGW4ifA21TZXWVSCDMQcNTMGo2z6eRSmLjS3hbnnuVDH3s7c4Zf72s
         QI7Hy9iiusQCPdIGAzEvysFuXGw+7YCcXGolEPx0Gx28wL9r6IRZqWIABM/xoMTWrRNt
         bYY+LbvrFS3UAUA0scnpvmI6gNZ+j6NJVFh9aCpsxnepV8uNX4AhRFzWjTffEnTyIHVG
         kQ8cCpEqDde6IiaTEniJBPJ8ORdZftHF+8g3QxTaW+P3ocFEgLgmKoAnDaBWM37OtXEZ
         7XYg==
X-Forwarded-Encrypted: i=1; AL+hErGguC6MQeIbUzr6dtvhKWrDKxc+Tyl0GvKA8s+EJPof72PgUicqW5RQKqDyxHRsabpcXicT1K0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hcQENYdabOVYgzmedbjHwuUZeux5GRLwq25XV+myG48sie/65
	lhm1rM4q+EvMIMJo7jibXfhMEvfyCUtkaUZj8t5AWbWM/SkgkM1bRNa7
X-Gm-Gg: AZFdTZd9qwpiAjdcBBJ3r3aqOUYRuvxv37mVz+7qWe8BSdNlEnPw/gL8afSqX2aPdWJ
	OlMcgCILsxYrw/DW1Wwego/4AFwntdJy+RpmDDUgt7xp+Odse4TP7voj/qRewG2yUHGSWpNB/G9
	F3bzYTkwUmQNsQX/2nmL6cGqCEQwgt0hEK6tf80KponONoImOOXqEHeo5THrVqI+h87FoaknDmQ
	h6brpO57cECWQnBdl7JNcsHynFK3XxEX+WvphpWudD0pxkOAXR7P58G8kkaehL23fEU7IyqMOSx
	BxPk6xTAjJ9MjLrodmrqWyuCtvH5qvN+EWKXC8xMlCUkwcCIk4CmJW2eubHIWcLvr37SePQMiW2
	KV1wljeGnABdSPqO1SRKj350tTaP9DbqSyjfsRKNh5xCvWTWVVJnRb635Zk3lgxKBspbEYqBYE5
	A8aJ6+qv7QWzoYcDhd39gsK0BiNkVQL0mgRhJqd5zPBWCET+hTQOXj9JHKkuq3YdSIltssgAswD
	jhNhqPVHwQd0Vgr7fsf3T7GyRs2IogvKDOtzunKnk/3MmDwwmXudv2y292HTkyqtlPEYvkE/4aw
	awXWkdgYMslslb0c8VDCvG4TQ0jqyljD3gHRRkFe89GE7IQCUCMZcGhuD1+URKKjZ4ZfmxK54py
	Rj9MuaIA2CE6SymlKbAWekrBE9m+ntOqRmeh/kxx5j9zsX3aloMgGWC/KsF3LGgusYOMgZsFmMd
	ZDJdyDCKYvy6fGxF+Coya3O+A17PSQJmpWRK8rAlWzr49oSQdjbbG3lIE=
X-Received: by 2002:a05:6830:2e11:b0:862:b4c2:d173 with SMTP id 46e09a7af769-863f8a1762cmr5401128a34.31.1796449780559;
        Fri, 04 Dec 2026 21:49:40 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:40 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 22:49:31 -0700
Subject: [PATCH 5/5] mtd: docg3: report the maximum bitflip count across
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
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-5-ea0bf6c535ca@gmail.com>
References: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
In-Reply-To: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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
index c00693aba84a..051c6f56d59a 100644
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

