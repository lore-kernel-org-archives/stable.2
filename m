Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798136529;
	b=gMurhzFDHa/1eNmnaVK32qXKZ+SrfOs3vd1lDYvr5QsKqr+Swq1JmQFolgMbRxSwKvxw
	 jWvZKKotheBEuYQ7pufnjo0JSxsjTb3ZQFJ0yJ41hwE0ttxHTkZGzrqDcb1Fd4W0bqD1U
	 29HEBoYJef69wvzpMiD3yXIZ95NKqWw+8Pg7V/bN8nSotQ+wTYwcuSlFqihnK9mWhjxmj
	 cloUn+Wzkd4V5fq+EfdKfqugRJ2+BQbKjy3ViZodhj2TbV+tL3ldkoa/oWSndLRKo8WXz
	 ELsEQg8/18Iki8YHP71vzjOjGspzC3A8BRxEppqfhxD2Xpza5kgFnOxxjrlIOnrraEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798136529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
	b=aFgeVlxoNUGOuiBOg8gVOIqpkf5HJIYpeCuReWyNuWN9GBl0qotd1zFKOI4bY2QpP6ue
	 wqS5Q6tYDe3icSDMkhBz+DqPNUFI9WjOWSyrNg1EdhHv7kvSxux0+DcCeVb8zOPK5XL9w
	 nrZcjaS4S2A+nXk39ZBAyF2+eAldbcirf+v9ZWyTWDLgYZvd5yxbIlbKa2r5agMXmK2Ns
	 X4VkbYzmFg6gTyBFkwXjTnSwvPC0Slj4uQRXEhXJsOqeqtQdFS5Q6EHx0aCD8k74ziTnU
	 aesoB0DUwnSU2XK+YDdnZ8PUyK5GmZVEun7R6D6Hs/pl+Nuqpzz7QkoG/L7H4YwIC2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p+RLA3lh;
	arc=none smtp.remote-ip=209.85.160.42
Received: from mail-oa1-f42.google.com (mail-oa1-f42.google.com [209.85.160.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6E9606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:22:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=p+RLA3lh
Received: by mail-oa1-f42.google.com with SMTP id 586e51a60fabf-48ed0b68895so1918959fac.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 10:22:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798136527; x=1798741327; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
        b=p+RLA3lhN+4IYMYF/HKc2o4T0gaoV4/0Ipi9y7IjHKqkWp5eFCyTt/k751Oghs58x+
         n1oKb9tNqIoAHt1iz5Ip33jMhNoJJ1P6sYi2bKV10zmU5ndTMUApUSWssrz8EbGSjHHq
         uArFsG1NykxEw1DHnf1j0WyUSqgCe2BpWhlDT+vd1Y/fSviVC6Hns/UdhT9BS+MJAZiP
         10IpzJGoiHDIYf/6mhgATK0GGajbixUwQh6sBJQes5ycqZj9MwB5cPxx1yw9nkKPtKBB
         7y3KDy8ghUQ5zBYmHWx8LalAZCfnHXh1SPGqesyiU9Og9MFRgTKL9pwRbou89QD30o9j
         Ma6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798136527; x=1798741327;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M4oMmNbBDIqWDtDGtvQKAkoqSmcLTFTKef53Z4XX4qo=;
        b=dMjNULYZL3fi5QPBDFLFvVKoFWIM7znV5nWYvdrXiQlJzwxuT0nrlg5zvTyVVtlCj8
         /Pshbbyh7N6/bB18aFdh4bZnpm0FXIVty+K883RGA7vU2JjMlTHLqVP3NL3aDJQwuP5e
         MwsjFpFcISgoikT/MJJ5nRkEwzfnVRPebewM0xrNtqG+ielqpQ/VOuNjXf8s+dEOZx7W
         pMGrzyCFnHvta4xcHbNQyR+y2hEhUiM4mweGf57YQXwtL1MWy6Qkw4qByPsJF5BXNgE2
         qVfM+6uOsWChj/djjmDagYRyT9qDHYyXgimDk+JWzbRkpaLflVdO/JpgmxpKR20/l8HB
         mwGQ==
X-Forwarded-Encrypted: i=1; AL+hErGtvTrBr7NrQpYvqkbc7LhvaZ43WlqrIjU+DPZrQW3qlT7jEVf4tOci/pP9dEcMqybEDBeUQ5g=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsxuqi2ZEBhGFbgq9VqFDPgM+Qu3NyfyfdL4j7LFly9jqkz7sS
	Eb8o3I+cjE5RRRG0T33EvTX4i+vDhcSn6ls4G36HP7CWWP9g4q5E0AmGqt4jMREYB2rH
X-Gm-Gg: AZFdTZeOGiVUdAT3XFF+KQPeHWDAExJZjVnE4cxfMTCS7+OLADqHqEI5YyEHmHEsZUz
	S5JwfEIa5VgA7LKULLhLdK4HlUZW3VnmKr+oU5VmVipc+u+21aJsdutb+3T7Q4iacdKK25F8HWA
	9EMHzxV1E3E4IKyGkHtHgZjlhBJzD4a0PChWjXn0n0CrU5oOfO5E7OcjXaeQcpLGZ0tP9FqgyDr
	P0TNX+xMpQWezhN8uL0rDVvdAb9wN+T9s7K4NvJSJ2U94+oUhl+PqzD5T8G3f2WWLCRtvBvMF4D
	QYtaTvPnu0OWjdqfPDf6vUUMgC8oh8876E5kmVXECtIRFQd7eF58BwnJtCGU9NWIqLx575St6JZ
	JIVstcgnFwk2S0AoDUD8gPdZSSROq8Th0iSq+Vf2LfVRGJHkfuKybNR8Nofs5dolEBhMnu5Z3Z1
	LshDI7IBz4k876UKVx/qxiAMCONWJXBRkImXdq/cW9qfaO8p++kabxt9WpeyFpAainrXBqplbk0
	QF5CC1h+6vXltsVg5sN6ShDyi/ywPeQOXqHwBlvbQ4Qrx/SMTKon2xfcH0A89z+CJ95Iyhy8krX
	Z8uxHIWMGm/Wh/UdKaMS9pUnxD8Vq9r6TLUmqiLREPpFsfOah0tBOaMOoC0nBD8VEnhBXehHniR
	4xwQPYmK4ISlMcEk=
X-Received: by 2002:a05:6871:c313:b0:483:67d7:e045 with SMTP id 586e51a60fabf-51a7643f032mr9234273fac.17.1798136526675;
        Thu, 24 Dec 2026 10:22:06 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-519b4a6e261sm8843146fac.11.2026.12.24.10.22.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:22:06 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: netdev@vger.kernel.org
Cc: cel@kernel.org,
	kernel-tls-handshake@lists.linux.dev,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH net] net/handshake: keep a copy of the peer name in the request
Date: Thu, 24 Dec 2026 12:21:48 -0600
Message-ID: <20261224182148.3562938-2-security@opensec.in>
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

A handshake request stores only a pointer to the peer name of its
caller. For an NFS mount with xprtsec=tls, SUNRPC owns that name and
frees it when the handshake times out after 10 seconds.

If the agent sends ACCEPT right at the timeout, tls_handshake_accept()
can still be building its reply and read the name after it was freed.

Keep a copy of the name in the request, and free it in a new hp_destroy
callback. handshake_req_submit() has early error paths that free the
request directly, so call hp_destroy there as well.

Reproducing this required a modified kernel. With a 2 second msleep()
before the name is copied into the reply, and an agent that waits 9.3
seconds before it sends ACCEPT, KASAN reports:

  BUG: KASAN: slab-use-after-free in strlen+0x85/0xa0
  Read of size 1
   strlen
   tls_handshake_accept
   handshake_nl_accept_doit

It was not triggered on an unmodified kernel.

With this patch and the same delay, KASAN reports nothing and the agent
gets the correct name. The handshake KUnit tests pass, and a normal
mount with xprtsec=tls and tlshd works.

Fixes: 26fb5480a27d ("net/handshake: Enable the SNI extension to work properly")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 net/handshake/request.c | 18 +++++++++++-------
 net/handshake/tlshd.c   | 42 +++++++++++++++++++++++++++++++++--------
 2 files changed, 45 insertions(+), 15 deletions(-)

diff --git a/net/handshake/request.c b/net/handshake/request.c
index ff739ee81cb8..ce487fde9c4d 100644
--- a/net/handshake/request.c
+++ b/net/handshake/request.c
@@ -255,16 +255,14 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 	struct net *net;
 	int ret;
 
-	if (!sock || !req || !sock->file) {
-		kfree(req);
+	if (!req)
 		return -EINVAL;
-	}
+	if (!sock || !sock->file)
+		goto out_free;
 
 	req->hr_sk = sock->sk;
-	if (!req->hr_sk) {
-		kfree(req);
-		return -EINVAL;
-	}
+	if (!req->hr_sk)
+		goto out_free;
 
 	/*
 	 * Pin sock->file for the lifetime of the request so the
@@ -318,6 +316,12 @@ int handshake_req_submit(struct socket *sock, struct handshake_req *req,
 		handshake_req_destroy(req);
 	}
 	return ret;
+
+out_free:
+	if (req->hr_proto->hp_destroy)
+		req->hr_proto->hp_destroy(req);
+	kfree(req);
+	return -EINVAL;
 }
 EXPORT_SYMBOL(handshake_req_submit);
 
diff --git a/net/handshake/tlshd.c b/net/handshake/tlshd.c
index 7567150c2a4f..e19ebb5d86d0 100644
--- a/net/handshake/tlshd.c
+++ b/net/handshake/tlshd.c
@@ -32,7 +32,7 @@ struct tls_handshake_req {
 	int			th_type;
 	unsigned int		th_timeout_ms;
 	int			th_auth_mode;
-	const char		*th_peername;
+	char			*th_peername;
 	key_serial_t		th_keyring;
 	key_serial_t		th_certificate;
 	key_serial_t		th_privkey;
@@ -43,14 +43,22 @@ struct tls_handshake_req {
 
 static struct tls_handshake_req *
 tls_handshake_req_init(struct handshake_req *req,
-		       const struct tls_handshake_args *args)
+		       const struct tls_handshake_args *args, gfp_t flags)
 {
 	struct tls_handshake_req *treq = handshake_req_private(req);
 
+	/* The consumer may free its copy while the agent still uses ours. */
+	if (args->ta_peername) {
+		treq->th_peername = kstrdup(args->ta_peername, flags);
+		if (!treq->th_peername) {
+			kfree(req);
+			return NULL;
+		}
+	}
+
 	treq->th_timeout_ms = args->ta_timeout_ms;
 	treq->th_consumer_done = args->ta_done;
 	treq->th_consumer_data = args->ta_data;
-	treq->th_peername = args->ta_peername;
 	treq->th_keyring = args->ta_keyring;
 	treq->th_num_peerids = 0;
 	treq->th_certificate = TLS_NO_CERT;
@@ -264,6 +272,13 @@ static int tls_handshake_accept(struct handshake_req *req,
 	return ret;
 }
 
+static void tls_handshake_destroy(struct handshake_req *req)
+{
+	struct tls_handshake_req *treq = handshake_req_private(req);
+
+	kfree(treq->th_peername);
+}
+
 static const struct handshake_proto tls_handshake_proto = {
 	.hp_handler_class	= HANDSHAKE_HANDLER_CLASS_TLSHD,
 	.hp_privsize		= sizeof(struct tls_handshake_req),
@@ -271,6 +286,7 @@ static const struct handshake_proto tls_handshake_proto = {
 
 	.hp_accept		= tls_handshake_accept,
 	.hp_done		= tls_handshake_done,
+	.hp_destroy		= tls_handshake_destroy,
 };
 
 /**
@@ -291,7 +307,9 @@ int tls_client_hello_anon(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_UNAUTH;
 
@@ -317,7 +335,9 @@ int tls_client_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_X509;
 	treq->th_certificate = args->ta_my_cert;
@@ -351,7 +371,9 @@ int tls_client_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_CLIENTHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_PSK;
 	treq->th_num_peerids = args->ta_num_peerids;
@@ -380,7 +402,9 @@ int tls_server_hello_x509(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_SERVERHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_X509;
 	treq->th_certificate = args->ta_my_cert;
@@ -408,7 +432,9 @@ int tls_server_hello_psk(const struct tls_handshake_args *args, gfp_t flags)
 	req = handshake_req_alloc(&tls_handshake_proto, flags);
 	if (!req)
 		return -ENOMEM;
-	treq = tls_handshake_req_init(req, args);
+	treq = tls_handshake_req_init(req, args, flags);
+	if (!treq)
+		return -ENOMEM;
 	treq->th_type = HANDSHAKE_MSG_TYPE_SERVERHELLO;
 	treq->th_auth_mode = HANDSHAKE_AUTH_PSK;
 	treq->th_num_peerids = 1;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.53.0

