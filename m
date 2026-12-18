Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628494;
	b=KxIQKhFWUZglV3vIamijrfbiJWqll2DpoQZYEgik3OvL6fKegoAuvP+auk472uttf7Y+
	 bhhWOM2Hqbi6aSC5BD22WcCfDkPXYESjo6vGMazO8Vbd0gVh36zaaNtdWD2qASf0Giezk
	 5KdIBhLfkK0v7PuM0FzpXW714Ea9dhs1zf04XsKWWP6mvSDHQfVKBP83CJVF5UOM+iOZb
	 fe7A6veow68j6U/7zwaQvy86F3ZU9lxjGNsEHNI64oMhVIH9RbArnNPg39sdmFOc/7lLF
	 eUESY2j6VlnhSJGzISlsy4bSKdsnQb3u2HVpknDdT+Kh/g7hCMCelwiSQlW3YKkV4bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
	b=BI5xqCiBh57USjL4M8kOIa3EAwTlw2Y4JrC8an1qt0uU16EClJsiM0I3EEMbCCi4ZKWK
	 rFpsyEsVp50Gk3n7KTjGOeTKW3YkXTfcbuhcYkcq1QX2B5XJK8C1s/kSwix0b/dWbLVz6
	 NiWv+zcL3PGMJbiRFqY/+MWmm+du7jj42BGBGSFxKQ9OANOnlzdcTzrh5rpiiqO+Xs+gw
	 u5qSnmH45W2f+Q4LGtk0HBIzSj4JNvOlzulMtnp4WjkaO1VXitofl9reWXFUga5a0nxk8
	 4BMdWm56rHQ2JC85IGvddERzTwEZUUDhTA/q1t1ZkAd46lt+QbcqsHLmAJthRGaizBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awtPLG48;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E16606A689
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:14:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E16606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=awtPLG48
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so21061185e9.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797628492; x=1798233292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
        b=awtPLG48L6KeXH7JiAAQ+soZHz6kECyg7UDASxFJGES2gnTfyPSQivax7j1EJepTHR
         2oxT7BcRfiNt9n9yARtfWicW2xZZEoNvc7k2vDTydUbLr8XKSUaRD4aF6MdCaSx8pvcU
         BmKKEMitZdBkIBd4NbfR0QtneZnmRmqP4APonwTNzGySnDBlyOqyCs3POAQ7rMBfAEZv
         tN5wxYJCDFckUTHCY54Muc0tSIrGirnQFwVIe/Y1nmXPGJn7kkjuzVTbDPELf5fsYbpD
         5o4N2AIjVnVuTzB6mp7fd5j3bidpXp+LtgRL3cTR5O1FRiqvFxrm6UgGsGePnHynTxts
         PDgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628492; x=1798233292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0AW015VPgNaA4NsHVeaCCcWTxehdFcTK3sQIdiXlafc=;
        b=cIx5BxXfRpRJThQIHcN140zqgtwRyFCoY0xZzNUH3nu+RVbdERDTF+S+YWQaLwm8fX
         vU1CjyHw6tB55I/JMP2ivax1AaFbFYW0uD/lHEORTxLBJK0qw/lsMMTyxwI/KG0LW+oq
         D1BvWGWnY5OahCBx79syWOthlkdjyTj97xYipdW/jQHlmggF2+y6IdA4uI8brFNtU3ha
         9vpOnPmfmytbSsTnSExB34PrC5QxxY/1pUBmHLKgYiP1F9LromDA+LSnpEY9fRGOSa0w
         3W+hZJYD9mztJHgD0bHMFiyiQTjDpLB/mdWxFqWzRppu2GJev+byfs5VVtt+N0uRs7wi
         nq3A==
X-Forwarded-Encrypted: i=1; AL+hErGs/wGVtAitw+TbzYzzCivEznbn9DWzwdxC1lk5yV+CDbz0frCBcf0ZRZEDEwPbfAjIsKFSsgM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBKSdsNSyUxk8jsjLzMT1yeoLGIWV9BgIgzcwKT7TohWIH583b
	/v8dIKvB1q7ouf+Fp3nU38LUrmGDo8yhzMWhdZMYHO1QD/2vbYnhPRY=
X-Gm-Gg: AZFdTZeQ1MNyuRQ33YvdgEvVwU5RErzP1us2WZRqYSrUZ4Clj304rxLKt6hTlETd+TO
	8gZwRMEK5q+I78Ip1rq/tFwLRpvXdQPqkCkBremQ1x7bHGRTATuQeu6LCkGecO5xzeTwQhod8pK
	c0uA/SzLCOC1yRjfIUgrfWu0yNqSpQ+KG+pjPZROC+CzPMlPXD1i4X/C90XxHdQGHjWp/20lJYf
	vZnpcF0hv4ZQ0Lchq5ftrBIZstX9xZrYQCQjqhm8/EpVeUBFqFKSzRVYdP+8jYurY2dJXV/5PaS
	qd/8OMonlwyFevIoFZYhotQmqelu966gM4Z36i5FHVHVsRHiOIGbcS7pLaZcA38/lzjM3f7wVQH
	XGNeJq5iZGjZEab44PN347aM9aw5inHfMHcQA4c3+Si8rULB+ng068bw1UN9dRgznA6BI3iQyRB
	0LqVPSkfNqjw8GD9r/xPQ9+b1g7PzR4Kuvln/Pqh2wPnOmnfxAb5kjkxbu2IZ5U8JzlTq6RxQGC
	BDOQTSLbXmBXvFgIPVMNEmF5dLEUdbTxQY93TNuT0bngzo+K0JOH8K5UtqbQHwUX8TuN29DjCp4
	rja4bKGr1qlEMLtgiNuHjE1On4s4Hty8HzjOjcgAsZ5JSSwPpI6Kh9+OWw==
X-Received: by 2002:a05:600c:871a:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bd9e0a5ed6mr123663785e9.9.1797628492016;
        Fri, 18 Dec 2026 13:14:52 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm13550916f8f.55.2026.12.18.13.14.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:14:51 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	Eric Dumazet <edumazet@google.com>,
	Christian Brauner <brauner@kernel.org>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	linux-kernel@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 nf 3/5] netfilter: nfnetlink_log: pin file with get_file_active before reading f_cred
Date: Fri, 18 Dec 2026 21:14:39 +0000
Message-ID: <20261218211441.2833814-4-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218211441.2833814-1-tristmd@gmail.com>
References: <20261218211441.2833814-1-tristmd@gmail.com>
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

From: Tristan Madani <tristan@talencesecurity.com>

__build_packet_message() reads sk->sk_socket->file->f_cred without
holding a reference to the file. Since the file slab uses
SLAB_TYPESAFE_BY_RCU, a concurrent close() may free and recycle the
file object, causing stale credential data to be read through f_cred.

Pin the file with get_file_active() before accessing its credentials
and release with fput() afterwards.

Found by manual code inspection; not triggered at runtime.

Fixes: b297aaefc648b ("netfilter: nfnetlink_log: no longer acquire sk_callback_lock")
Cc: stable@vger.kernel.org
Acked-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
---
 net/netfilter/nfnetlink_log.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/net/netfilter/nfnetlink_log.c b/net/netfilter/nfnetlink_log.c
index d923f2cb13980..d4fe9a12088f4 100644
--- a/net/netfilter/nfnetlink_log.c
+++ b/net/netfilter/nfnetlink_log.c
@@ -28,6 +28,7 @@
 #include <linux/spinlock.h>
 #include <linux/sysctl.h>
 #include <linux/proc_fs.h>
+#include <linux/fs.h>
 #include <linux/security.h>
 #include <linux/list.h>
 #include <linux/slab.h>
@@ -632,25 +633,23 @@ __build_packet_message(struct nfnl_log_net *log,
 	/* UID */
 	sk = skb->sk;
 	if (sk && sk_fullsock(sk)) {
-		const struct socket *sock;
-		const struct file *file;
-
-		/* The sk pointer remains valid as long as the skb is.
-		 * The sk_socket and file pointer may become NULL
-		 * if the socket is closed.
-		 * Both structures (including file->cred) are RCU freed
-		 * which means they can be accessed within a RCU read section.
-		 */
+		struct socket *sock;
+		struct file *file;
+
 		sock = READ_ONCE(sk->sk_socket);
-		file = sock ? READ_ONCE(sock->file) : NULL;
-		if (file) {
-			const struct cred *cred = file->f_cred;
-			struct user_namespace *user_ns = inst->peer_user_ns;
-			__be32 uid = htonl(from_kuid_munged(user_ns, cred->fsuid));
-			__be32 gid = htonl(from_kgid_munged(user_ns, cred->fsgid));
-			if (nla_put_be32(inst->skb, NFULA_UID, uid) ||
-			    nla_put_be32(inst->skb, NFULA_GID, gid))
-				goto nla_put_failure;
+		if (sock) {
+			file = get_file_active(&sock->file);
+			if (file) {
+				const struct cred *cred = file->f_cred;
+				struct user_namespace *user_ns = inst->peer_user_ns;
+				__be32 uid = htonl(from_kuid_munged(user_ns, cred->fsuid));
+				__be32 gid = htonl(from_kgid_munged(user_ns, cred->fsgid));
+
+				fput(file);
+				if (nla_put_be32(inst->skb, NFULA_UID, uid) ||
+				    nla_put_be32(inst->skb, NFULA_GID, gid))
+					goto nla_put_failure;
+			}
 		}
 	}
 
-- 
2.47.3

