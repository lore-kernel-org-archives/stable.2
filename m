Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796482353;
	b=l8EZIRgtybb0QbURPNmIhZYNzMlzAr/mIg1mlCp42ZjM715hz3Lhvcuak/l9mnyk+xof
	 VuNS74rmCbaN6WieAEwDiO0HEf/gUTVPZtTpUHZPxUz+st5jeui0RgE8gk5RCXaAjkus9
	 wZncsmaF58lqmtql1+qqZcWfe8/+a3CEPsEOgfdf3ffCtLbUgnKbwn2WO1mXS/aOPT571
	 sH/BjnYtITLleTKy3cTu5gHv2KIrmWZ/Ucat4Zr9VN/NNhdeAxOeBmjqkSwwOF4T8pC19
	 198XktMS7r0T5OaBUn06WePq/+buZ4Xp6vjjqDApe80lTCMowjroL8/a+0IgfjlBkWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796482353;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TcH4JiGsolz2iaBgHHXip085RjEpNdSHulDXw6QCOZ4=;
	b=FAMPB7JmzSQD+2z5kzQkW+kGDenxulB2wr3KGPsIvNFjnTT7BAp8oWMAs0GhcgAZ0Kx1
	 33CzCgDq2Ifs6CaNfuJ+EHvdQdDE2aquymvPWmiFLnxqi+kH/HQGNMHEVnXuhPJeaJYlM
	 1Zlz8QcZc02+L99r48kfkyN4a13EVR7VKQSmCAis7XJ9YtU3iGpCR4LF49Lg9qvML65EJ
	 Aq7THb9k8gBSCRMcTTBOidoOjp/bBC0WP9oRSdtbsneu3hENi1hUbucP4mVK/vfxGnIxb
	 JUjAZqPZyzbIz5nOqraofVBKkeI/vIuRSbWQFjvhiKoh8abM1/cwsG1J9s/mJwdPRnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zq5RLKtg;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D55606A32F
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 14:52:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D55606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zq5RLKtg
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cde84cb8803so751358a12.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 06:52:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796482352; x=1797087152; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TcH4JiGsolz2iaBgHHXip085RjEpNdSHulDXw6QCOZ4=;
        b=zq5RLKtgJg8frXSkndL9sMSrbF6F1m2QHrks+CQmsIlaTs8tyPkApjrTJOLA8Jp19X
         eoPpZsFcUHSswmgAmg7H60y+TCNxK2RT8scoT7Grn4ee+w+WEFJ1vBo+/nij/sTpahWN
         tzOkuemNi4q26LCwmBMaNS4rjgEh/NzokUEw1Z7GaOVRx+HrtWcQxfazNgtAjiB/mYRj
         NOY5KW7CtGVCQVYttLNqY8j4JZCxC3kPmvVy9ARdj0NpNLktL0xQ+DHMvRc8FLf9FaD5
         zm1TeFCh2R0OftWV39PY3IhGsDA8R+ZPpvT2ncQS8Thzg4zUt2mh4u9f7QQfHMEqCXiT
         9Psw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796482352; x=1797087152;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TcH4JiGsolz2iaBgHHXip085RjEpNdSHulDXw6QCOZ4=;
        b=E6/4cRIDHoAdJpCBdjwHM8oRD7KLttX2SD6Fz7zBGB37cc5AlWpqPLcBnU2nyQB+jA
         bZKJ54cQwEKrAahGMVWep2aU7G+U8YtH+1I9rTH8iSexbTpdRTOOApTJZ5gsvRd/X6n/
         vI1nj3moUomyNubWRDc157gUVvpbfwbJQoAVXWjLuKam3MYOLR6lUmSfXvpF+ZynHhJK
         1+Qy+7jv5YFY/mkBur63NPImDdiYZDH0KHBOnBK+lVdgI9P5Jt4Bk84TwmHSR0YimZwC
         Pjp+DHDDw1SnAFNu9879M8NH5MbLEhRlPhy4BmeQANs6f/28Lx2jJV1o0Z7r3e+uQHLP
         6bkQ==
X-Forwarded-Encrypted: i=1; AL+hErHH6a5BCPNtdE38hishhTz8d90zZ5mQ/YRD1d/1DmEGgXhsTMlQJbgEYE1R2uyhfXYqfv5GcgI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a2CN0I4p48AuZSTMunzJNHvE1Hp+oBAKhMgjEbe9yLg7bQoyl
	v4FDqLymyDZCnv2Xurba9b32ClEhU/sghVWYzwrEsHLAULBt+QQanDJS
X-Gm-Gg: AZFdTZeM66QoYcy8wQcqu7dDplXLQMmb4yW5+zrMJp3La8hC2/5bJWqfbWmav6D+Qxj
	3XgM/QgG+jv7/XbKodL52SzxWK+cK1BxQJKMCp6XjfOgjd4tzLl9MkcRZ0CNw5qobJhRWm/ymzl
	1ZWi8pmX8JB1ysyhnrO0v2xJoES/cpUkV6eL9b4CnoW5iMjz1A2Rc+vA7D8mKq7fGCAX+PVahTp
	EblPDkzRZz7jfD9NCnh9C9ODqoeZSvchkmzEPGx7NsdtKZPig55R/S+oQHy6mjdKxZpmFIph1F8
	d+l/Jtpwoy6D4nSidty8GzRKV0vyj8kPPNz657AQWd5luR8UcGXE3oPz/p/JkMceY4aNPK7SI6Z
	lTWPOf3a8GG98yJ+VMOh5CQwHDjDozO8qIMHwHln6Z08GFz2cRz3f2LEk6bBjb6PWyTp9ao3OkP
	9HB8G0C0hXAH+OtoPkX7S83Cde+dk8EA4N7MSUGOkeKSWgmz8ZSt4nq8OgFgeBxQl2VUAUcycJD
	GLQzYKndsV8RFyu3W8nToMtlPYpMJysVVxhLx3oU4UHHsft66LqmZGfMwPH7mtC2RpD3yxV17zz
	i9ytQG13Q+Go9bBwyHYcudZgNEne4reHWUSLQMM2eYc4yiNMsxz6KqE7RP3dpM87AgiCCb9QB/Q
	=
X-Received: by 2002:a05:6a21:8801:b0:3e2:47cf:17f1 with SMTP id adf61e73a8af0-4156241cc53mr4453595637.51.1796482352438;
        Sat, 05 Dec 2026 06:52:32 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e1730sm3010036a12.23.2026.12.05.06.52.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:52:32 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Selvin Xavier <selvin.xavier@broadcom.com>,
	Kalesh AP <kalesh-anakkur.purayil@broadcom.com>
Cc: linux-rdma@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] RDMA/bnxt_re: clear sq->swq pointer on error in bnxt_re_setup_qp_swqs()
Date: Sat,  5 Dec 2026 22:52:20 +0800
Message-ID: <20261205145220.1712012-1-0xbeac@gmail.com>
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

In bnxt_re_setup_qp_swqs(), which only runs for kernel QPs
(!qplqp->is_user; user QPs return early at the top of the function), if
rq->swq allocation fails when !qplqp->srq after sq->swq has already been
allocated, the error path frees sq->swq via kfree(sq->swq) without
resetting sq->swq to NULL.

Both callers, bnxt_qplib_create_qp1() and bnxt_qplib_create_qp(), destroy
the firmware QP and propagate the error back to bnxt_re_create_qp(),
whose free_hwq unwind label calls bnxt_qplib_free_qp_res(). Because
qp->sq.swq is still non-NULL, bnxt_qplib_free_qp_res() calls
kfree(qp->sq.swq) a second time on the already-freed buffer:

  BUG: KASAN: double-free in bnxt_qplib_free_qp_res
  Call Trace:
   kfree
   bnxt_qplib_free_qp_res
   bnxt_re_create_qp

Clear sq->swq to NULL after freeing it in bnxt_re_setup_qp_swqs() so
subsequent cleanup via bnxt_qplib_free_qp_res() is safe.

Fixes: 13f9a813eee5 ("RDMA/bnxt_re: Refactor bnxt_qplib_create_qp() function")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/infiniband/hw/bnxt_re/qplib_fp.o with W=1 on x86_64
(0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64 KASAN QEMU
guest via bnxt_qplib_create_qp() failing on rq->swq allocation followed
by bnxt_qplib_free_qp_res(): before this fix, KASAN reports a
double-free in bnxt_qplib_free_qp_res(); after this fix, 10/10
iterations unwind cleanly with qp->sq.swq == NULL and 0 KASAN, BUG, or
WARNING diagnostics.

 drivers/infiniband/hw/bnxt_re/qplib_fp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_fp.c b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
index 5301e4f21..aee7407dc 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_fp.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_fp.c
@@ -832,6 +832,7 @@ static int bnxt_re_setup_qp_swqs(struct bnxt_qplib_qp *qplqp)
 	return 0;
 free_sq_swq:
 	kfree(sq->swq);
+	sq->swq = NULL;
 	return rc;
 }
 
-- 
2.53.0
