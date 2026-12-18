Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596751;
	b=haLR5SlyaoxCyvFTm+g/PYQ6MzYNdF8d4oFEXs4db4uQO7yCiC1bjyNQOe/s9HklABGJ
	 LudyAKx1l6LNfZjC90RpSwlmoneigo/5tStW5mixHDRfvjXmMP3b4qEHR//ARk49g7IO+
	 nLGniYdpNNzSNTy/gyAVmlA6OQWSrtDuz1R7ddMiQbuCv7Qg2/IudAb4bPBEfiF/lsU85
	 5qm+fg6jvWOik3A5th8d9TgqjBPePsfwwJOS6qMv7cimanv7rfmTZEaAWo7miFpenlmwx
	 0iDKej1YBKTjEAKRxwcEaekWvQ1Rl/JB3GvC6+rLh5gPez86A+Ud8YlsqlTuXdrKlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
	b=4kp33hLrZBeqT7dtjdM2zyjT+4NA3MI9yHBXPXAf0SloQfKEZ3XmWhDU8YzFJnw3q8v6
	 tU900B+die6l8xXJO4D+y2wMv+j+RpqRABYF0lNLVIjHgnDr6pDZSYYxYeCtd7m2AJaZ7
	 V89axAs+k7LAZkUW71cBQ3PFgBl0OQNaJgwYYGZKZhfduL9YL3mofHNTnOmzAdSbHHpG7
	 Z4IcV5/JpcKzRdgkXoAAA0pNKLdDODN6hz6l2M2NSRYEO6u7mL38GA/PqUxuLeV8I0PeF
	 7tOKy5KfvpzDnhvxh6r5olHYkV3nrRhMw2z25c2c+4qAGiNYORISVdfy8vnWZvoOtGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EIqQ0bDr;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 868D0606AAFD
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 868D0606AAFD
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=EIqQ0bDr
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd81927addso15201685e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596750; x=1798201550; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
        b=EIqQ0bDrh4/w0PWW63gHM8WVnjSBIrF0G+ITvE90xWLfPAEV8weonRlDlO5PGvW+zA
         YWeEkjhGNB61x5+Y81c4Bzyk/nIKpAqoZTPb08h5L3L+rOEkVQoetw8FfO8wwW6Xzgp6
         LWCcHzj+ds98TVOXq45OKRou6y8wt0k49FawAjUn1aG2W1ePxWJtLazpDRuTv8k3KFbW
         JljF06k16NnfAnc+ok6pkwFL0lr8sQTIWXeRPCYCJTz+05dk49f0f1D/sdx52sML6iAf
         g0Y3G1H0zrZaTUL6YCwdSxZuBBO/gXhh0MlvwzIzwPbqhM3rCm8E2G5cFeKblADOXHYs
         T5kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596750; x=1798201550;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQbIsE65siYohWhOfO4edolXRoCxbCSp7fq0MEBofwY=;
        b=a9uSp6N2gh0E8eGu+/15TxyeBGr85FBvymgSPauGgVD/faKAGNEaw8EGeeQMeukSD7
         21mhkNNdoQ0sh68aYN2coUOEYelOsoktbKmTBKq76KjaZ7vM4ff3p/1S+RFSZDDoWjSA
         nxCmkf3awD3/N3QCms9B04kH0a7NUf1Z4aChtBUAZ27dBELaG/i8fJFB9cOTgnnHhbJC
         qhT8RNBdz1dNx+JTlXH8ravwuLz7zv/KQ1UbAewmVxn1PB4veiAwLAv6k40BEsFVhVTH
         XYpjRiVQC7r7VJvSktznksUWj1tHZ8xLrMspXvDtu3MSzlp56tdOtgCqGFrJOSiUMi+B
         B7yw==
X-Forwarded-Encrypted: i=1; AL+hErHBRCXekdoKlZdTwJy8mqL26GxJL9j3QqWeyAEYfpBrbUiJfSxi6SIZAEW84OlQdfZIedM98k8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEWGaTKtryQIq04ldn1KK3k1Bs7vrTQvAihDI80YBuv7sU+Wiz
	asX7ONw/EGM3p8fNj8yFXdnvFWJdO6CIqC8tbqCg4jRqkk+Nao9tqXSPg2ep/Y5IPLg=
X-Gm-Gg: AZFdTZfGtyFhEr9t+OLsLsr+RuAzMmEXneI0Bj69KqzhUiMu1/ugBBXV0u9MhO+V3kk
	vEiy7purBcEBD5E2Nw2JV3RH4w5WLJHNfnwBZLkGZ7i6GewEpKp1PW/F7KUtALz1g+t7vI7uyGe
	UoM31Ipel2HWzovKBcCHvGckEkKXAMdOQiFTdVnl11wq2tOuv78ta3y5cRHURPH3Uv2UeiwUTsK
	1c9FwxLrzL23KBiPmPpYsZ3nJhgNh8BKlHME0NayGt6wxhMsCTbYOe070vwKJReFJHmzpXHBCgC
	RMsC/xgQW9xs5zW4c2tgMkqIC0hDb8egWARk5qZ5V5MtifsQ9TBSlVyWC0Vok6kYFOXatZGw2sG
	39c/llMigpjUXK05okq0fvGCKCwU2voHygNlky/ci4TkG8868f3x44dGLzcTBVwSrHxpEezWjJa
	wvlojAIsCLXRbVhQBK7L9HtHlc0McgCXWlhEeIFfl/CbGIIHdVFaY6kfoZUfPMGdu8gleHjtPmd
	afR/gRgn7dvAm1p6dLzjrU7K4Kk7uXmK5xZhV/wqe0apRkioHRjpyqgUiHwIOfrwyPT4swgdpsY
	pQsaiqNxAN0412Ye5FejtFVxE7SSeYuMwKlPcfrD25FRjeYiyJDTxEmahwYI7LaOIldR7tqgY76
	pJNQyAmyLLJk4WCiIiKEdLjJy0Rlnvikt8lKGmpsk5z39Z7TQBl4=
X-Received: by 2002:a05:600c:a086:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bda5ee1f80mr34086165e9.2.1797596750114;
        Fri, 18 Dec 2026 04:25:50 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v5 23/51] ceph: don't wait for I_NEW inodes when removing session caps
Date: Fri, 18 Dec 2026 13:24:57 +0100
Message-ID: <20261218122526.3429257-24-max.kellermann@ionos.com>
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

remove_session_caps() looks up the inodes of the caps that
ceph_iterate_session_caps() skipped because they are being freed, to
wait until they are gone.  It does that with s_mutex held, using
ceph_find_inode(), which also waits for I_NEW.  But handle_reply()
instantiates its target inode before taking s_mutex and clears I_NEW
only with s_mutex held.  If it instantiates the same inode
number again after the old inode is gone, both wait for each other.

Use ilookup5_nowait(), which still waits for inodes that are being
freed, but not for I_NEW.  An inode's caps are removed before it is
unhashed, so that wait is enough.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index eda5b6c53ee6..b0716db87ad0 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -2106,6 +2106,7 @@ static void remove_session_caps(struct ceph_mds_session *session)
 		struct inode *inode;
 		struct ceph_cap *cap, *prev = NULL;
 		struct ceph_vino vino;
+		bool isnew;
 		/*
 		 * iterate_session_caps() skips inodes that are being
 		 * deleted, we need to wait until deletions are complete.
@@ -2122,7 +2123,9 @@ static void remove_session_caps(struct ceph_mds_session *session)
 			vino = ceph_vino(&cap->ci->netfs.inode);
 			spin_unlock(&session->s_cap_lock);
 
-			inode = ceph_find_inode(sb, vino);
+			/* its owner may wait for s_mutex: don't wait for I_NEW */
+			inode = ilookup5_nowait(sb, (unsigned long)vino.ino,
+						ceph_ino_compare, &vino, &isnew);
 			iput(inode);
 
 			spin_lock(&session->s_cap_lock);
-- 
2.53.0

