Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798256560;
	b=NTS1sxK2u+pLWag5MIqYBFpWuBSlYcagFbHcgj71EpcNB27Zq3PfX4SSxYHBxQYkuMXW
	 goMSRZIJbDnPMwiR9n4A3faAy8XGx/SfAM959JcZOAYWWHZ7ycfUvw0CbvPnVjVB202Vo
	 x4y5uPxPoLFuGugBKCVNkcr5y78vA3RNtaQMRavjelwLoZm2Pwgs/mbjsfOmYr1Gj3Bnz
	 o8Xh1ZCsvF9h7giAHZ6oSzUXUyi3B7P0C01AsURJpxj9KZBgz1G9xEj161ce22nlzPHSy
	 VrrI4CtsSOzFM4Mb/r7mTOi38X6kvpRKu+5mmOLI+D6sDDZ4HaWyzN6gh7chjZtd+fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798256560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9jPlumvgUQaYpg0kNlHY072wCDIa8MHJfnbhFkubyMA=;
	b=j+fxjpDMbItmcCmkMYlDge0e/yECNfXDJSqMCnMZAHAa4k11VmEyTlxB/J6lWRZoEEt+
	 qVYWPocD2c6SRaKctOeOJK70lsaVQatH9HlcOTjAXVs1AleD38o/dUd+A44l0PA9uSibz
	 aQKHzDZ5cMTgZD+ycRY8NpwlqoU7sNZqcB0PvHoRRNlHMI0SlPqhm8JsMhH/pMnTfS+Rg
	 tCjDuJqFTxlrgO8cGHxaioK52CTZVWo9eKsn5hJeLAAs6N5p1Az2KGYXarlDBWcobXjhJ
	 kL/y1RAXpVvwqwFvxSgtC92RzVmDrgsvUyulXv31kXhJgQgwT4HyRw+8/XKrwpxvIUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QwvtvRMl;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B5BF606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:42:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B5BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=QwvtvRMl
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-866668b9765so1808169a34.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:42:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798256559; x=1798861359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9jPlumvgUQaYpg0kNlHY072wCDIa8MHJfnbhFkubyMA=;
        b=QwvtvRMlMeCvNLT6U7u8G36H3n/txzjkvs5NIdAMbcYgjDi5G8QYFsco303U4E8ily
         dhHgQpMxi/MXBx13WV8fvnzQnlaFqzU0mxu6jnPNm021CNCSJMs8WfvQ4QiTg3S4rXH2
         DY/IrbcliKRQJP6w1wRMrFROsBg/CjdwDft24SqI/VlxbgD+8uwU/OgRnj3mnjywh6mI
         VGuFN5WKqyQ0LnfooV6JHUAibjNirfO+RDfZDEq0TliOgCdpFVy4NjJ03W/TJMEYau7n
         +eZRbdeHVhUt2RpwFipEYHmJQV17FyzSyrc/UYn5q7SnMxlp+RHbkm6xAmqdzeyLh1Q6
         26JA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798256559; x=1798861359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9jPlumvgUQaYpg0kNlHY072wCDIa8MHJfnbhFkubyMA=;
        b=aCdeK9A7RuLRf8PtwSh2AgdNVZMNi1xLLb1fo9Dt5frlej7i/FQ2X2TxlHg9r+Dgik
         Ucye/tVv3fcTHC2kloft21GBwveOaYaNwcfqzvG7K0fKkDCTdlADsVxC9F7OLL15MgM6
         wyxssjJQqwVLd/WNZH6l5eWcTSG05IYjTH65B8QtMxYzLeriFyrQuh8v+OBD6PdvSONN
         PiyvgNqKHiCdPTRJHrQBvIui/PijYf+rySwZG01aRrKnhoe4yTwlUVcXgI5Bodduf/xL
         /cXwBm7mBfXtCc022cT2yf3U1N4KTWNyj6nOyyeqO3RNKSdTto/lY3rv6knydLj5fWdB
         BZ5A==
X-Gm-Message-State: AB4q+uHi5SsX74CJHFua3+DVRsgoFLX74V0exhJPDFqmiEaL9Y425tgg
	VUTnH0TVREh31G9GNjAdqFEweedvxnYekXh5gpvzVI9tMOu8IZ+dU+xbxfBW5Xp5Qt9i+5WpILQ
	dluWtYBI=
X-Gm-Gg: AZFdTZffqZPlsPZHMlDdbmbfmGA7/nChApTN4xGNM3kQ1SJskpVmbXTe3pOFifdMNZA
	QFwxDuecmfaIiwMatMr2WCgGe0cvBLZEhr24NoWgRw/mNAWHXPHAiBHZUFL75m/VpPKgV0aW+WL
	oduqNYPjY43uVwdtjNjdbqrFjoBqN05TQ1KD0c9vUOkZWgNOvEMdiv0De5lVcAWD+6eO0UPSv9A
	0//LWTTM54kJ6uqLG+rTvJteorFAvhZ16U/7sf/iw6TfQTXPtUivkFmi673fXjcRnMA0iegJniP
	6bwY4DpHofsF8coVRzwnmyFtfNr8PXEIr/SVgrfmrJRHMmduwnvpHVPrUww02SZ/rykE7C1VGdw
	i0GbFpqRlTn/Xqs0DM9NHrQ7o3tFun1OLLmf3h/0lyokThSO+ZZwZxa9v/b46t8wsqTnXYaEEg7
	pdLLgPwbaCx8a+67w+QRgljkVt1QUeSx0ThK1KDJuvlK33KzcxklPwjhycBBi7Wa41kXtjNcpPf
	URWMCc4O+q6V5QNLH7bYJoSvqPADfDD61kmQHLLhazrn2joI+XhllcBBBVOVkIVGgG4W07YJU5Z
	yfUlZKPHCZ00AuZXdNVsMBPSu16NmfGbnCotIVkFhZZmLTIIJFIlzehcZqvi8/DNZCkzTV3oOg6
	RSkmuJDLi37nj+T7Q14pFeO31UJhws12us9UyuwOIoSSeU00EcntD5xDURA==
X-Received: by 2002:a05:6830:2302:b0:862:a48e:24d2 with SMTP id 46e09a7af769-8668401c05bmr10553813a34.15.1798256559238;
        Fri, 25 Dec 2026 19:42:39 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8684b9773f0sm125966a34.13.2026.12.25.19.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:42:38 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.4.y 02/24] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat, 26 Dec 2026 03:42:09 +0000
Message-ID: <20261226034232.3326424-3-axboe@kernel.dk>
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

From: Hang Zhengyang <hang.zhengyang1010@gmail.com>

Commit 3a3bc24f5a20461cf439a48310acc65b66dabf95 upstream.

On a compat ring, a retried IORING_OP_SENDMSG or IORING_OP_SENDMSG_ZC
with a control message can fail with -EINVAL.

The compat cmsg conversion in ____sys_sendmsg() replaces msg_controllen
with the native length, 24 instead of 16 for one SCM_RIGHTS fd. On a
retry, io_uring restores msg_control but not msg_controllen, so the
conversion runs past the end of the user's control buffer.

Save msg_controllen before each attempt and restore it after.

Fixes: cac9e4418f4c ("io_uring/net: save msghdr->msg_control for retries")
Fixes: 4fe82aedeb8a ("io_uring/net: restore msg_control on sendzc retry")
Cc: stable@vger.kernel.org
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-2-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index 1da762f68c97..10ceb1bbaaae 100644
--- a/io_uring/net.c
+++ b/io_uring/net.c
@@ -549,6 +549,7 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 	struct io_async_msghdr *kmsg = req->async_data;
 	struct socket *sock;
 	unsigned flags;
+	size_t controllen;
 	int min_ret = 0;
 	int ret;
 
@@ -567,8 +568,11 @@ int io_sendmsg(struct io_kiocb *req, unsigned int issue_flags)
 		min_ret = iov_iter_count(&kmsg->msg.msg_iter);
 
 	kmsg->msg.msg_control_user = sr->msg_control;
+	controllen = kmsg->msg.msg_controllen;
 
 	ret = __sys_sendmsg_sock(sock, &kmsg->msg, flags);
+	/* compat cmsg conversion changes it, restore it for a retry */
+	kmsg->msg.msg_controllen = controllen;
 
 	if (ret < min_ret) {
 		if (ret == -EAGAIN && (issue_flags & IO_URING_F_NONBLOCK))
@@ -1602,8 +1606,12 @@ int io_sendmsg_zc(struct io_kiocb *req, unsigned int issue_flags)
 		kmsg->msg.msg_flags = msg_flags;
 		ret = sock_sendmsg(sock, &kmsg->msg);
 	} else {
+		size_t controllen = kmsg->msg.msg_controllen;
+
 		kmsg->msg.msg_control_user = sr->msg_control;
 		ret = __sys_sendmsg_sock(sock, &kmsg->msg, msg_flags);
+		/* compat cmsg conversion changes it, restore it for a retry */
+		kmsg->msg.msg_controllen = controllen;
 	}
 
 	if (unlikely(ret < min_ret)) {
-- 
2.55.0

