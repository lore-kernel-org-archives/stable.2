Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654203;
	b=49eVQlp4FIcspQvLXnNAyeVA0FiGqQ2uf8v6BMB9eQbt4UZoKvflik6pi6M8gjlK/+DP
	 u2dxUv8RON0Hzfh8gqJrUm1teN9Y9J8Xl2aQrYxpwoD0Oz931+8tCDoQdnfDJgQopUo31
	 QtqbHUoUcUWUdOmkGpaDkHPshN4sLBSRuTA1Hg/SWZH6UBeusxgUjPUn+FMHnknDKnEsB
	 8tTFP7tgyG4G8F6F+BHeqEjWivvwORQIAPRFeKGAJiX2KnY7EvVX8MyaJJ3tcSAAHkxV5
	 bAAjfuzwL6kWxBI2E+3zu9dxbmwbu7eF+ljEbjqtDl1g2EHhbWY8Zkef/v4bj1iArcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bDSqqdLFKiCnvZTarJhPSyGTzjxDdPOE9LcHSxfgEaY=;
	b=VUuJPwkFKAtT5lUx3votxurz14HMCUub0R/gsE+3sl8Xl8C7i9PZqWneRK9E0UE2b0++
	 wa48AClQGQVblu5O4m+V5qli30InbP4d+uR7NNOdYea4wgUY4EeYllWK4U+ciJ1SMr2V6
	 9GauYC1WiqroIwTVVB1lrWbNJJXvvs9G86m381h4aowI8Wa/FY+/GHmKqFMxOPa9CuLox
	 OW2o9uMO0BeKVuzTQBvrVQAXVzzxRyYIHSHrir79WwJr22zPA2RwnJHtisCMnpAeZkHhB
	 a8keRQqWGOJggqcWNE/k4SKnqpxUODqCoCX0WTFH1M5pCDc4A3Z9TXXSu0hJHBo7G8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ifqRlaS1;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 424E2606A32D
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 424E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=ifqRlaS1
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9818deaafso999958a91.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:23:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797654203; x=1798259003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bDSqqdLFKiCnvZTarJhPSyGTzjxDdPOE9LcHSxfgEaY=;
        b=ifqRlaS15CEpObamXH3KZZv7ODfiPwDugFVk42LCc+0jdLwkJzyPBTSKnbGyCLpbVn
         xjeLcZleLQqaASdqrIng1YDR9KkLBrEKQaEqzvln02ACDolg4NQR5OwfuIM6DUspJd7x
         XUCba2QCnylW37JXylLgHIRE+YfnbN0dk9s2qfrOs85U3mZbwWLlUPf1tD9CmDXwQoCa
         viWy77pw5SPLgo3kGRH/U7RhaHz5LF84Tm+2i//NsgF9JWEW9++AbxT5JSenmlOKZmrE
         QQji24ix/ZxZ3b4JW+LetrlZGEr9wg6MXlbQIgs59pn3L3wX9b/3PQWFR/hY0/i2FBIZ
         zA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797654203; x=1798259003;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bDSqqdLFKiCnvZTarJhPSyGTzjxDdPOE9LcHSxfgEaY=;
        b=FqIJDSapxOFPjRmiLCXb/OZcrnvzQXZ6ovSTNXXbxKTd4s8jqfaJZoWRX9iL+JDt7e
         GzMEuIrH7OkG5S7zwrrNkMSWXQaf3xpT6Wst9EqjNjB2WEtYmrZUxT8UbJ/qEo6iWm5H
         tycDL7rCXJ+KTlePo4Fc/9Va7KbhEqftEsKZOijAjB0QahACRKirH0rGAwQyTgl7Km4c
         3G2IIyUGqn2DbyirzhhswL5PAP+P/F+nlSEIv45v2lV3XIRMf9DMjvjGT+qhBKKsYG5T
         Ix/HQcTteDOWXO57bc+tIFNUganV2tswsN4HpvHVJLomNbhQaCtyLNB4AWRsc3H0OQQ4
         yLzQ==
X-Forwarded-Encrypted: i=1; AL+hErEB7YhHO0L5P4EMQtKsqKjQEYp7eu+VSDorvN/NvChlxbiFe1WZ75jVjYnHElbeIlWpzTYDq+M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFGwLTuu4mGjih8JXeCRFqyVJ9SgrixE6WnPU6UUfz6y189vmUC
	+zioqTTkCrQb2b+gQQ5i0PEpPlzGK6HGApYOLj2DQd3bJlYkodnX4typ4Qy8LrG3s0U=
X-Gm-Gg: AZFdTZfi6UpD2fX53x8dIcdSB1fOcIbx8FTsjldKjUFPVbPxeGyCuq3UIarZ/2udojN
	JfZvqUuG9D0+d4+QzJpgqLkaYw/nV+r6ZLPwU86U+d27lcaRHf1N6JJUAcrnm9uJ8OeBTUNpl43
	jiCsx5Mgw6KG/spguoPQRjffwOiK5M6fLvP4eWuUv7xJjZd0H+hg8F9U1p3xqzZ1ifvkNzFahLr
	8FXk2IpeZ06+1KzmYzrEWINfgoxXvVB9FGq8eIAUuK3R4w2Z79DmkoPoDLWYwFXvL4cVDqSXk9o
	Isa04TUT18lDaEVgBJt2priim47Y/OIDF1TtGYIHFqZmQD+7mWmY+M1vTXVvpADgmt2LgSxH+8p
	VSbUlBynuTqFSn6gpGLWmUEBkovJz18P6PXbJT1C/nUKBRUFeuGo0Knqrx83vkeZP9FwdcbWpo1
	CGD3adoXYH/v13KsxRL0I6teAcD7SXEtV5YaK6P7aZp56VjDXHqKvL0XDbLQ1o+QLeaGGNhBCya
	1VSi3M6udK5z7o7ctMNdgWJsS3JlAxlYA4MDYslmI50TQ1aXJedfCcQwkpBAkD3LVU3kksHJwjD
	Et1RFRlzXvX/AZ0n3jXhzVAPkSko7y1ME+rUGJQvO1ggauDfOCPz+ZfXnQUU6AjSACkfsygSUg=
	=
X-Received: by 2002:a17:90b:52c3:b0:3b8:b65e:264b with SMTP id 98e67ed59e1d1-3b9b696fd4fmr405484a91.55.1797654202342;
        Fri, 18 Dec 2026 20:23:22 -0800 (PST)
Received: from localhost ([180.164.34.93])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b9a6b5c35esm1968314a91.15.2026.12.18.20.23.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:23:22 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	ritesh.list@gmail.com,
	ojaswin@linux.ibm.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	adilger.kernel@dilger.ca,
	tytso@mit.edu,
	Julian Sun <sunjunchao@bytedance.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] iomap: check ret < 0 before comparing with rlen in iomap_writeback_range()
Date: Sat, 19 Dec 2026 12:23:06 +0800
Message-ID: <20261219042308.106000-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219042308.106000-1-sunjunchao@bytedance.com>
References: <20261219042308.106000-1-sunjunchao@bytedance.com>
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

In iomap_writeback_range(), ret has type ssize_t while rlen has type u32.
Currently, WARN_ON_ONCE(ret == 0 || ret > rlen) is evaluated before
checking ret < 0.

On 32-bit architectures where ssize_t is 32-bit signed, a negative error
returned by ->writeback_range() (such as -EIO on filesystem shutdown or
-ENOMEM) is promoted to u32 in ret > rlen, making the comparison true.
This spuriously triggers WARN_ON_ONCE(), renders the subsequent
"if (ret < 0) return ret;" unreachable, and overwrites errors such as
-ENOMEM with -EIO.

Check ret < 0 before validating the positive return length against rlen.

Fixes: fb7399cf2d0b ("iomap: refactor the writeback interface")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
Reviewed-by: Jan Kara <jack@suse.cz>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9e72ab9d56a1 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1926,10 +1926,10 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 		ssize_t ret;
 
 		ret = wpc->ops->writeback_range(wpc, folio, pos, rlen, end_pos);
-		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
-			return -EIO;
 		if (ret < 0)
 			return ret;
+		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
+			return -EIO;
 		rlen -= ret;
 		pos += ret;
 
-- 
2.47.3

