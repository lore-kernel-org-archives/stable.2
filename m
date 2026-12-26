Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291767;
	b=d8VO7H8Q9Dk6cHo837dmpmBt3yhVlETYxd8ywuaLEb1zkEZVOgoz35bB96x2wPfyZdEF
	 6s3IrQ10hFLEb+C0Q6cQMbbBwbeb1biEnHo++blkzW3xRzF9+xlTLoGZivinkcffDQEFp
	 POx9hrkZ5XfGGNDF3/yRSJGktYF65TZHWDcf2ja2sgVasHSkGsKojTKDY20LIROkrgrDJ
	 Un6wm8B+83l6JWXkkyH9WYKKDV3x6cKJQzl+CZiyR8/OsAyeAR/XVYttF5mQb7gYhlI8u
	 sn1nQR7q21qsR3qk3zgjGUEktYki/ezb+HwL0ynW4CxNqfKjrE1HNOZSKZXhVadbS4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291767;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p20NeCeI8FYnDSw+VQeEh5zQokUorQnnM27cqZvCI1E=;
	b=1Jpldta8wi8grPTXK6xCa3lPl8GhD4Pz1L1SFNO35bk+zpmdks/K8U/3A5lajGLDDd64
	 gylAi6s2xOHdj+gT4iqWfiFWCrfs9NL12cZM0haZ1xQtiurk82nenV85rvATKoRAes1lj
	 3BcFpcPZ012Kgcinkyha3gUoMDY183QYGv1Wybesv3DwfIQHLhtUADdrTyr6Tik8XaaXt
	 4zmw9OhQn2gIGdY8GwTNt/f+7HFP7jpLLjaqJZ2QkLqm95iJN5XyHKhkJsecfFXDBHZ7q
	 rtKvYxCRzk/r0E6dvyfyXu4t0kAzREPuOZa+8bHJJc+jZ8YYhQ8QidyBZUCjVw1y6Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yar76m9A;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BAB606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 13:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8BAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yar76m9A
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b877050391so2075207a91.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 05:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798291766; x=1798896566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p20NeCeI8FYnDSw+VQeEh5zQokUorQnnM27cqZvCI1E=;
        b=yar76m9AHYd6Du5FBDk2UQ7k9kQd0Utb70Vj/mjKjaUCtUX6ezqazY3I2qqP0Dp4/2
         AY3T59szW4pekryDZ2XNE8viyxh/cvgBX2t2imWeAzxXdxwPa5g8K4fQYB+eG0bHcs45
         4mnuGx/vU1RbTDbIY85os2BZYNBO8cF3v+yf8XjcanCXmZXfRckmK6+KCe5/oBk8UIk8
         cfJen2IT0hbmaJ313K7hvG/R8lmy/RCWzvJWR3jYjBjBCEtR2XErfWnROt5B4MGYVWT7
         B908XA6tKaV94BV3Sery1lXXb0dX7AFhYLQYZFqB8SnvEq7viCcubACRetoaPKp/DVRR
         H4rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798291766; x=1798896566;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p20NeCeI8FYnDSw+VQeEh5zQokUorQnnM27cqZvCI1E=;
        b=nKVJDhdPwkm/CnqSGSuuKVll7gOEGRKoxPB3gF26WREJQ1eVYRIV6P3sNL89qsjxdV
         +JYBELFWXmJ/V/fm/E4rYXSskc1+Znn15UmOraNVQ1YLi5/WLZcKhbYmOVuJ03rb6m9N
         Rn/ycA/wOmQNuQ305toem6pSbAeZ/RmOz+rCetCbDC5AEVfKah1niec2DTWwMsEvKWFe
         bojOJ8qPD/01qDoOSu835QGc0b22GjJuGaIYT/BAPZVXI7eJltHT3lb933IYF4zZYufH
         ltQBXmo64qPzNope6XVOPrkhRG0Jrbybok0n5WMr28f7avt+GXLXWuk7/vV8bwkSITkS
         i52Q==
X-Forwarded-Encrypted: i=1; AL+hErF3q8GK3f6w19LO7cAdlY6Tfxuf9ZegM5Yzo0CzEMF35Jt2mQTOHzQ47cCpHgRZ0fo3Z2iurS4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4NbzSK8DbumF5DaZ0+63yZ9JVsqDR3ND77NnrANcPpxQLjbAA
	8ZM/M38rNdeYsi9gfGggR5V9f1dnszhNzf5oZBxx6ZHwOKJDTiWB0NbS
X-Gm-Gg: AZFdTZf/rw89S6/YEIsyxPe61ZoboW3qQ0b6KTzt8j07BgFnwAlg8hEFpZMYsG8IO5H
	7l2dgujqb23yslcIYb8NIyefyYlOE+9uYKEcGX1p8iPm3syi/WXJ8NsMElEcOh/ZUJbdpQy93Cp
	FYcP0IgJjhZAOeXtMU7JTOHPkm7eBuIIOQ7PDm7Vdo2KS3Tt8w7tTzcuA0G0AWyNhV/NonmJpu0
	JNR0bpghfzbfk5cF5CPstFwAIDeyFPXyeXdNjLDRjZDIIv4w46q8SFESYh1P0ckB4ShlsEScvpK
	uPPi1qRE0/81qI84oAp1dBIm3CFdJFGuij7O6w+II6TAPlqy6UCcjtUJtSKF4mPt2TRXY7aLukn
	WYRUvVN6HEt0ZnrvGn4uSb+qWVjnZaWSevgLung+HCrtWWXERkZ5bxx9hXABdZLgGi6MonO/pcr
	xq6Fc6beqG41ZeJjZCD3vFS4NfAKtIdMUHuUrOqTrK55IXnufEHsEvlRYphIyi9m8LwSCN8u6Yh
	8j2sPPShrbc84dZEPBmMovFwpMiPI0xH3ewODQoK0y8T4O3uFNhXAOUFPj2SoOicHqRyiE5qgOZ
	mQ8w8dJnx26uLAQl3dZL96Nq+VBTXdEy2iudpaI67yFvYDQC6gUoIJqYheuEmRK9eAgZWK83+pg
	=
X-Received: by 2002:a17:90b:588b:b0:3bb:97b9:9829 with SMTP id 98e67ed59e1d1-3bbbb482f97mr8084814a91.18.1798291765965;
        Sat, 26 Dec 2026 05:29:25 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm30671223a91.5.2026.12.26.05.29.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 05:29:25 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] SUNRPC: serialize backchannel client creation per connection
Date: Sat, 26 Dec 2026 22:29:17 +0900
Message-ID: <20261226132917.73568-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Different NFSv4.1 clients can share a server transport while their
callback workqueues run independently. Concurrent rpc_create() calls
can both observe an uninitialized xpt_bc_xps and allocate switches for
the same rpc_xprt. Each switch inserts the transport's single
xprt_switch list node into its own list, corrupting the lists and
causing invalid memory accesses during iteration or teardown.

Serialize backchannel rpc_create() calls with a mutex in svc_xprt.
Cover transport lookup and creation as well as switch allocation,
since xpt_bc_xprt is published before xpt_bc_xps is initialized.
The wrapper releases the mutex on both success and failure.

The NFSD caller holds a svc_xprt reference across rpc_create(), keeping
the connection alive while waiting for or holding the mutex. A dedicated
mutex keeps creation independent of xpt_mutex, which serializes sends.

On nfsd-testing 24aebe23e8bed40b365aa68c626c65e1c23e7e55, the
AUTH_SYS UID 1000 CREATE_SESSION reproducer triggered a KASAN
use-after-free read on an x86-64 QEMU kernel. With SUNRPC_DEBUG
disabled, it caused an Oops during switch teardown. With this change,
128 concurrent CREATE_SESSION pairs and 128 BIND_CONN_TO_SESSION
pairs succeeded. Tracing recorded one switch allocation for each of
the 256 newly created backchannel transports. CB_RECALL delivery over a
shared connection was verified, including after destroying a sibling
session. NFSv4.0 and NFSv4.1 mount, write, read, and unmount tests passed,
followed by clean NFSD shutdown. The test kernels used GCC 12.2, Generic
KASAN, and lockdep.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: ad01b2c68d0a ("SUNRPC: Make rpc_clnt store the multipath iterators")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 include/linux/sunrpc/svc_xprt.h |  1 +
 net/sunrpc/clnt.c               | 36 +++++++++++++++++++++++----------
 net/sunrpc/svc_xprt.c           |  1 +
 3 files changed, 27 insertions(+), 11 deletions(-)

diff --git a/include/linux/sunrpc/svc_xprt.h b/include/linux/sunrpc/svc_xprt.h
index c10dea8c4..f08a077a4 100644
--- a/include/linux/sunrpc/svc_xprt.h
+++ b/include/linux/sunrpc/svc_xprt.h
@@ -80,6 +80,7 @@ struct svc_xprt {
 	struct net		*xpt_net;
 	netns_tracker		ns_tracker;
 	const struct cred	*xpt_cred;
+	struct mutex		xpt_bc_mutex;	/* serializes backchannel creation */
 	struct rpc_xprt		*xpt_bc_xprt;	/* NFSv4.1 backchannel */
 	struct rpc_xprt_switch	*xpt_bc_xps;	/* NFSv4.1 backchannel */
 };
diff --git a/net/sunrpc/clnt.c b/net/sunrpc/clnt.c
index 2f076b4bf..c39234907 100644
--- a/net/sunrpc/clnt.c
+++ b/net/sunrpc/clnt.c
@@ -519,17 +519,7 @@ static struct rpc_clnt *rpc_create_xprt(struct rpc_create_args *args,
 	return clnt;
 }
 
-/**
- * rpc_create - create an RPC client and transport with one call
- * @args: rpc_clnt create argument structure
- *
- * Creates and initializes an RPC transport and an RPC client.
- *
- * It can ping the server in order to determine if it is up, and to see if
- * it supports this program and version.  RPC_CLNT_CREATE_NOPING disables
- * this behavior so asynchronous tasks can also use rpc_create.
- */
-struct rpc_clnt *rpc_create(struct rpc_create_args *args)
+static struct rpc_clnt *__rpc_create(struct rpc_create_args *args)
 {
 	struct rpc_xprt *xprt;
 	struct xprt_create xprtargs = {
@@ -626,6 +616,30 @@ struct rpc_clnt *rpc_create(struct rpc_create_args *args)
 	}
 	return clnt;
 }
+
+/**
+ * rpc_create - create an RPC client and transport with one call
+ * @args: rpc_clnt create argument structure
+ *
+ * Creates and initializes an RPC transport and an RPC client.
+ *
+ * It can ping the server in order to determine if it is up, and to see if
+ * it supports this program and version.  RPC_CLNT_CREATE_NOPING disables
+ * this behavior so asynchronous tasks can also use rpc_create.
+ */
+struct rpc_clnt *rpc_create(struct rpc_create_args *args)
+{
+	struct rpc_clnt *clnt;
+
+	if (!args->bc_xprt)
+		return __rpc_create(args);
+
+	/* Initialize the shared backchannel transport and switch together. */
+	mutex_lock(&args->bc_xprt->xpt_bc_mutex);
+	clnt = __rpc_create(args);
+	mutex_unlock(&args->bc_xprt->xpt_bc_mutex);
+	return clnt;
+}
 EXPORT_SYMBOL_GPL(rpc_create);
 
 /*
diff --git a/net/sunrpc/svc_xprt.c b/net/sunrpc/svc_xprt.c
index 4e7e49e03..b4374399a 100644
--- a/net/sunrpc/svc_xprt.c
+++ b/net/sunrpc/svc_xprt.c
@@ -208,6 +208,7 @@ void svc_xprt_init(struct net *net, struct svc_xprt_class *xcl,
 	INIT_LIST_HEAD(&xprt->xpt_deferred);
 	INIT_LIST_HEAD(&xprt->xpt_users);
 	mutex_init(&xprt->xpt_mutex);
+	mutex_init(&xprt->xpt_bc_mutex);
 	spin_lock_init(&xprt->xpt_lock);
 	set_bit(XPT_BUSY, &xprt->xpt_flags);
 	xprt->xpt_net = get_net_track(net, &xprt->ns_tracker, GFP_ATOMIC);

base-commit: 24aebe23e8bed40b365aa68c626c65e1c23e7e55
-- 
2.54.0 (Apple Git-157)

