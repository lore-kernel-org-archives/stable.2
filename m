Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797366773;
	b=aiI4+NO7mG2Vf8ylSgv0BdEqML0HF/zsh77v9gKKtX5PTfaOeN+GLUOB94RHnLCGmANa
	 4aO7zloo6k/LQSS3zNKXAWrTftQq2V3YXT9SHoiHnklK99T2ns/9rzgReUYNGocAUS0/Z
	 WYs9n+leFcR/dZ4vlYSOWtBHuj2Yi/a+0ML3wAbephM5k3pB/vAFPqrDemtlrp+k654mv
	 mt7X5Z51MJMxBsbUnXx+d9JcOvBwEiFnXmP4+RO/wLHzrtftJ1FauOhOyqA0DMHsKRPhv
	 X0BJY6bkL9Hg6pqObiif7TPO+6N7g90v8HDoga8h8soJV8ZsSq2nbiHXx5trG4CSHRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797366773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=yFt40M9gw15yLw81AccoKZtRf0/ceCFD4UuEPFrxqJI=;
	b=jfzBkvJrgfFW9/ovvm2qTc6LT+xBpQayMBJm8ppyWUKgrCbo7snoIqiZANXeIAaz/Hwb
	 c5e1sobeVi/bE6PVPv/Uhu4mvbJSzMJZFrWsoZcwLSAQFtM3DaN8k0vii3CW3Tt0lmQ/E
	 lC0GozDnHR1iLi/2yyWU2AeNkjOr1bVXo6YcDrnIgkcet7eEIodU7tqgzqmFb90ZALLz+
	 BjEK9NJw3sDzXus0ZOkvLsWgEUDu21kIjgMBVCnj9P3LVHzsFAWCgxYV861BAUxXmbhT6
	 8eu/6iYCuVTT6kLOwKmdLv6zELdLV5y3PMN4VZGmj5/iY36zkN/RMUcanhBV1i/RvSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgyhYIL9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66DE2606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 20:32:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OgyhYIL9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD1C01F00936;
	Tue, 15 Dec 2026 20:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797366773;
	bh=yFt40M9gw15yLw81AccoKZtRf0/ceCFD4UuEPFrxqJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OgyhYIL98r0JDm3UvOgyVyEJCOpfddaM/r/Yu8gevVHdrV96Ezjn7zkZY+uB9V98B
	 b+0D6dkyux4DZNMEFpQfXfAC894Ka4HrLbvJKqizFva3/Hv0JwanIZy/xRnniroy5F
	 Ty0jSOmHzuZCTFLpMK7cqkHu5kZx5V9K3YOOLaBFsKXqMckww0N73ZPbUxqrtyO1RR
	 YtgWNp/QVZGxfAqJ+wUg2ldlB7V/3bTLVn2pnjHpsy6+2zF7yD45WOE6VcxmRVFJm0
	 8hsVcOTJ5fyBDv/2tPfbnhU52X9EY0PM5pH20RpMQS3std4nkAEWXzIop7fVrrDPVZ
	 hkFu60dfI6msA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/3] rpmb: Remove usage of the deprecated ida_simple_xx() API
Date: Tue, 15 Dec 2026 15:32:49 -0500
Message-ID: <20261215203221.2078394-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121512-earflap-presume-6bd7@gregkh>
References: <2026121512-earflap-presume-6bd7@gregkh>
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

[ Upstream commit dfc881abca4247dcf453ce206f05fe09b51be158 ]

ida_alloc() and ida_free() should be preferred to the deprecated
ida_simple_get() and ida_simple_remove().

This is less verbose.

Signed-off-by: Christophe JAILLET <christophe.jaillet@wanadoo.fr>
Link: https://lore.kernel.org/r/df8bfbe2a603c596566a4f967e37d10d208bbc3f.1728507153.git.christophe.jaillet@wanadoo.fr
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: e0696bf65006 ("scsi: rpmb: core: Guard frame requests and teardown with mutex")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/rpmb-core.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/misc/rpmb-core.c b/drivers/misc/rpmb-core.c
index bc68cde1a8bfd..ad1b5c1a37fa6 100644
--- a/drivers/misc/rpmb-core.c
+++ b/drivers/misc/rpmb-core.c
@@ -64,7 +64,7 @@ static void rpmb_dev_release(struct device *dev)
 	struct rpmb_dev *rdev = to_rpmb_dev(dev);
 
 	mutex_lock(&rpmb_mutex);
-	ida_simple_remove(&rpmb_ida, rdev->id);
+	ida_free(&rpmb_ida, rdev->id);
 	mutex_unlock(&rpmb_mutex);
 	kfree(rdev->descr.dev_id);
 	kfree(rdev);
@@ -176,7 +176,7 @@ struct rpmb_dev *rpmb_dev_register(struct device *dev,
 	}
 
 	mutex_lock(&rpmb_mutex);
-	ret = ida_simple_get(&rpmb_ida, 0, 0, GFP_KERNEL);
+	ret = ida_alloc(&rpmb_ida, GFP_KERNEL);
 	mutex_unlock(&rpmb_mutex);
 	if (ret < 0)
 		goto err_free_dev_id;
-- 
2.53.0

