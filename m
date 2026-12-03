Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316332;
	b=n8dmCononqcAFpGgQ66Lo9398jt04d+01ip2yNmwZJT8kNcSD2eSlHpuQ9cHS28i4qKS
	 tjohGNZPF1O5GnH2EM89jW5NRVBM+f2aSKxrol/f2DwFRO2Zz77SDbSyddH5wLTrtoiba
	 VAwwwZ8G9YkQpTwPqvRDB9lcC8i19vZt55qQJJ4+tSqM38oF6dc+LmQ7alTf2coGiDmp6
	 wKFkUoC8w7pUHa3b9i+0ex7jYVs2Fvb7HNDLASbWWjc3SmAXg84BLMr7V8wPXbyPg/My5
	 HwKJEbIQeIp4nfHMuRuQNLmRGXfPsCv104DDDU1Wl2JE975nrOF4BSZaJBUlaPNs9MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
	b=KuBIbhE4CFJCJKWZgcA9fsa0OkpI3ylCaMDTuqrkrrdcDaJ3BBNpL1uBuKTU6oUu2oxO
	 M6rQqCrFaOKl7//3q0EN9lTJZDBGcXbqR++YY2Sqzg2ArqlO1CSMjTLhK4/r/kcQMamEW
	 pXsU56yuYH0Sq8l9xVtrAYZc5Q+Z6NTKyXUOAQYlwp9KszAUckbtWTTwVkeA8bOFlTfZo
	 VR1/Ox6pELCoAsZPyPXxSsoQVczC2iDtYiqJlfjmiWueMzZk/jCWqTNeZyTGCL2Wn+QMJ
	 CrsrXXRebJKCRrHIf+WmSfdVtZ+1zHhC9RPyQZ31kZtogDoLb21lTrjiyNvTFIK4XvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uV2+cdLz;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0F91606A335
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 16:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0F91606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uV2+cdLz
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38747f42472so1177841eec.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 08:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316331; x=1796921131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
        b=uV2+cdLzeooxOk3i/1AdakW1tV/sIk1G65ZU7u9DJXgbTFIjNy0lZhZH68uKLdLHb1
         SmZuhzzRDQzqPKCev8k2r3G6DbXRK5rP4XjM+01fRMBvej5HkDxZOhjRb3A3OoveNmPm
         wMGXtGJ84AHh3ZGYsinVZ6vQTBtKkZWyzmHljT7TNjQyPiT02+xcEAXvCupQbf6x/MQ/
         +9LLreg/2Kayw7BFqggdG6azDZ9vXq6X+isDfRu52wcmQ8ylx8TzrlyJYB/79Qodksyf
         Y72pGI+vjchxEA9ZD66rflcLrgeveXzjQDFxCENfKinojh/vt6lPpKwBMcdYRccfoh+f
         myUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316331; x=1796921131;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tWWCfx3xKV9Pay0pNre6oTEvZl9I54kCBCsTPSebdqE=;
        b=bwRwPtBvECEzYcM+T2EmDoVtqttXcthRnJQXbvO+JOgNZVD7GB+qNzBkEIeub2L4Kc
         sGMtBeQoPX1Iht2fAmlMqvDf6fbBuLMqrAl4wPks5LLJ7Lwev3FPdc/o2czxj4QLM67X
         hh2gXh3pkl72FA0Gd0Pj4MN662+c6JyFvqbOJfCGYaqrJscie6nhLB+ZkntHNUsgRhNC
         hoJrky3J7zYAm5JMlsOEz5TgD1MpT6tbReSqLBbv79Fz3LzeUS0zHWO9rAekCBdm8wR9
         C8JrTaY8l8FM1bMzCzV6h+ADu2WgsAjUS66c0QIwlqy9ZepxfqMsF2pihueUAd2TJ8Wd
         XS0A==
X-Forwarded-Encrypted: i=1; AL+hErHPNMl5DEdI9q7jU+PR/IcBnzILRGYKn4JJCEukor/7fk6MkFTdwUOsC30lPUKdeDsq9mtBHSM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ao0D41MaOegIzKnx8dMto2IB93Wc5FQdkfh/423t5DmPYvBO9
	6/+rEq0vsKfgqjHVOcUTK/oB3NJdnpZiwL20QncZteDr6PAnxuBM4x/A
X-Gm-Gg: AZFdTZethWNurrE2BCpjAvI/S6zre7//DVsKP+2241zUH0EAT8Y3ojQkl8m1ndCp6uM
	evbLh4mCsfJsnM+0PbRcnM3sQDAu9CjuMHNet46Eyx1Ura2hDF+Q+JEbXLwTsoXK9yW4yf9Ke21
	tScHOguWday1ENvQNKqjAl80b7QGFrrYy1nqEaDFL4xNSI6yn2DZH31M5gESqGplq6g3i6csO9f
	RbdLNSJAu8o5HV0ixmkVhPqWvBxyRKdWSJ6xN9wa53cKVhu2fpHa3DEq1VMX4ycMmSMgesyAjmk
	dKLRKb7U9Lqp6NC/Q0PkK35HLEfCLQScLoqwPl+9GZH2DhpnQzT4XELvv9v/7I+UlhFo47LyAK+
	alFRh5ArVgDiDRAg+DZ6BV7YfYkslf5Xi4jUIosnzW0qXka+8gyJESCu7oUCPntzF5VErhSIaIl
	gtMwddANy7vj/LC5AVjBjaZhfRyFUl7lI+/ZJE0KudQ9XhXThhz3LLO+yMzAASzD5MPE5IpcAEe
	63bLMALmrPQpKKqHn4HvvLJEzh9se88E99iTTUgDYjp5p+0GlF8CyG5x4YBEvSXPg9zUgWfV1ZP
	44EuV/1CIyJyLTI5pyrVopD3gRsLRhwTgRQtNgebG5bPvmqQG6isXRoWTEjIn2xqWXJRW8UtFOG
	yhJMnpHijGeR908SlvMjiPXaU4I2w3D4hM6ceX20=
X-Received: by 2002:a05:693c:42c3:b0:387:492c:9c69 with SMTP id 5a478bee46e88-387492c9f99mr1065166eec.36.1796316330807;
        Thu, 03 Dec 2026 08:45:30 -0800 (PST)
Received: from 0.0.4.7.1.0.4.2.ip6.arpa ([2401:7400:c804:b668:b272:9904:c32b:2ee5])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38567cafec4sm143482891eec.26.2026.12.03.08.45.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:45:30 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Ulf Hansson <ulfh@kernel.org>
Cc: Maxim Levitsky <maximlevitsky@gmail.com>,
	Alex Dubov <oakad@yahoo.com>,
	linux-mmc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>,
	stable@vger.kernel.org,
	Hemanth Selam <hemanth.selam@gmail.com>,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Andrew Morton <akpm@linux-foundation.org>
Subject: [PATCH v2 2/2] memstick: ms_block: add the missing newline to the parallel switch error
Date: Fri,  4 Dec 2026 00:42:28 +0800
Message-ID: <20261203164240.31581-3-hjf3108@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261203164240.31581-1-hjf3108@gmail.com>
References: <20261203164240.31581-1-hjf3108@gmail.com>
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

Allow printk to finalize the record immediately instead of waiting
for the next message with a newline.

Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/memstick/core/ms_block.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/memstick/core/ms_block.c b/drivers/memstick/core/ms_block.c
index d3cae3a40dca2..1ef0811de0d9d 100644
--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -778,7 +778,7 @@ static int msb_switch_to_parallel(struct msb_data *msb)
 
 	error = msb_run_state_machine(msb, h_msb_parallel_switch);
 	if (error) {
-		pr_err("Switch to parallel failed");
+		pr_err("Switch to parallel failed\n");
 		msb->regs.param.system &= ~MEMSTICK_SYS_PAM;
 		msb_reset(msb, true);
 		return -EFAULT;
-- 
2.56.1

