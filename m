Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323205;
	b=c07fs7mvPXZHQd3idPoGSHxvJWdV30wFhJKKqMH8mMwAhtdwFTj9/kUgLicF31HHj54b
	 4jd1keKaknzZvbvY0xTGUC2K7wzJGT+FW8lUb6FwM2dbq9aFNUX1pe4fA+gWVDVrKyDYR
	 SKPgkhH0Aed9n3FfSCXdohlFJ24AklcD74OHI1j8TrrEBCskQVEjrUE3cLN5KCx6pYKZo
	 XnrciyzLMc536KPjBkeVKsv8C+3IX2b7UM061vYfES1Lf4xgwnIWo+FN7HH6e0itOMWW3
	 98SsOdneP4ZllsCc3bDmE7fFtjCKG8p0WKs/h2LlyHODogNxxz22ThbqS/gpw140cYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323205;
	h=DMARC-Filter:DKIM-Signature:Cc:Message-Id:X-Lms-Return-Path:To:From:
	 Subject:Mime-Version:X-Original-From:X-Mailer:Date:
	 Content-Transfer-Encoding:Content-Type;
	bh=ajeBLkulLlbw3Niv75O3eMSdYKHkLF1HB1LQ5jYosdA=;
	b=eP4toCSiyLVMfwuqiRpvsQDiyt2oGlkjLsMybd474/gL6V/DJZ2v7aNkTEKCYKuU3Uu+
	 IonkICOGzcQfv75YxXV/OVuiVr+DjV06Kq//d6lzkty02wGq35Fi1rHdPeXw7QSagI5Hq
	 CraBfGP1Lx+UcFcMVE0n/kEC3RGvxmFHOgx5USM9p6j7XsK6IXegQgFOPc3B/tHGi31v1
	 sZBwZCGhj4hmt9jvdW940Uf6n7q1eT8vxUyAHIWdAoSRvjE8qNMyeCVxhIBJ/SEUddQbh
	 /jLK4yDe86MvVQMTZyhFkw9bLFtqi9fderbRBNi3HZRP/VCk1xCub4l5AkkPQK2aVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WdU+K42z;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8688C606A324
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8688C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=WdU+K42z
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797323193; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=ajeBLkulLlbw3Niv75O3eMSdYKHkLF1HB1LQ5jYosdA=;
 b=WdU+K42zHkHCRuBoigjZbIZDX+NkskD4m6AhB1wdf1Y/Ys0CuYmwGZEc5nQbG05A6z67Eu
 EU/rzLN3rVIQjf7vrpawzISUaRfEeIIBoOqz8puEv0KT3kHJbmDH2XwjrOflU0wnBqu4/x
 WVmgE4OJodo+wp+LEci4gA0A6iFoXFEEnJqZZxUX+RVrD+SzUi2YJIprkSkVpGoDNgaGep
 bov64vm67HiE5GwPwwemQpXc1KAry9Faxl8LnbMBtqQ1Tji+nE2okguJM8X2pG8HrkMwpu
 SdkORQxgCy6BWCi3qaoeJMn3mFMQPxnu6ZgwpRSXb46JtGDUH5A16Np4fBRFJg==
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
Message-Id: <20261215082616.54811-1-jiacheng.98@bytedance.com>
X-Lms-Return-Path: <lba+26b20f9b7+ca93ac+vger.kernel.org+jiacheng.98@bytedance.com>
To: <linux-raid@vger.kernel.org>
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Subject: [PATCH v2] md: fix NULL pointer dereference in action_store()
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Date: Tue, 15 Dec 2026 16:26:16 +0800
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8

Writing "reshape" to /sys/block/mdX/md/sync_action while the array is
being stopped can dereference a NULL mddev->pers.

action_store() checks mddev->pers before taking reconfig_mutex and, for
reshape, suspends the array before taking the lock. If do_md_stop() gets
the lock first, __md_stop() clears mddev->pers before the writer acquires
the lock. With the default legacy_async_del_gendisk mode, MD_DELETED is
not set, so mddev_lock() succeeds and mddev_start_reshape() dereferences
the NULL pointer.

Re-check mddev->pers after taking reconfig_mutex and return -ENODEV if
the array was stopped in the meantime. Use the existing out path so a
reshape operation resumes the array before returning.

Fixes: 6791875e2e53 ("md: make reconfig_mutex optional for writes to md sysfs files.")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
Changes in v2:
- Add the correct Fixes tag suggested by sashiko.

 drivers/md/md.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 680b34a63cb3d..62e9cd3427fad 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5292,6 +5292,17 @@ retry:
 		return ret;
 	}
 
+	/*
+	 * The array can be stopped while we are waiting for reconfig_mutex,
+	 * in which case __md_stop() has already cleared mddev->pers.  The
+	 * check before mddev_suspend() is unlocked, so re-check under the
+	 * lock.
+	 */
+	if (!mddev->pers) {
+		ret = -ENODEV;
+		goto out;
+	}
+
 	if (work_busy(&mddev->sync_work)) {
 		mddev_unlock(mddev);
 		goto retry;

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
