Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796372519;
	b=sfmoud+MHXZwDR/I4v9sZXsroB9rHZseIf97A1FRfcZxPhdaJL8pwjQlksRADQH+hQKA
	 YOgKu2V5hc2RaC/gr/ZTmAtuN+/90u1BM35lZRT9CMOLiWEAN+MWzUS4sk8QL23zq8gs9
	 V8L6WUtEzQOXHV/sn8ZkBiJrP9QnrGV+VlLUNszy7Z5euwBtTFgWaEaAaILRsI1CvGLcy
	 gQscogheKe6fJzfkaNsryDxj+rxOUQg+/PRI8F4fgEl6WJO2YXE1c8r5a+1+GoweG6hUa
	 y6xbLO2pIXmFnQE7BsCANNCUGV8TXAopNeM1WDmZgreDPcNNf6V4VINbdxFWbSK/tFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796372519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
	b=5nxkIVzr+a3MREesxVg6T00DRDg3zCmTtOf+0M2NdaG+2GUF4nqGy2MLdPlSYGo73whO
	 +p6yEQwqAMT4EMyziyPa9NJsiajCsD0niGaeh6CRq07KgEOIP99TAk0+JOx+WsAGT7BBe
	 dqm51GuzR7+vJaPI8I05r0BHq8sK8VPdN9gls5fRyJsAd1ziRw6dkf2Z7toiVetgtZ2OF
	 MPaGUjqUsC2rieRlSplq1BFI1Eyv/cErk7OmGcZRrYF4CA3vfLoqNXB9YHKqxdqFNI+iO
	 z0SRIsAYXUFW7Cp/X3NRgd8lzqxOUe0JhDEW32pbkuGYndPR8kLRtCvpntp0lpGem9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yC3uCOhi;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAB4606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 08:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAB4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yC3uCOhi
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0aeso141780a91.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 00:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796372517; x=1796977317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=yC3uCOhiTTwN2vyb91Zwp/6xKekjKUIRkeVZPI4rqncA9PG0IsYg76dYgYvhBKBc1d
         h/X8pBqTfN/HSZQ9bStapo5Gh6JPzu2LVmZ0D0DXp4TLAeuAGO141mqOV0Z1wd7HDDbW
         /AWLQUa+8BKZfJEkXMg738izWb4XdVwbqE+3ohcF58texNVa12Vp92sXaXrtgAnFOH5m
         KIK3BuFKuyM0A0456Br2xfBC4uxMOmvORpLf0BVRjmVApoZYIK5ZrjI+4Yf4ewe5Ltvi
         PjuCT1Cb48LlcH41Hph5PwT+r8WnfyELonIwK6OfVwwFezGNzQRW8ShY4p5k3n1fAh+J
         RShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796372517; x=1796977317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cz1jSJXEM9LNGz9uIox/TaMqDTPzBLDO4CP04/M2kPk=;
        b=jKOChjln/q47sRfkb5SKf5C8II5ZGLhWAjvV75hNPPvWTPPlhQdESWHW3/Pn+Aq1Be
         OQKrsUHEd8Yfes8hPnMYHUrniDWcaPi2YYLaO9TEsHkhATD/y3KtT0Z9xNGCwK43GGSv
         HCWNOu2jDXbEM+CC3R/tUwzFphx68E1nPOLvzBA9EPMeCZ1gX8Q1GVs/FF82FpLNLSiZ
         KHhk1ErIUrXw77weh9kEWzwJmH+1lvM8l9QjaqwUsNI/oc6Gk+S0Ec3BsAs9PCvglDsw
         gwnNtPwUtjQgkNNBTHz5/KFsValSKWelJgRvmijVco2tswhb5iGFqFLSdEtYFQT8o982
         DNjg==
X-Forwarded-Encrypted: i=1; AL+hErEofTEKYc5r6qsowp2npYkc69BE4agjYj5HO9ep+LmCz4qoRRif+Csk6vqxD790KRL8QJ0QUlw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lc4PvfJiUivOgV6S6jFU7H1g0S+BF9RUuDazjgKNl1vHcEtK9
	ce8zXP63x05e2Csfx2Qh1/oINFX1TCuFBnARwuMIFKLKLMBRT/mKcGpL
X-Gm-Gg: AZFdTZcOwgnYjegBeafzJPHmcEag+P2V7sjlHxjv8lzhFseER/ILalVTdJUwCuJRB53
	FYDKH9Yb33SPoBNocP4H56xcQPQbkvMSazNFYit6ifvfV7mbl9FNN9UevXsH7bS2+mVDdd8SFgN
	nbAsJhEpOMGSLyKywYaR5oKQA8NCoCnGNJajy0y5anNkd67cR52VQ8vEjwN1WvI4gDavUJ1VT7y
	LJMgynG5VSegXNZb5yb9kjC2DAzX99clREh9tKHS5K5ve/QDkUb2Ix77cgT15bOr9ugmsi5GLWU
	7o7SqPLYKy3WJjQW9DL5ke1PkqPlClDubkSylHhMhGH6d9S7Eimg7zKKZfsnBaUGcn4O/U/SF3f
	1Hu4vTqzQg20mEW0XIjAz7Zj8GQzhiv8NRL2B+MQcPo065ybMm//ZXrOZGgVOP9EgCMJo5pfOZa
	aAK+aORbWRdCNRbBwVVKyyS6AWQXRbvCY6U9OvHO8wUIz6jQghMRy72eSe+h/Q5H0U382iv9BlZ
	g50v0ADDRIQ+/LPogAohzjy1eElMhx9IY98zCEgo/loTpKtqGKb1ET8DMgSy2wW1UfcvnaBJZ8v
	MiItmlGLfEhXiCwUj6gAzdbdZG6Ft3uf3Y6T0V0kdiCLqkqfGN9I3gcpy1LlpBO887QFt/vyiwr
	L/rbWwaoLR/G14K+Ivh5OHBwoM8xit0S9KDarlcGS
X-Received: by 2002:a17:90b:3990:b0:3b3:b858:cc92 with SMTP id 98e67ed59e1d1-3b5e0687e3cmr1144444a91.63.1796372517252;
        Fri, 04 Dec 2026 00:21:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13393cc5sm1012504b3a.42.2026.12.04.00.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:21:56 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	cel@kernel.org,
	liubaolin@kylinos.cn,
	dennylin0707@gmail.com,
	stable@vger.kernel.org
Subject: [PATCH v2] fs/ntfs3: accept unchanged read-only fileattr flags
Date: Fri,  4 Dec 2026 08:21:33 +0000
Message-ID: <20261204082133.58562-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

ntfs_fileattr_get() reports FS_CASEFOLD_FL on nocase mounts and
FS_COMPR_FL or FS_ENCRYPT_FL on compressed or encrypted files, but
ntfs_fileattr_set() only accepts FS_IMMUTABLE_FL, FS_APPEND_FL and
FS_NODUMP_FL.

chattr reads the flags, changes one bit and writes them all back, so
chattr +d, -d, +i, -i, +a and -a all fail with EOPNOTSUPP on a nocase
mount and on compressed or encrypted files. FS_IOC_FSSETXATTR fails
there even when nothing changes, because vfs_fileattr_set() adds the
reported flags back before calling ntfs_fileattr_set().

Fix this by also accepting these flags when ntfs_fileattr_get() would
report them, as hfsplus does for FS_CASEFOLD_FL. They are not changed,
and setting one that is not already reported still fails with
EOPNOTSUPP.

Fixes: 33f29fc7c67e ("fs/ntfs3: add fileattr support")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
v2: Describe the full impact, and build an allowed mask the way hfsplus
    does instead of calling ntfs_fileattr_get() from ntfs_fileattr_set().
v1: https://lore.kernel.org/all/20261029220203.80532-1-dennylin0707@gmail.com/

 fs/ntfs3/file.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index a02244e3b532..54d02684f420 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -134,8 +134,10 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		      struct file_kattr *fa)
 {
 	struct inode *inode = d_inode(dentry);
+	struct ntfs_sb_info *sbi = inode->i_sb->s_fs_info;
 	struct ntfs_inode *ni = ntfs_i(inode);
 	u32 flags = fa->flags;
+	u32 allowed = FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL;
 	unsigned int new_fl = 0;
 
 	/* Avoid any operation if inode is bad. */
@@ -145,7 +147,16 @@ int ntfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 	if (fileattr_has_fsx(fa))
 		return -EOPNOTSUPP;
 
-	if (flags & ~(FS_IMMUTABLE_FL | FS_APPEND_FL | FS_NODUMP_FL))
+	if (sbi->options->nocase)
+		allowed |= FS_CASEFOLD_FL;
+
+	if (is_compressed(ni))
+		allowed |= FS_COMPR_FL;
+
+	if (is_encrypted(ni))
+		allowed |= FS_ENCRYPT_FL;
+
+	if (flags & ~allowed)
 		return -EOPNOTSUPP;
 
 	if (flags & FS_IMMUTABLE_FL)
-- 
2.43.0

