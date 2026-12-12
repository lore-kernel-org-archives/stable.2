Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099512;
	b=Du6dConmTyhpCNltqhseizqRZO3/3oMC1AtWawN6fumScrWn6KA3E/BnGD0GMzgZIbZP
	 ni+c0+a5SUFOFju7lXXEylsC0/fktQYUPRvAx7nmfYfTLnQCDMhuuHQZ3lGlZbTRG/Gro
	 PMojvl1YtHsHjtE2udgK2TskSzMvO7KXxMiqpiXlgq/zYUK1EGSZaVhHSRCsHlEo9Sxp+
	 uKg1/A2XZzTY7N3U65vrBBlrHNsD04LyRiFRfXAx075mG78XA+4HDaODtkq39iF6fxvBy
	 aeMxmfrT7+Y9gHOED07Z67kl4TZdNO+v0DrMYadFlyVzoiY9rwej9Wbfmyen9skqqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
	b=UWbgLeicxRf1r1t2oW5XMUZ33UQiCe4FZ+96S595hx4FYs1h+2OiEDPUI9sJc7IN/A6S
	 sg+mA3pktC6S2IfVR6707dzb4yuyPt+aR7/rMUg47ypA7lCOTNYTiMufRjmGR6ta018Kr
	 iC/OOEjtKKDFoDG1Pq5Ec7lYHxHx+on+1WjSldZRAN4Lb8VCNlAoKDYqH4qcnJgGdKUZY
	 bg6Z48Yvf3qxeNrICdO31yaMuzxrim5aqmeO2oRk7HdJlm1+LrLrTZZoQVA6hYzKOsUQ8
	 o7ZNCEq5q/Rb8DEts9ypHIInDUzmlX7OndEKeux5Zdnfc5o3tYp/p3LqyWTXnsvErzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XdfTo/rg";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29AD3606A32F
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29AD3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdfTo/rg
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1274750a91.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099511; x=1797704311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=XdfTo/rgMzIcOXqI/v3KG208DOgycnKyfcfIcloB9jhl59QVdiExUmMTHyRg4anogV
         axMxg2XmdCQzbem11daXtO8ouOFwY7WkMMFs7352iXbQyhz7FJBxPjW/BDqZrGvEpch1
         Ek8THUC03afdhRW13cVo/hf5QHgGPfyqjuWf7MFN7mCk5IALs9t98OVxUkSKDOFRmPxV
         5CCLSO1aJS83YqsDStef279YWs9msOe8vvcKh9PNzss9KUyr0c0x8il2QcVMq1hDVnsW
         hNTersNTeX1mOab30k8lgkt2CeuHJYqmz8vQoKgzvxm86P0c0kbV3yIMB8QDowGMX3X4
         xWzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099511; x=1797704311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=lgPmPVvuTdZReAC5xdbUYxWezoDSn5MP6coBbRJpNXdDjPrPfed4nfvlCa9fsnpS3n
         I71o2shsmKrQmVAppI2ridIwpyPS8kJdyZKqK9Fol+hmpXjWT2hdXBRZVCMFVKG+WpU3
         RVLoxMnKquf+FYxaqeT1olBLxJdWkOxAO3vKsSTwWWbWFL9s1TtwepDvUFxL6VhJMcxD
         MSu2QSL3h13UjjoTO2eTLBBMQBMEkWBqHFqlb0xS29p/t/6/kAMJzoeqjtw1vZCme/A2
         P4Dy+8bkRVvLnnGZKb+qwKPFhjqYvlfCQgnrH6cYGVHSoXo6A48VwViYavx2elkiK0kv
         uQAQ==
X-Gm-Message-State: AB4q+uHce4HQIU39/ALnyxT0O4jX+/O2xOLe5/XTCkjM8y7NSjXIn9On
	G27SSLJin+GCrgQfHMIA4X0w9x9yXb5IBc7CYdUjuuMPmhHagUrOfUTowYzCfXf4
X-Gm-Gg: AZFdTZfxOc9ajUtMQAU3WBrdm1w78ISHzUV/SNfEwnqZbglQP+u68jdLNO7QtW3fa37
	f06rbkLhrseuK6qd3u3R4w9iRjH2Pc+6D0PsE7hTyOCTmYv7m7vIO7I/nAmMz6u3m0t+G7G0vjp
	udxtGLvVoZswdLgSEg2HcFZiWqVvde2iz9WWF+qgF47tC5dbIgr1hayPObGlL3LdOjwTXPvgUe2
	aG0bIYYEUdGFx4B90ibYLpoz6WuTxCEV1/3qipjvbNfiR9Y6LTz4zwdtk02thr/LvnqItGQunhP
	8nt5FTJAIaJvSXJ2WKqEKom33/ZKRskZhKGpYtVL8KgPhrLMIjfZopKsQGqgRiuVvfkAQVPvBcb
	C1lalydYNKWYQyr6bm4UnPjU22oQCzoBVA7sXqEAKjixdgCqc81z47CHiTzVoNX+hc8tTkPevNx
	IgySJTL4+9Awpo3DeA2kjiOEozwsX/erUC1a8PL3B6YJWKshXmjVq0IDkYSaKsTHNeJE6Dnqp+k
	4S8Kdifg00yz+lTYvJPFzVnOxK0tTwZiKocrIRLutgkLVHO4iBxZO67Ad8sQHsJs/iOYwcHtqeJ
	AWLH5Q2cyAXxoUqCX4mtdXaHmYHp81hbJ1gpW37+YVQYg1GolVpwqKfIGzheF0+a1tKIv+G2S5o
	URp2h/0BITtqMQe69CHS8eHfZYB4K6U/cgSHIdfApLGruw1lb94gOXBY=
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr1127608a91.37.1797099511465;
        Sat, 12 Dec 2026 10:18:31 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9511156a91.8.2026.12.12.10.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:29 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:18:09 +0700
Message-ID: <20261212181809.59240-1-ihopenre@gmail.com>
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

From: Nicholas Carlini <nicholas@carlini.com>

commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.

__ksmbd_tree_conn_disconnect() drops the share_conf reference before
checking tree_conn->refcount. When someone uses SMB3 multichannel and
binds two connections to one session, a SESSION_LOGOFF on connection A
calls ksmbd_conn_wait_idle(conn) which only drains connection A's
request counter, not connection B's. This means there's a race condition:
requests already dispatched on connection B hold tree_conn references via
work->tcon. The disconnect path frees share_conf while those requests
are still walking work->tcon->share_conf, causing a use-after-free.

This fix combines the share_conf put with the tree_conn free so it
only happens when the last reference is dropped.

Fixes: b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency")
Signed-off-by: Nicholas Carlini <nicholas@carlini.com>
Acked-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.18.y. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    The bug was introduced into 6.18.y by the stable backport of b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency"); the mainline follow-up fix was never picked up. 6.12.y already has the same ordering.
    Build-tested only: make W=1 fs/smb/server/mgmt/tree_connect.o (x86_64 defconfig + SMB_SERVER=m), no warnings. Not runtime tested; no reproducer was run.

 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 6d8f3ebcbc5..c769902ec55 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -103,8 +103,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -114,9 +116,10 @@ static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
 	ret = ksmbd_ipc_tree_disconnect_request(sess->id, tree_conn->id);
 	ksmbd_release_tree_conn_id(sess, tree_conn->id);
-	ksmbd_share_config_put(tree_conn->share_conf);
-	if (atomic_dec_and_test(&tree_conn->refcount))
+	if (atomic_dec_and_test(&tree_conn->refcount)) {
+		ksmbd_share_config_put(tree_conn->share_conf);
 		kfree(tree_conn);
+	}
 	return ret;
 }
 
-- 
2.53.0

