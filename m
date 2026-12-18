Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596751;
	b=vWz/SEiPRd1jmjSaJ6f89J9ObRw5ZLpQ+03xZLXiRUErYRebZbsmFKZRjwnDWhLQPJii
	 cWLxyJ/okuKfF8FvVTSjb2Adbxbj8MeXeXQ+8OhIr0Zqzw4gM3n+ZohcSZGBEMafuq4Zr
	 hJa/zJupkOeFNrE56GJADaQ7lKWKqQxfED9vo2iCezawMPtqd0S7O52AI2HuFuX9NOkTa
	 apGrW0FvGK6w1rWVuHbVarjpxYaLhOClWWRd3x0nQql5fh9I1djWFeU1BuE+skoFjiyHo
	 6fZ/WKnwAViOKmhAVjtHy6fehsj6US4fkOkzjN9fFYLmYbhAH3M1hbvtbMrq4y89ZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
	b=hUSpRrozUzfkeu7Q9LQm+CJHkTFPiyyEi8Xq/rqJHH4PybXZAr8yakjkPqgAh733ammo
	 9YZGAL79OyeNzoQbFo1MsgCCcltXvLh/shNYf5w3x9VmCPcsFWIcQn+zhLiqobLUhY9l8
	 Ee4Rfxn1wxTGzrkIl3YW/Pm8VCZCeBo2T8RyzGMQDVX+1EpFeIv/VFfVa/kr09GlFF7Dt
	 ovCQW2kYzOSKb/G5pHYoIh3H4iWqwzXvLglbvyn16O3Vz0x9T3Za9/+vjZ9C01TtjYqaq
	 EMXr73YGazFBToezVOUFi2gD4SawVVeAooEaUcBWDQKkIgzibLaZQ1vnvspITZogKSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZrBsbSjN;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0569F606AAE6
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0569F606AAE6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=ZrBsbSjN
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so5112345e9.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797596749; x=1798201549; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=ZrBsbSjNOxUyVN5SvhNA/aJKGqZS/w4yApL7Hc/3kApN71mb60sh6Eo5h9Vqns4mL9
         R2QnRDADCzCFaJ+U2M0Gxzexio4oJOymxOxgMKVnY/X8M/OG3JGxX5cAyAqXZ4KZuMZB
         FbFtWJ6oO5jKE6bd/x0uCh4XFvoqcynfapZ/T42bKCcRqM+DWgcGgCCkit5bZHyo6r+4
         yEspGszZalZiEUc71bRLAURw7GnO2GRNfkDY2czNxT2kzV3FBWxwtKDiBBVBHgtMeghp
         plqKs70ZNtSmUWj0QwMAAVwPJmqinRbhYpLtf8LkhZRqcRlIHnl6KG/3yktjcQQ8JZTp
         HV1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596749; x=1798201549;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5kTTIay5EPSRC+irFazsIZfDXCweEO3Hj1y6qMzA9Sg=;
        b=2NQmUM5XKt8JM+NPrRgR5+KZ6/KxA3D7eg8oaYwiVnwKZodfmAUJzR6s9TXeSv8bIW
         z/SbWXO4eUcWPjhrEm+di0pEUbZtCUjl5nLW52QO0QD7F/O56Fpit7pBKG8zd+DOvr+U
         OQo2gU48omPMebD8TRcjDkEvy7GC4R2ud1lFUyuldnDjThYS/g6PnuJ6sBBpiyCnLa1L
         bc6qCHIruHElgsiMhDXhogdK3Ai1l9ktMsWmVmpbVXNkQ9TktKA1JFMnQlto1YS+WS26
         jPZaFLFkQ5Eky/sJ2amwBJa3AGX0DnuRRUrBjj0zOcc4jIZYX+qaMisKyblstifeT3f0
         qrfA==
X-Forwarded-Encrypted: i=1; AL+hErEY3lFpWC0vCBxmpm2IGWVk4L056DMQGF0tp+DB2kAEO5NNWQX9aR31vpujN0dhyAxM1tJcIUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3AA4VMCRnRv7sKoWA20XDgDOYWNcTCVvlI5+aoLk/Od0i6E0a
	XntUPyBcIcnPplktqadQFBPwyE8iDE2jmMoqc3EuXM1SudXm0UOanDAQOP/98Tu8mVQ=
X-Gm-Gg: AZFdTZeBfhgiJeVbKubfDCfr4fwTaKcnV5JLKZOb+LfXa44/t+BhddAEXU3iybILBa5
	M+/LJq0OLl1WrxeJ+M8bm2mc0pydWtyf6IgAY7vqWT+vWZtBcyCxm0sPzU7C8JTuLvexGUm9R5I
	2h6ybJJ8sTbDf90LNuD4CYD/ZOTFHX/2VTp2HRacIBTMb6dNQ+0PsJdwatVkefJ2ERXDIg3e16R
	QnBA16YCkr0RoNJwofFTAnl8xs+fqx/Gf20RaWjYmFOblHqodlojWSC5BLcjvreB/yLIz99yfKR
	/h1GXxZMfBBqyTEjbXlMbKqAPMvosOJlVNw23tmTeNfYcgjQ1Dtcfa13UHY7hJPEPqJT0pNgBiv
	z/r/QFVu9M4x9Wm9KyzF7gBg33PfukyroCKHy5kVsQ0RNFFYP++kjKa0yy7ps27KVIAzfpVs9JK
	6oAN1Z8iPJgcJlySXtm8vcVzU+6ch69Ourv/L5zBbd/RCG5Zo+TLAMJrj/MjzG3sOD0Czqw4igA
	2O2UpmyL74l+4AbEpD8m2adl7brITmICJpAEOGJwv/pX/ed9q4IA+cyvZ8XQQVoo8KlWul1Wlsi
	i3LB5aQGOI76eB6uZarMBYdaF9Ap9oCc28Al7DCFJqdNAfDIrH5f6dZ8MeoXVCCnNH0QdEfJB8T
	66tlg62NZvmZb6I8Ugzrr9zhEXrxYfCHEbvnNSQA0i9EhGXd3VvQ=
X-Received: by 2002:a05:600c:6215:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bd9e11ba15mr82139415e9.12.1797596749461;
        Fri, 18 Dec 2026 04:25:49 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm390950125e9.15.2026.12.18.04.25.48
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
Subject: [PATCH v5 22/51] ceph: use the target inode of a LOOKUPINO only if it succeeded
Date: Fri, 18 Dec 2026 13:24:56 +0100
Message-ID: <20261218122526.3429257-23-max.kellermann@ionos.com>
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

__lookup_inode() and __snapfh_to_dentry() take req->r_target_inode
even if ceph_mdsc_do_request() failed.  If the wait was aborted, e.g.
because the task was killed, handle_reply() may still be running and
release the target inode on an error, or the inode may still be I_NEW
and unfilled.

Use the target inode only if the request succeeded.

Fixes: bca9fc14c70f ("ceph: when filling trace, call ceph_get_inode outside of mutexes")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/export.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ceph/export.c b/fs/ceph/export.c
index 1466c46f0691..7e32e35092e9 100644
--- a/fs/ceph/export.c
+++ b/fs/ceph/export.c
@@ -159,7 +159,8 @@ static struct inode *__lookup_inode(struct super_block *sb, u64 ino)
 		req->r_ino1 = vino;
 		req->r_num_caps = 1;
 		err = ceph_mdsc_do_request(mdsc, NULL, req);
-		inode = req->r_target_inode;
+		/* handle_reply() may still run after an aborted wait */
+		inode = err ? NULL : req->r_target_inode;
 		if (inode)
 			ihold(inode);
 		ceph_mdsc_put_request(req);
@@ -268,7 +269,8 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 	req->r_ino1 = vino;
 	req->r_num_caps = 1;
 	err = ceph_mdsc_do_request(mdsc, NULL, req);
-	inode = req->r_target_inode;
+	/* handle_reply() may still run after an aborted wait */
+	inode = err ? NULL : req->r_target_inode;
 	if (inode) {
 		if (vino.snap == CEPH_SNAPDIR) {
 			if (inode->i_nlink == 0)
@@ -281,7 +283,7 @@ static struct dentry *__snapfh_to_dentry(struct super_block *sb,
 			inode = ERR_PTR(-EOPNOTSUPP);
 		}
 	} else {
-		inode = ERR_PTR(-ESTALE);
+		inode = ERR_PTR(err ?: -ESTALE);
 	}
 	ceph_mdsc_put_request(req);
 
-- 
2.53.0

