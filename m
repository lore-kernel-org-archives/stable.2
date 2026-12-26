Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254914;
	b=UMH76kNNvj31nZWm+tEcCALFTjiUNy6stSmGl9ZODbAKr3sQrIqdcDKhhwHESdeDePzk
	 +gzvJOKrfRnA9KY60Mx+cxpiR+Ox8ZMMiVfeeRXMVZZk2snIk98DAF+XyVo7YxVezSjs3
	 1yoX2MlrY7FHjK5cyln4RqFYCTsIWVm/EvS1GXeAW9+Csi5rt0RwXDZEqxIJAdXAN9SoQ
	 RwBTbLQpj/sDx6TLi8czm2GDiTG+XVPUSHZLRjdDuMZc5qN/9fbwiyot2r/DCUbhXfpj7
	 dgHTDIpPFYausnK2Sws+eEW+k26vQwxMvWqy+3nXUnlkI1KCNKBbT0QBtwDIy9a5qPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6WdryvrbK4O24UPB00zmIjzZKciumnm5HmAIBaNwfZQ=;
	b=3cSbBPagX94YJF6e+6Utt3SVyvjdcKVAlphNwArlRWSq7HbW6G3whCWfvPk1Vs9U7a3h
	 beyw4aqd3NL74YkLxsrnJ/AtIbaX8u25FMHVyYWG/9AWc8fWr6P+JE+PGbdjhdEnZqcyg
	 aFQ5Wa+n90ptzr0aoa/iYaKrUO7oOhztENlDgJ3ANv3pswLBbBwRg024Q7YRhcFeKElrp
	 xVY2V6O9DuUT5vMz9vVCh+cpGy5ldRcf6x9bBhO+So2I5q3ln/yIxOohNFHR17cVtiMgg
	 op9aPgidCwrPrKhDnobHCcV8bTXoKR6WahML2+IIQl803wmZrpsh2KLSnUWfH384K2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CI90NnHZ;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C420606A321
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:15:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C420606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=CI90NnHZ
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-866c37181a4so331913a34.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:15:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254913; x=1798859713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6WdryvrbK4O24UPB00zmIjzZKciumnm5HmAIBaNwfZQ=;
        b=CI90NnHZ3gvJ38W28DuMi+gqpygRR1phUpaj05FkmcSJGEE8I8ehCrtpMlZmbsMQtc
         biSTsUNb3TWvL+i+86b1LJlf1vpVtW3FAC+30/Aqd2tmlXFZO1F3Fa3DXEmSHKpflMdC
         6uJwPC0c7AYA8OtCMf2AqgbJCwaYu3sBLABla0NYMRkjghKvQprtc+uO0CCMX6p8t0qT
         iZwP7MqMNiFdIObszLIh8lV0y35rynkzCl/OCSyPzHKaAK7/aziKkSJw0hejtA6PaklA
         CKVB2mRfVwa0akn7ICl2R4Nb8cCIaE4ALAfJ4kmzOMOG8Xqeg79TPro5/hfOXGxQ0nLl
         cDRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254913; x=1798859713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6WdryvrbK4O24UPB00zmIjzZKciumnm5HmAIBaNwfZQ=;
        b=UXJLIw9nLul7x3eQiGmpCSg98QOrXN1ZpRQmLYvfdRoSOILC8qvhS5inv34r8Fgrbw
         Rm7guC/RM+OSLKWvADnHPr3FsjQ7RyLO2Wj28mNodnuWGMh6gUU5eNiJQx3cL+6bD98p
         K1z4sXI74Au1dmTKyDzAt+rxwxgUDtrJR5j/7IeCrncpbKKYuPLRmAZt8FDYRvODWF47
         0o5ErcNRLcVtWwI3D3/vpYMnJzWcvhGmRYryTev619mQ1Cy6PYzj4x3vHJq+nkkv+I0+
         zB943Z0B6UkvJMSOKMQVW4ZBOdbsmpFDVt1fnD0RHz3fkBdVWuQ9wglY3bL7YGcc9P8T
         o6Uw==
X-Gm-Message-State: AB4q+uG7Vr5RtusPYvHQZWjsJN5z+J5XC+JJ3csSWR/2RBJcmH5ugsAW
	452Ae2USJ3vL48aWYPKRyaydhnSq8nOyo9yYlHECPKUA7du9CYmGVuh3lsQLCPrEnWDm+8BdVa4
	8V3QjGbo=
X-Gm-Gg: AZFdTZd3A6T62AXsLYF6paIhyouLA3zy012XfEiZIcLKf+eM4/FQDCsmIbOtuKuF6If
	pEo6ZzS8q6JUFufgwouE20hZfVsnkhly1yXivfc6/9xecG9QgJGOt7chWIl1Lof2Eco2weunLc6
	G9h5nh+beIs9yy5wex6SX8fJY5UEG2WydCkR0bzNu+1Iw0cfwaokM7dEqySpi+QOAD9N8BjBDg5
	zIjSVSLI9kSTSGCnIze7ZKimIikPKRi48tdwcoVgibpxYjXknXHLyzIkk/XiyHQPvjgncqwP/Bg
	xZ6MT4dmOaNKKolk+xM4NU/bzFRHCDXVKBMPf8wXw1Cn7DEcROvOY/pQiPJI0nCQDVGLFszXLOS
	EWBsvgyB7vfEKDXSbzqeorkDHljyGxoMgmnOWwDRKBY4gsAUUMWbXK8dBBd1b74CtXrpIiQRRvv
	EDfunqeoLdS5pZkxEvPIE7t6B6yl+y5qzkRKN9/GhZDv43KExkTGNI55Jh+cXDWWLr3NvSHYySD
	BjAWCSHfZLtZSrslNxS5zKE5ExEtSnKpW6HGlcf5IH77bA+fl8OEjoGHMmvHPwfsluoWTohfjac
	1Fqw33PYQyZgcJzi8MzAk98nqkQed11qPzXVktYonh8YjhJ6b2LsGg7a3D9dX2oGkVzoNoxbyku
	eooLPrm6KJxTZqiIg6UfypDVp+FHi7URrDA2uFx6/H+NfM/VoxV8HLvIf+g==
X-Received: by 2002:a05:6830:440a:b0:866:7aea:1403 with SMTP id 46e09a7af769-86683f46b1cmr11474153a34.3.1798254913151;
        Fri, 25 Dec 2026 19:15:13 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:15:12 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 20/21] io_uring/net: recheck buffer exhaustion before continuing bundled sends
Date: Sat, 26 Dec 2026 03:14:32 +0000
Message-ID: <20261226031434.3144574-21-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261226031434.3144574-1-axboe@kernel.dk>
References: <20261226031434.3144574-1-axboe@kernel.dk>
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

From: Forest Huang <foresthhys@163.com>

Commit 9d846c814d90a97e98cc3e20e9b2b1be00293ac9 upstream.

A bundle send that stops at sr->len in the middle of an incremental
buffer has REQ_F_BL_EMPTY set by io_ring_buffers_peek(), even though
the commit leaves that buffer at the head of the ring with bytes left.
io_send_finish() trusts the hint and ends the bundle after the first
chunk, without IORING_CQE_F_MORE.

Validate the hint against the committed head with io_kbuf_is_empty(),
as io_recv_finish() already does.

Fixes: 8742f4b5a472 ("io_uring/kbuf: advance head when a pickup empties the buffer ring")
Signed-off-by: Forest Huang <foresthhys@163.com>
Link: https://patch.msgid.link/20261217080740.1878908-1-foresthhys@163.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/net.c b/io_uring/net.c
index 5299a723753f..a418e47e93e9 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -524,7 +524,8 @@ static inline bool io_send_finish(struct io_kiocb *req,
 	 * Don't start new bundles if the buffer list is empty, or if the
 	 * current operation needed to go through polling to complete.
 	 */
-	if (bundle_finished || req->flags & (REQ_F_BL_EMPTY | REQ_F_POLLED))
+	if (bundle_finished || io_kbuf_is_empty(req, sel->buf_list) ||
+	    req->flags & REQ_F_POLLED)
 		goto finish;
 
 	/*
-- 
2.55.0

