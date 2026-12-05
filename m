Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464079;
	b=pDJdK7RmiypC+fTuJ2o1V684ddqMPqGd4XSz2kug3hMYdlReFF3SwoCcvGl9735paxWl
	 lW8L2OzNG+31OUy23lxB/nQnMXVGSUn/Fw92Bb2CTx0lrXPgo5L7gMUa17axkSwe62vOh
	 zW3/l029j00QpKYVZ4USPLBN9jh5CqHo0iSyVyIPFzxDdtEvxeS3cOMps8LV8hBQ7oKQq
	 xJiXkowFYXb2bPAdlDqsxu3LfR3h3RcyC8Zi2s2oyStH6FQ2yl6AWGdHPnnba3gjcgvrz
	 +71uqzHmoWeMWs6kHu0AZCLQavZdNnTJU2WyzZWmrOSKwTJtSBCcAh+Yt2QI2MIsrZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464079;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
	b=uJOLPJT0/JLNRjdi50B9jMXPo2K4kOVD4uHCmaDIXHrpxHZtzyfCECJBJLWkX7vIyiPF
	 oCAYmvyaDZSqfOB5ZpDoC53i1j1DyvQ+tUnFHPblTl/KlqUG8SJKpdwxREn0dv79k9IKo
	 ecDaUGlcnmyj0SZ4yi5Lc1tmZpJwyS8+ZYRNUPJwyonfDdFZ7k+ffsMeIXxCd/uuyg8DX
	 Stw7giwMwdUWDv0h69c0dre4T19azCEoj28tXA6vXS0PvnUrq+qQk+obpVcHZOic+PUaZ
	 yy3wH18+BqnGkF3BJr9dMrjjLBPuFYfzGoNZetPZpHcT0RneotOlLppaHZG2u9A8FCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIFJ9vZC;
	arc=none smtp.remote-ip=74.125.229.132
Received: from mail-dl2-f4.google.com (mail-dl2-f4.google.com [74.125.229.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1C15606A330
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 09:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1C15606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NIFJ9vZC
Received: by mail-dl2-f4.google.com with SMTP id a92af1059eb24-1b573ae2265so279597c88.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 01:47:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796464078; x=1797068878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
        b=NIFJ9vZCbvc5mVm1O4BN49jJ6zR+lHPcozBVH4pNs44ITlfVvgIxxKPJ6LHuorGR4n
         YZQbm2sAy4w2Kgp9rRF8djksjGR1nOd4DOYWTDOy0+fEs4DyZCR/b5W3JGUrFB0zVqzF
         9ZuMhi26R9h1B4afsKQDAemIE1BZ4536NEhMdgYEaiFb0YiFgmz99WzJBtQ3rfS76wqx
         z6eTs2bpRS0HWcI6UQaVhUFF8KrVjds+IPx7TzFXCSfCFEdAz0AXXpQI3LU8ULbAOENG
         TfT7QzaPyf9sPh6o8KKRZzXtLtYuF41TTgTJboJJQgB7TQIaq0FWtjfiSlxRlcaGKyFP
         Qxkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796464078; x=1797068878;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v9aCIWjSc1SiEsV0v2DpVxO2Zk9j3bb/CJxIt4wDFWo=;
        b=CkFWsPJZJ37Iy2XwA83cmtz8S/Egj8c5UkCRQlY35jZ3wynpVi3O6gZAJgZK4J7xXF
         d8phjEeeWlxqTHWDe81G/KZQ9OMvmYdPJ/VFje+ODk178MvQAGafQcSCxQ6s7ju6d9V4
         czeU25LjPS8PSmx39NXtRs2+y3wdUnXeBEm+O12fiE7sT6Z6f/KTeaa3WNJWzO/tZm3W
         pfBww9xzrZN4lh9GFUkpySKfz2DHdlr0hy/5JrEz6x2BGHViV8X/4YZh4lv11XtP90a6
         h21FURwgtUZn9j7lvXVmjMwItrJyP0zj60L/zSInCGBN+QqHI6yG8yPbId8XRRbEUWND
         QLqw==
X-Forwarded-Encrypted: i=1; AL+hErFr1TOc882rXRDKXMSxs6U8UpWcAJroOetgdtb8hNnBX9GeXPFkA9bkCpxmDpXgkYbiJr3kiqE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8kkifnC73T6pODCS6EQiNVGnmeswV/5qe5o2vSlIa7Z9Ms4Dg8
	Yez92fBIoVs3n3ySnhTyjjAyk7OyGdJur/aL1UMVvQnH3Xj2JpVOzM10
X-Gm-Gg: AZFdTZfx6olORXJft9M64lw4puTMv9kH1deGEB4JB79kmOQ59YVs1B3wgOEo9PL3nY7
	w6sssIPb3gYGJXT5LBWGIzLNCQ75O68nO0sJJaEBY3lWsZbXnG+vcnLbEtmvVvS79QoDo8th/tm
	GdgdPWE7JzljK0vT9J/hrI1P3on6uxXVnnsLKZB8Ndu3A/DwSiLMBPCI9Z+1oDsmJcB8hn9PcY0
	j5LmKmgMNmpWcDXSl4L0YmCVQ0rSTm+NMj3/r7pxqegj1P7D3X0TGFEPCYGKW3FzY5P5cOkunfB
	OqJwuCUG6lU/pU5079PLUdQgzM1CBfxMWM6+Fg9fnInRd/6A7M1g2Dxl8pUr74QKmIDnnNWIClU
	FxkMLE5a04fFiQFaZ6Z6l88I6DvgEsPYE9D3KSnMHyNgxcMmWgnGqtwqxbxtw1OSSXqBkJbzpY6
	zsZngr+4E2uyJmIDW7KITBiwQPIkOWSTLrWlySLQiTzlwG5ANGwCp/+riRAYwv81OvU8IZibSj4
	JEK6oyQiqVPR8LgDFo8pFWdeLEb4Xi3rAk9R9YsKkvO3Hr/pA1qCqMMUgdY2CTFsAdQQgrUgLbX
	fnlcODq6GIa9LviIWQWFQVsmLzC+QI5OaMqHk+SwWyWX4miNnPkmp7Vaeps37u+4QJtwDLU6me1
	rQbCvzQhgqbSXXPiZZC1W6imWfjuGCFvjDTqAMwj9
X-Received: by 2002:a05:701b:2812:b0:1b2:4c54:d976 with SMTP id a92af1059eb24-1b5d7253e1fmr3619549c88.31.1796464077915;
        Sat, 05 Dec 2026 01:47:57 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm14768310c88.7.2026.12.05.01.47.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:47:57 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>
Subject: [PATCH can v3] can: gw: reject frame format changes in UID updates
Date: Sat,  5 Dec 2026 09:47:41 +0000
Message-ID: <20261205094741.38176-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags and hop limit, while cgw_parse_attr()
selects modification functions using the flags supplied with the update.
A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

As in cgw_remove_job(), require both the flags and the hop limit to match
when updating a job by UID. Changes to either setting are ineffective
because the job keeps its original settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
Changes in v3:
- Also require the hop limit to match on UID updates, as suggested by
  Oliver Hartkopp.
- Add the stable Cc trailer and use the CAN tree subject prefix.

 net/can/gw.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/can/gw.c b/net/can/gw.c
index 8a5327d8a00e8..a46f781aa67fe 100644
--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1123,7 +1123,9 @@ static int cgw_create_job(struct sk_buff *skb,  struct nlmsghdr *nlh,
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}
-- 
2.50.1 (Apple Git-155)

