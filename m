Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985754;
	b=Hb/Q3qk5kEzqzmtMXvjY3aqja2Uhfash3MfKPdFk0I6uxKHOeH5xgwwzor5mGqnU1rLJ
	 tZW4T5TgA9NZIHacPEuj/WJa+Zk5Apq9tpQZsMrStnHFePyVsGnzvmFmOYxTy9CQ7rSS6
	 b2MFYK9XPno6lx7TPZymotgi2EK5e5HR8ulOTwu9NXN5KKVZ9uhp5Uk8h6VLM2o//Bk49
	 BJ8kNY/tgUOnyytIb9lTu7p1BD81D1+s7dz9CAT8T2/y6dK5dMXB0MUmkhPjn+0hqc1eI
	 VVn2ZInmSfObI6b/z+veekpkYYnGJ/pjqsDLZspkaiS7uJXaAmNRpw4SO6Ov8BawHKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HzD0KDVvoXscuLS9fpyIEyBkjhP5WyZEMYkTtlib/pE=;
	b=TpCAuWjWgLAWnGBY3UC0GkgLeIaawdRvIKG4W3CsDGDZZfx0B/wnakbzv2EgFQ/gPMnT
	 8XJGWftveKCxdA0HAsUn4u5gyFpqsnRzlGEPR6af7+Vfa4Fsymh9hoyddSXmhq8NY9pMq
	 ulkt2wnOmJ56WATqdRrcQ9hg6D7jmjSK0ZD4WKKDSfxJqLo0D0g/3m6Np2nXMeaQQ+8Fl
	 1SBdqNqgW01pxKR7rIIbHBnthinTtuJnTNK0VhedGiSvQFJ126dw89vE6dIaGabXAY11C
	 xLWoseFp9BugK34iwDkrraDtCQXyzNcZbvtqlU2H3+uEXVHHcqAiPtgUcjlCDDbVtDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzFDK2+8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E99C606A32E;
	Fri, 11 Dec 2026 10:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WzFDK2+8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBA291F0093B;
	Fri, 11 Dec 2026 10:42:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796985754;
	bh=HzD0KDVvoXscuLS9fpyIEyBkjhP5WyZEMYkTtlib/pE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WzFDK2+8Trn237Jg12tyB4laNEb2wJmhN7MhXBBs94YIMGimsUPkK6oa7fokBY5MB
	 1ZPyTKv/GKcOuVbAbyELtvgCCS/1DPwTZEsw3sniGnO4wjzO5ESesLq6Qk52zFKnN9
	 V7VHPrh0cRQewzC9hK3I18zK1lqoen3vA586VT8hYHKElHYz+kES8MtB34Ved/8WhL
	 ll4BMlLqeZfLEmdIMmmxpuJPHF6gL9Fmq+ikRXwrUX+S1KB+0IKqye+5w+cfCTeqWV
	 IeLutnQuG2H342opZwnv9BH38Hlp+cSAdYw/JaNp6aW+QIuKJVBNfuJjFsR2G3l6jV
	 jEHNE2ROgPKqA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>,
	Jens Wiklander <jenswi@kernel.org>,
	Sumit Garg <sumit.garg@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	op-tee@lists.trustedfirmware.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] tee: qcomtee: Defer tee_device_register() until probe initialisation completes
Date: Fri, 11 Dec 2026 10:40:33 +0000
Message-ID: <20261211104200.3403178-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211104200.3403178-1-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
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

qcomtee_probe() registers qcomtee->teedev before allocating
qcomtee->wq, opening qcomtee->ctx, initialising
qcomtee->xa_local_objects, and querying the QTEE version.  If user
space opens the device during that window, ioctls can dereference the
uninitialised workqueue or xarray.

Register qcomtee->teedev only after all driver state is initialised,
and close qcomtee->ctx on the registration error path.

Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
Closes: https://sashiko.dev/#/bug/linux-3f8363f0-a31c-45d7-93bd-4688fa9eb7f1
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/tee/qcomtee/call.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/tee/qcomtee/call.c b/drivers/tee/qcomtee/call.c
index c891226fb626..bc8c8aa02bda 100644
--- a/drivers/tee/qcomtee/call.c
+++ b/drivers/tee/qcomtee/call.c
@@ -726,10 +726,6 @@ static int qcomtee_probe(struct platform_device *pdev)
 
 	qcomtee->teedev = teedev;
 	qcomtee->pool = pool;
-	err = tee_device_register(qcomtee->teedev);
-	if (err)
-		goto err_unreg_teedev;
-
 	platform_set_drvdata(pdev, qcomtee);
 	/* Start async wq. */
 	async_wq = alloc_ordered_workqueue("qcomtee_wq", 0);
@@ -757,6 +753,10 @@ static int qcomtee_probe(struct platform_device *pdev)
 				      QCOMTEE_FEATURE_VER_OP_GET_QTEE_ID,
 				      &qcomtee->qtee_version);
 
+	err = tee_device_register(qcomtee->teedev);
+	if (err)
+		goto err_close_ctx;
+
 	pr_info("QTEE version %u.%u.%u\n",
 		QTEE_VERSION_GET_MAJOR(qcomtee->qtee_version),
 		QTEE_VERSION_GET_MINOR(qcomtee->qtee_version),
@@ -764,6 +764,8 @@ static int qcomtee_probe(struct platform_device *pdev)
 
 	return 0;
 
+err_close_ctx:
+	teedev_close_context(qcomtee->ctx);
 err_dest_wq:
 	destroy_workqueue(qcomtee->wq);
 err_unreg_teedev:
-- 
2.56.1.987.g2ec0ab4260-goog

