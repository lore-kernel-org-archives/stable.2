Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252843;
	b=SY4HGq/QmQHzdUHqmkAqfoSOEOM3QwDO5K3IeltBTodQBauCJZe3QmmW6oWfqPM3aIW/
	 VyqFGn77JUEkFg+0LEG46Q1aSY/bD83c5NlXmRxTqHE1m//hlUJYdXOmE8Bl2oIgMJ0Zr
	 yb16SXrVVbQ9XMzqmlMB84Aca5k5eDvqmw5PqGJfz15SqN4HxsjUawKg5X5HV69m/QDrW
	 u1vWBmOD/RZLwIsAuC/rjDlt5CCNUIYSjAkcLTV1E6gGVo593QQ2N5nfDB/GqidSWCL8Z
	 iWbay/HaacuF1j/ZR82E3CWbrzA+NDdSQIcKtS61KFtzEdJi8YjLkQNXrkIaBcTXpGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
	b=oB0egKRANq9lC0FNVlcg77/gJue5LlYjSSGXbkH5K6whURDwAtsp4JNSHhxXAMcO9xzb
	 eGTxS7BLsm5Sst7qMGNfu9pfPScOApwcPUjGhfXK6dF1BUr4+zw6d6MUHrnkh4CnGcJql
	 DX7cSFxSmLQ9NmoZxfsH22RNn6MJPdx6qUm+0hcsBrrCXLxmSuO4q7doyCi5lQSdW9agu
	 gnqCwSIDSm9RRLpC9tRXO4ah+NN7jxQo0GoeLHo6KOoBDSrrHJ5aH9hTRuxQPrGRHgFd8
	 Zzjd6LIZP7Z1dSAlvDxgi5mmsfYu9D2094V/AEUYP/nYVcXE+se03UG6CWmfYXu2OJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8xU4cW9;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FB5A606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 12:54:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FB5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S8xU4cW9
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso1705825e9.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 04:54:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252842; x=1797857642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
        b=S8xU4cW9Kc8Q55CKGGkj5g2eWxYJGGtB4BPHSp5Nl+yuFURX96ra6mfGI21lBC2U1G
         BwkIShQan/MUSamgG2Vz2Df/GOMPSWFKZHn8tqnxS0o/mV6YlGrU+7ZbMRlsVID4yMJo
         Y7inWqGY1r0vvkCUA7JefyLdp7fmw1dkeQcRaAxR9j5eJ8PPF9BY1gjIK48RIrxycvvp
         5lE8bGvo6JAOdPMr+pcYz0mr3NhAdjOrV5w94SjxgA/tif4e4cAoT4MqX/u7WUVrBK0r
         eM4HkTBjRLRJ+ZF6MXrGvPgrkoQBW0KteT7hgVSYIF5mlcikUF1dCdJUoNquVdKQwKG3
         4iJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252842; x=1797857642;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5o+IdakjnU5sj3OzIQeMqpa5jEYoP7L5lx31B5NaKE4=;
        b=BJ4G5q3oAaOvwzZhs5rnMZtEGnkZH03SOpSdCy/cSSPK3BWCAez9FgktWkKJ8TzUhk
         6qFqk703ad27Na46iBlu4tVGcFITk3XIAptPlcNiHImEJA9IF8YSUTHayrRp+Oye2TBU
         +wNMfZK25ZUAJN5yfbCBQsYz3u0dSbSAsOi1CcPjl+QkUHU9CM2ZJ/t4EoZlxMzZcPBX
         myYFIAqGHS1k4ikk7P6HZurxFbsjnk5TJwpIF9VCCGLiLHrAVi7QVnEa+HU/RjgJK2QW
         RgtI1Fi2NVnLXrxhAr2Ms7pqxEReiacd66FVe+8Svdz3GBJFQG2yQ/V1lDW3ky312/dq
         Alig==
X-Forwarded-Encrypted: i=1; AL+hErExkQg4loS3iVkXo8h8DGt6swSSr/3Frz4bFn+hVrJWRQsMO+vSikz26brlYWrmdsSAfEFoYa8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8l3PY69/K5/bjeKsebCkPwsIe8FTHsS50rfRhNDrvcZv8iiTDW
	Kps0lH53es+u+AeGcMxA4RVcbhBYeo4Pw0Vbc2NMNUfJ+94DGjS9Wg77
X-Gm-Gg: AZFdTZdKfi/DLGeLdKzfLAXjIpOYI5muYm6dOnAoKlu00LCQpJINsTQEhxTRrE2uKTC
	UCdoENoGFZR/z8xxQJ2STuQl+g3na5pZdNRE6phrt9Wrtk3c0zHkig+nzYKV7SOgUB9QSa7RU58
	9LAtkt4TglZ9HU73LcobMyT1Y5Rl17uaDQA9zExvmIuSzbb8KiTGfOvRoEvUvSViS555uym3dTm
	mbjhZsUev2UaoN/ft8kkOLxnEKby992fbHJ8pOzWMZ0CB/CN6nsNIScx4537gU3wq3O9jhusMyi
	9qKqF5adVl/CicMkoH5z4GF3Xi69sqVfX9A1Ej7CNnxL3hKbvYc1BaJcHMi+rEYv20K7DRh7/YC
	uMAALc7HGriiB7ur16mg88Nb1V8CZinEAaKSzMJHJtF+EvsJ8PqAb+Ey2DCVTpxAyDddzp6Fl7o
	pi2DIVmba8/kbZ4vzlcIktGVlzTmt/gKYqXHGzTsG+q7YrllJWhwI4xUpJE4WEtBoXE4YQSaP0S
	Kw9sr9zfwqcY8V8uegFK4mZiFF3xMo47mON+QNMSC1KhPR88hCYy7IfRy+9ndBeUdk5yjBkdHlo
	MMLcsspVnUIYS38l171+D05m8dhEAZBactIKJ2qH+keBYWiupYKr+qd53vL4CPJ2jupEN7mjs0W
	EnMZK4WasOT+l
X-Received: by 2002:a05:600c:620a:b0:4bc:549a:d50 with SMTP id 5b1f17b1804b1-4bc549a0ec0mr76611235e9.17.1797252841409;
        Mon, 14 Dec 2026 04:54:01 -0800 (PST)
Received: from localhost (178-84-201-199.dynamic.upc.nl. [178.84.201.199])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm237631965e9.15.2026.12.14.04.54.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:54:00 -0800 (PST)
From: Amir Goldstein <amir73il@gmail.com>
To: Christian Brauner <brauner@kernel.org>
Cc: Miklos Szeredi <miklos@szeredi.hu>,
	linux-unionfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ovl: do not report atomic write limits in statx
Date: Mon, 14 Dec 2026 13:54:00 +0100
Message-ID: <20261214125400.2751010-1-amir73il@gmail.com>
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

ovl_getattr() returns the statx of the real file, including the atomic
write limits and STATX_ATTR_WRITE_ATOMIC.  But overlayfs files do not
set FMODE_CAN_ATOMIC_WRITE, so a write with RWF_ATOMIC to an overlayfs
file fails with EOPNOTSUPP.

fsx enables atomic writes when statx reports atomic write limits, so
generic/091, generic/263 and generic/760 fail on overlayfs over xfs
with "dowrite: write: Operation not supported".

Keep STATX_WRITE_ATOMIC in the result mask, but clear
STATX_ATTR_WRITE_ATOMIC and the limits, which tells the caller that
atomic writes are not supported.

Fixes: 0f9ca80fa4f9 ("fs: Add initial atomic write support info to statx")
Cc: stable@vger.kernel.org
Signed-off-by: Amir Goldstein <amir73il@gmail.com>
---

Christian,

We could probably support RWF_ATOMIC on overlayfs later, by passing it
on to the backing file, but I have no time to look into that now and
anyway, for stable backports it is safer to stop advertising atomic
write support from overlayfs.

Could you take this via vfs.fixes?

Thanks,
Amir.

 fs/overlayfs/inode.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/overlayfs/inode.c b/fs/overlayfs/inode.c
index f1c6df39d0ae4..b2cf151b10886 100644
--- a/fs/overlayfs/inode.c
+++ b/fs/overlayfs/inode.c
@@ -193,6 +193,18 @@ int ovl_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	/* Report the effective immutable/append-only STATX flags */
 	generic_fill_statx_attr(inode, stat);
 
+	/*
+	 * Overlayfs files do not support RWF_ATOMIC, so do not report the
+	 * atomic write limits of the real file.
+	 */
+	if (stat->result_mask & STATX_WRITE_ATOMIC) {
+		stat->attributes &= ~STATX_ATTR_WRITE_ATOMIC;
+		stat->atomic_write_unit_min = 0;
+		stat->atomic_write_unit_max = 0;
+		stat->atomic_write_unit_max_opt = 0;
+		stat->atomic_write_segments_max = 0;
+	}
+
 	/*
 	 * For non-dir or same fs, we use st_ino of the copy up origin.
 	 * This guaranties constant st_dev/st_ino across copy up.
-- 
2.56.1

