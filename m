Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099123;
	b=vUXjNhBM7J18qX/TRUxXqZ49Yrl2srDXXPyxz74BYOVn28g1VIgcRUV3qkSbKlAng1Cz
	 GBN0xfGedAo2WztmuUYdUlT2QHyg+2TqrcX9E+DxandbkJJ9H4dzITBBuERp9X3hsXCl8
	 4PHMp49JBWibTntavov8DAhSDf9rhAMeamSMWAkEzQn1Giel8FmL0nFPTnpnGRSjGOLkz
	 GzMJ7b3+4i+HkvMqUm3vNrIwz2VOphHwdKt73E4GdCbhsxDyobc+03Fc7XyItLoZDo0G2
	 ziVsnGJjDu1gacaY3nL5dM4epHffeex1KJ8Io8m3TsIjgeaha+hos77grCxT0yJSG3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
	b=M/cEYBzKqeoe3OsVdaYjGLzIkhwNS1fzMpFw5YbN4bR592bsAWZuNp51+307ea6c4XgN
	 jtZOLOjgZqexAKegl2l/6Kq02z2FblMj0DBa2BoTUYR+PzYFWnXKtouAxRn981UjwaHPk
	 +rWgC9xVI31vHmm56z/BHTy4sbUlOzyWlITWqgdnaqXMenxtpbSBA34zPq0z6aLmcmDIF
	 rsitVyLFIkEINuTpWD318aCdysMzVYU9EsY8FxmYgqK0coAeaziA2vY+fcKhf/RHavWlJ
	 F842uqcGnBUnVhXXp3ziHvmuaQNJ4uQqURZZ2ygG4Vh9VSi4EiJK54Nde1xlG1CADHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxCSd2yR;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01AEE606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:12:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01AEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxCSd2yR
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1272548a91.3
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:12:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099122; x=1797703922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=xxCSd2yRgrnQWrNoS6ANOHN+eTmWKd7Cxeu7qkwFy1TpUo7ojz/TsjLaq4UXnqBuBU
         QlpDzMtWIlQSe73EnyAu6GbGEmfXQM+y/5FY/HK/iBf9IypeMCoevZyC54+q3bTYFnFV
         S2i9c/seMsoEdIy2RXQB8O7uwPu44rghdZq7SXZVNKu7UFWuiAEsUtajFl0Fd8uVZURK
         nB2X98bGo+KpTIA93pnUiXnI+O9JC6Rk75rLeL7QVBSSc3mT9rYuhUl5wj5+JCTJOrsR
         hnXWEJ7pKtrmgFiZXW5yO8hjaZKBBMz43/hQ2ZSvjLdmk5TRAjdfgMnFna/iP52F1KiS
         /xOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099122; x=1797703922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=iTHtNGJsoji5ZUCc+UGFfqD064ueJb5gds+iD4QajQeUSPgw9BJdEe8gn1qVcA5fTn
         uGkBP5erak+bhjvm4Jw3Fcczmjf2U34iXJBXqYVbtj0gJHG66MLQsMSJ230wGRb1qeT8
         qgJyKUu1VxGCBtZsfv9eWGIAcW8HjafWHGFJfujYqQw1/VKPB0lCBVDurs3D38C89uo6
         C0HkwfX2WJaNTU4OC/FtiLlZeZzoDV66uM+XsHq5pk8GXOBiqRvM13V+CwwILz3Bg5le
         U8Q8DNWS1U/NADx+oSbzYcnpfLjb1L4Xxn1zoNh+WPK7OkxaDdRjnRbNT4ZZn5e1vMIv
         rg+g==
X-Gm-Message-State: AB4q+uG796sYdlO++auL6Bt5rVyWu081fFaCyD99i7xeLors45QP3Qz3
	xoUMtk4yjPDmGn8+PJFdr5cAe9MkfknlOCpmJ87P3oKQJZXJjbjK75qsafKxLh+R
X-Gm-Gg: AZFdTZeLVolDGqR0r2MCUOskrmpsRVJrH2qRo+tOKq9KYl1Ks351hbSU55LSwU+XjJ5
	j8p7WmpQeqCFaII06uZx4m133wrgn5OnnoZ6aOv+0yp10fZRp94czAuSg5aLHjUYUcGhdZ5gftN
	2euvPvqbXv/DYMZidH1UYCmMxJnV9AtmZa32HESWvEGY3MK4BqmijAOy6XcbapxkvPq28tIJ55H
	DVBkV3FeCvO5ldl99zZ9jnWMkIPquTXItPV2wI0BQ8qm71ID86QBeP+ouhN/EW9VCC68BcQtvd7
	2tD1poQM3hfWU3TqeUwtFQ1G6EbLL1tcXHVoizRP4rmBg0tp65FcF4JnwXdC0j/O8+nJJZ+Uq/3
	qiNndI5DhmSxx3F/2FhUwfenXcxy08sxINEFzNml1b3/ArjIDA7OqbC+Tugu20WmNlqwFkA1dE8
	TjyyhIyIh+DCqMMwIxBquFhw+tQqdx+L01UgBv0bnXWG3acFgDsU3yZC/+6XTvGmmscC25Yaolx
	7iQfBhsu9f5EkQEYDlY4q+K9Kt56mujIF3pH/5o3VTMRn9iRUEPlwdVbtG6MJU+WAVMhyn+cC+L
	ZChCbYHYZwCq4OPhQHBleGaZDMsExvs5OnkNEZpvn3djh1LVvwABpc0oBjgq1OQVGRtIA56OI6t
	sJRfeCxbzcZ4eN+xyCjLc3GkAm+c/FLPrWzF6U03LRvzmrwqTu8jFYkA=
X-Received: by 2002:a17:90b:558b:b0:3ab:3384:1a44 with SMTP id 98e67ed59e1d1-3b8e9fdd1c6mr1158490a91.12.1797099122280;
        Sat, 12 Dec 2026 10:12:02 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf507f8esm9175834a91.14.2026.12.12.10.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:00 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:07:41 +0700
Message-ID: <20261212180747.46456-1-ihopenre@gmail.com>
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
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.6.y. In 6.6 the disconnect body is open-coded in ksmbd_tree_conn_disconnect(). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    The bug was introduced into 6.6.y by the stable backport of b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency"); the mainline follow-up fix was never picked up. 6.12.y already has the same ordering.
    Build-tested only: make W=1 fs/smb/server/mgmt/tree_connect.o (x86_64 defconfig + SMB_SERVER=m), no warnings. Not runtime tested; no reproducer was run.

 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 8f963602935..e1d53a56325 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -98,8 +98,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -119,9 +121,10 @@ int ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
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

