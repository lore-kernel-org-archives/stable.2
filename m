Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706553;
	b=a+Wlyfmf6hDufQeHsnJTcmPps5LXpsuUT7ejg8hYbTbVjxx58j4giqOJ2aP41h2n7goh
	 Bdfd0fr60dVRAP80LYzfa9TN/5lFZT0Q1vOiw5TA+6qJWolBhqW5AxTNQskW/fpIZFksh
	 /DvFPn5Z0QMjVBDMUwi7vGr0AtT9N0WrVPad5bgmwMFiE+2OEvUjMqHeCJhaVKJH/wcvZ
	 m4BM8toHlYNiF8yZnACQxbHzO92Gvm1AILlkLcuEAH4GvdzoAZk6FlrEuvke2gk/jY8GQ
	 Tz9B/tQp++0Z+JCE/2B1i15Cpda91gdiShUgzEdmlmI1FrbZIe1N+6JlGE5N1oP9/2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706553;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fnapY11Txju3bSJB1ykhmi19lOycH2UqXGlce9g6njE=;
	b=ZSgR0pFcukM73YIDnPiRScqTMFLnqUyZn+Wuew6+vRi2MQcQyHNXx31NqULO+CxLwZX1
	 IQV4gF82dMFXrJ6TCRCoc9CzB1BM3qNYB+QziwTgeb6jAW5NnJT6ycOPVv9BmRpMVL2cp
	 biQzDgfvKcwSDF6Blk7wOta8UuigpkV8CI8vF6qjUs642GTmgXXbDIYPMK1t0TuV7GVuR
	 giP7S+DshhuIl/D2KO97aDy1HjEMqj40eaOuBJrFuMeIZrQY4+t8giWmtA7lx3/+ffeb8
	 1pcqIfhCLyMTi3EJH80mU2qYGvFmkHDBFpGT1j4/e5n1CcAxxS7YUXUto29uVuaEL4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZjVDGHHZ;
	arc=none smtp.remote-ip=115.124.30.99
Received: from out30-99.freemail.mail.aliyun.com (out30-99.freemail.mail.aliyun.com [115.124.30.99])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45714606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 05:09:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45714606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=ZjVDGHHZ
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796706543; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=fnapY11Txju3bSJB1ykhmi19lOycH2UqXGlce9g6njE=;
	b=ZjVDGHHZcxnkaQQabIFMLQ5R38uzIXPT9P/uj7K8iJg6a4gorwKJlpA1dbrtD8UW8FSQqnWQQI3SnwC9qDKXzHZV9sQ8qWEHbyy5y6f/0PdncYgQN3Ax5dNR2YZLywa+sxOW/wdaFUoc2iPEDfbCcXr1vb8uc7zHp/O9RypMY/M=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033065142238;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=3;SR=0;TI=SMTPD_---0XGfn0SX_1796706532;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XGfn0SX_1796706532 cluster:ay36)
          by smtp.aliyun-inc.com;
          Tue, 08 Dec 2026 13:09:03 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: Corey Minyard <corey@minyard.net>
Cc: openipmi-developer@lists.sourceforge.net,
	stable@vger.kernel.org
Subject: [PATCH] ipmi: ssif_bmc: Fix response loss on empty read polling
Date: Tue,  8 Dec 2026 13:08:52 +0800
Message-ID: <20261208050852.1806859-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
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

A host may start polling for a response before userspace has queued one.
on_read_requested_event() currently enters SSIF_RES_SENDING even when
response_in_progress is false. If userspace queues the response before the
empty poll's STOP arrives, on_stop_event() mistakes that STOP for completion
of the new response and calls complete_response(), dropping the response.
Subsequent polling can then return no data for the rest of the host retry
window.

Only enter SSIF_RES_SENDING when a response is actually pending. Empty polls
remain in SSIF_SMBUS_CMD, or enter SSIF_ABORTING if READ_PROCESSED is
reported, so their STOP no longer completes an unrelated response queued by
userspace in the meantime.

Add two KUnit regression tests for empty polls with and without
READ_PROCESSED. Both verify that the response survives the delayed STOP,
can be returned by the next poll, and completes normally. Without this
change, both tests observe response_in_progress=false and response.len=0,
and the next poll returns no data.

Fixes: dd2bc5cc9e25 ("ipmi: ssif_bmc: Add SSIF BMC driver")
Cc: stable@vger.kernel.org
Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/char/ipmi/ssif_bmc.c | 85 +++++++++++++++++++++++++++++++++++-
 1 file changed, 84 insertions(+), 1 deletion(-)

diff --git a/drivers/char/ipmi/ssif_bmc.c b/drivers/char/ipmi/ssif_bmc.c
index 545c9cb78ed1..11e0c53e8c8e 100644
--- a/drivers/char/ipmi/ssif_bmc.c
+++ b/drivers/char/ipmi/ssif_bmc.c
@@ -634,7 +634,7 @@ static void on_read_requested_event(struct ssif_bmc_ctx *ssif_bmc, u8 *val)
 
 		if (ssif_bmc->aborting)
 			ssif_bmc->state = SSIF_ABORTING;
-		else
+		else if (ssif_bmc->response_in_progress)
 			ssif_bmc->state = SSIF_RES_SENDING;
 	}
 
@@ -1233,6 +1233,87 @@ static void ssif_bmc_test_timeout_interrupt_allows_retry(struct kunit *test)
 	KUNIT_EXPECT_EQ(test, ssif_bmc->request.payload[0], 0x22);
 }
 
+static void
+ssif_bmc_test_early_poll_response_race(struct kunit *test, bool read_processed)
+{
+	struct ssif_bmc_test_ctx *test_ctx = test->priv;
+	struct ssif_bmc_ctx *ssif_bmc = &test_ctx->ssif_bmc;
+	u8 value = 0xff;
+
+	ssif_bmc_test_singlepart_req(test);
+	ssif_bmc->request_available = false;
+	ssif_bmc->is_singlepart_read = true;
+
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_REQUESTED,
+						GET_8BIT_ADDR(test_ctx->client.addr)), -EBUSY);
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_RECEIVED,
+						SSIF_IPMI_SINGLEPART_READ), -EBUSY);
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_REQUESTED,
+						    &value), -EBUSY);
+	KUNIT_ASSERT_EQ(test, value, 0);
+	KUNIT_ASSERT_FALSE(test, ssif_bmc->response_in_progress);
+
+	if (read_processed) {
+		value = 0xff;
+		KUNIT_ASSERT_EQ(test,
+				ssif_bmc_test_run_event_val(test_ctx,
+							    I2C_SLAVE_READ_PROCESSED,
+							    &value), -EBUSY);
+		KUNIT_ASSERT_EQ(test, value, 0);
+	}
+
+	/* The old poll is still active when userspace queues the new response. */
+	timer_delete_sync(&ssif_bmc->response_timer);
+	ssif_bmc->response_timer_inited = false;
+	ssif_bmc->response.len = 1;
+	ssif_bmc->response.payload[0] = 0x66;
+	ssif_bmc->response_in_progress = true;
+	ssif_bmc->busy = false;
+
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_STOP, 0), 0);
+	KUNIT_EXPECT_EQ(test, ssif_bmc->state, SSIF_READY);
+	KUNIT_EXPECT_FALSE(test, ssif_bmc->aborting);
+	KUNIT_EXPECT_TRUE(test, ssif_bmc->response_in_progress);
+	KUNIT_EXPECT_EQ(test, ssif_bmc->response.len, 1);
+	KUNIT_EXPECT_EQ(test, ssif_bmc->response.payload[0], 0x66);
+
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_REQUESTED,
+						GET_8BIT_ADDR(test_ctx->client.addr)), 0);
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_WRITE_RECEIVED,
+						SSIF_IPMI_SINGLEPART_READ), 0);
+	value = 0xff;
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_REQUESTED,
+						    &value), 0);
+	KUNIT_EXPECT_EQ(test, value, 1);
+
+	value = 0xff;
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event_val(test_ctx, I2C_SLAVE_READ_PROCESSED,
+						    &value), 0);
+	KUNIT_EXPECT_EQ(test, value, 0x66);
+	KUNIT_ASSERT_EQ(test,
+			ssif_bmc_test_run_event(test_ctx, I2C_SLAVE_STOP, 0), 0);
+	KUNIT_EXPECT_FALSE(test, ssif_bmc->response_in_progress);
+	KUNIT_EXPECT_EQ(test, ssif_bmc->response.len, 0);
+}
+
+static void ssif_bmc_test_early_poll_late_stop(struct kunit *test)
+{
+	ssif_bmc_test_early_poll_response_race(test, false);
+}
+
+static void ssif_bmc_test_early_read_processed_late_stop(struct kunit *test)
+{
+	ssif_bmc_test_early_poll_response_race(test, true);
+}
+
 static struct kunit_case ssif_bmc_test_cases[] = {
 	KUNIT_CASE(ssif_bmc_test_singlepart_req),
 	KUNIT_CASE(ssif_bmc_test_restart_write_without_stop),
@@ -1243,6 +1324,8 @@ static struct kunit_case ssif_bmc_test_cases[] = {
 	KUNIT_CASE(ssif_bmc_test_write_interrupts_response_send),
 	KUNIT_CASE(ssif_bmc_test_write_interrupts_response_sending),
 	KUNIT_CASE(ssif_bmc_test_timeout_interrupt_allows_retry),
+	KUNIT_CASE(ssif_bmc_test_early_poll_late_stop),
+	KUNIT_CASE(ssif_bmc_test_early_read_processed_late_stop),
 	{}
 };
 
