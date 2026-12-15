Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366774;
	b=xBA0bG28Xc7Vtukwyyq0Oca/5jeOzQAFxLD2OKR8UEN5k6ml+pBlZHunBRdMhQnh/b/R
	 xW1GKXwsjYkPNxPBRS3nLtmGKu/rBwBRUVUarBkMWYlbOyPafmGqWmk+kDnyMrVDW3Bqn
	 4mjtiqR8n6Yemb0C0jxTAOXHzNY3EfAMSdKRTJmzi6FSIMwUZ0/kTIGCmPwLtIQjVJsS6
	 VExvoLIMf0drWI6tkEO9BZ3/O6Ml+ESBwOiqup+NRCigeJwzYmAsS142gJ3brGhg8UhTt
	 d2OKkg0ZT5SAsBQjx2h+ibFopVJXzrDSGhi19ShlyLcM7VUqkA7Ts03eSmo4p6f5u1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ncM4YygvmI6xG5U/Ryp83EJ9IJyDvEeX/hmS7X1P8cI=;
	b=LTHLKSuG22mPSNX53q+DsmYN+GDpR3PNJs8UGBwZ7UoAy9qRZpU5fx8mdoFuLXwKRbAd
	 JqnSrgZF3Xr5hSP5AaHAXZabevmz9FBw8yA5VP+/C2MyypuNW6zoRBWLJ8dnx/oJbpmt5
	 W+wqr0jpkk9Js++q6EdNmoa2OIBBu8GQ1kbfHFZvQvJCLv91bl5B8P7v59BHmcVtsBdB7
	 DCaBULXzxDVsvzsO0K1itjK57F0dRcZTC6WoulMJ8zxyVuNRwVAy9THUtxeMPLXlzYIwa
	 5pQWKDdJqFKRzuABwLJY+Ua6uJNdWIFJUlIDDlz3sljtDdLK99tD81CtBsp3leLZ6zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcnzmhm2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCF2606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kcnzmhm2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 874351F01564;
	Tue, 15 Dec 2026 20:32:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366774;
	bh=ncM4YygvmI6xG5U/Ryp83EJ9IJyDvEeX/hmS7X1P8cI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kcnzmhm2Wb5WQmwIFqA8u007/PpQ872XvY5iNS7vbShuxicHtHi0k61l5DX1hsDMh
	 V8C0xXc1HzfL3lg3/8qdmIox43sZYspjwWYNW/Y9BRZ8J/a/7nMBpCWlJlzlmceKAG
	 G6ualW0B3V8jgunBUAd8XxvpDAZwMBfnVnKQkbGYSHZ15pbA2AsF5OOEV2U2d0m9SG
	 ul9ILWFaQQpu1QU+DAcJkpeqGJHtHKCQmUDKBAycoFPrdXrjCSn8OfudBt6fU9gCnY
	 6JX49Ila2yxxsfk8D5rXzJwmBB0TJVNHmEJUMSRIq6uCPtlnTU29Zo6gT5J0G/G+Dl
	 DwWwv7Lt83v3g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/3] rpmb: Remove some useless locking
Date: Tue, 15 Dec 2026 15:32:50 -0500
Message-ID: <20261215203221.2078394-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215203221.2078394-1-sashal@kernel.org>
References: <2026121512-earflap-presume-6bd7@gregkh>
 <20261215203221.2078394-1-sashal@kernel.org>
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

From: Christophe JAILLET <christophe.jaillet@wanadoo.fr>

[ Upstream commit 3b0889f95789aa90b0f1a6921d5d6b151f2e53ae ]

There is no need for explicit locking when using the ida API, as stated in
the doc related to ida_alloc_range() / ida_free().

So remove rpmb_mutex.

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Link: https://lore.kernel.org/r/b1fcc6707ec2b6309d50060fa52ccc2c892afde2.1728507153.git.christophe.jaillet@wanadoo.fr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: e0696bf65006 ("scsi: rpmb: core: Guard frame requests and teardown with mutex")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/rpmb-core.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/misc/rpmb-core.c b/drivers/misc/rpmb-core.c
index ad1b5c1a37fa6..2d653926cdbbb 100644
--- a/drivers/misc/rpmb-core.c
+++ b/drivers/misc/rpmb-core.c
@@ -13,7 +13,6 @@
 #include <linux/slab.h>
 
 static DEFINE_IDA(rpmb_ida);
-static DEFINE_MUTEX(rpmb_mutex);
 
 /**
  * rpmb_dev_get() - increase rpmb device ref counter
@@ -63,9 +62,7 @@ static void rpmb_dev_release(struct device *dev)
 {
 	struct rpmb_dev *rdev = to_rpmb_dev(dev);
 
-	mutex_lock(&rpmb_mutex);
 	ida_free(&rpmb_ida, rdev->id);
-	mutex_unlock(&rpmb_mutex);
 	kfree(rdev->descr.dev_id);
 	kfree(rdev);
 }
@@ -175,9 +172,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 		goto err_free_rdev;
 	}
 
-	mutex_lock(&rpmb_mutex);
 	ret = ida_alloc(&rpmb_ida, GFP_KERNEL);
-	mutex_unlock(&rpmb_mutex);
 	if (ret < 0)
 		goto err_free_dev_id;
 	rdev->id = ret;
-- 
2.53.0

