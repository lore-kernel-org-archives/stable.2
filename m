Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839555;
	b=fK7UaXSRnh/bn1NFUEmd5ehVW5MQOKJ6G9DBqLsv2LcrntQ2kxx6mCsrpkZHpfIu+IH9
	 m8hS4p2EXYy6uOw/M0Z2vxtfDqrJb5DOSpPoHRmrl3Lt5urPHEJaqwgQ9Hr31T5ItC01I
	 sT3fXCcUHwvj8ASNhL4ajhAOWewxl90mbOw0mV7wTbqPjEAZk6avuCXrTNaZDUzp8vkic
	 vAPEWDkRpcCRErtmKt17jbYb1EUEcNcEKMmhHYye+rptJipdVqlRFpiEQbgiJO6TebXkU
	 nZuHkr8RUuNyiJEo7Vhzj8EKVx1+YLZKZ8KS1oRJANDVIfrB7o6r9pol8C0rqUPwEKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
	b=fhm/CM6HOCDuVmCXtelePO65PXBSQNsJBwURnLvuCAkBSvkuL7dlVCpBFbQ+rznH8/jE
	 mZ28Li1bi/yfK/l+9vEbxkR+dklI1ipMUpfeDjTkySk8O/EeyFxaEcxQuL2sZbgn6TQ50
	 rzaL+LO5rhB4Ys0wMjjSXu2z/JlWqppSpiLOuv9ORSdwFncvyJy70sWajzHQCY968XxCv
	 5XPkEH3mIi1lsVsq+chVOuzSpz60asDcwur1KVcZcfIcnURfDfGS52QfInakkh4Ii8ZkQ
	 JpwA8/wmAzjwWRKzz2+n4Nxl/OQqeN9nSGyPbuvcN/Zt+qVD2EQD2X36V86+6RbGJiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RSo3UL2N;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCB560A3832
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCB560A3832
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=RSo3UL2N
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso2292930f8f.1
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839554; x=1798444354; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
        b=RSo3UL2NrI1zscmeikdyt5YNWn7ZKNmr/KqnIfKG1oCyDQOSFIht6ua5mLGQJLSuZM
         +L17vzlJQisv8PHeKj5UuKpnjt+KIRPtErr+fGiARnSIcqa8t78WEUhJFYghGUORZZMy
         bH3tjYBymkdp0mFOUmiIufK59rEBvmVhCJ1V1HoquVrQRGnoZQqSYjcDZoo6r9FYwy4k
         5Kzd2miZg5vr0PyU5Hmy/Dx6LtLGs0SbPvSBfXoeo5lCxDbnmk/Wwcu7DYkkq5v2BbRI
         JhG+L9TzL/lfh+TES7pKPengG+28YYKbb1eDC8LClu31txWRSyXZIkNbOvSsWa3BFU6R
         W4Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839554; x=1798444354;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n7hqWq0XxmwSXKT+4RWKmK9Sg3BGpKx4wqPprJ99nlw=;
        b=wdaeKJtYS3mo87okh1273CoS13f97bGEU4KAg7f7mLGXk5IimdB1dPCVNqCpPX9r9U
         Hhbuf/tiPKJMiaYA/kTi0MsMzMwzg8LQh1jzhObA6L7KqsI3rxYP3k3aEt50ZmuHtWmq
         Kxb899B+Q+xUJnyua69gRnv5eZu5o5rB5MS2d36QSkS4liSdxgsnDEWG/ogwHhRuu3kQ
         JO2gXZcHpQUFKSCEBJ8wVBJVu1FvWgZPAfKSYz5tyBxBPA6gi30onOr3ywfJomm/0b/S
         wNLbCtsNkMcun8sx0VetPr2c2+vRqHd5UVNfpYDWv52LOyamthAYtGuzjw1mtWB/UmTw
         N9DQ==
X-Forwarded-Encrypted: i=1; AL+hErGNYFaJGjDyGJkokUN4GenUju0xAKvWOBf4tT4wKbotXODPuavr816g2WcPsmkeeGi0XDH3y/w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrbMlB0oCcK6zjXJQkXjDLOgzH8KV5ZJX0MJh9yrKrciQOcfdJ
	a7luGgS23tqW8YyO4z4+tC2jix5YAGqBkvjRs2ZQzEQkWonpx03WAxRtXE4v47OOkjE=
X-Gm-Gg: AZFdTZfWOcb89sErxEPXxxz17GenZKxxaW2m/ipEO+Fx0sREX4JLcj/E9McKBrK5lmv
	QI01oFVn2koioLKjcB17fvOC9AXhFWFH9cg756CTSwViGfzROnMLcUFW3DxsiGq83RyFTVAK6I+
	AyI8119eTgD7g6y9KmGkncI923h1emySPtDT4oysMN9PilT+v1EbfvanxHOq9Sz8DedeCgaeX+T
	nOzDK/MUCD61GYLzbkGQ9MOR5SITkJJ6lUJChvf15zlgJFQ8+kLJcymqzsRoKuVMsDkxI51FYSD
	j8F5bRBGPzriDhEdGwjGjWwY4rkYkigmucoH10eNWTHxcbwqmx7OZxz0cDCOLeLeLAWKWupXOwW
	9ORqY4kflvGfUQQRgOECFRPF832/UMhHpL8tY9Ug6UgglzCd3RSt75HHQTeW5AD5YBEHZnOEg93
	PmN+kld0pWj8tTZas7a/Iyrvk9wVmI7SDlkM5H5dzARYKvy82XMh2wLWtRuSrlZqHpmKCit1cjj
	ptJKDk7wDqx4SCwvds9YBs/8iuNqEc6tkqLYgr6ydIeH8XM78RIVVEDjC8ulBvO5cWat6CNDeP4
	p947umyeCeE3JXC5JkJT0mksk24X+3HwzEHYsqRNkqbuUQMVwsXnfUEpWuq2oM54LoS6+AgYVa2
	dfhwJqNavlsVf3hO9u5eTwkVKyGBy6MUNd7fwoaeIk0k/mSYi4g==
X-Received: by 2002:a5d:5d11:0:b0:4b7:6dcb:e90c with SMTP id ffacd0b85a97d-4eee13230f4mr10165062f8f.17.1797839553696;
        Sun, 20 Dec 2026 23:52:33 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:33 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 11/64] ceph: don't look up a new r_parent with ceph_get_inode()
Date: Mon, 21 Dec 2026 08:51:16 +0100
Message-ID: <20261221075220.308494-12-max.kellermann@ionos.com>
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

If r_parent became stale, create_request_message() replaces it by
looking up the base inode of the encoded path with ceph_get_inode(),
while holding mdsc->mutex.  The inode number is not pinned, so
ceph_get_inode() may create a new inode, which is returned I_NEW and
never unlocked; releasing the request later does the final iput() of
an I_NEW inode.  Or it waits for an I_NEW inode that another thread is
instantiating, which may need mdsc->mutex to finish.

Take a reference on the current parent inode of r_dentry instead, if
it is the base of the path.  It is instantiated, and igrab() under RCU
fails if it is being evicted.

Fixes: 15f519e9f883 ("ceph: fix race condition validating r_parent before applying state")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 883aa807c08e..d9c1544c498a 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -3316,8 +3316,18 @@ static struct ceph_msg *create_request_message(struct ceph_mds_session *session,
 	if (!parent_locked && req->r_parent && path_info1.vino.ino &&
 	    ceph_ino(req->r_parent) != path_info1.vino.ino) {
 		struct inode *old_parent = req->r_parent;
-		struct inode *correct_dir = ceph_get_inode(mdsc->fsc->sb, path_info1.vino, NULL);
-		if (!IS_ERR(correct_dir)) {
+		struct inode *correct_dir = NULL;
+
+		/* no ceph_get_inode(), it may wait for I_NEW or create one */
+		rcu_read_lock();
+		if (req->r_dentry)
+			correct_dir = d_inode_rcu(READ_ONCE(req->r_dentry->d_parent));
+		if (correct_dir && ceph_ino_compare(correct_dir, &path_info1.vino))
+			correct_dir = igrab(correct_dir);
+		else
+			correct_dir = NULL;
+		rcu_read_unlock();
+		if (correct_dir) {
 			WARN_ONCE(1, "ceph: r_parent mismatch (had %llx wanted %llx) - updating\n",
 			          ceph_ino(old_parent), path_info1.vino.ino);
 			/*
-- 
2.53.0

