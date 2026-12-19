Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655406;
	b=0FDRbJGVCod+EmOS8VEQdLM0Mp3lYh2aRVLCOUJFp3QNnt2jzmA3C1i71VzmojE9WdZP
	 /4iBZFe7jkhg5xqpqIqfnXnQzWIaewlp06gRNPPAuURopOyARZLCi8PvY2g7vs+kfVnN2
	 HIxm3njFrgMy1J5hKosJo1nn4wZ3SLJm+on3StZzO5jczEH8LXVcGlw4gHCmYNoC/INje
	 c87XzML0Ef5csdMIbZChTxp3Z0pLB8rbaEbKe52gswsNj2KTMmRtx/SQipecks69ltqDF
	 SspHtrZWbKnNUXAfGL+rgzGXQdRV+7GIRbKZ38Oni9iOJBO8q5wVQddEkPtBuQyUWAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
	b=NL7zQpb9Fr6VUnwDmNXzJF0ewMAqdSgRi9Fn8xtMV6wCXkw4R4XCivN5m5IdxEHWYBj9
	 B3KLJ6GIvJidQjZ7kFEd+xOB6dLuVM9ER7aXafJXhF+Jayk5frI2nqtEhVpBkORX6xNOY
	 kisFUzTxRlhTUU9neUMsMcTLCPkfTbUe0oE8FJI+svWLYVaPEJrIdu1dM0ZzRzEjLXEv7
	 FVj6+3c8U0VHFrJIVB2JkOJDUi1c+Qp3of1ZWJmCcrDfwJs6z1jTrYQr8/s0PB5LNYAC6
	 VbU25ifUwrfXmwJB26wP+qnDWwkuPy/xS4HMSeV4I2ZOjbrs2BE4Xb/XODeOqZwritA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzmY+h1z;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D0C606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 04:43:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D0C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzmY+h1z
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b40283c001so675073a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 20:43:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797655405; x=1798260205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
        b=YzmY+h1zg1r/FODR3dGi/GBmO9FvI++gJqzS5y1VJlCHGJ8K/tPgwZFZH/Lw9LuRhq
         Z+k+gEkTQGDdLv8OzFeuq3gZiGK6lu0IFRi6uso4kyqcqG8OZ9F0Ly5HfrOZ1ENWungv
         5Yil1XeZ07+5+UhzT/DBllnEDzWSdKYCi6x+lDywJNb8/pzfzCPX8hXQohWS5dqEsqxj
         9GG9Ak4oJ6gddinnxv+wl4CEOw1p3MVXpgYbL2YjF6ZUvw0WG/NsgFIISSnkF6iUoXKu
         JyO6nEsYNAhtCxnuAUCLOI/rM/2JEjFVC18at+KJymhh+ouPLgaV2P9xfMKcdgcxOr0f
         S0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655405; x=1798260205;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mTJii3boyaclI0KP2KiGz1V01XBa55r0uQU5gft6fnw=;
        b=ZpMhEV6zhJoxKe1BU7zpmhqkIfu7g/sTuY2cJsz9kYfGJCEPiVHhPEnY8UIuR75Y+h
         tAKd44XO3OiWdefKEBu8dzf+0gdF3GqsiierIkLuYrd52zqjpA53kqP+3EFNbZBQ8KPv
         FiCF9nwc3oTjgun9SyHIcYuuf6QogTm9JeIym9/a4pU8MJf4NZLv/633GopwsMe4xdBe
         sBtOrwGXqLMy4uUv375cszsrFEnG54oByu0e16zudQKYiiMyt8ScF+oVSYTjbAzpp4b0
         KlTw8W6Nk8AjRkjg7WlA9Y8H+t8jGi2AJ3ZBBRe78y4Cye6ikGOcIqLvXGvHQBXIvW8A
         2y/w==
X-Forwarded-Encrypted: i=1; AL+hErGzAQxc0fOXnmNubXNvjcEzQZzlG92yiC1q5sSfhLBu+7lwfYARKoxrEe0i7g2nokzV0nu4uFc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCG7nKYL6n9sOCS6dEpeDVusuT2eYVLSY+bmSxTO6u72Nqbu7e
	FuDsbgBciP1k7vlbsLwlHozMFoXCDVk2rXgKZ7vNqyN79bShqBHy9w0G
X-Gm-Gg: AZFdTZcwNsx3S0jlK0QH0/agcittJENIp5cqyEpdfvUo/13Wjv/AjVmArqKaXhdz2gH
	Ims2m2sctzAODLrSMPFEQQt/LY8yL4kI7Z4+UZsnr2v/pUt261xpo2lqbgl6VoN2UPWNBAs43iU
	XdYcnPF65UsB0Sdq47ewhbezHaQcenpRW72tN/pkd0toRMblVAjfrwqiSnHopeklY1aYM2xTy58
	3sHf1VjCF2WBx8nNa3dy1wWyXi2Mybla9jTZB3/HRJluZ+/UM8LrAyNNId1uSgqLd3BUD7JFfK/
	N/wZIPyXFcNQ0DK/MSeNupeh3BOl5B+jcLpJO7kwQBXeSPyN9vVVnLI9B7gL5etViNDZ+v3Q59l
	j49FHLgBN0GpTv2jwQyMA0GwnOryCboy0Yz8+GN1f2d45ITki4WitcpIC4HOP5rJrB4cMB4j3WZ
	m4fvJeTqLg0h6M90p4UzCDAm8g/i7qTNUYLvK9btnhDK3FiiAk+efVCeuF/SBDxdCdtD7x/sP7Q
	T28ou9hny1cuPweLo/3hqz3f2oPLAaXrTiP9zLubQhzQfc/d7P8ej8NLpmrRp0sgANPPO66Op90
	AHD4DOrPUeDr6xd2Ty35e3vS3ODiyaXLyC8JIpuN/n1C5eNojlQkxJmGJx4=
X-Received: by 2002:a17:90b:3b50:b0:3b5:35eb:5e89 with SMTP id 98e67ed59e1d1-3b9b41e0c5emr599054a91.37.1797655405101;
        Fri, 18 Dec 2026 20:43:25 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d363218sm482597a12.29.2026.12.18.20.43.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:43:24 -0800 (PST)
From: l1za0.sec@gmail.com
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org
Cc: jack@suse.cz,
	rostedt@goodmis.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] fs: defer filesystem inode freeing after initialization failure
Date: Sat, 19 Dec 2026 12:43:18 +0800
Message-Id: <20261219044318.3905191-1-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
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

From: Haocheng Yu <l1za0.sec@gmail.com>

A filesystem alloc_inode callback can publish its inode on an RCU
protected list. If inode_init_always() fails, the current error path
invokes the filesystem free_inode callback immediately after destroy_inode
unlinks the object. A concurrent RCU reader can still hold the object.

Defer a filesystem-provided free_inode callback through RCU on the
initialization failure path, as the normal destroy path already does.
Keep the direct cleanup for generic inodes.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: 0b6743bd60a5 ("tracefs: Use generic inode RCU for synchronizing freeing")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 fs/inode.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/inode.c b/fs/inode.c
index de207f2..fff4fca 100644
--- a/fs/inode.c
+++ b/fs/inode.c
@@ -349,7 +349,10 @@ struct inode *alloc_inode(struct super_block *sb)
 				return NULL;
 		}
 		inode->free_inode = ops->free_inode;
-		i_callback(&inode->i_rcu);
+		if (ops->free_inode)
+			call_rcu(&inode->i_rcu, i_callback);
+		else
+			i_callback(&inode->i_rcu);
 		return NULL;
 	}
 

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
