Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839554;
	b=qNhaRnVs7HZGXSzRDp8Q99NnIadi7tt/CT+s9ANOzOQDVbuanDmIc1fTSb50VoWurKGw
	 KJlWVo0xo+NlO0hpTsToy0EQlsKdz7sKBrUJvTSAQBsNCk8Ie9LmDYqS7pxVKq2EEMidF
	 Kw0ugg5iFG9I4vSg5AdlxH8OU2NCyAfoSoP59Rkj1yH9wcifwcP5MUvBY0u95nYgfm7Zk
	 DBvRYfJmg+ZOpPOkWu6+EAyy07royLjdWJW5pfYeuwl+aLrBGQ+Xqfi6p2zqR2OoymGnM
	 f8b14s3R1trJ7YflBXQwkef2p2IfyWckgwkH/MrSLLUidg9Q5lfa4ZjsKp6XcCERMwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839554;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
	b=uAbl5YON8PlQsQdMtuZ5IDCIg6GdVeiO2EQ5Z9j+c3HGXSLStyvc4VUCPzbk4RLSF0jm
	 buNq6+uqxMKwudMK0z5h+X9YcbHXOxI69S16aMijBqHU0nHojNkxJ87vPNo9a8fqsT9u/
	 VU7yimhAMpoUDOilRWk21JywIBpLkBQtYae3BthEiv6XX/nBA+mM//fpSJnWc5WxJbSdf
	 Wyya8ak6ByAMkQyiYkCPnibFL4EwxiFH8Qi0JB0dstVOBJLglff55YV9ADOympDbgoUrA
	 KL38LQ+VJFjnMokfxzhu69wlLd2kY7ohG8fe7BUvT+++kLJbPxxmWRQXy3rKbVO1/Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MJXcw8R9;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C89A660A3811
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C89A660A3811
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=MJXcw8R9
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso436797f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839552; x=1798444352; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
        b=MJXcw8R9rPa/3QI7b8B38ewqZkeMrlPX2wPrhBCF7/9uH1521/duh3jLCDueV57eYW
         lFqj1ODW5Gq87gE8eu0ZKCYEkEqJGJ7N13vXZ1aFT4a0i9oporx/Gcp0Snjkb/1f5wip
         4KkSsOlhoE+UFUr+yTUPH0gop8uZuMyYc/JBqP05PlKuu1ZAg+elkJOAEQY1BqdrN3T0
         vtVsw0qlldiHu7JLYjX8cwaWD6aRTL1OtCkk1IKYTRnLiRNsWvcUGSrUrmyR6bPCwg6b
         EHb8gXILZLSKMBWgWHFQsy+pPAbxkUMJDVuzJoNPa5L0duecRnujn9A/Sz8YkCBquRNd
         Bthw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839552; x=1798444352;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fU2QD0d6Uha408YYNvabylP5xTLhg1iE9Rn4hvMklCo=;
        b=KY83zl+bQoYIUrRYDWhj04Ky7HYu76KqD7jV7S5fmSn07Z72h/obcBoOWreC74fGup
         7mL/0ffJ9WTkfF4jadiTxtdO0+AUM+4RMONLS7ZiBNwa0AVvREogGsewUxcNYMHORIZi
         zMQ6CGaz7xiz01VpmX7KQ86Tp3ZadxBg3WCUYmNEm6o9xoRWSxDyIIjq4Pb5WRTZMoil
         K4caifmsBTS2ShfuDOyGf/TrgzYoQc9QJ/MLRE15AA22ja3tZ17j1/rsk4YMZb5IquQ7
         QZSU6GtsshMeRRgHIAxwLmD0Hr7qCMchtOTuGAsxWUK0/WtCVqT9A5g7m4nS/ETfLFL2
         +tbA==
X-Forwarded-Encrypted: i=1; AL+hErEAqDstxccvK013bKs5rFcNnvr8HU/GqVobTk+U18VMhegI8+azUG+LVE3SzTBmMTEZyLIwPNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG99AUFoi/I0ZGac7OXS9AlBGhVd7PhoAhlrwchDyLAn4nDThxD
	9N3A6Ad1QRHuHffqKlOFKgI+vn7TzkKGoHpuuI8kdpkmFbEbDrStLKQO1Atn644ugr0=
X-Gm-Gg: AZFdTZec5sZW3e+8Xye8yMarOPaI/DDW3MlOBxF9heS5EIWDV51CJFIQvkkyOD5e89K
	b4gPBSz/xzuXQVO0yttEyoBjFa+C+tAuOLZESAj1l51Ju1SCUoEcqi+bkU1LwMSYHtCnjlKFbOw
	IUvGuaox6ARzC/SaE/VXfj+X1TgJB/ajX3u3pcdtaMWzAIuwVyz2Eyk1do0hrjGd2t0+PEmYe7R
	uwqu6+tHkAgAlGHICbGRy1qiyaxCNaGmAHWacOxR1mLmEku056hW0h/eOMAlFxdPzgbOX9L7skq
	gaT/JpPwTE1xIY0ixcxDkzdhQ9BSFrIfAw8hmRTLFo30mQSiqQFesAmdMU8Q/Mvo4JQtghhqW3g
	kR5uDSSfjSuEFjw5dBkW+RDEHCX9PgEkyGnrYqeFlpg/lBVTFCnObEdBr02i6yquCo7szEZhYuy
	vNWeHGYSGnfKdO1kEoklWqm6GyRu3J1JaySFr1uPw7t2n40jxBEySAI3UtUydBtfJiP+XctQQWU
	LCFH8Ww6NeMSLRIbJH658Xdxv8ieLkdVFCIpzx5lUMsSqgQkUTGDU93fVEshlleknepDhSP3afq
	jGntgK5U9jqU/7LgBXUCVIul7DpUCiCJyxzIMhdKJ9mwouECfieYlLy6QVLRqENDCZWQqE60Wn3
	lBdAookz20Hla5x/AfHf7kJFgIk5whmsOWsoxwt0kzaW9zreS9w==
X-Received: by 2002:a5d:5848:0:b0:4ef:eee0:2461 with SMTP id ffacd0b85a97d-4efeee026f4mr1378936f8f.6.1797839552287;
        Sun, 20 Dec 2026 23:52:32 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 09/64] ceph: fail new inodes with iget_failed() if filling them fails
Date: Mon, 21 Dec 2026 08:51:14 +0100
Message-ID: <20261221075220.308494-10-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_fill_trace(), ceph_readdir_prepopulate() and
ceph_finish_async_create() call discard_new_inode() when
ceph_fill_inode() fails for an inode they just instantiated.  That
wakes up lookups waiting for the inode but leaves it hashed, so they
get the unfilled inode instead of retrying.

Use iget_failed(), which unhashes the inode first.

Fixes: 893e456b2c0b ("ceph: don't clear I_NEW until inode metadata is fully populated")
Fixes: 9a8d03ca2e2c ("ceph: attempt to do async create when possible")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/file.c  | 2 +-
 fs/ceph/inode.c | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 700e7e26795c..4fc9dd88b288 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -754,7 +754,7 @@ static int ceph_finish_async_create(struct inode *dir, struct inode *inode,
 		ceph_dir_clear_complete(dir);
 		if (!d_unhashed(dentry))
 			d_drop(dentry);
-		discard_new_inode(inode);
+		iget_failed(inode);
 	} else {
 		struct dentry *dn;
 
diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ab5d556dc3f8..6b3df6645155 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -1832,7 +1832,7 @@ int ceph_fill_trace(struct super_block *sb, struct ceph_mds_request *req)
 				      ceph_vinop(in));
 			req->r_target_inode = NULL;
 			if (inode_state_read_once(in) & I_NEW)
-				discard_new_inode(in);
+				iget_failed(in);
 			else
 				iput(in);
 			goto done;
@@ -2053,7 +2053,7 @@ static int readdir_prepopulate_inodes_only(struct ceph_mds_request *req,
 			err = rc;
 			if (inode_state_read_once(in) & I_NEW) {
 				ihold(in);
-				discard_new_inode(in);
+				iget_failed(in);
 			}
 		} else if (inode_state_read_once(in) & I_NEW) {
 			unlock_new_inode(in);
@@ -2265,7 +2265,7 @@ int ceph_readdir_prepopulate(struct ceph_mds_request *req,
 			if (d_really_is_negative(dn)) {
 				if (inode_state_read_once(in) & I_NEW) {
 					ihold(in);
-					discard_new_inode(in);
+					iget_failed(in);
 				}
 				iput(in);
 			}
-- 
2.53.0

