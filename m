Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839553;
	b=Jbp0gO4giSdvpGW9ReqxgLGVX4rdD3iOimd6wLmpAq3Uy1GTvNqVPk5cBBIdOcS7kSvM
	 RAArgCipQXg8FndUe85i5qCSMIUuVOCuNAIsNEVQ9uyIkjq4/4s+IVFu5ueH8xfC8w2iR
	 GdLYFQ3kKEc9aSlbfB5ZNaargZWr9PHJHue175q35Npp0v8wKcTKY7kEy41Nb2tEGeORV
	 HnQZ0dFDRisLPBm55WucqgxeRtqqAwOjMajXv+JKjBEMdBnvJlKhgbEt2rX0eWr80abhv
	 w3yIPYZzTKasprc/WvJq7q8o7gk1cHiFstmXLmXQzZ4cxd/NW+qLH5wtDqY1gRWeG5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839553;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
	b=W0rYV0gJePwb3oVL3cuWHJN24SrsqekWObaqcSkxXQT4pBnAnuX4wEyFFv8KkXoEAC/b
	 D433/clF33qdKBDVbhkF6g3IhjXylnk4oLW+/Upipgnq+id6Wp8C1SkP/XJgkIleq1wqU
	 ZCqq9NgtpEsmUsLFfNfSg9tFnI/5+/zHkqOHr5J6kej/ktpakWtL4yeTv8iv9vctb5axl
	 Lh5ZrMx8hWEpseNEFFepsNERimaLX4fJ/DFj+smxs9/9spnqNC4jm4/g9Cwp6OvaFfK6S
	 9XfKkIZWtFZWr2zqkm5qngjtOw4Elg2YPdxfAZQ4gu7iZzb1MCD6RJQL2eISbHaFz1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UEKBUt3+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0826B60A2639
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0826B60A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=UEKBUt3+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so664821f8f.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839551; x=1798444351; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
        b=UEKBUt3+AZXyCj4Em3U/KwxIwbCuSHCcbYhqDrObxOlkA4m2B7V0i7epofR3kkFX3A
         xEwB4c3OT2U7m6ye7ceXMrPPukHMVIexUh0EHwtOZqBbSAueegAe25E97zNtq4zMqyIc
         BnUgQNqXsuyqo0Rxddv0j2ybIHYiSv1B1PaZJ1/yV+LiFWm9FAiyFAXoMVxCmBGSFX7k
         X+cUNrqYaDsxvRZmVYwP64V6hBTsV1mO/op0GUqJQF0CyDOgi1c4ALItjbf7TvCWZWZX
         WZazQNOR2NKBJXtjWiC0/21mgLGvVhSszaLTBwOlCHqdTB0sDjAb7dRALaxnlX5eEdBb
         XI1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839551; x=1798444351;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ByBlKUVqlRNe404NQIJquZx6mW1uiR5dF5ACeXMuSNI=;
        b=VP/zL94Ci4+OcOIeN36v6Bo4B4hAWr+6qNgK5Xbm/skPuGFnXr+48WvV4dfXCz50el
         ov5hz85sp/AmiekxVkOPqzFlmsfJNmzdx/a3UkzzLhFXUxjbXchZdbkCKoOpWNnrM3ih
         yCnfinu8FTeL6f4sIDfNyjDP3j4eSH7SzvX5R2fIaWP872EuIi6KQgkryUwktGP6b8SW
         1Z3FKYrC6axco2+IGH5oQn2dZVQc5U/IlMPM5klDoxZcd8b6HTQKwGbrJ6aVwAPIO0dE
         wUXYZxC+Seti5G08KtYXvyOU16H6vJUH/3RF8lXIihBFXLLu/zGTZ6eCrCDa9Sq8vXn/
         lkEA==
X-Forwarded-Encrypted: i=1; AL+hErHbl9AIWvk/w+m87FZOOGBcO9BlTAYtA1n01Oewqsja/+9qUKdIdh1QXF7s5dNY+3+wO1dq4J8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmS927NX7+WQ4YA+TKwuewPpLHkmHr0MqxotIlJhvTGz0GqNLn
	D4eAWhEjMh+qGBkaHWkzrXDHTv5Q+hDhHybg+wfKC+fFtf49uA0zVIkEU2GzmEMjS+I=
X-Gm-Gg: AZFdTZefLSmNQQP3+wyAcIB2sDUODNaizo7aJ9QNIMIuIJqm5UCXYKqeexr6MbSOPcB
	/ibSFyWfIPH3p7cy+nRuG61Ixb/fIsIx9sIXjYf+Gpy/ebB0cNLgM4LaUFXlPBpqtFqnjGz1Bj4
	Tp4blm3Ekjm9uuFbknX6mYUv9fN6vUaOECU8mgQNzgTHFI898hUvJIpFNqyZVx76VNyHS7Gw07G
	ZrURi+1zMyX2ow8QioSeGqayZXuCTErRfGFR5INZbfmWtNMAE9aqqJxUJR2dJEymV0LexBZtuav
	mPnHx8GwVvY1d3y8910uQsSkkTIXdqlG1IXXYG8WkQi7+HXBK2X7b9Z3xU9SIOBKRmKaAZd3kL6
	WNcpPukp3j3UCc5+vU5sR0X5WS6+r6vSez1vdkXtFQoVsl5YUhqaKHU+GXTcevpPXnR1u/i1Sqe
	wFRUs8Mwd3/YkxA+H8D/OOKMrhj+T5SH/nMTciBfBn8bjLUkVnCcbwBndcFA8eucU+KVpVoT/4k
	AhGAvv8GdzRr3Aa9fUr1K1wl9SchscRdk9SUFL19nP/DL05Y2o9vJ+3AmnNA+/fdKb73qkvTKnn
	s4KAOMDMZWWhd+SlHD5bZD0hVbJGXt13UlqhK/0FqdyltLuNRPiai0dUyBnNdVTx33DzkMJnp4G
	PDWrLLr7QLaEltq8v/xSHjNc0FaYBq+Hr6lm8PLqdzU0guVfr+Q==
X-Received: by 2002:a05:6000:5ca:b0:4a7:a8f:5297 with SMTP id ffacd0b85a97d-4ee52caea75mr14091232f8f.19.1797839551421;
        Sun, 20 Dec 2026 23:52:31 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.30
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
Subject: [PATCH v6 08/64] ceph: don't take over an existing inode for an async create
Date: Mon, 21 Dec 2026 08:51:13 +0100
Message-ID: <20261221075220.308494-9-max.kellermann@ionos.com>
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

ceph_atomic_open() hashes the new inode of an async create under the
delegated inode number before submitting the request.  If the number
is already in use, e.g. because the MDS delegated it twice,
ceph_get_inode() returns the existing inode and only a warning is
printed; ceph_finish_async_create() then fills it as if it were new,
and the error paths discard it like a new inode.

Fall back to a synchronous create instead, without returning the
number to the pool.  As the number comes from the MDS, print a
rate-limited message instead of the warning, like
ceph_parse_deleg_inos() does.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- print a rate-limited message instead of WARN_ON_ONCE()
- fall back to a synchronous create instead of failing it
---
 fs/ceph/file.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index 3eccf3b03ce1..700e7e26795c 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -930,7 +930,20 @@ int ceph_atomic_open(struct inode *dir, struct dentry *dentry,
 				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
 				goto out_req;
 			}
-			WARN_ON_ONCE(!(inode_state_read_once(new_inode) & I_NEW));
+			/* the number is in use?  Create synchronously. */
+			if (!(inode_state_read_once(new_inode) & I_NEW)) {
+				pr_warn_ratelimited_client(cl,
+					"delegated inode 0x%llx is in use\n",
+					req->r_deleg_ino);
+				iput(new_inode);
+				ceph_mdsc_put_request(req);
+				ceph_release_acl_sec_ctx(&as_ctx);
+				memset(&as_ctx, 0, sizeof(as_ctx));
+				new_inode = NULL;
+				try_async = false;
+				ceph_put_string(rcu_dereference_raw(lo.pool_ns));
+				goto retry;
+			}
 
 			spin_lock(&dentry->d_lock);
 			di->flags |= CEPH_DENTRY_ASYNC_CREATE;
-- 
2.53.0

