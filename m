Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099490;
	b=KUX65GwZRoJ8YT9XUFxcFOcYWyBBy+9aTfw1dQSbxIAOYN7mWrSh2JfgLfaDmlRUUgQA
	 NjYcolHhoEo+SfQz7E5OAjSbwcfw16xqnN4xQeFKafYaG08kJHUkscuU8tbcNcNXwYHNT
	 H0L6rOWMQVPOGgVKZagneCe+HFE2xrN5U1Mz7m3njRxEucdHVX4LTTviNFVu5Gu4LoDbh
	 nZYco3ukcgWW79PVA0ZKKJGcv9SlIfyo7kjddbPqZFfIafGpVmaifZr/Ispk+YUAepVGG
	 6LNxNVPwYg4qiafUhuqInXFXm+G/MmF4ZefbYQGaNWaUSndM4YEM0XTbMXOHgOM2SAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
	b=Wmn8ZLqZYugQKIk/gGjivO6KaWkGXSGrV3rT8PiY0lVj/SuSV8Igl6WFzsHMKM7kAzd6
	 IswAyRxHNnfxbcjv7QZgcVoL8d1h25+uBBAmPGF//k8z3e9m2QVDJddVm1WyOHIgIz2nL
	 T9/M8vSbM90HCN+SxltFaZ+fcSjGP8cFA9eUoZRfU13Sbwz0yXxhQgtad0b4KIzDFhyed
	 qgV6OzY3qh57UDGdBq7t3mEz21SmFgIU76uCZ76SEx8X+C602wVWCCZwYskdHNedzCUYt
	 eD9zULhkRUonxCncFir+F3WcFbpPrzR0aAjjNVuYryVpgrZTCMlyroir9wxwz9a466w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q326cUzk;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD885606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:18:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD885606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q326cUzk
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386bd881d39so4137805eec.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:18:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099489; x=1797704289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=Q326cUzkf+IPfcwFXOZ5/o3KlMCSer6lS6I7XMOLD9p/6Tcsdmlk+2sbOzNNLhNPlP
         5zdC6eSsDN5APCw/dVuyNS5no40LDUv9JDc4ZkhWsoyaQm6HPabSP1DSGBlSSVPny7Gr
         MMks/GtlrzXldCjradfU2Wg2hiqkOh8jU0YxzQlJ4502NGReTOd0+F6pJth5+6+Q3/yE
         hFZDGPuPKFi7gWrVywaIIq0S+/WJYfaZ9BNwMOyJXKFRVOlD04BzttCzg4EkucfG+m/w
         I3ssZIUQRwweWoIS1mgHy/Z2piTNgdMlFlggQKQR7fUWLuyGdouw7C8kXJJQY8OEGg26
         5b2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099489; x=1797704289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9qBXU0C9UIeUoNmIfZVWRVXphOBu6S9upaOsSTbiFPc=;
        b=UnRmi/1kNTlAZpOLUuizXsoyQdNkVzUlVSxIYxRk+moQwL9bZGuYBDucCYmQORDSlb
         QSxkQ0KM/c0xbBs+CVENaW9zG/holMJdfDTTh1RZfakaJRsbzuoVqXxRdyoqkOltE5k/
         3NZyXuSCbs2xMQd4QTF8KWO3Kc0Dz8JGiiXDK/Uc3bjctTmdN2BwZv8SlbM11ddJIxRe
         ESl79Yyw+upZ90F2L0afnVgDlhUCDo065Nic0lZbHJIaGFN6MVKenZHsPPsGkQlOWVcL
         UMktdLVPzBX7EszOORWXdufr+3ssN3ozG9mh86Icf1uP/g42yWzplvUz8CSdjmnfRsUJ
         ocOQ==
X-Gm-Message-State: AB4q+uHDGlppo8OaXvAShMJp7i47uHHwuM6emIX1lbn4BbEcByoXGYPQ
	VjPOgIxIRzASAMr+06NVGFyoMQq6DaMXroY/Hy+QRLH3VCLs+VQ+4p0hBdEQf4hc
X-Gm-Gg: AZFdTZe0MqDZZfgKxvWwK9SOAbkNDCFpR5WXLMqv6maH1QoC0T40s/NVORRG/1GWmKx
	kPMfUOVHbY/lMmyS6H8XN3FQbsFhZcisoqg2lXXv2rzb5HUc5ESzx+clbBayAoso52RSuV1P66u
	v3A2ZXAZa1Fkbb2G3RzKSW5Tbk4jC62Z78nchg8IgDEpucaEgE2HWu7oE09LZhaMmUPsrlzwsvg
	kbi9Uky0zSKsOQaYCcBTFRo3f6qGmQ/XDfM/oxRrIeE7FR/lSAf36F0swnZn+2bDh2gI9hOSELm
	sHb+BpB4Mr8oBpklxBM4CuEfFcYBsQDbcTSYjvEUNc0JZMCCEY6xGC7/4p2DwD61lS2wiBTaasK
	56AP327pVpDo0kkSCC0r4PGHbzH5mWYjZrSwlF2E+xzSgqUAy8xCRk0KKKCyLkVru2BQ6xV8t7N
	dR5bjlp6Kx9CsQRd/TEpXl3CiXnFz2WHcFMOFWHFu8hFZ9cVFAvfWF8lXI1WwX92rjYcdz+AK1T
	+NUtIY24+IkiqOhEIxKeGJ7hk2ZmcSnijeqEs/krNropqKVilSuwxdCTVwPElfwI/d/ZSeOJlZT
	wtupsLFqJR8a1iIbAE87Zuo+9J3FqRkU1wD8f/LbN2CkGj0ThUxyBD//EpVjvU9Cs9W4CqlswYO
	cFN09w5mdlQNlNsA8HYuX/X27kq/GCaTKEmiawkk1ULT3g3xT9S0IGzQ=
X-Received: by 2002:a05:7301:2907:b0:387:48df:e851 with SMTP id 5a478bee46e88-389fc98a552mr1685339eec.36.1797099488939;
        Sat, 12 Dec 2026 10:18:08 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76aad68sm9270028eec.12.2026.12.12.10.18.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:08 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:17:36 +0700
Message-ID: <20261212181736.59174-1-ihopenre@gmail.com>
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

