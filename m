Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254890;
	b=E34aY5kbd5imtSt7GCmDFNwRhOX9p62+hYBV5fyD4UEXELuvctNGJXRmg0lm1krSFd8D
	 34BBmPjW6314eP29wM/qhxMULbZNYoW1a0zkgMDnDjxqbuzbHXsFeHqUNLAbyG2Jb/iz2
	 Y0Q5daDeFy8C5z9xzEsJks41AlEO884O9WW0uOLtFiHqx5H1Hwj4RQTivl0t8STzE5nDe
	 aGRqb4VcATzsNBVF8g/n3Rd5Ej10ta7BVLCbnJMWDqhP1fTC+jGmiC5oL9tk0A4smCGeB
	 /lGFMd6gj0xeuTfvca3FRWrB8J4gf+A16bGNHx4Xj/IzLrH/KXCHW1auDb5JLOXwfIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UGdm5o54Mf1YDezx3YbRr0yqQK+ZxePOX2xIXTKhmD4=;
	b=X4nSrO3BynJAXycXRZMIYkPSc/6aLDxKtnkc+EHwWjvnDMGflgc/lsu3zty/2l+7xQX2
	 TR3A5saidsDJMC4mhd1Gdvkc+tVLweRHmUzrEWk67I2+tAaKjUkQD0kIJrZEHiDjjwzFP
	 3Okaa/XhW40XPv8HQJBkTP4yrRp2Qwn0BtU4Ux+vTfklh6/lKf+c29aHayqPSBY7J3mGg
	 pZHj8SYy4ANeLbXqAk+4Q3CdxVXtxysINZM6oe4LbL4PUGeOp7jYwYjM2gt1tstepJTeW
	 vDlt1Nl5RzrhBZpkChy7yuPlViZyI32mqTxlqNi7sspfl6w02SGHDSQy0p+zvk14RrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ISqPhryk;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6924606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6924606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=ISqPhryk
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-8665dbe1d36so2480192a34.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254889; x=1798859689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UGdm5o54Mf1YDezx3YbRr0yqQK+ZxePOX2xIXTKhmD4=;
        b=ISqPhryk1jjry9S9CcCSblLCyUNZ0yiOeIRmUn9+vh76dl+cjFj6Ll8d3gpxbU2jPh
         ju3z/eLL35Fi+6uTtADNqR7uqRLy5NJ9Rb/t6LhUYgyzLyphjhJ01W00JxwbaQR+nr8S
         49Rlznx6UUEysMhhEWDJeSzSVglqG3YjooJWMNavnt9CJm3Q73FHqYjAf5buGLuzIMy4
         X9FEMQUc1d2JIYJxeuMlRn8bg4WeO6j57at8Oz6R5g44j76jkIyMVolrpIec5r1kAUAH
         Kd3H041VCIY0gWCmcQqjoiOuWeXpTEkec7e7CrmTaKAwHYa9OGO1nUJ1cU4PUXOw4csw
         UEBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254889; x=1798859689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UGdm5o54Mf1YDezx3YbRr0yqQK+ZxePOX2xIXTKhmD4=;
        b=rZkj8k2T9cBzDnHP3uOTo23BCzLYPoyZSmD4Exhv4Ck/V2z9Zhtb2KSxQx2sYx75yy
         r/0MAvSiiD2j3Zc9qMr13hRsKqtoxAY7a/usNAJU4j5GZA/AJBwuCbnuOxd4fzCBjeOu
         2/+xFQzEx/BIctePlu+A3fcM0s/rqbxxiMeDv2Vv8n7E5awhM3PhgXopff1rBddI5Q3t
         9Ij/iuFV0vwO5jrJ8ByYXRXacxCraY99B6Pku2v5uKRWdmUDE6xnZf0uKLFyR2LaBZXF
         SYWTLMZlRonsr9PW/JCDrOg/x2fRZ0LTlpp2liGLP5KPOPf6z7LPK03kDfnUcKgdCp1a
         hlNA==
X-Gm-Message-State: AB4q+uHjJtZW7FOcYHiI6V5QzHIX75n7BUiwgRozcEQfFt1cEuGg9dxl
	YnoVfXfKeSMZHyU3u2nAQqt8OqdeXr2mbevIMDn/OcNIY0RvH7J7GTZpBX/lEnUtd0A1YCYIlbN
	EWPHXD8c=
X-Gm-Gg: AZFdTZeTNxDWCM6p/xzN1w9tsLt7OQT+WRCTh63Wblb8uXNhY6jtjhaEj2HwWXixOjD
	7AW3Cg/q1YoeVJApIFv53YJQ4GsL85CfPisPZOTWBnExMpp0rtXAN1v7czrZMqmWw9THaS4J5NG
	/CY9WC0SnhSCRtnx9ws7Y3piL+yETBYNCLdGMhcFDgN8FSvepxDI27xajePgXBsIgP03zz7IJiI
	aZJ9KxMpy2nT8JTcY69PmVYaZzDJTqCg5/PbPD7vpRcKh8Pi/hrkFpCG3SKtXic06cM0OXajeVB
	ZfwnLpoMr6W8z317MTwldJ4xK2owDodjc1TRHw/ZKJd1SogtLTwx5fuNlC1Jlt2iuEIxpwxv666
	4UmFCvxR3RJZ8xuz8qGLbxieeWPu7a0cmKtKYqqlPCEoLfMumTZGXi+s3MACd10s/C0jndq8AUG
	hUjl93iYmUV/7PHQWXYn36k3cQ9gbiwn8mhb/eFE20ElmDMIzmNBO6SKJo7lhbEEGzyghf4eYBL
	cP2G41SgTe6qlFa9qiwnSX5zdVpUmoSxC3bDhCp5AKVskFiaxwNSZWETNtwQD0DZJjImiCSAAHx
	ISNaH+GMBxbwu/rerjjVgk3/3x3WYcen8s9TN8Apu7mLT5kSa/l10v4CSDDuYts291mMJ6v+YhY
	5UUoUcVqLNRwoH+MuGL2NbjnVYpUK2bZPo+vVXG1JX5FujShFGBnBOr2h4CFxe1ZNMyRHp9cktz
	8xS3k=
X-Received: by 2002:a05:6830:4c0d:b0:866:13c6:1fb4 with SMTP id 46e09a7af769-86683d6fd93mr10545038a34.0.1798254888730;
        Fri, 25 Dec 2026 19:14:48 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:48 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 06/21] io_uring/net: cap a non-bundle multishot recv at the remaining limit
Date: Sat, 26 Dec 2026 03:14:18 +0000
Message-ID: <20261226031434.3144574-7-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 7b60ba6c09720e1c730f759b46654713fc3091ef upstream.

For IORING_OP_RECV with IORING_RECV_MULTISHOT, sqe->optlen limits the
total number of bytes the request receives. The bundle path caps each
receive at what is left of the limit. The non-bundle path receives up
to sqe->len bytes into the selected buffer, or up to the buffer size if
sqe->len is 0 or larger, so the last receive can go over the limit by
almost a whole buffer. With sqe->len 0, a limit of 100, 4096-byte
provided buffers and 8192 bytes queued, the request posts one 4096-byte
CQE.

Cap the non-bundle length the same way. On a datagram socket, the
datagram that crosses the limit is then cut at the limit and the rest
of it is dropped, as on the bundle path.

Found, fixed and tested by Claude Code, I handled the review process.

Fixes: 0ebc9a7ecf6a ("io_uring/net: Support multishot receive len cap")
Cc: stable@vger.kernel.org # v6.17+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261206042127.2023162-1-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index b08608877c41..7678bc8961df 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -1211,6 +1211,9 @@ static int io_recv_buf_select(struct io_kiocb *req, struct io_async_msghdr *kmsg
 		len = arg.out_len;
 	} else {
 		len = sel->val;
+		/* if mshot limited, ensure we don't go over */
+		if (sr->flags & IORING_RECV_MSHOT_LIM)
+			len = min_not_zero(len, sr->mshot_total_len);
 
 		*sel = io_buffer_select(req, &len, sr->buf_group, issue_flags);
 		if (!sel->addr)
-- 
2.55.0

