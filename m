Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099136;
	b=DQyFDVlJU0yYiMxa5zriTm/t9c8VdV1oRAFHnXH2PhXuoQj4JcyziQX/sKZIddl3gAao
	 y4IbcPNA8ag4QuHi1UUWzPlptpiQSqTMLTd6A+ImNxqjUE8WfXj/lqPlkO0+NjhuoXebU
	 Unmbm55JaxsRXUFZ1InTHBQYaF90+7TVFCztIrt/aIdxZD6/QZac0TTOBetjX25voJxJQ
	 d47ALEnXliMwjjCSTU4cgd7YqtPepmFNhxwe/GgPvtxTTMQxWv2tT5VZ/dbirY8c+LH51
	 Ww3OGpygwP5FvNnhbLOIubNDHwD0zclCCaoTvJY9zYo5OIzur8v6KjSwUo2gFlwgLPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
	b=ggY/XrybA2pl0O6cqeZacBpRTT3C7bsB3hiW4jy87jPNKAQVrP40rj+A500ohhxFXQYX
	 uIIIFmEi/s/Gfy9aYNcPWXeMirJCNk9C1kZY1qxXpz3xy7uobT0TMc96thzFzu/TSw+Qk
	 S4WeboKaESD37qicwgOVRqBd6mmbEFxMFivllyM6sLFkhucLt+woNpMfB0hmi01Z8BXci
	 7ABIJAMn02l66iuspsxJc1zqLweuoV5Q9wnuqKiGUmljzWzmUup1c4+kYiSIEpUHyWrOe
	 evI6KTknCUC5nIV3fjymMwLlpBCbrascf6HVQncSgUd1p8ce67DMKXeDn0NyoK0OjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnMLhvhZ;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80BB0606A31D
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 18:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80BB0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AnMLhvhZ
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1b61b418e97so2956187c88.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:12:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099135; x=1797703935; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=AnMLhvhZd+yJmQjlnVED9icu5pDapWkj7h0zh+AGD912IjTN9nqyoEYSAI7fJfRN9v
         TfyFVEy82XaJyKTQnBsGrgMpeVmImYoy1J45psq54P7lBgZUVMI+GygxvjEsSRCgEDj1
         LvwnfWlZ3sVoY8yzjj1qZN0hPc/fmhosgOX2Rw3+eYWdaj261kDMPqGrv0DFdMBLYgT/
         pI7j9u8K9CE3VZIjAqhvqneHva7jJEnkEJxW1mnDyf2/QJc63iOBGwiNCZwruao3J7+F
         zK8ojLUdA4tsj3sK0SoYg1RsaR8DQcTZbviJHAprxlB81ln+cN9mNSurD7wCDlRnowTQ
         8VaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099135; x=1797703935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=PfWPkHRk7dsaorgZhIKahsVuDGWo+nHwAVDgzGurMrgWFSw37d2MVfdmNl5wOImYMT
         mNjYcpD4JPqXCxLqkhaPakWu+m5zrICEMSbompwNWqnfjmPMP80hnVcCDNr8pawbLvaI
         6Z3tsarWeOd7L/ir3p5gJ99PT/1tPC1/udC4HsBjNDnMcXAngmqhWnY8jPsyQbHlE5jJ
         dwZVg/V+t+Mvmh++s3zN54NLNEgoo4tZ/GDDEoeXsMe7iRH2uOS/9cDIgMnYHqdTt6RD
         8+OXcAaJfM+9Phgb33iZeUyocPLHpBmV4dSAzdtAFNutiBnA9RdL5gxAlYQqJDab3VcX
         F+cA==
X-Gm-Message-State: AB4q+uFWTmkq6XImGyXyIEgzE/f8tqA1lILudf1uiq2PYFGBJZIC1caf
	UGde/QgFt2mB3rBL+uoq4HeBdfIN1XQvgEavASym51Z1vcBO2r3JvxesBmjv0duR
X-Gm-Gg: AZFdTZeDHXpzsHzLmZvZk9x42QTTT8Toofn0aWlwpJYZm52BWaOPbFV6Xdk0EurBM4g
	g3/GfXTIrOtsIRV22dCfMqJCXyGnr53FwPO81mgQAFpE1ceFVUqfUyCQp3yrMRUj+51UIR7M5U3
	Vu0NL8Y2U/0bxcYCGWYz4sn6DemN2czsLgx3JncUYVG5nV/MY+7MyGFivF8rqoALidNFmD+lgBU
	b6lQNTI/Yaw8MzGVf4iaCSruDY1Cbiu56K8OfiDWsVVgjZbx4e5EH/FmkGnspZ0fnmWO2nG/XZs
	nDubjZEWBvZ1Ex6AUybsKNKNLwsM1UEY8x8r85KjBMKpYqtraNCWURlDsokIDHtoml7qou7c/ff
	+iVPf/5FBTFBYbacTDHIULnLNUaWNilse4mvB8GSws+ZfPtOtHaxukiBcpqHh6mN/1Vin7+zAUU
	xt7C/WxEEM/U1J5DsH1q/tfAjl2Y23jUaPBZcCdneQZjm03y7pxoktvrb9ZcuTxbgkWfKWd61X2
	gUWXPDJTdH/VWzkGIv5Ws3ijIyOKMA4EXZGTWRs5gcd94OqQT/BIp91yQ7Lf1QhfmN6uCwrI00P
	RQpww0kJZc1sMjzs/B1zI5iMNgkfE4bZo5SB4iQ6oXp/oDrBGxdVuJ66IeVjoXbtjDJWAVqNggA
	6rjywJqf35PGEZL+3aXkd1/qRPNZxNbrcDZq9MSi6B0iQhRSyhsrpmP4=
X-Received: by 2002:a05:693c:3116:b0:386:e9bb:d9d3 with SMTP id 5a478bee46e88-389fc9623f8mr1740147eec.28.1797099135543;
        Sat, 12 Dec 2026 10:12:15 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76ad6d9sm14333982eec.15.2026.12.12.10.12.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:12:15 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:12:02 +0700
Message-ID: <20261212181202.47467-1-ihopenre@gmail.com>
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

