Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256569;
	b=GS0N423lmtoIJUBQOIcjH1Vp7I0rhwFCO8HuQgiE8cSI8G8/cOXzIaxZJhuJ7CNutIYu
	 e1OEP4Dt8eG/3CRzPjnnHt5cFE8Ygyf/dJXpBGJpGtfR+Pxbi2jj1rG/HcYL2icduIO3+
	 6HtH2jNvThL1yTLwthFuVH4eu6A6l3ehsDl9BzIIYqxXSCK7PHZa5cBGZeIttBRsTsud1
	 dXCtoRTfRch8bWgVd2nr6qB3uDEEr7mnz1LmM6nGFfXYgllt2D434X7o/qFlUPH8shkmp
	 NClozh3/OyWS+HPfhMAIeO9sq/fwPNOr4LEk19lQlyNOg07zMJq9VIGUFkveSV1XgoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yVfQkFFfn8FiMx8h/ccaoEl2cDi5u69TN1fCfiziw84=;
	b=QnLQpFawVolwcR6c3AGqpMePxbhQYvWTn9gBhpIKWg+Go9IxxiU60V+vS+zPxLZopDRF
	 yjGTBJ1gtrs51HXlYrx2dlviDFcwXtZKv4cBY323VIC6ytCMkjHqLzdvE24093jFtQrgG
	 vTQ8WsWI4+PPzocPSD6PE/JTDSTYPsznbnS90zCvJxgKWk0+Sbn+IFRvM9vtt/P8IkaQO
	 Gvxuumzy2nXqdrlJj863lBJ7ZkHXkvgSxKZZc2xS0v21czgZSX13KshbIq+BdUcqkF2Lp
	 5fK7dAIBQ3chig7BCfQU47MvF1puyv0xxF2wjHuOl6vwQk1x8b9X/5d+rcWPhqifFhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jEmXR8Ab;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0699606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0699606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=jEmXR8Ab
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86579a5c818so2661698a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256568; x=1798861368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yVfQkFFfn8FiMx8h/ccaoEl2cDi5u69TN1fCfiziw84=;
        b=jEmXR8Ab/Ph3ZR7aybsyNVxURIgx6qIZ3aZ74LPJ6aq9pg5JASLrBCAherXIdcYbfk
         yHH3WEYwCL4PzksurCgbFj/8WmoO6Jt5wBTynNRKPpscA8oqOdj8om4E9jlRC2re3oG6
         CyOcVnwHjhywyewgTh4fIBXj5tQlP2IP6EUat9Of7+nrw0dcXsreYkgnPFVnULrpSRP6
         3IV2AMZpqYl7uR8RA2sTIrW8EazWpu6WklY0QZyxBz7H6EJtV3mXH6hJusHrhFDVKerW
         h4R6u4w2XfLmNKjW+n4LSiCEZj4czjI6kQehWq0wReNZgxdhYOXmlQbbDDKHDDO99D99
         tZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256568; x=1798861368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yVfQkFFfn8FiMx8h/ccaoEl2cDi5u69TN1fCfiziw84=;
        b=DI1UiPiDTTP1CZjPB2nVAtc3dstMB9gaNh76yhb91gKzY06kaQOpOYLL62+nAuXrUZ
         EiHlEOUjBbe1tPS3QnMfqiJgI/qO445Ra3cAOr+QZRbL6oHo86Np+cN8EXEkXUQ6YFkw
         R2MObulqUyIMBsanCgV78g3CpZnQTGbjFEmb5QCcDzx8UnStDexSlal+x3vjshuDeulB
         aUVJ6UnNzfCb2fYrJQ6YU7k8JhyNHAptdNUSljUij4qD+WIebXguek0P1v6nseCT/wE5
         boqRBbYvp0eFd+k3qtU6wNih4ztGMn60ge1W02DQsHXgSciuIHTiLjZgYbrNkJ+uAs8/
         uOBA==
X-Gm-Message-State: AB4q+uEQZeIfPEoQiE8gls2IllbnNYD76Ycw0ZHRp70tIgIavRSjBbSk
	2MP0XfnqkBrLwblZ+BuCD28tEV8BOsbqEXNJoDGsbNYXug4YnIIbNS37rK5dSTQLt3G0ux7LB1F
	qk6SfhNY=
X-Gm-Gg: AZFdTZeLe5QelF+a5kr6hFAfsWP1wsj4GtI1xOuhQRkvAcwZk4yD9e0YpZvQJDWPH2n
	dAysDh5oRqTGQFBYgScWioFBBWCLRyMP5SXak7TttlL83LRauzArQ7obV9ZiEPXJRxSPvnV7j9N
	5mzTixqbjcKbU5xy989kk0Nyptq1O5c7r/JCkO1EtUiOtNis5IS7oZ5PEvmrGx5n9VGBQaOmFw0
	7AcC21p64imuHI48RHWpXBv8u4t8kBaDrWXeNdsMw129dp66YkZW7u8Gd+21u05LKEdnuVqLIa0
	tHKDbM8q2xMaW4rC9P5cbEKy7yNHh3nNmrJw5vcT4IPKjvQTa+rs9YEa9W+1w0GQmfWllntHYKl
	KzAki30JocZagMiTAThH0654oI7bBW2dlmChWt66jXbGSAWssJqYXstgiL5jeP/IjYkt1HsYF/H
	HTmxDb1DSLL88pXCwqnXhk0ZR4D71XGsUVG/ECwrG1XTKJs5045F3vLCmYgKLibJI/nf1zLd5kU
	YBssUR2eLT8O68lsZacDZK8lwdimTykajAdlcPgIQ3WNJO/ElwgKfJvbs0Sr21MFQW6VbAqqXvR
	5dufxOlSaoIFx+IqZ+JUzeMdlT47PqaB4tXmPeLDq4tyACEF0fixtS97/SszpIyY8XU5nLAbPqY
	HKkimhKBgUFwnkG0Tik6g++ODgNM4AlDUEonhHaA8uySVwmRwlNC11dMLTw==
X-Received: by 2002:a05:6830:640f:b0:866:86a6:3b53 with SMTP id 46e09a7af769-86686a63e5dmr10393845a34.15.1798256567769;
        Fri, 25 Dec 2026 19:42:47 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:47 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 07/24] io_uring/zcrx: reclaim returned fallback buffers before ENOMEM
Date: Sat, 26 Dec 2026 03:42:14 +0000
Message-ID: <20261226034232.3326424-8-axboe@kernel.dk>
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

From: Juanlu Herrero <juanlu@fastmail.com>

Commit 86c489ce358876d47110174b2e5f637adfc0f5b5 upstream.

Copy fallback can return `-ENOMEM` with an empty freelist even when
reusable buffers are queued in the refill ring.

Drain pending returns on an allocation miss and retry once. Drop
`alloc_lock` before draining so buffer returns can acquire it.

Link: https://github.com/jlhe97/liburing/commit/0509277390db1e25a340b7b5bf5dedb158c702f3
Fixes: 825f2764919f ("io_uring/zcrx: implement device-less mode for zcrx")
Cc: stable@vger.kernel.org
Suggested-by: Yedidya Feldblum <yfeldblum@meta.com>
Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
Link: https://patch.msgid.link/20261123-b4-zcrx-fallback-reclaim-v1-1-17e9202cbc77@fastmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 39 ++++++++++++++++++++++++++-------------
 1 file changed, 26 insertions(+), 13 deletions(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index ed5e81434bd9..b026e10c5003 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -1521,17 +1521,12 @@ static void zcrx_return_buffers(netmem_ref *netmems, unsigned nr)
 	}
 }
 
-static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
-			 struct zcrx_ctrl *ctrl)
+static void io_zcrx_flush_rq(struct io_zcrx_ifq *zcrx)
 {
-	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
 	netmem_ref netmems[ZCRX_FLUSH_BATCH];
 	unsigned total = 0;
 	unsigned nr;
 
-	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
-		return -EINVAL;
-
 	do {
 		struct zcrx_rq *rq = &zcrx->rq;
 
@@ -1546,7 +1541,17 @@ static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
 			break;
 		cond_resched();
 	} while (nr == ZCRX_FLUSH_BATCH && total < zcrx->rq.nr_entries);
+}
+
+static int zcrx_flush_rq(struct io_ring_ctx *ctx, struct io_zcrx_ifq *zcrx,
+			 struct zcrx_ctrl *ctrl)
+{
+	struct zcrx_ctrl_flush_rq *frq = &ctrl->zc_flush;
+
+	if (!mem_is_zero(&frq->__resv, sizeof(frq->__resv)))
+		return -EINVAL;
 
+	io_zcrx_flush_rq(zcrx);
 	return 0;
 }
 
@@ -1660,20 +1665,28 @@ static struct net_iov *io_alloc_fallback_niov(struct io_zcrx_ifq *ifq)
 {
 	struct net_iov *niov = NULL;
 	unsigned area_idx;
+	bool reclaimed = false;
 
 	if (!ifq->kern_readable)
 		return NULL;
 
-	guard(spinlock_bh)(&ifq->alloc_lock);
-
-	for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
-		niov = zcrx_get_free_niov(ifq->areas[area_idx]);
-		if (niov) {
-			page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
-			return niov;
+retry:
+	scoped_guard(spinlock_bh, &ifq->alloc_lock) {
+		for (area_idx = 0; area_idx < ifq->nr_areas; area_idx++) {
+			niov = zcrx_get_free_niov(ifq->areas[area_idx]);
+			if (niov) {
+				page_pool_fragment_netmem(net_iov_to_netmem(niov), 1);
+				return niov;
+			}
 		}
 	}
 
+	if (!reclaimed) {
+		io_zcrx_flush_rq(ifq);
+		reclaimed = true;
+		goto retry;
+	}
+
 	return NULL;
 }
 
-- 
2.55.0

