Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512294;
	b=BAbqK2cEj0YlI1r6bTA9NZ6N9Gzyt7YP9KVNFUpR9OTG6Zyf3m75ylI2sfNw2H5BckQP
	 V2quX7PRSSenbIvjH89yyZ/LPh45mbDxXh9SC4fI8tqp7eo7cYJQ4TXbn2ondo0zS1Dhf
	 ukbGBoTsu4UFx8Z9m46oG9n5tvdlBIRPQYbE/PJv1oAOMiVZGPxJYtAfyzT/lPEkvBUeB
	 lPHQetkexm+95QTHSdeLXvtC4ver51Jl52riIgyLmFv6lYX4QzFp1sDNHcC5z8XImis/E
	 275z9oqeCGW/bHM1KicgmSJAexuRb2ELJAD/nCoJtHP4nimQKTEWilAw5Cdf63DAOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JSi/VQYZFkHAeEALaQIDw64+vL1AnQIYmIxIX1t4L8I=;
	b=REGPfSpNH6UPr7qSIGePz0gYwWqk3Bi1yoZZfkszN/FGlsx/J1Fi2qk4T/kgn/Z8Xcef
	 k+zP7WBfNma+S8tohOQ1dXYNDyO67wyq9UEEU5yTVIiPTLECygc0qCQ7jb+6FDcVN4v1F
	 /kMyvr6ISjz0XCX+MYPcg8/X0sszbSL4Rb8SwhppSwFHjv27jyHHI8nlFiqvTl9VoDaei
	 5yI6nugTmliNKIy8W6zdh+RLVk29y6d0/sPk8jSg3hPb56TqmFsJWaSN3oLYnxm0Oi4P3
	 PJSQLyu2vGTCLl1uTFU4k14SXkOI6rf9panz5grk+/K4Rz04J1BfpXQjDn7Ui9I5aKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOSl12zu;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3F7606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 12:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC3F7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VOSl12zu
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c525b413cceso135404166b.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797512292; x=1798117092; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JSi/VQYZFkHAeEALaQIDw64+vL1AnQIYmIxIX1t4L8I=;
        b=VOSl12zur8YsLf4xKe69002I6/pxDrX4OGiXF708AZEQ8+6LnQUe4pPxUdJ4I5Tqfh
         fDgFpPIbMlYXyRAMT1F23E5hel1TLk5/Nai20TOwYEtVM5nVk3CTIzClSobxaJiNOQJH
         Nm3OH0b2Wyh+aL5tY/So2ZbHtJZCTsIM/tDdSViwfzGG48tVPcCyoysxP6D48R5TaurI
         r9RN5Xeh3Z+df9DpGSj/2f/BQCTBkki/LgA7ufw5EsivE8RydcepH2eXvGO0VNnKvOHh
         dUUvoZllhIQoFZbhrsDlR9eRUmO422iPOe6FxLOUZKjNYv3MhJjQ6Pzcfjla4VxAamf4
         yhyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512292; x=1798117092;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JSi/VQYZFkHAeEALaQIDw64+vL1AnQIYmIxIX1t4L8I=;
        b=HHQghmeqHFwO4E0IobUXF6Ze32GOenWoTsHceGV3FmvPzTOAqGPJGhQ2kxf0QJ0Ikn
         miO/QtXAOH9dwsmwvqFjbv7kZfDV2WUrBtjegHXL3wVzoSqjqeTe7wR2seEV4oaLPJLC
         SVxUIFNK9FUE6Xqp4aNTRm9fOh/h24kamtAlnVYsj1QR92wWXu1D7/tCthtaQ+NWW3kp
         xU9OdNY4GyPV0rglQ4Fvc+fjIYFYrLceSZnpgaoiXxc0P0KBAtbPOPV+Yc7tqMKISEeg
         dMLKuptwmNoODU8jp17Nq9gl+NjI6DH5NS1JPh64XKp6C3sbd7zasshqwWFpWzEMiO/Q
         XMow==
X-Gm-Message-State: AB4q+uHiIm45Dg4nUtXtaLHlPqiPxl1Ga0Yy6hwj/gEMXmCVOJuteHH4
	Q9vm578lhLk1LX3h9IFxBKnPEg+JP3skX1NSxJcNDwXxVCLV22DzH/T20qxWYk+i
X-Gm-Gg: AZFdTZfKDKkqu+MDmk4Z2tnjcfqBQ5YZysxrcI1VfIkgpDs3ZnA7ZK+rdV8A30JIPJD
	PvUNhtYe/OiIL6oFPIxKiRmpftppKj/QqmpVUmp59IGgT+uZsFYfoHGp2HumYPXmCsYVFAGv9e9
	MD7rtRxsqGLscfyercYU2YMNsgBAvzsAJ0mxqfRafTDBrNVOBdNoUE2+7RJz6slHSNye2nY7jVO
	4RT7eEwAAeOVHhT84QAI3CrXMr28roVIMC+jvEHcQPR9hkNb8R58DsyvYad3N73bfG2FDMmhFVj
	UCH/a+g4rm5c0yxbSVlU0MfER0nBAh0C8vH6cqL18uc3/+FDUGP7gHXTNyv2WzWCq48X3EzwmfR
	tgyPaCMQvJFwcU0dsZBDZMpIMkowVeU0Z6I/M5mo4cvB6ynYi2AB5LZOCDpvP7E8bP4D0haKOWz
	mdM05/o+L+jC5HXabVhByLOlWTqBr51gFHHOpWoYmyxGakfSjt3/x9ciiq+S3IofFvIgwPyHoia
	HBXKZ6IybGVgprplSZ5cMtbM/mRU3FLEbc86f3f3M+PEyq4PKFaeAO22NWeVyABTwvVgQmPNk2l
	8wzK1J55e9f6mIyn/IryIGA0ajUP/M15DgWPkJE6mmpZXsRXLh2e3cohFjMeW0MbRXgh4CVXAcP
	M1jnO
X-Received: by 2002:a17:907:3f9b:b0:c55:8918:ef26 with SMTP id a640c23a62f3a-c56a375b3c9mr129487666b.36.1797512292028;
        Thu, 17 Dec 2026 04:58:12 -0800 (PST)
Received: from cherrypc.astra-monitoring.ru ([38.74.72.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c567895047bsm148434166b.51.2026.12.17.04.58.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:11 -0800 (PST)
From: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
To: stable@vger.kernel.org
Cc: brauner@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 6.6.y 6.1.y 2/4] proc: block mounting on top of /proc/<pid>/map_files/*
Date: Thu, 17 Dec 2026 15:58:04 +0300
Message-ID: <20261217125806.194853-2-nazarkalashnikov0@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
References: <20261217125806.194853-1-nazarkalashnikov0@gmail.com>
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

From: Christian Brauner <brauner@kernel.org>

commit 3836b31c3e717fcaa2b63c69e4bcf8ff7b82e6e4 upstream.

Entries under /proc/<pid>/map_files/* are ephemeral and may go away
before the process dies. As such allowing them to be used as mount
points creates the ability to leak mounts that linger until the process
dies with no ability to unmount them until then. Don't allow using them
as mountpoints.

Link: https://lore.kernel.org/r/20240806-work-procfs-v1-4-fb04e1d09f0c@kernel.org
Reviewed-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Signed-off-by: Nazar Kalashnikov <nazarkalashnikov0@gmail.com>
---
 fs/proc/base.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/proc/base.c b/fs/proc/base.c
index 72a1acd03675..fce3d377b826 100644
--- a/fs/proc/base.c
+++ b/fs/proc/base.c
@@ -2276,8 +2276,8 @@ proc_map_files_instantiate(struct dentry *dentry,
 	inode->i_op = &proc_map_files_link_inode_operations;
 	inode->i_size = 64;
 
-	d_set_d_op(dentry, &tid_map_files_dentry_operations);
-	return d_splice_alias(inode, dentry);
+	return proc_splice_unmountable(inode, dentry,
+				       &tid_map_files_dentry_operations);
 }
 
 static struct dentry *proc_map_files_lookup(struct inode *dir,
-- 
2.43.0

