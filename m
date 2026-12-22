Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958325;
	b=q7ppZday//2OUMXWSIf82dhWTox+3T7g040JsFa+Lej3J9wDKRk1yj2iP04va9oFzmYL
	 MNUrxoPAl7WFEoNq46zWbPcopHlYEWkv8MwnaBdck6pFm0yQ8dhVOUXL5W+kkZ3WQ1h+D
	 QD8C6MyHvGGAbCNRN4BkzgglaTdbW9enno7dXooOWOFFkxUAwa+91G6v3JWjl/1LvpnSD
	 fJYfl5nkBe2NW+JNj/sKLEeT8/dUatTkVF6YdGAUDEMVN94zSWNRNTubOIkWk+ggFZ1cv
	 qVmcgEAsSzlIOgTaUOHV3p3xrNHFK0eWjGisJjZPrnOr7Gg7Oy9yHu/Z1NmRb7BqZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
	b=bIhiM0mmMfiQKXp1zW9ib7DQ5FwHlz+ndROT3+dtzEzcmO2IGMW+6HVluW1Lpy2OkCmm
	 XewMfIdBoBbl3ARy5UYEfSDTFirIUE4Umr6+Gc3QINcw9TSLc1MI84M3QuSHDuTqEZpg0
	 J0WYUgS7EPDhJ6cR+K/pM/9ub4Jn2PqzyywhqHwbQFvq2bl1aCcpXxTtzpF8krhVh97lU
	 dkfUbiYkq36znELpw7gl4ZKcSckC/lNJCNzpHRI1oBWlJuFNvuXjprkzfEc5QABPNOPC9
	 85t3JyyOpRMvHBFCsQMjE/UCvtk6tozA+V9xc3pOzLShD1OEBu/kP7P/1bKODVRnhQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsksP7NP;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7787F606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:52:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7787F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YsksP7NP
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so516119a12.2
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797958324; x=1798563124; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
        b=YsksP7NPN4Un5wuui7fPLgahRhZm2z/xmSwNumpkppqzzq+2S/Ubt/PgVf7b2m192k
         oqwP7cacyVgAVg6osYIE+sEc3hWpto93UtKpJdxcFwTOWthEvHq40LddkKR+0kwbtBsz
         7kpNpX4wk4P+lwhLyfItjIw7CdPSap4LdrzFT+VuexCIJMCfU7cRkB7+/bx+9isjzscZ
         XTtCvtvgyVF9O1kaDaz5lCc8meWFcFaiEHA0DNlTeBF8vSRd6C95gySnkaigptThurZH
         6sAcG/jC2sJxeVNaclF4Kg9u42PzDZTawAYq+qBTO6w+4yHfMvZdC9jOw/i4C01G4Eo1
         EmLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797958324; x=1798563124;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLAve0XMOS7EkbpiZ5AoM2J52G5tQyFo44rZ0zrKeic=;
        b=ShYAMNS26JHMyq8f3fXznTQj5hS/WxOMJp1WqRuQCnupvdvFsZtJIzIjG2ei51oMhg
         BNw5GdXHsNvTYv7jVDBB02mF/FDdma/EuiBUd+lGUGnXsNXYzDHlfLzwgP1naOoSwiHH
         bsB4SQ6astFppmx+N6qstCkazmI6kWxWCrJPc6gzZmWGUuAsSsU/fYmeJrZPvU8pMbMb
         FJTmH0TSJfHKdBEqw+pJ6vYWXalEevsFb6A6U/Rsq6mRJcS1K5IoOjdBNb0idHLaRbYD
         2mBhgBZsFN166CiGVfTZf/zZV+MfkGTV7K/1eA+8EDTmJe028qopn6JZjKy3RtPRJXnz
         0WuQ==
X-Forwarded-Encrypted: i=1; AL+hErEN9lqQbJZYsknf3KliSqHItaXgSSzVgWOUY91FdZZzqqc6GbLGmvN4DGY6bNF/burQy/clHy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGL4H/FfuquzkiST4YUMi2dQ8a14apnRDBwO6nJfWDIyufofRjA
	9df0mB4vvceS8aZQJcEM06eBZJZQazjkpJXtA+X6nhl5W9ePFcapj3bu
X-Gm-Gg: AZFdTZevhQA85SBXg/7jWfs4G5Qcprcs8sf9yVkDq36YOTxXhZxOKnYrOMzg/6WLvl5
	xQjzQYhr62lPe+6QS5al9POwJxonPLA3myLUpr0zKETDqyZK10vsvJcAycOfqOjSptltdeDO1Yy
	i2UrvWLjRj2sDBAaA72Bv/mOWpW/QliBAUX1pbIb9uBNydQzQG5ylU0UijeB5csd6ohAa3IZ0Ts
	piC+lG4wVYuD0RRa2cfWKVwJEjF/ywzf4neaELVMpR9nYqnTdd/zwXCqSuvQwzAvgq0wOwWSGog
	tPoucLScbe2Az9UZISfV1NkXeuKxzgTiUwEXI+udgQufZOIFBmq+KuH5sHdvo1xlxMaC4jj1p9r
	FC7W3TpDNmcQh/LSoQhY6czCSZOVtQcoW8FpeF7v0IzD8y6YKS4XzlkozOCG1/KTE7T5fdKO+lb
	O7A3beDbFEni+tC4KUlfqekItKAxDCJrvt+Sf5otYqoGrVlt7IGuW9VZ+A1a1VreM+93Rlg2oEP
	U0LqxNU3zrLvf2jIxXhCSNxFvlodDpevielZliBnPEih0Sav/2yhUyxaVqfVx6XkzFRTwlxXxej
	E0jnwB6gWRm7eboMKnH1kI43Igh4TQiXTXuJ+PzkprWfH3BpuHV5EAgwxHyh0Lmfvza2K3ymzFI
	aV3MDi/J0wZq6cgXU
X-Received: by 2002:a05:6a20:2588:b0:41d:4e19:4575 with SMTP id adf61e73a8af0-430ddc0c863mr2660174637.38.1797958323655;
        Tue, 22 Dec 2026 08:52:03 -0800 (PST)
Received: from localhost ([2401:4900:1c2a:7122:b8eb:5770:4481:42a7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c716caasm3720861a12.16.2026.12.22.08.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 08:52:03 -0800 (PST)
From: Punnay Sharma <punnaysharma805@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@linux.intel.com,
	endrigo.pinheiro@hp.com,
	filipe.rodrigues@hp.com
Cc: zhenwenliang@google.com,
	meatuni001@gmail.com,
	linux@weissschuh.net,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/4] platform/x86: hp-bioscfg: Fix deadlock on module unload
Date: Tue, 22 Dec 2026 22:20:37 +0530
Message-ID: <20261222165040.276740-2-punnaysharma805@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222165040.276740-1-punnaysharma805@gmail.com>
References: <20261222165040.276740-1-punnaysharma805@gmail.com>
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

release_attributes_data() holds bioscfg_drv.mutex while it removes the
sysfs files. The removal waits for running writes to finish, but a write
to current_value needs the same mutex. So both wait for each other and
rmmod hangs.

Do not take the mutex there. The files are removed before the data that
current_value uses is freed, so the mutex is not needed.

Fixes: a34fc329b189 ("platform/x86: hp-bioscfg: bioscfg")
Cc: stable@vger.kernel.org
Signed-off-by: Punnay Sharma <punnaysharma805@gmail.com>
---
 drivers/platform/x86/hp/hp-bioscfg/bioscfg.c | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
index b945e14683b0..2e0d8f180903 100644
--- a/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
+++ b/drivers/platform/x86/hp/hp-bioscfg/bioscfg.c
@@ -614,8 +614,6 @@ static void destroy_attribute_objs(struct kset *kset)
  */
 static void release_attributes_data(void)
 {
-	mutex_lock(&bioscfg_drv.mutex);
-
 	hp_exit_string_attributes();
 	hp_exit_integer_attributes();
 	hp_exit_enumeration_attributes();
@@ -635,7 +633,6 @@ static void release_attributes_data(void)
 		kset_unregister(bioscfg_drv.main_dir_kset);
 		bioscfg_drv.main_dir_kset = NULL;
 	}
-	mutex_unlock(&bioscfg_drv.mutex);
 }
 
 /**
-- 
2.56.1

