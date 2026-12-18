Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596741;
	b=PXQGzMjLltJAI1oc4EM3bB8ixbBLaKqhqOEH7sReR58ZrW1rlMlDVrbsjJEL9Q+xyazH
	 1iX+4s6EUnTRgGLJG2rNtXEac+p7cQKbfOGsM7mZA/dIRvOQop4JKOgFpkBp9vhMIQUEK
	 7fIALl2Y3jX5m6f6OXEAL5Wx6fmotQFi6ox+0d8K7bH6MNcq+zl2JWcdvRlTaq13MGidx
	 x8vp8MnXk3nUqy8vgbuW+V7/3ylJeFZBgpKb3Z+smCmV/gmY5q/O94ZHo70GWiHvzx6Za
	 tLjp71HXMN/n22jz9uFNE+UR6p/W8P0KxaCDZLKfns1D6ubaiv+rez1q/h1MMmqB66Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
	b=sh+VnhBeEXC0mZxPmEPZQ0nF/RbednGxrXfkLu0GmZWkSxL0jKGUXabKA0QsqhantTkU
	 D2WQO3NAhEg/pv37P8H+1q401gv9iyGwPT6Q76Rec5XA0q/ivPV3yj0bVvHTwHUVFEP9v
	 cEQCne353GyfseutL8xR2VVJb2ixCNnL6z9X9YqzoCmqnrbN74QfamkiAt2a/k9KxcGRH
	 beQ+Tguum3SNLYHy5vNrD0PeYUl1YB9cmCwuL1qxROkCPd9BcwBiC6/0DMK65nRNzh0rf
	 sMxtzlqT3d5uygUjPPlZo83DwSgexPq7v3Ujme+OistN6SPJloQzdXh9B8w/GgO6OVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Bb5nRsO9;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD1760A3804
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD1760A3804
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=Bb5nRsO9
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso12402585e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596739; x=1798201539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
        b=Bb5nRsO9m/6Xu0LdYFfAKBHDNG7zlUUTPdwadUBRTzOCDLGjhKs7swt3acgkf7gWHY
         9iAoTyw/1tkrWK9D0VfTWXrJ+2Il6C8FKdT30yi4S10+qStvLCXh/4EHAGdR5YINqcuk
         gJwwZRRUVT6pwELpXQKz0UvxEF9pKQN9FOteNVvz5ejBgNqy17xbNS3uEbkIP7lR4Ffi
         LznzXBsCyZDlcS5Z5MDSRzXGnl0dWQTwlfd2zkwTLCVriORvUxIPGRh1NNOONm6rxQAi
         FrO4x0K8ezwseLt6MjMWL/NEBXd7uVmuaqYFSbZAb+lu3WaIlJb7KT8Ei20XAQtU4cZU
         ETFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596739; x=1798201539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tOUHPPtkJUMNXIEDOOlnCsOlRKOHKEQ97xG7XK6MyyA=;
        b=F9WdawU8RSrfAov1dmFfkeUNrjVo1jTm7uHF+/Qer93NyqPE4X+mvNlKrS1fvpq7c/
         0xx9QNUoIOLGsD13bWvKoEmPKaNqOuQJyqtMk/VMkOaPnrp5ic9PvzIWD5TDNE7DkPJN
         SCgjWwu5Hqc6A9DP49KCTumcTnL2gm/Amo1yIQcuV8MNg3cUYVtguO81RNrrO63rSrtn
         FeEK/oTn6LwCM89qUAepnqm9ZwbzqClciDDFZJr0OjXmNWutGKtFTHRB/5QbhuTrThS4
         THSkbKWIENkO99KltznUY6vvvVVlB0GMmNPWfBs85pxXtOSapKoCqAjiV0XJan7Zl1/J
         kzLQ==
X-Forwarded-Encrypted: i=1; AL+hErHdioTj6KcWQTM0l9MXgZ/EgPSezDD95PI8vG2DhwxfFRQMAQBXdbHmX+mMQJZhfEI2Mk75qoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFB/S51/ar9tscF8N2gmgvv+m+mSVV8upQpAks0MfPWnhRH2CJ5
	wDJyNv1eguxt4GV07OwaYlUTJ78yVvgZTznu+ec54ybz9B2LdMZKUwOiNFO1TWncUZg=
X-Gm-Gg: AZFdTZc4nSeBzZ6qwrZg/enz7drZSm2FK16lEVBfHB7ESgaIwESn4SIRt4HnzmXdZRG
	KOZTIs5oqDxDW8cqbPun2LlxP02OG3vHYAtwvw/vVctohHvNu4+9RdweOys+irL05UsKogvxmDR
	RwOPuz1QUbthy7T84Vg2cjbBDct69yFQw5tVHWuCMGOQhUXe1uVejlV7sOJenonHZ20sHounvyI
	KdfDZ/ikSf96DVGYUl2O5gCBi0W4U1LaGDoOOX6JNV8nji9/RAELrY5/UFdWswy+IPdXndB41sS
	oIzAhGwdqINekYjRxiYAGgtf0uFYBDN55mZqiixHrlIOemfzjlD4sG8EZRaDazBnbpjdx2amMhT
	FUnwtlrpDf44KgF1v7Lg8aQpWDWpopvY4VeriQ6sZDg1GrrJU6WsRzNt+J9/pS22lmLyPs8xz3Y
	0yPplurI6LXXRVioWxzcYHTUjniMixPS+IiO9jz4HEXEnKh/n+WNVpBlZ1N2prgYg6WZ4WkO2+L
	9izAPClztaHNReRuiV0C25SbRZfYq4u1Nb7f7yMh2ur/q3B/CO2YECqBp68d11Q79Cx8hj7eII5
	yHaaGN+si9cTi25pqzoq0dH9hpKeO7Es2ntjhgZJFA6Ux9vWPfrxAPde9VjzMSQbhFHj0+BFbLq
	nkuvu+9haOhnmXh0qkgeQT81ei7yCfY2rry9xNHtyOsvqEQ2M9g233E30EYCdUnZlZBBpRgDZ1w
	==
X-Received: by 2002:a05:600d:6510:10b0:4bd:8917:2e1f with SMTP id 5b1f17b1804b1-4bd9e116351mr66694125e9.22.1797596739181;
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 08/51] ceph: fail new inodes with iget_failed() if filling them fails
Date: Fri, 18 Dec 2026 13:24:42 +0100
Message-ID: <20261218122526.3429257-9-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218122526.3429257-1-max.kellermann@ionos.com>
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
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
index c60e4d8a1908..d01ea72e959e 100644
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

