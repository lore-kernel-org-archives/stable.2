Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796467744;
	b=e3watTr0HZOOK9CI0O6MZ8FPnSdZclfi4uClt3LLr8UBagogALgTtp1dn3tsnkcj4G2C
	 9LaHen4OeSwFZ+EwJYS9L0fG/EyOlHFLRZiaAcnuz/nsGITgSj35mEb7R3udEkJ6xMwKq
	 uG7iuEdZ8Z+yTedG3GbX7gFrFaxlJLEhcs/NpPTFhapQMLdpzfNj79KdeJWwD0PpriKif
	 54bGVm4mRDZ4KzSS06ASOadwUWoCI8ozV/Hk9fm+GXTJaYyF31rKEGu4vAAVpgmwdlmjb
	 Tgz/Dk75tUzcPou4JCiBhWMvP4PrswYSkkD/BG2/bOnpTn+HCcUteBHQ3SfqNl0UD8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796467744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
	b=w3ZOmsj+N576kdFt6HstC38Bw9DkrulzqvzESV0njHuZ3yESS8GInDVnmREX+QZrVFJj
	 fKzxLfw2tSuhhngYQCu6Qfoe02yq4LpbiUNcUo2eADXvwElOc+EhO+/3QP3eJPKtbexmY
	 pCqPXsXqQkYXxnsXlrCE45GxFrOJSDZhZ3JwQ+/uiG3yH5lU3p4eiMIq8Ww8nwZcUrEop
	 3dOlmvS58tF2QjoLNFeTi9JyR2TZLSGYA1DykE+roVCGZL220FrD4DBbdjNnSlLVFMw1e
	 bYXyVeEC9nlmLRm3AunhsaUagWiU9psvYhxK6dObDTjNm92fG9b+xHKw7Ol7t0g7iNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfhwwjtB;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61673606A686
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 10:49:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61673606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfhwwjtB
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3866a784546so2469117eec.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 02:49:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796467743; x=1797072543; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
        b=yfhwwjtBHn+qVBQfr+coYFXj5UgMYSPvneFOJP32SwDg7o6c9MoF+JI+gdqclUkfqT
         l7mvbFbDzAwfKBsj1I+NlGpqvk6FtEhM1z50m7di6MD1pEHnG//SiIoWRSlD+s5jlX7V
         kfHpgoKfyf1GLGyjqNr0cqYdWvCy3OELBFwzG+Vekr6dayT8w9Kt9DfNvjvzQbz0J4YQ
         qYBnSKVGjtU0wfy8kZGvcZE2bKy5UfprfygMo2hReIy+Tp+n/1sT5n8TvdOYbVTOdLbx
         DDPKjBkws+X8r4OyqqQN8krKaUo/OJmUNvCQc+42kjPtbHbYW1nOEliqMgupoIyhNn4n
         ayvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796467743; x=1797072543;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bSh8tqeJVIit9HjCYYR1BZdJT+N9NEMKoYEzGYjsJnA=;
        b=E4bk1pufAFPmHWupo1p5pGFJUjr9rMPojr3QULqO2XYWsW24P4jHvr1H5bpqydj8Ub
         fj+GKTUfJYgICi2IKpFF0bkARMR0InwjcOMXb/ApORYLrpvaAtxzNfkPdyYCXw2VmUFM
         BiwvQ/Pci3PAncNLq1ix5isaH4SOr6QTg83QxEsENXbzrd50Ox63Lm0i5ugUSGA2+heS
         akS3ai+RSbgc8IsN5kX1CkaRHpzWH/h3KTR3KTa2YHThD6Yw4poAxuUHiGDWyiUVRXNL
         MvGKbAL1b4IcrWf1gTS5dY+6eY59JqX6j660CcmNmzqUhfqTDvYSmdx92zBm5dpnFQmC
         srWw==
X-Forwarded-Encrypted: i=1; AL+hErFNxOjxp177NNoXxM3ZrvUZwhWVU/D8WKj05nVS/NSn12WXqnrYSi+P3fpl4jOBBuuW+3+JVB8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9p5b/GYrC/qQl1JlkyOUgRVtlOR1+uRTf+pi2u5XsgnYzmgyQV
	Gj/nkLVPMfmU9s+8ZNdCeA+f/ScRU1nK+mpekGzPpViDeDIJ8buaoHDR
X-Gm-Gg: AZFdTZepJ4IeXXXCtIeNSim69uyDFKcdCTKHkmETm2HwhYGeaia0Hpodafu4mm/sebA
	kqrGtsqWaW3XuvV3KnfKPpo+fNpfbfJvJz0rWycrKUg0SU3EO39jwma6GDRvCq2UaL+kU87xUyA
	D83QwQMHEnaP0kRxfsbN8Fm/9FwNFhY8aFeeESYYNlttQXzUx8TWKimENrHzte1RRkvJ+7+yPT8
	ZdRp3wfi9O+KHRL57/SGLDE3kJw2O1vpecj1HgzRwG821N6Jm/CCkYQ6gYSmbzH7f3lH4rpoAZl
	ghKc3YYZ886hj1cfH9ud7c0bvYXH0N2i6K+9DXtVJuvDYtx0BYN8PuzItTNc+yjueaNys6OABtJ
	XdSVfOEq6NPTF1erTykLRy3gapij7dXBi2lTQyzz0Kat5Y64DjwK/ky6t0rJ2sxlMuI43FaMmo5
	iC9MlQCGf/onYT4+MTu2WToepBN0MKboo1owGZtjwRSCaxkCJClipb9CH6CmnosAoXJKnK8GrQH
	Bm9AloTypiV1J7B20uNWxpiY6lJm2LtBWZtArC2644jKR0vFlwDxWTC1R9QB5aiUUkXUgU+K9dY
	XG/mJBTWVKEzunbjD7Dti3jhyBQuQ1emp65fogDoE/PhqVnHJelL+BANPJPc84M9xg==
X-Received: by 2002:a05:7301:d80e:10b0:386:c666:ec45 with SMTP id 5a478bee46e88-387520b0361mr4515274eec.12.1796467743225;
        Sat, 05 Dec 2026 02:49:03 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd32sm16908941eec.9.2026.12.05.02.49.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 02:49:02 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: Pavel Begunkov <asml.silence@gmail.com>,
	Keith Busch <kbusch@kernel.org>,
	Nicholas Carlini <nicholas@carlini.com>,
	io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] io_uring/net: restore msg_controllen on compat sendmsg retry
Date: Sat,  5 Dec 2026 10:48:53 +0000
Message-ID: <20261205104854.1207958-2-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
References: <20261205104854.1207958-1-hang.zhengyang1010@gmail.com>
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
---
 io_uring/net.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/io_uring/net.c b/io_uring/net.c
index b0d508b772ce..0976e25b9d80 100644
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
2.53.0

