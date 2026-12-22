Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905984;
	b=fji4N2b9w8W5OCUSYFXOPN6Al/JstgMxGsxaJ+qDTYZ5Qqg/bYUv1MZYJyDDgh5ToemP
	 czU1W65WpoFxMD/CNv1Gyzp5Uwdrn81b2yOaLCjs88vUqWiSQrrfmsBZJUvLFCkeVR/4m
	 YULmac87bWMaED/A5STiVxyRsIfxXzQKtfUfp0dbc5f6Mq4MVVkBXcJZkPXv4T/xv53AI
	 p4D9yfRJFPYXAZv4Env/ihyR+mWHQqXPSoYnYyuyiOATVfCvKUQG6HIsRtc6z00IAgwnP
	 /wURARa0scNX9jm54L1kqwo2Cur4LPfRqCcL+6q6QHVa8hShW1pw1/oqQ7xQZp/Npbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKSdf/UVfdsrITDA17fPiIHJKeqlZ5b7sYtuBRpfjoQ=;
	b=M1Si7rfSrKkTuIpoPk9/SjfC4A8XgsfsVKyhMQZ3oAoHwjr+5yzPT1YrynATPIlerP7e
	 KgzHQ42soyABko3NOwJMsAcE6u3V3F6a6DHp7wuXBr52sE/hGNMA8SwPwxdZReHfVQgIz
	 nn8cwo28nVwW9fQ9I93HPb6QPVbP4XxvQdVwGbXk1VS7+7zgV+QiKAvhQ7yiaB33fWNxr
	 DeX2P9FwD+bEf57FlqFo8iaczrSscYCY504udLmtMvR53OtiA4L7qz1dM9P1X06frs5ob
	 R6bMZWw/p6paCZTIP10KRaX9IlDhk4DP39TzDlkPN7rvdQ+3O1zCbEsktJFFJDsYzXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCvQKS7e;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 566BB606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 02:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 566BB606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCvQKS7e
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso96064a91.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 18:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905983; x=1798510783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKSdf/UVfdsrITDA17fPiIHJKeqlZ5b7sYtuBRpfjoQ=;
        b=oCvQKS7eHtZLgmYR1RMu5JCDr8ozO/gAphzbUMhSNu2FnP4+EZjsvf1itlgD01Vl1Z
         hjrM4AleWnnNAKBGkjtISGOPodrtssrahIZL2HnlnXwfDsR6NQg7O+WBP1rJ4bweYlvO
         SZa4+6Kf1Xz1ff8rypzGy1OUz09LW6a2pEu6xFQHfc8F3r98dbmw+aabvb6eBYPlXueu
         xDFQdu5sNtDibY6/WZnHbcKh/hOEetu4FnrjMcMSg3u88JeIsLHYUFlaqVMMiyM5FAs7
         wrXwo3eLZwEn6VwHFJc2MmPHQCcVViMzIYoseV2602QJg85tsf1zQ75Y5/AtMJ8F6C4c
         EgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905983; x=1798510783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKSdf/UVfdsrITDA17fPiIHJKeqlZ5b7sYtuBRpfjoQ=;
        b=DQN7g0iVnzzedsPrtqEdabfFZEFis6duCm0KVpLasi+c6HPURdPz6e91W8cf+XDXQP
         JabMaG+5LjRjZIJAjw3lmpcMlZoa3d3BHKpbE2uZ8yF3dH73rrK4kBXQf3kOX8gCcS9J
         L5iYiP3KAqxBZoBazEfZPNV4/ffH95c8Jm7FI/VL1jU25aa+hs6D9qBL66hXZI7D4kjQ
         FnHWtEo6S/P46KUm74CsI2YyCrErKmQ0ZVW6zIeIu1WjTbWLOS53THaufPblfNUnQ/PV
         Fd01AC76LNHG6nYe8dV17R30lVrzL5MKkJXy11G8MJCyLmkna158MMnJvssALJLcLa9F
         ozPw==
X-Forwarded-Encrypted: i=1; AL+hErGoNOtXu9Og5TRNgOst7MOlhF7oPUxfZlFqLBTOtRJFDrkDyEz7zL/Q+K6ZqVG9wncbYoiyoBo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEz025W5s/yv2Vu4TAivL+M7bp0ycGpueHILDwH/1YUCtaEWdO2
	Fm5LztnyI4eGq7ZHV7yjbPu9CZyhT2rTrQD9UNZjY+s+aCy2S18289DR
X-Gm-Gg: AZFdTZeKOH3EWxxsblfrMrloik9WU6i0SLQR+74LbFn9YxyhvroPS7cgXVqHlzgRrIF
	144/ti0JszlZTGRAamRuMkgF13H18QsmiL26mFxF5dm/cNOq9JWPVmTHZLFriybdB8mDoUJHu7r
	Tqduh35L8p0sgR9aUZJumb4MXtZMsZSDTeGPcYRyZ68NZqQVqsAGAkTXu+bmFDhhJjkf2hfRf0S
	6ddGuUAaKcTv5JqWDKM33QNH48H/2PM+f0AWVjNaNdIzsFBMEqjAq5MqdTr3SLXYv01vpS/Ul8U
	3xhwR6lQF41sWDdLPYcRMbsCYw8Nw4yTn4uW2u5LRbav33QszwulMbFgUVE2GhAHBw6/K36i78Q
	Gf6iS0R9eSWkPY3bqi4Nt6hZdFK1Fmow7ayMyS0NGYT8JPdoGstPuwC2lBlavOjxTirvL19r6TN
	xpuXm/0/j1p23qpixMRgwq3buQzB6EQh1hhJ6lnVAghi0Hld/xS/P0MJEypJBBpVqsUAPQETfKX
	F2GSR7TbqYRGFuIxIVjATZDm8lVktHGVBHTbiGv6WrRBGyTr6BaAWv3n3V2ZqrZGFGTd9DRGuci
	sgx6qhHK1Ri8KOlTRz74Wrtb0iq0fSNIZAzS0wMxar2wb6CBIHoixA4CBUDiuQDNFLZHOUruZ9O
	Q+oP9ScymoZUTTmmqobjq4K2lGewt8J46Y738g7/KMvudP1ASrbmCJpUr43T/FW+kojLITpzd9I
	7G
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr365046a91.44.1797905982500;
        Mon, 21 Dec 2026 18:19:42 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm2173930a91.4.2026.12.21.18.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:42 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ksmbd: mask SUID/SGID bits instead of rejecting non-POSIX SD updates
Date: Tue, 22 Dec 2026 11:19:26 +0900
Message-ID: <20261222021926.503-3-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222021926.503-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222021926.503-1-sid753855@gmail.com>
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

When a non-POSIX create request carries an SD_BUFFER with NFS mode
ACEs, set_info_sec() returns -EOPNOTSUPP because cf_posix_mode is
set but posix_open is false. Since smb2_creat() already created the
inode before smb2_create_sd_buffer() runs, this leaves an orphaned
file with default permissions and no DACL xattr on disk.

Instead of rejecting the request, clear cf_posix_mode and mask the
mode to 0777 (stripping SUID/SGID/sticky), which allows the create
to complete normally while still preventing privilege escalation
through the special bits.

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smbacl.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..3e0a2f99ef4 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1486,8 +1486,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		fattr.cf_posix_mode = false;
+		fattr.cf_mode &= 0777;
 	}
 
 	/*
-- 
2.53.0

