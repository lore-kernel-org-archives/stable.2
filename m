Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712782;
	b=Rn+SOPYd4jRXjhNh4+YqwAH7lP+ElKTXiZ8EgV1Mf8AHKVpD6VydmqGvOl212mE5n7DO
	 TgAb+uyMzp4kajYHOa5IDwVc8POw/wwddkJ1dn6K/BGxTDfmEOSA/FJgjRNfL2Ft2Gr9O
	 jdPIOJAuiW1MQ8xsnuF/SuhFO5X/seVnZylTk1c57RajBPKD4+kHuzB/CP2Qfkp/EZbtU
	 jUELmnTFXvzeop82A3W7XS6yh7SnkvQp7bALQ4ZJvMhiY6FjxYDRktwZjWGsvF3UOGZvP
	 yHhmr+ojH2qz0qWgNyzKLqEu3+4IUt1IAMEPY5jP244y873i3b9T3WuP1N3a/BYIyag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=udV5jMn3pDFERgylZz0xYe2D+cU9t3SH9+NdRIVwILc=;
	b=asvAMnxJ+T4n0syFzUwagsCdA2Xu5HKMNidOMh3tYmUOTkVF9HUWNvGBEJeNqLmvzOfi
	 /BY1GY3HTCQ2aUgSuw7apKbBK53aAudyvYy1tEx9xd3kROyBYcItOdPj+FuCKIDJOlpPC
	 gDkfkwqDSy3aTUd5PpppLPzhJbC1ZUg3RvoQ3WZ/lXwCwfCeDo8Fq/MfYiBh9YHEAQaU6
	 n+G1itecq2dpZG81CRywgCZwvlKWUM3nJU5ZTYxy9RcjHUfDpTbhJmzusAFNlixVfTUKz
	 40tN4vJ6lNGUCY5ENoPiz2NXQc5bUb4UW5f78PNfAZyDqkqeqnKuRjpSi01koy8r4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXHRaonb;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BF76606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 06:53:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BF76606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXHRaonb
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-385c497bf94so4157014eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 22:53:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796712781; x=1797317581; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=udV5jMn3pDFERgylZz0xYe2D+cU9t3SH9+NdRIVwILc=;
        b=IXHRaonbJlXH0gsRqGf8wHd6I/iGMfUZtcp4bT5s1Zv/CsqwtTKzUmp/ymvIfBGGHO
         m2i5rZ3OshmbeRS5UE96cP87apwlRCLt76X4LydC1vQxT6UnWhIR7VBypnPUfil12qmb
         GSByDLl6f80IOBJuP/y74YIC2xnqA2eH5yMsvgJVuHzpGXjWot41WR2zLkFlyh1WJel8
         /N0ll7p4B2V9zHpZyWY83L6GTl6lXwK7BT9HT1YehJngp5CIV+EUhak2NQKBQV0ou1nq
         lp0oqAdnYIWE+R7mQjHWxOOkRFO4KH8EW5aZJ7rHrFzFG5tbCw2mYi8X6i5YzsIwrk9d
         /Ygg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796712781; x=1797317581;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=udV5jMn3pDFERgylZz0xYe2D+cU9t3SH9+NdRIVwILc=;
        b=l9kRKRLlezMGIkiA6W6W3SI9F1GPy9eqwzwop/UaqA/d9o71o85S0KQ/XJAhKFqD9B
         vIMANtWVaWbz5heXjqWDuTw73AOMr5lkl8MxD4lKYvfJh+sTFVMEFfMNnxHX3qLxz9Xl
         72op9L2C5lKhfC1Kn7JiufKkf/nKqz6hv4C/m1J9QBEfrw0stpECSdf6eJDOMg59oJVG
         glQJaMiwH63/yV3+oKCNN7GqGAscHpnpFpQx0EPOYKzHACN/tXGgcUhOjrLwmjVj5wD2
         HyD75WUq/9wkNV27q4lvERvIePPqDCcAVxkOrPmnrIGWbIiIDGEVnYw5bZScWhjQ4w2I
         fBcA==
X-Forwarded-Encrypted: i=1; AL+hErEqlJuAv1x+wYkVGMedoQ/IOUXTbn6MPS3QcNKF/eQ63Urm5LQ9MxqViDqWCYI5nYNpykxf5jw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNYr/mRXOWT3LbUnpYA8blnyMf8sSo5U57mUSHRnEe8tLzg1Wj
	mKdvxcmt5ej0lCjs6kVFwluEUof6XouCJ625Y4DMIKuPJrwt3L8+bQPP
X-Gm-Gg: AZFdTZfqjp/rO57FNUbG12xnTZX2WgNAB8tgWu6uFwMA/W1Z29sna9pXbvt6sKrOK+5
	raFFwer1PDHi279XhUwDhMjQ5uT4bNy8Cd+krHYJAcxI8Zi/4Z1HvT0w14WHVHtCX3JhdtE/TfK
	Sf2N0p3CZFDx+I9ft7mL4jeYwiFEO6fMJP2uvREAs2ks8FnGdPh6nGOXJ1VHC+O0fnzWdjbsnwx
	/3H+VFm0lLuGzziC8FA3AcfKqkHmRytQYrNDN6CmTrClMyv5lY7nFq6iMb5LWRYP13I113dL3Wj
	Ao4++wILCQjXCQvtfdN55UwzevdUCHSbyEwxw/Kyv1vBKQ8Fb89kpIjh34KAVgIRWd+gKZKiAHy
	8+FtW78R+d5rjKfKJb2bG0Nj2ZB8LjzONrFgSPKxOnpXpsh/b7x300O/CyZZhWgJQk/qFzz2/AA
	kft3YPTye5h/nulTd2+gj17aYn1/S2YqndVqqcx1pGVFxyHqrUUFNDQYmzsk3n7Vcph7yFQW+ZR
	01fAtd0D0L/Oo4ILJBg8MsJwI8rwl0MP4iy5Jq6bJRu3lKnhR2PXRAHWmFutmFOGghJopvmTTWI
	TIDE40IYlDov6Oy68PyCtVL6WgZA+rnTxutfuZHVE34KprUbgG/BwyYfWoTP+Atn6wYpbJiL8g=
	=
X-Received: by 2002:a05:693c:60c6:b0:387:30df:333 with SMTP id 5a478bee46e88-387521697bdmr13668693eec.11.1796712781089;
        Mon, 07 Dec 2026 22:53:01 -0800 (PST)
Received: from localhost.localdomain ([123.215.20.10])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389ad8c132fsm5251336eec.10.2026.12.07.22.52.58
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 22:53:00 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: [PATCH] SUNRPC: discard RPCSEC_GSS reply placeholders on RPC errors
Date: Tue,  8 Dec 2026 15:52:51 +0900
Message-ID: <20261208065251.39230-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.50.1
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

RPCSEC_GSS DATA replies using integrity or privacy reserve two words
after accept_stat for the wrapped body length and sequence number. On
an accepted RPC error, svcauth_gss_prepare_to_wrap() skips wrapping,
but those words remain in the reply. A client with a valid GSS context
can receive eight bytes of stale reply-page data after the error.
Moving accept_stat into the authentication methods removed the old GSS
truncation, and the later rejection fix put early errors on this path.

Truncate accepted error replies immediately after accept_stat. Do so
before encoding the version range for RPC_PROG_MISMATCH so the required
two words remain in that response.

On nfsd-testing 02b8b9287718, an x86-64 kernel built with GCC 13.3
and booted under QEMU. With a fixed RPCSEC_GSS context, 400 integrity
requests for an unknown program returned 60-byte replies, including
eight trailing bytes, before the patch and 52-byte replies after it.
An integrity-protected version-mismatch reply retained the required
supported-version range.

With a local Kerberos KDC and gssproxy, RPCSEC_GSS INIT established a
context. A privacy request for an unknown program returned 60 bytes
before the patch and 52 bytes after it. An NFSv4.1 sec=krb5p mount and
read succeeded on both kernels.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: 4bcf0343e8a6 ("SUNRPC: Set rq_accept_statp inside ->accept methods")
Fixes: 29cd2927fb91 ("SUNRPC: Fix encoding of accepted but unsuccessful RPC replies")
Cc: stable@vger.kernel.org
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 net/sunrpc/svc.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/net/sunrpc/svc.c b/net/sunrpc/svc.c
index 48518c3f11..73bafe4186 100644
--- a/net/sunrpc/svc.c
+++ b/net/sunrpc/svc.c
@@ -1504,6 +1504,16 @@ void svc_stat_free_counts(struct svc_stat *statp)
 }
 EXPORT_SYMBOL_GPL(svc_stat_free_counts);
 
+static void svc_truncate_reply_to_accept_stat(struct svc_rqst *rqstp)
+{
+	struct xdr_stream *xdr = &rqstp->rq_res_stream;
+	size_t len = (u8 *)(rqstp->rq_accept_statp + 1) -
+		     (u8 *)rqstp->rq_res.head[0].iov_base;
+
+	/* Discard the unused RPCSEC_GSS body words on error replies. */
+	xdr_truncate_encode(xdr, len);
+}
+
 /*
  * Common routine for processing the RPC request.
  */
@@ -1516,7 +1526,6 @@ svc_process_common(struct svc_rqst *rqstp)
 	struct svc_serv		*serv = rqstp->rq_server;
 	struct svc_process_info process;
 	enum svc_auth_status	auth_res;
-	unsigned int		aoffset;
 	int			pr, rc;
 	__be32			*p;
 
@@ -1603,8 +1612,6 @@ svc_process_common(struct svc_rqst *rqstp)
 		serv->sv_stats->rpccnt++;
 	trace_svc_process(rqstp, progp->pg_name);
 
-	aoffset = xdr_stream_pos(xdr);
-
 	/* un-reserve some of the out-queue now that we have a
 	 * better idea of reply size
 	 */
@@ -1621,7 +1628,7 @@ svc_process_common(struct svc_rqst *rqstp)
 		goto err_bad_auth;
 
 	if (*rqstp->rq_accept_statp != rpc_success)
-		xdr_truncate_encode(xdr, aoffset);
+		svc_truncate_reply_to_accept_stat(rqstp);
 
 	if (procp->pc_encode == NULL)
 		goto dropit;
@@ -1676,6 +1683,7 @@ svc_process_common(struct svc_rqst *rqstp)
 	if (serv->sv_stats)
 		serv->sv_stats->rpcbadfmt++;
 	*rqstp->rq_accept_statp = rpc_prog_unavail;
+	svc_truncate_reply_to_accept_stat(rqstp);
 	goto sendit;
 
 err_bad_vers:
@@ -1685,11 +1693,8 @@ svc_process_common(struct svc_rqst *rqstp)
 	if (serv->sv_stats)
 		serv->sv_stats->rpcbadfmt++;
 	*rqstp->rq_accept_statp = rpc_prog_mismatch;
+	svc_truncate_reply_to_accept_stat(rqstp);
 
-	/*
-	 * svc_authenticate() has already added the verifier and
-	 * advanced the stream just past rq_accept_statp.
-	 */
 	xdr_stream_encode_u32(xdr, process.mismatch.lovers);
 	xdr_stream_encode_u32(xdr, process.mismatch.hivers);
 	goto sendit;
@@ -1700,6 +1705,7 @@ svc_process_common(struct svc_rqst *rqstp)
 	if (serv->sv_stats)
 		serv->sv_stats->rpcbadfmt++;
 	*rqstp->rq_accept_statp = rpc_proc_unavail;
+	svc_truncate_reply_to_accept_stat(rqstp);
 	goto sendit;
 }
 

base-commit: 02b8b9287718caa4586b0919d8b95ad86e17fb21
-- 
2.50.1 (Apple Git-155)

