Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254884;
	b=eZAylU7aFTWyjVAWbzpg9MjJIP25VNfq2DPY5i6maphguk8oj1kmV2H+EmO+FUx3SpuE
	 9MDA+zC5gQWNPM8juvDwLwyXI0esFdvh0wPJjbfeF0LoFqzXQKQzNw882xCDV3e+W4As2
	 /l1JDCttQUzWxTaHYqCOZZFjNkF6LTTJ6jLV4dfnO+hmnev15N+RrcsVO5jxrAJWLnUtk
	 AnHPObUuruTgng2IC2O8Xe4JjY15eyIq2smTl4JEpWD5EMmvgu0Zw+IuED7PP8CoiDhxs
	 lQhA8CzosES3c5KIKiWYaZCL+hZzg1eK8MKn0VGB7YGzG8S0gLoxIsLv/1JUidWG+uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254884;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aw8Qu6BcfJzoofy9w7Yd87GlHGESlfY2FBT+yapsqg4=;
	b=3KSr9Yp9WsOgvkEBbH2F1lyhkLtcXPFY28JwaK6dz6Sozd2ccdWCP2LHuquygpfVzz79
	 j3ywZ8vkO/eEFrG16X+pv7UIkhfVCuni+ThLjtQ809VcSRYIo8D+JqI84pEVKR+vfVXbo
	 J+9G5Xovotzb/tEt4ddbkb6TQODHgAb9QVduB1HULkfHirfbgc1iPc3czy617WnD6dj/E
	 chNtIl4Ov8OaU7is4JJ3JAEz8oqOuRiBwgXXOxRXJZ2KyMzLhddMItFzQZiY1S1SmavM9
	 D/xuoldFMzdYbUq3vRsDkRoySIT4fC/l5HJxPEF84tA5c34eY3YAZ470y7lk56SjFng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pKY2+qX6;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF14606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=pKY2+qX6
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-86649c36fa0so3550873a34.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798254883; x=1798859683; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aw8Qu6BcfJzoofy9w7Yd87GlHGESlfY2FBT+yapsqg4=;
        b=pKY2+qX61tODEdYl99p8nkKQT9G/pNirc4KX0jK5o9wGb7z7KY+dtpdMBhwTANsip2
         CdCYzbGz5ccgdwi5dK9CFUecrY+KD1CW94MXaS1pLEc3F5gUmPfevieNUGAR42IOVI8G
         OEf59zLeyDM4sghv8jBOMwWoXa87ZfPQm2JZ3fxChcmC+xTHQZXiGZy+sSTkNP64c5Cd
         rx8wy7BHu7bUqy2hBIg40eTHbnBOdEddxKhrNSlNrHlkl6q8pu30dkK4mgukFBwsfLDt
         O4hjCcPUsljO5JRU5SuU99n+d0wBdqhEWsObJ+Z32PdrYOb1TU28E5C+NIONbJrLDTj7
         vIaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254883; x=1798859683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aw8Qu6BcfJzoofy9w7Yd87GlHGESlfY2FBT+yapsqg4=;
        b=fo1LJAscZhvNLGZ68t6EScosksjTbBB14R78ot5NRdhIU5IU7WYijxZq3i1GY88eDZ
         JGQgDJYpv4BbQF8kCVh47a53zNKJInln9s6IIfxp3csLFlfi9SJKZ2nh+Hhs/fKRW5rd
         ovreyZF1QOEomnqc3qGnJtOt3ZTRqFBlCRV1QdBbYhU1jdFHrEQQQw1XAAdq1kvodq6c
         P2e2/xKgmRqPL2vFotIp/YzV8mZzy6dhZUK710hh/asdlgMO7Dbrntx9lvWCjUg8m+4K
         lCgPfLwJkP04Y2yUrZaZZ+q9I+F7e45BvQaXSpfx7ecX++Yk+nVTRmMvbdw24y866tzB
         PKYw==
X-Gm-Message-State: AB4q+uFn2StmWcH8EAGnETlRrSY9utqOdnTZypG89cI3d3sWvkGnRjC5
	5PI7mZSz37EbGslwfeSl7/k1/q1OTm/MGyaLxNukll//8Pb/KT+sKpEycxzy09u7o3pSTTqpJs0
	ey45+hes=
X-Gm-Gg: AZFdTZc9CCuSe7Vmkv11iL54eLDSmjXMPt7Bjctd4QIhxV4Hyfus43PDNdEV5OttMxb
	3ptZZmiRMnnW+p2pErykzlnBE0PiFmd6HsXGRh3OREO4ynUj8XGsck2e6lqVv4qCEHkJR1X3Fys
	sxsaN6sFTqwztk92aVScoPd/YGafOZnXIeGI489asw/HAgQGw/zo7+PKpGkMG2mOHEZIbWLKIfw
	TWhaxN86Z3oOHC1hcIxEZ1BxTmsjtczAGWpLZUeKSGWRzdLA0h9I2AuZzDuKI1YvHu3ecYTJjdw
	o3iouCbDtZ2YcDKDppOPKSdjfPdTc/3ZrlMIdTtDUh2y9vYpC3Q+MBRliFQdGpLkGojLiq0ySva
	/xCmnYzdWzTa4R+TCGjPi+4TcGDCHnQ3coJdQza0EKAW2YvSwDy5NoOg2Pdcti80CGTxdtBC5Zh
	puQB+lhUUWg3kIWyFVlSBjovaHkUZyk/1yNY6sA+ZpEpJ/dgLoOrWB8RU9haRT8R0Sr/rgbI4TW
	eLN1evcoCyX4CfI0wuuh23tV4W26KbNhNZD7WXYtE8L8inEshCKd+qFE7707cfFXx2lhi4E5UKK
	uaK7ZfY34ixYW95yJbIvJa3IsspNiLHTlgNiAx3fuZr4058kC+qe0dNPIeW55hPxukoB9SRCTIz
	jsUC+r6siF2RLbv0/ZiWvAvKMQI0N9I3KpRjPWLDWSn7eAOs3mbvhO7HqYg==
X-Received: by 2002:a05:6830:2b28:b0:862:cac9:8ed5 with SMTP id 46e09a7af769-86683eefd93mr7894179a34.2.1798254883224;
        Fri, 25 Dec 2026 19:14:43 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866689ddabdsm16958206a34.24.2026.12.25.19.14.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:14:42 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 03/21] io_uring/fdinfo: don't skip the SQE after a 128-byte one
Date: Sat, 26 Dec 2026 03:14:15 +0000
Message-ID: <20261226031434.3144574-4-axboe@kernel.dk>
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

Commit 16f74d61bdf2293e61a482e9599d4d3f051af579 upstream.

For a 128-byte SQE on an IORING_SETUP_SQE_MIXED ring, the SQ dump in
fdinfo increments both i and sq_head, so it moves on three slots instead
of two. It then skips the next SQE, and the dump goes past the SQ tail.

The i++ was added to stop the dump at the tail, but the sq_head++ that
skipped the second half was kept. Drop it.

Fixes: b59efde9e6c1 ("io_uring/fdinfo: fix SQE_MIXED SQE displaying")
Cc: stable@vger.kernel.org # v7.0+
Signed-off-by: Hang Zhengyang <hang.zhengyang1010@gmail.com>
Link: https://patch.msgid.link/20261205104854.1207958-3-hang.zhengyang1010@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/fdinfo.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/io_uring/fdinfo.c b/io_uring/fdinfo.c
index 30027fd46045..fd8703d9503c 100644
--- a/io_uring/fdinfo.c
+++ b/io_uring/fdinfo.c
@@ -125,7 +125,6 @@ static void __io_uring_show_fdinfo(struct io_ring_ctx *ctx, struct seq_file *m)
 					sq_idx);
 				break;
 			}
-			sq_head++;
 			i++;
 			sqe128 = true;
 		}
-- 
2.55.0

