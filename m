Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798413240;
	b=E/THzBNgZk3VV6r3Z7cETPxvq2gB1umStCvYmLFrJRhFpdkYu+ZYthaWP43p6jxj7iIJ
	 +9ZQAx/n8u/r/tRxIX/gh3kmUpwIJyzlSXSI7rTaGUPp79G0VOE946idn1cPso/u21BNW
	 jq1GAXQVoBQW9MqQTk27JCg71bFZ9owrRMWjFg6MGrTHFAAhQVMuJDxh/ktEzuNIQ1FKH
	 xFFeNFeqrK0lSPa0ZhVk4P4pSkVItpHWdirswPQxC7b3P9hsNAwzE4pNflT1HVpxD+siJ
	 ObuChOJnGT7YDm7SvaFdsWqORQexOuTGSQcQ/R2QtRGrUsnb8Qn7PEp1aZ5C1Igy6pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798413240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
	b=zuO+A0TlcNDQJRGVS5dj5c4fVlKOqfoa8OMZ0KlhLwUKXXN1V4odw3ja22eTnJNT/Npa
	 0xW/aB6rq0BmUtRcqdKqgm7bKzVUTWPUI4SAiyTYQzcNF367y2oy6mXOAoHIXeORBS7f0
	 0Xk0Fv2D/UAnSbRaKm51Dy+jFohLKI/JL/5nQlhf+1UlU7TQir9b0HNQ9vzGokQz7Y0Q7
	 6X10qFbSlhHTfN3FQUkjsMgijBhiuQdRxE7HSSGp0ZNHe9xCBgzL1S0964NfnTebMo4kt
	 mdT71gOXMOFyoHtF7rMRIzqFcKqemx2IxuJbYbEKDc/cgP2bcHqKOvA+w8Z+OmlmjQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crtjzov7;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12198606A32A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12198606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=crtjzov7
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso2826834a91.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 15:13:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798413239; x=1799018039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
        b=crtjzov7oqFD+7apiE7PMwHE+yrFbo09fFTxDhHRkuYshjqtzfmoQHQtfjIWM68565
         DWINAcAndTvgS8OtEkluqB3lG8qkN6gOuou67jYoH+GOxpsRxQqFiGlV0mKmCnYab11s
         FkrDD40CVUdQkn/sg6xVoVmT1deB0hJvOdrWIu0HrthBIqzxY+W/xErTlwZ9DzLhmg1t
         JF2EOx1Lw5z1JQb7N5OPObtJderoCLOnE0Ycw0VMLiP+0SmdqpkjdGo/LDBzJiGq54X1
         rQjQRLcYQD7jpoPwqPmEmELG4c24+pcI2miULR3cKl3EaGcKnxXL7AUUJQIy3Vhy+THr
         2BTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798413239; x=1799018039;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xExBUfsxdgkCZz/0rPnJPSR9ZjqmZU7N7ul4XMysFgw=;
        b=rZPFhOgXzSsJ/hAP7eF00pRG3g3qBqdmECi4ExFVa6EMq9z/FhX2Lb75KhYUPmF2Zk
         EvOrpf6pa15+OPmIT3X+iNXXE4JNwzqEjfvyMQ+4w5iqvq4IpZOubTURaEbkuNdgAV8X
         T8GjOwkEDKbYQO3vs8CeifpFqTcXZy/pJKmXxqkwl2oJHYJNPxHzqjj+N2qi7POZE3OH
         dFwDobKM5HHwijrFGesc42/fUT4DCpQL9338lUAFxEMKPGkNYEL4HnsUR4wR8KaSSYpc
         TsVBitGiiYp2pkgi3EtYBVLZb3K7nNX5kc6pgsThao0lYFnj94a4eMBtDwycjyHsqvyr
         7AOw==
X-Forwarded-Encrypted: i=1; AL+hErHIxsviYmZ9tzMUU81eBd50JVSSSkIYOwI7l/4xhT+CXhTvObYjOOw4MZxptBjwMKFzDzMA1WQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7v+vYqTuFU2FCoRXeVVZdilqQWeYfa1hgHIkroivW0grXz/0S
	nAJ3NwoEzEMUXDEO7kb8YXdjPJk7YkKyELuZAtLESxEnM6V2FEesnfb3
X-Gm-Gg: AZFdTZeovOrg/ReYUb0FU4RixTb1akoYA5LR+sFyVoIiq8344bbaUQtIfY/aQNCiG+3
	+wVF7+qMg3H74D0KRiNfEgAiNUctDjB//I2b9Nt28Z0m0Ndm26Ta17m6pCi5eJgZDCM6OF1W8nP
	q5VpwfEC+3IQ86BKlxeo+WKYX7VjHN+nCy9ZMtYKkNMFx9+3O0Ty9BbdkUBBTqCt76f7n1MnLj0
	qp3JrwVtix1HjabcQyRx3NYiN7RmgIOUEOPYhhkqHnPCTmnBvupTkmwYxAMYKQYv6KPeJSZ5ILu
	CxlySV1B+j5mFcgfnKoXGXV+oaNyRugjCXlD+16h7FP5UQABbDne8UYNxbnR/eH/EH//teQjeZw
	JqaT/J0Lv4/d0qUbu8xfHoZQTQn3d7yIxwZ8gIHo3BWtkMsz4Es4lm1xix1ITQb9AwawDoS/tGH
	l4Id5mlNHWJtvWh/Be3WPkbUmXdN9HHwdV8bM5pCAgpPSG28zyrsOLRE044ei1WYpOEeZnBF8KG
	MROB0+TXlFxqz+SsY6qWTXm5p/ehnRh69pKyYc/cjTITA+MLVrMhIgY4xEXAP10cEXACGdXZtyj
	r2URiZaTS4JF1ilEIIh9JfsknU3o/xWejicziwtMZCqz5NTJIG6wYuCU83GbVD6tTbxVg+hTin9
	rL0NfL6xmgTgO
X-Received: by 2002:a17:90b:4a46:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3bbbb48d143mr15350718a91.30.1798413238949;
        Sun, 27 Dec 2026 15:13:58 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d129e96sm18811083a12.6.2026.12.27.15.13.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:13:58 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hyunchul Lee <hyc.lee@gmail.com>,
	Baolin Liu <liubaolin12138@163.com>,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: use ntfs_index_iget() for index allocations in fsync
Date: Mon, 28 Dec 2026 04:43:50 +0530
Message-ID: <20261227231350.1956508-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_file_fsync() walks every non-resident attribute of the base inode
and gets each one with ntfs_attr_iget(). A named stream of a directory
uses the same file operations, so fsync() on it walks the directory's
attributes, including $INDEX_ALLOCATION, which must not be passed to
ntfs_attr_iget():

  WARNING: fs/ntfs/inode.c:258 at ntfs_attr_iget+0x1260/0x31d0
  Call Trace:
   ntfs_file_fsync+0x576/0x1290
   vfs_fsync_range+0x1ab/0x2e0
   do_fsync+0x42/0xa0
   __x64_sys_fsync+0x32/0x50

  ntfs: (device loop0): ntfs_read_locked_attr_inode(): Failed with error
  code -5 while reading attribute inode (mft_no 0x42, type 0x0, name_len
  4).  Marking corrupt inode and base inode 0x42 as bad.  Run chkdsk.

The volume is healthy, but it gets flagged with errors. With
streams_interface=windows and errors=remount-ro, an unprivileged user
with write access to a directory can turn the mount read-only:

  open("dir:s", O_CREAT | O_RDWR), write(), fsync()

Use ntfs_index_iget() for index allocation attributes.

Fixes: 3f11c48d4f94 ("ntfs: add pathname access for named streams")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/file.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 0e168ed34..ab3cf142a 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -379,8 +379,14 @@ int ntfs_file_fsync(struct file *filp, loff_t start, loff_t end,
 				err = -ENOMEM;
 				break;
 			}
-			attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
-						 name, ctx->attr->name_length);
+			/* A stream of a directory walks its index allocation here. */
+			if (ctx->attr->type == AT_INDEX_ALLOCATION)
+				attr_vi = ntfs_index_iget(vi, name,
+							  ctx->attr->name_length);
+			else
+				attr_vi = ntfs_attr_iget(vi, ctx->attr->type,
+							 name,
+							 ctx->attr->name_length);
 			if (IS_ERR(attr_vi)) {
 				kfree(attr);
 				continue;
-- 
2.53.0

