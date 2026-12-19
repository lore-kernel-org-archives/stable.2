Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668561;
	b=i18st8GmRXPZtrjfOIPuAhKgcNMCxqeJ8IWq5YqBFltO3BPqMSPVS1507vC1RCf7f2/l
	 fCKPA9OGnn3epaWbPJw9szWlZntqzQsFGz3CP334VDZbWezDh8orIsQyJ3vvITuLeV+Mg
	 l4xHKi9hTFTsRlNlqjlspUcSfUYmVNt0A2woa734ptJudzNIsWfwiov5RMiS6EvN/GXOE
	 gO17J99iP/Eu1qKeiuKXthH1b04NGwobY6tBLlAEwYVGcqQ5WV5erzJnimGXPH6S0QsAK
	 QOZWZARH0xDvCf+Yx3ZRIobJUuqLU7Y2tk3uQCC3+QqMCoLw7rzL79j5zmCSfLXpIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
	b=q2rQ6nlUMHrbMCiuluPPcvFgyK/WeJXQtUtAzPdYtF5WUZ3D3EuDdLKrqTsZMTwEiTp8
	 4+vDCOp+R6VN6FRdPuFT+rSVGIruk0SCCZJVOA2pLTcxP9xzhLcIqZhDqoE4CEpysPqIe
	 pCNFs1FuQJdn9tXVmzB7vCOxn4rS9oci/d+QN535+PaMMooTKU1Dj1dabe0ft5oeGpBnV
	 n+H6gnxpsAfYZ/IDgu9ILmVw0XxyQBkqXCf5f7DMzL/qZogiHYjKI6V+/9rcEwqv6YdU+
	 ksrQhgBjAhr8zk8Kwj0yjFZQqr1WFTvl0KgqrIh/w1ibqjQ0DjUh3CJThCuWdhIJ0Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCI0gooN;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68AB4606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 08:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68AB4606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCI0gooN
Received: by mail-pj2-f8.google.com with SMTP id 98e67ed59e1d1-3b997ce4123so775726a91.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 00:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797668561; x=1798273361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
        b=fCI0gooNtfKz1mZOIfv0E7tfBXJXNr+4tP0/fEq2NYAtlOx9qQ4u2yR/pT3JwuwAqR
         Dz9sfN9Hgk6CfEExcQBEo4cLEt/CXd+BfO9eDhpEqyZI+RwSuFHGnDXJrMinulHQ/uny
         J281gtsQ1f+ix2VryCyAAsez0i1YHj9JvSOebYC0oVTmVuh1l9x7kuKHC50J+5g5K+qw
         MbNRA46FtByGHBh+czQSHFQ6YnzWm2ru7ZBVEsGAhCOKQvBwT4UtnF8MsUC2m4XYo1eS
         4qn0AUR4QZcSr3J8/ioZ5cX6BdD9odOxR0g5luEsfl0adnpGkZtDmYV8Fs+yUEZRYz3f
         tXVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797668561; x=1798273361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5jArMK0+0OK29sS0B/5UsVSlBD4JJFGZiew/DFMVsnk=;
        b=1jr76nyYKkW6SlYpDe1eIpYVb9LGSCz0amRL8sqM4P3/GDKoGpNRtwHCS4BOWFi4/H
         Fa9aHvaYxbFNPhekxLP2Lv6sP8tDI7fpSinQBQWXLpvceRT5ItHZ9M1/tRvimRieniRn
         VUci69VUWZhC3HbGTgxHIILt0psFIuAka5JwtFPVEVhUzovvOV5+P8eYh6RrQ82ubxh7
         zB3O44aEctt4Dg2HXEMKLceHo3Hs+hv1Ru/uWP4VcfdDe/yY5SOPTTWysmAAwLeFvVF+
         DmqbcHRiVmOJVuTwNn6AwyC/aipeWgDXqEyFY2HUDsjuHM7pZPXwmmCF1UmlqmsfHsKB
         STkA==
X-Forwarded-Encrypted: i=1; AL+hErFsoVm/btkoV7v5+7DlaXXythWD5Our2jRReOTa6u/IL8vhgB4v6W4OnyWblnxvS1lq/e09QyU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEU+m3K/KXu8wWMbWNcZCcqbII1WDhzWyuNR/rhKUxvyjpyem5I
	KIZ9jqf9C1YbdKaMY/lZZQE7ma/Czf2LSYevSG6H9vfhFHQaFOu5Vf25
X-Gm-Gg: AZFdTZfChp006Qsl/3sFY/Rcfqu/82fraUOsom9iGmeJJm3h8BuEwhMJIxdVtIAdJey
	kVpJwMX29AZwYFb7Fd/5nQkxT8ynAPyNUmsG8eY5lgPp5shsw0ATsFbwsf6J2+nPvw0YWls1xhx
	OaH2KJJy6xwb+ZWNYDZuJttykiJI/t693K/YlJM51/B2vIKfHugM3P0Ww7jePJWZn+B+eEa0+zB
	Nvx8M1ANY3I+Qq1Z1QkNvwzfqI8+2CyAkTEokJ99wywpFe2cb9nozEj3LogJa0elmWsteFLVnB1
	sCgKnXEHtohWt26ioAQp84mh/ike4rXhNdcCzX17mIVk5BFmqAZABh7+NPMahSadqXdaJYuXvej
	i7IP3TRsnzWPtrQr/q6kpXoHTL8sA9PFtXXWtC8qwNAxBuaP+NqJ0PeW8C5/NuDXQdiQmfZhH9J
	/DcdpDrlTOz91lRJP+WX8UximA7yl6pB8uV5gAJ9Z8KvJiXEsKlyjommaYVb+t6EPbY6XYHzfvz
	apz1kGX1ksa0UZwHLeoXdx++YsYcnTY4BCUiDz4lhXr/ZWFXGiwwKGoGSsm8DPgbzPXo/lYp1zF
	uheUA1TmskqZx2LeKXd0/3+he2jNwatqNHiMeu8cOaWiGTbMGooTk5jyQOA=
X-Received: by 2002:a17:90b:440f:b0:3ac:450b:164c with SMTP id 98e67ed59e1d1-3b9b4249f14mr974490a91.47.1797668560695;
        Sat, 19 Dec 2026 00:22:40 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d35136esm954805a12.27.2026.12.19.00.22.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:22:40 -0800 (PST)
From: l1za0.sec@gmail.com
To: jk@ozlabs.org
Cc: ardb@kernel.org,
	anisse@astier.eu,
	linux-efi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH] efivarfs: initialize statfs ratelimit flags once
Date: Sat, 19 Dec 2026 16:22:33 +0800
Message-Id: <20261219082233.735061-1-l1za0.sec@gmail.com>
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

Setting ratelimit flags after every rejected request clears the internal
initialization flag and replenishes the budget on the next call. Set the
message flag in the initializer to preserve the active rate window.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: b2326338dc68 ("efivarfs: Rate limit statfs() handler")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
diff --git a/fs/efivarfs/super.c b/fs/efivarfs/super.c
--- a/fs/efivarfs/super.c
+++ b/fs/efivarfs/super.c
@@ -96,12 +96,13 @@
 	storage_space = remaining_space = 0;
 	if (!sfi->mount_opts.nostatfs &&
 	    efi_rt_services_supported(EFI_RT_SUPPORTED_QUERY_VARIABLE_INFO)) {
-		static DEFINE_RATELIMIT_STATE(_rs, 2 * HZ, 5);
+		static struct ratelimit_state _rs =
+			RATELIMIT_STATE_INIT_FLAGS(_rs, 2 * HZ, 5,
+						   RATELIMIT_MSG_ON_RELEASE);
 		static u64 storage, remaining;
 		static DEFINE_SPINLOCK(lock);
 
 		if (!__ratelimit(&_rs)) {
-			ratelimit_set_flags(&_rs, RATELIMIT_MSG_ON_RELEASE);
 
 			spin_lock(&lock);
 			storage_space = storage;

base-commit: 9e74372f2d5d53703018ea93805f0f3315399193
-- 
2.43.0
