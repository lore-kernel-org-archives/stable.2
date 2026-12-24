Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137124;
	b=JZ31pV7SdyEHq6sBM70QtyjRI5CY6bqjXUA1LaroqQ+mpDfgOOz9BwY5hbGd0taz8wlX
	 0LfBSb3zy+AwTC9Brk0IG6lEUM4CXFuVTqMvdFvIAXMPxQ6/kJjJYC9sVYOaqenHhgeTH
	 vs4tw7w/mR3796r9MJ7H5u2h7WTJefjHK/aO++3CxrGA7WNnfUE7j4vFZvdY2m8SzQ8f3
	 52RBa0QJIuwW9Wx075egbKCZY9Aq9yxjjYwcGBj/XCnn2oy1b+UnUYSJVcK54KnOvWLPW
	 HVkc+/H6XydXaROat9s7d5blAbGaaqRSAhRP0NIJk4FDvfIbeg7Smm1+A8KpI0yrC7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137124;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ogGevWGMGAwc0U9etksRaCYjNwIPnw5iFIGnd/7ujH4=;
	b=Pb74Os6V3/7ymANzejsExvY4ElL8QZ/OVskaz328H5aERHLHUpmz5UnE7bF5khoecXWX
	 ljMp9/SvFa9z+pkaxxIlRY8OycRACv90PNilhUjQzjzrOfeeIp5Os3QV3bgzJJP4zPEy/
	 okhgyWGie2P5sc8OCnFPIXmCCOuOlX5zxlog9P1NOAmvpJzeNa4UKe7irnG99Kf53Qb3h
	 V/NlF1q07hH6BPt6mOb61rZNqVXwrxaVErf/+GUESI5fRwJHjvs/ohYGnteU0F6Nrx+Y7
	 DoQzSe8bQouo+DDoxtRo3ThzABbCWwhxuN3f9i+9CKNlHW8m9TIz7NREKEQC5bOVufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lvlPX9zB;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1248606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1248606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lvlPX9zB
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71e0105c82aso1538545eaf.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:32:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798137123; x=1798741923; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ogGevWGMGAwc0U9etksRaCYjNwIPnw5iFIGnd/7ujH4=;
        b=lvlPX9zB9Ze+9BWlD7a5kuwiBpF7EF/7ne5gwFF7TB2QkJzGMQ11U1acCnhZ+6USvQ
         OYHkr93wAvpqX7GsU5DLGuNjE0m1aFI6aeDyqwozUIz7xsb1rAbkBiWvujCV0StxnD+2
         Ks+aFH6KFpnodePNIXnw+hpBXSO2kcnNSfFmKg/ohaEF9Q05W5ag8nAs3YMjjjETblkn
         NZNsfDzmBHJwVxttYInvl6aztZBoVjyJcZVGmItY/gh+CL0fEtQhgdl0uPHXKYRum7v/
         0wuZBgvhO4fjszRM0ZDEofqbl45ch3TU0QovyYbNk7mxax5MtQtsBF6qFqSH2duUz+X8
         Tu5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137123; x=1798741923;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ogGevWGMGAwc0U9etksRaCYjNwIPnw5iFIGnd/7ujH4=;
        b=CrA4BygNv3njvFdhp45kujqI2Nv9JL0QvMSggOmN8lhmjS3/y/y5R9QrOrS7geZEAS
         f/UfCRkRyWH6UB1IBcku+gce64O4pM26AzCufMkTfnvZjxAR7X7JAkWXYgv5VxyYS7vZ
         a1IiONDJp0TVpZ452Wl1AIr/lUM9WrgghJvgeAZlWNndQHekxO+FcwWHuyfCfVen5Lkl
         h+Wz+204hEZJ4jSTZXUxnMnmxG77B/5iDmABLwoTMipdHjLodmhn9D4IORMKl9ITpEqG
         t6f1+F5Ng2x5eNJNH2JDv0jJCKxTZTVVTr65jbkpNOwnb99IVWEct/Zd0Su6lXrk9mzG
         V1og==
X-Forwarded-Encrypted: i=1; AL+hErHuPLTedrU6wXqbwn/AzIV6SolZpu0rzm7kQWYR9yw4dW8qve790+mx5ScMZjKTPDi9HsNP7M0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxYDd7dEX8R3x8UnBg6cL6Tla23Qdqau0V6xZTybqbkJJrVO6E
	w49MHBt/qHlk+2UbwZx+ZXBo+fF+Lu7f3tEHRnK32eqNhJN2VGCd6rBjIvwX+JWHFRP1
X-Gm-Gg: AZFdTZeUPy71oNA+Xf5bN8inzt4Vwb+cW2o72paoELMLs/eir5pvMyPZ1BoJgmymQf1
	uBoXbx2u6UxzE8Eevh1/SzMrOM1gPmDXIsCl2p7zobH2xqFbVFVzM4DHQpevbl78Vv7vXeD3ksM
	YQIXyPdy700hItPMz0tibcpNkwAmERDq+YlAwX/2eI9NHQ7g0BgxOsWCB6wARSkZpnnSDD3tvsh
	A5l19ko0OEh60/HJiXd9BWxys7qmU8ak/D+Dcui9Fz5s4nc8HX5MRJnXaBE2FvIRS2JKEY+RZtQ
	G49PlOkzmAaqRs0d2HFTkW68Fqw3NIprlQ+yf3MNlIGlYWQxbXWxccduSEhAg1JqfpPOx8igTEP
	HsDnYpfLCPzR3clmqBDTuBooJUNNvOkMsAUFJvQS6WXryXRey1JRA86sb+kW87I7pC8YgRZeQFW
	UlmUIW7Hge1oqpaFbx8ypXK9qSTS9sUl9qyz6jhthJBXCFIKiMxdqO/1JS3f07Q0ahnaKrZKr1c
	Vip6nJyV0Y8okngjgW0GX4yTR/vJMnaQ737r48ok4x0sHpRswRX5URRU/yoneMpO7muLXlE0OQF
	FZmBLNKMFeauciFrdWDt9tMFb57dqdag1mX9c83qpivuMQTv/W3XyF0LTSKnj4U9uYovFwy5nF7
	WHFtfkXKEehXnIaU=
X-Received: by 2002:a05:6820:2d49:b0:731:3ae8:93ad with SMTP id 006d021491bc7-73ac6f273c1mr6989573eaf.60.1798137122624;
        Thu, 24 Dec 2026 10:32:02 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-72e6a89f9c8sm13421760eaf.12.2026.12.24.10.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:32:01 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: refuse unwritten extents in ext4_ind_migrate()
Date: Thu, 24 Dec 2026 12:31:54 -0600
Message-ID: <20261224183154.4092583-1-security@opensec.in>
X-Mailer: git-send-email 2.53.0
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

"chattr -e" on an unwritten extent can lose blocks. They stay marked as
used but belong to no file, and only a forced e2fsck gives them back.

ext4_ind_migrate() uses the raw ee_len as the length of the extent. For
an unwritten extent this value is 0x8000 too large. If the extent starts
just below logical block 2^32, start + len - 1 wraps to a small number
and passes the EXT4_NDIR_BLOCKS check. The function then clears i_data,
the copy loop does not run, and nothing frees the blocks.

An indirect map cannot describe unwritten blocks, so return -EOPNOTSUPP
for them. Also use ext4_ext_get_actual_len() to read the length.

To reproduce, as a normal user on ext4 with 4k blocks:

  touch a
  fallocate -n -o $((0xffff7ff9*4096)) -l 32768 a
  chattr -e a
  rm a

chattr should refuse this, but it succeeds, and df shows 8 blocks less.
One extent can lose up to 32767 blocks, so in a loop an unprivileged
user can use up the free space without owning any files. Enforced quota
stops this at the limit.

Reproduced on an unmodified mainline kernel. With this patch, chattr
fails with "Operation not supported" and no blocks are lost. chattr -e
on a small written file still works, and the ext4_migrate KUnit tests
pass.

Fixes: 996bb9fddd5b ("ext4: support simple conversion of extent-mapped inodes to use i_blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
Christian's pending "ext4: don't fail FS_IOC_SETFLAGS after applying it"
changes the same function and keeps the raw ee_len, so one of the two
patches will need a small rebase:
https://lore.kernel.org/linux-ext4/20261130-work-ext4-setflags_migrate-v1-2-80f1875cfadc@kernel.org/

 fs/ext4/migrate.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/migrate.c b/fs/ext4/migrate.c
index 807bd30341e6..1f39dd93c37e 100644
--- a/fs/ext4/migrate.c
+++ b/fs/ext4/migrate.c
@@ -680,7 +680,12 @@ int ext4_ind_migrate(struct inode *inode)
 	if (eh->eh_entries == 0)
 		blk = len = start = end = 0;
 	else {
-		len = le16_to_cpu(ex->ee_len);
+		/* An indirect map cannot describe unwritten blocks */
+		if (ext4_ext_is_unwritten(ex)) {
+			ret = -EOPNOTSUPP;
+			goto errout;
+		}
+		len = ext4_ext_get_actual_len(ex);
 		blk = ext4_ext_pblock(ex);
 		start = le32_to_cpu(ex->ee_block);
 		end = start + len - 1;

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.53.0

