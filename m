Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322023;
	b=FhnkajWdcvEybPwwDcDipKYPVk39Ihdt9tKU2d3PcDYXNhalSwOUjTlQ6dGfOXj5CvuV
	 dCt0ARvrTt8u56iCRh3RZzuyHM8orfg1COZCa+SNYuKMi4Fp6AiMN4JCu6wDrRCB7b1Qp
	 59cek5YynivJ26g7LZGH9wcACGEX5Eim9LKVg/mEheQEI8mvOMjoRLjye6JLAjI29mhX5
	 jQKYbKi9KusiaWx7xsfLEONB1GHJVQyICDG0Se+amw7UDlhj+ZTuqnGmqmJ/u2nErVFyZ
	 teXEMSkow2WuItlyHVqLOClUlfSPuuTVsdKXp09Gem7kjOGigyKNJs0QCVrAK4Yjkfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322023;
	h=DMARC-Filter:DKIM-Signature:From:Mime-Version:Content-Type:Cc:
	 X-Mailer:X-Lms-Return-Path:X-Original-From:To:Subject:Message-Id:
	 Content-Transfer-Encoding:Date;
	bh=RhiVcpMoJugDV6Og34qiAfFFHbmi0qgOkeI4a5bvnfA=;
	b=a2k/I/5XsNiz0OWLuNMkdRwGiQ7GDnEzy1S32Hgdet6t0K0dsrdmdAIkQU5LVD1/U2RS
	 BRtgmjBWfZI1LUgn2SfX8kd+HFCH17OnGv5KHCOKqqzJ+eQ6ndN5DDY0+JrLSFTqjSObT
	 3D+ZO+lvlo/z7PqGWo3T6ZjDy5B13XSsiaYEnez2RKMh0MhBVRbQ71zoybHWBrlMRDiL8
	 HUyVpV0TRJwzcKjWQByVF60RhxHYRLsnymnX9d2JoDER0UVkWvyfyt5u55ijLA5DHV17T
	 yqZR2yaKrSU2gD4PtE27BBz7sg3vZdb/Wz7PrP/SPjTao+6dYkeVoBL5DjTmdniqOwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BStB55Y0;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2BB4606A327
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:07:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2BB4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=BStB55Y0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797322007; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=RhiVcpMoJugDV6Og34qiAfFFHbmi0qgOkeI4a5bvnfA=;
 b=BStB55Y0vnvyCiWyUBvhd/WV8/XPo7Xoc1ZJhTWJydlzBhUhPYdQkDKr5jpmMxaT5zcQM3
 dEZgbdlA0ryFfX9q7nQN47Gy2b55vY2SXRVp3wWtYI9cvH4FUihbTBs2NrGd3HfE3T0hzd
 0P0VXmwchXUGphJGtReyeEHOwWoy1vYmk6j8IiZ7eF4bpdJ1A+mFpag1PKbQYJ2BTrku5u
 rn9A7GRbCDPHI2v5SJlytJ2D9Gw8kXtfpR56qBWA/zPzoyH7dlDhYqqvnQZxb0BymtL7DQ
 nufxGmet9+2Z1vloGFk72rsuYFv70G34fveDKMIS4zEeHmtQj/Wn4aRtf+zFMg==
From: "Jiacheng Xu" <jiacheng.98@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Cc: "Jiacheng Xu" <jiacheng.98@bytedance.com>, "Song Liu" <song@kernel.org>, 
	"Yu Kuai" <yukuai@fygo.io>, <linux-kernel@vger.kernel.org>, 
	<stable@vger.kernel.org>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
X-Lms-Return-Path: <lba+26b20f515+f400b4+vger.kernel.org+jiacheng.98@bytedance.com>
X-Original-From: Jiacheng Xu <jiacheng.98@bytedance.com>
To: <linux-raid@vger.kernel.org>
Subject: [PATCH v1] md: fix NULL pointer dereference in action_store()
Message-Id: <20261215080631.44093-1-jiacheng.98@bytedance.com>
Content-Transfer-Encoding: 7bit
Date: Tue, 15 Dec 2026 16:06:31 +0800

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

Fixes: 25db5f284fb8 ("md: add legacy_async_del_gendisk mode")
Cc: stable@vger.kernel.org
Signed-off-by: Jiacheng Xu <jiacheng.98@bytedance.com>
---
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
