Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324523;
	b=w6qrSz+PU70Jjnb2MPJLZvg/Yi9DvbHa+xqjzumvZRDoj+olfEPOqQ4w2L/ADb15gHSN
	 xRjnWL1295mgmy0asD/z0k9g/MGdCEazMRq9xCrdI4lC8trB5h+yr9ynpF4UG8sSsvyGK
	 nX61+C9nUy+5j49QH+SGROGW3/jLa/Nwt7AMz43RUnES8UyNeKESKX/syNmM/uoPYaRcg
	 v6YYfM+A1P4wmxvUvZZcsMPUMcovlIQyt//O25DEFuSAxxUdN3nLpvEgHTnuPDwkU5vbQ
	 9evJkxVRhgoOHx+tEepf+Y1OR6LvYmKDFhxdIBV1XieOORyNd2abmOxiMLTDFX+XO4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324523;
	h=DMARC-Filter:DKIM-Signature:From:Date:To:X-Lms-Return-Path:
	 X-Original-From:X-Mailer:Content-Type:Message-Id:Mime-Version:Subject:
	 Content-Transfer-Encoding:Cc;
	bh=Ow6f912uUIw4HxY+aR+gjbT9cjJu9+6jB8rF+T6jlAU=;
	b=Ze27s5pFcZLr1i12Kxv45R7cAHhPGV5UMPATKq7c4faSSZat53eWNrhwkAHNPb6NfdlA
	 ZhUnqi5IfomxwqDEV0u4fn+RWs3dt8rltKG9LeepZ9QkkfHPRf4nJd/fdHtm1a8yAVFdX
	 VdIsgxY8UWAPqOug4838KOmNjwXb9/lbiIo2dGRW5tV2+BxU9eh0MfiBr+9FGOGir5zIh
	 aTEX6zkxQQ+1wE1puGw3fJ61C3a5rfQgPjt40LLZARHzBf+O+NjirIyMNARrMugANUsOn
	 08/+1nKv459zLwS1rI+d9iaZQt5GX7CV4Ch23yJhyWmk7fEysmN25BsqnulS+ZRoeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=koWl57ld;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A90F606A336
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A90F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=koWl57ld
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797324517; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=Ow6f912uUIw4HxY+aR+gjbT9cjJu9+6jB8rF+T6jlAU=;
 b=koWl57ldijggPU4KLCNfPCX+PX+Z2nOFM55MwA6IRb1vtZMpldivb+XRPZJ8ZJfCHKBEm8
 vOUbFw0Lsmylw23fEhgrFeYk2vEKNDFzW7OCtY+pZuAob1Aj2JLLTy5xWF3TwAI/uLV4fG
 NselJORO9gEESdL7aPvigTHyyHSItUM5EdXSYRsGM0IHfJvxOswDIA/pPetrs2H5IpC6Ok
 7f++jeTZ/fYFDYPF78V3q6iwaymNKIeaz/v9AeosOYrQ0Zfo1/27/PJ6tpXa/nHtrsObZ6
 At5A21nAVwPBD/WKcYY6YT+YWENpRqFnrP5UkU81FFBoW3rvkYFcn6+4QvOskQ==
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
Date: Tue, 15 Dec 2026 16:48:20 +0800
To: <linux-raid@vger.kernel.org>
X-Lms-Return-Path: <lba+26b20fee3+c8e7da+vger.kernel.org+jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Content-Type: text/plain; charset=UTF-8
Message-Id: <20261215084820.93010-1-jiacheng.98@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Subject: [PATCH v3] md: fix NULL pointer dereference in action_store()
Content-Transfer-Encoding: 7bit
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>

Writing "reshape" to /sys/block/mdX/md/sync_action while the array is
being stopped can dereference a NULL mddev->pers.

action_store() originally checked mddev->pers before taking reconfig_mutex
and, for reshape, suspended the array before taking the lock. If
do_md_stop() gets the lock first, __md_stop() clears mddev->pers before the
writer acquires the lock. With the default legacy_async_del_gendisk mode,
MD_DELETED is not set, so mddev_lock() succeeds and mddev_start_reshape()
dereferences the NULL pointer.

A concurrent level_store() can also replace the personality with raid0
while action_store() waits for reconfig_mutex. In that case, mddev->pers
remains non-NULL but sync_request is NULL, so action_store() must not
modify recovery state on the non-redundant array.

Re-check mddev->pers and ->sync_request after taking reconfig_mutex and
return -ENODEV for a stopped array or -EINVAL for an array without sync
support. Use the existing out path so a reshape operation resumes the
array before returning.

Fixes: 6791875e2e53 ("md: make reconfig_mutex optional for writes to md sysfs files.")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
Changes in v3:
- Move the mddev->pers and sync_request checks under reconfig_mutex.
- Return -ENODEV for a stopped array and -EINVAL without sync support.

 drivers/md/md.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 680b34a63cb3d..ab734e3a48ce3 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -5272,9 +5272,6 @@ action_store(struct mddev *mddev, const char *page, size_t len)
 	int ret;
 	enum sync_action action;
 
-	if (!mddev->pers || !mddev->pers->sync_request)
-		return -EINVAL;
-
 	action = md_sync_action_by_name(page);
 	if (action == ACTION_RESHAPE) {
 		ret = mddev_suspend(mddev, true);
@@ -5292,6 +5289,16 @@ retry:
 		return ret;
 	}
 
+	/*
+	 * The array can be stopped or taken over while we are waiting for
+	 * reconfig_mutex. Re-check mddev->pers and ->sync_request after
+	 * taking the lock so the state is stable for the operation below.
+	 */
+	if (!mddev->pers || !mddev->pers->sync_request) {
+		ret = mddev->pers ? -EINVAL : -ENODEV;
+		goto out;
+	}
+
 	if (work_busy(&mddev->sync_work)) {
 		mddev_unlock(mddev);
 		goto retry;

base-commit: c03c1a14507dfaf8b856c2608f9ac216021fc222
