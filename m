Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256600;
	b=JeU0Qf1e2aCBNfHBkVkHoidbYJhcv3NJVE6LbCqo0PA5Le8CSQeWInMxM49RnYeRxUMg
	 NuoR0CD1EsLv2voaKEvSSq+kBm2snSwr++uIgHu8LpfXEChH1xbX3U2r7ZPnYXOEgrSpJ
	 afiE4jeo48LaKE85fCelPxFhcfO/lx7rYRonUUSA6i5bamrilVw8WeiGcK5wiajsKpykH
	 YuKUGfS0e8hauqRHAQOND282UQEM8IJS66QrWB8VOQLhbn8JrcrsdZ/GwS2N7P04TEi9z
	 RzH6WUlbyzd2BrYfF5TODXtqE03DK6zyZkBsctrCGAOsM9a5kfELwbnZAafN2MyErKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Kwd7h0r2OfErgNzV4/WI4h8Imicpm4rdH+bOoQupn3o=;
	b=1LS0vCqjx4QRA8c8fgepoEWKXnIKHpOPk8CC3cBqCQh82t3R+KC/chNaeG62LZTU80wa
	 1EgRDAdf9NlvoyGqZ8+11FhbEEDZT4EO3zH/az8VAiIqLozh13ixk9jpNkJaeJU8z38VH
	 5+9fLS4W07GVmcGQVfjM+0VKxL1qurwcwr0gQFU9+ok8HDl/O+GKcbCFyt0ViutWPH+vL
	 6YmpZSgqspsJDbSRnE2u+Q0Whcv3PwwtzxhoIlqd1uxitBT5R9KLLjB6/vEmgLLmRRfLH
	 iaFb4qvZj/4qoqsOcZFp1WF6iq9FTMCMWe+ENl/awviFH7DLwWdLp9UKZstfMDTvN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c5XJbVhN;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2801606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:43:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2801606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=c5XJbVhN
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71e0105c82aso1933696eaf.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:43:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256599; x=1798861399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kwd7h0r2OfErgNzV4/WI4h8Imicpm4rdH+bOoQupn3o=;
        b=c5XJbVhNss74FBLZ6WDRcb0EdvNQl1emHLoI2W9dtBto+Hena/QX0vnVw2xnNqjKEI
         K+V/JjNmr4Rh22TCwBsPj+EH+k8XI4KLDZj5wkRqArVIwJtvNhkX/Erb+mnWhfn1jInG
         fDmSjcDBmkFRipVr5dPQlz016ejd5gRt31CaRxGelO9NStVyp1xKjEy+gzMCsYL6Em4J
         df+iLq4/ufROKCd0o3lN9gEnHdvzCw26yRJBk53kbwYnKkSGzF9S+KzvYA/FlmpNnDI+
         eu2+Velt4jNtWA/CkZwj2OE173sp4PbulMMugbUzlCEnNYBC+fiT8SxA4AhSmucCn28L
         ZOCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256599; x=1798861399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kwd7h0r2OfErgNzV4/WI4h8Imicpm4rdH+bOoQupn3o=;
        b=C8cDiRdIES0zGta0KLKXOa3I/GmAnSR+OsIFCw6097CN81EIWD6xMqR+61V6xuOmH7
         6bZK3tu0qDjVT7YQIXkQGFiWXR4d25pxFkJP/JdH3etSb0bUQmCNtkjtIDXi1ZzeDlMI
         3h6BBXY2h1d6quMeNbrgTumBy/ka2P6PVOdlLv6QlEtpTSQ69EVU6pQ/2ZFUcx+sxS68
         6f2IhNocHwEPecY3pxf+xNLmCfwPAyHOXevaSCTZGAYtCNwLwItS66xQZyG8reQ2XlWU
         eRPo3F5Zv/a52jt/9LQCm79VME9wkLvmHC+sDq+qI+AniEjR7qCz3ANn0HcWB2wWN0Sq
         QX/Q==
X-Gm-Message-State: AB4q+uGz5Z7PzKqioyUZRcIe9xOGvEvsykWqZXMNfQFVTALG+1mfKHDK
	qC26sjT/le0OhGTxNHnhq17NMM80BvA336sU4QaDHbgnGw6X36x9oxyUYlSEQbXsz9jXV6V98A0
	Jq8gSUhY=
X-Gm-Gg: AZFdTZcsWayu0jT7BJrGRHlz8LFx4khHaana3nk0PfgaagqMdFqY/qhzVuUAnJV66J7
	EYxjFFSQ818pWtSbrCYcSnBJFwh/PiC79EWYKLBoFc7MnkmdvzSc2RVZfV4bNXY43mprfyt5Og/
	W2ypZ4eE9gs2zZLXNUiWuRJ0XdWh/VI9xzBkLKqxgHdEIlXAkSHBGPvad0hMhNLPhFLg7b5e4on
	tw6sFMUj2lioeYqK28Yq+krNceQPjPUqkNXiKQwAL0PJflBkRxNbiBAHLIAjV3TRB7HW7XOSv9u
	5uvSrYbPWts1EhOX4MlsYfTTHrjFJR7ZMlcl9i4MonfgQLhCFsfywpvjKqwti2bw3yF1DvWdBf1
	26LAcDir3e2bhFUts/9jOicTto5lLc2aaaa/CaxJrNJO2KwaehuH7vAJcRmaF4+qBfUpas6aQEX
	6pXLrs4cAu+tNQPe3rYBnwNktXPclzF9u14Q8N44KJVoWgTGFmMvOU5PAT5q0JU5QcrpLT3gliR
	+hcvVrnZ/RDWAGimZvHi7FGQOxZXTJT5arfbmSLu8aQM5keZKPKBxJESVvLK9pAqoiWZgJmrA9M
	coEpPAuv5IjTFWtMljmpgIl/47Zw79XN3VDENBgsABmYLdOxRq+h2H2Kn6olMSTGU7GReOiRMhq
	xLzdF2VVmqRd6EqMxWSRTIH2bKWJ1ZUlJYbha9oCt1tKH2juMo0KR67v5Ag==
X-Received: by 2002:a05:6820:3387:20b0:703:4a6a:5111 with SMTP id 006d021491bc7-73ac8ee70a6mr6693835eaf.89.1798256598808;
        Fri, 25 Dec 2026 19:43:18 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.43.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:43:18 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 24/24] io_uring/net: don't retry MSG_WAITALL receives on SOCK_SEQPACKET
Date: Sat, 26 Dec 2026 03:42:31 +0000
Message-ID: <20261226034232.3326424-25-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226034232.3326424-1-axboe@kernel.dk>
References: <20261226034232.3326424-1-axboe@kernel.dk>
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

From: Samridh <samridh@modal.com>

Commit 7f8ecf0eea7b8508bc0abe0d9460f9da9663ca2c upstream.

io_net_retry() lets io_recv() and io_recvmsg() retry a short MSG_WAITALL
receive on SOCK_SEQPACKET as well as SOCK_STREAM. On a SOCK_SEQPACKET
socket with records a short receive is a whole record, and recvmsg(2)
returns it even with MSG_WAITALL. The retry appends the next record to
the buffer instead.

With records of 50 and 100 bytes queued on an AF_UNIX SOCK_SEQPACKET
socket and a 120 byte buffer, recvmsg(2) returns 50, while
IORING_OP_RECVMSG returns 120 and drops the last 30 bytes of the second
record. If the second record is 70 bytes it fills the buffer, and a
linked request runs although a short MSG_WAITALL receive fails links.
With one record queued, the request waits for another record or EOF.

Only retry short receives on SOCK_STREAM and AF_ALG. AF_ALG sockets are
SOCK_SEQPACKET but have no records. An skcipher or aead recv(2) waits for
the rest of the data, and io_uring needs the retry to do the same.

Sends keep using io_net_retry(): kcm_sendmsg() can return a short count
for a SOCK_SEQPACKET message and continue it on the next call.

I wrote this patch with help from an AI coding assistant (Claude Code),
then reviewed and tested it.

Fixes: 7ba89d2af17a ("io_uring: ensure recv and recvmsg handle MSG_WAITALL correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Samridh <samridh@modal.com>
Link: https://patch.msgid.link/20261217-samridh-seqpacket-waitall-v2-1-8b677b928ef8@modal.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index e166da2d6433..0eecfcc57341 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -159,6 +159,18 @@ static bool io_net_retry(struct socket *sock, int flags)
 	return sock->type == SOCK_STREAM || sock->type == SOCK_SEQPACKET;
 }
 
+/*
+ * A short SOCK_SEQPACKET receive is a whole record. Retrying it would append
+ * the next record. AF_ALG is SOCK_SEQPACKET without records and relies on
+ * the retry, so leave it as it was.
+ */
+static bool io_net_recv_retry(struct socket *sock, int flags)
+{
+	if (!(flags & MSG_WAITALL))
+		return false;
+	return sock->type == SOCK_STREAM || sock->sk->sk_family == AF_ALG;
+}
+
 static void io_netmsg_iovec_free(struct io_async_msghdr *kmsg)
 {
 	if (kmsg->vec.iovec)
@@ -1126,7 +1138,7 @@ int io_recvmsg(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->done_io += ret;
 			/* msg_name and msg_namelen are filled in, leave them */
@@ -1299,7 +1311,7 @@ int io_recv(struct io_kiocb *req, unsigned int issue_flags)
 			io_kbuf_recycle(req, sel.buf_list, issue_flags);
 			return IOU_RETRY;
 		}
-		if (ret > 0 && io_net_retry(sock, flags) &&
+		if (ret > 0 && io_net_recv_retry(sock, flags) &&
 		    io_net_kbuf_can_retry(req, sel.buf_list, kmsg)) {
 			sr->len -= ret;
 			sr->buf += ret;
-- 
2.55.0

