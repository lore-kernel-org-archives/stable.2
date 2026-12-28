Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441396;
	b=3UrWkWMf8e9DBPmqVGFvDREp3jTbEJWPnDQ/zEjQ/JDm4JrvJzbiZMubXvMB2JY+hD6g
	 XJNE8aPkKhn8wGmj2Qc0G1gmfdtjXFNOcnXSPRF7gCwxeerYXKD0YfojpjVOGAdwCcA6l
	 3/SwI24kVMH+chluJS1VuEvjeHAi0QqvAXQaqeDIeYo/VlgSFDEJLCoFDv61SrFOjnxeX
	 lNL+EAXsVgMcbV+CwJzU7sQWdPWCPVrIfD4KQbtSERz5cdh4fNVp0HcHjRzlAnZTrwQNH
	 ZAUoSFwJONAPOJuHzOBY4DyKd18oIUoNULyterNlidGnFMxmOAKwWwvu/C8LRm/jBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441396;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qqwvETUZUEjl5ydf+OyRVlQkB5IknBfrCkM/1IYobqo=;
	b=xFpEc3p6UJN8DsvdhUH/5XjsZ9wcYB1aJigNBL23Nk8SEXG3MR/DwMjPADpswJW3TmED
	 L9ANeVXl1+6j50UU3OcIhGQUQdZ/dQ1rZfaFUCmpWDmJjWy+sJOYNig9qn4SSgsvb5oMW
	 8Zx278ozA5sP56+pcWxeNMVb3C0JGkCo6NIYa7gJg+ig/9lGCZQDzHCq6Hf+IpHp2X4F3
	 fvUaJO5f7W2c8NqhJc8Ai9jlqRgcGwJGJnXIYSqEnqaHh0RoPWaJWhNBsXNacofgGorwH
	 m7o8TOL9/dAT9cdtLAY1S6YGJBbP5qheuOkL1uogyJ5PyD7sFRc/B5zfCUFu4zraYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=qddtyPKU;
	arc=none smtp.remote-ip=203.205.221.233
Received: from out203-205-221-233.mail.qq.com (out203-205-221-233.mail.qq.com [203.205.221.233])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE17606A682;
	Mon, 28 Dec 2026 07:03:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE17606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=qddtyPKU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798441387; bh=qqwvETUZUEjl5ydf+OyRVlQkB5IknBfrCkM/1IYobqo=;
	h=From:To:Cc:Subject:Date;
	b=qddtyPKUjU7oz6YlUiScdBUc6cUH7QHjXqO7ahUuOhzY9kunouHLdk3ff4etlebRE
	 uhsL8/ASYoJXQbpubwc/ho68N42/mUts+wDLFzynTRFhRPrBs9tN3kdFzuS6e9Ooj6
	 7peLo4XipJMlUk/4ArrV9CA3ZGKwBaw9jsvxmZ2I=
Received: from LAPTOP-CMUBEGLT ([121.249.15.193])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id C4BE6D6; Mon, 28 Dec 2026 15:03:04 +0800
X-QQ-mid: xmsmtpt1798441384te75bam4g
Message-ID: <tencent_54D4F4595477BE2EDB02853412F780F86A0A@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLmyMCnm3AfQaGdnOJJpc3v5OeRvUVUWXx/UGuxcz2et6goOz1Dp
	 AUV8s0kxoLSFw+VlGL4Y9kKg7nnVt8203Z4Xpwx+eIh+/mwxr9AV9uFPu9rT7s5fCV6GDQ25YDlr
	 13QxQl52TVP+3VvoGz9cb0773RktP4YZ/H7e+87xlSRiY36yQ/bCYvRAFLRig6AM9a+f4k+849W6
	 DoTuXP+AVW0Tk6I+j7ibF79ZyQ6J4bLjYnt+wuZ96UacpXUKisiM4EpPAceEGYrEDW9/d2pDrWwd
	 gPiRIsTzM+jiGxIF3g7DpdCTdMrDLsSK88K4Wp/hn1Qkn7ZUy67TOODlRrY2mf2zdefkc7jd2LKy
	 nyF2fYPdpw9k/lZHkkTZCbbe2hehiquD++HDBrfTNvrEghq5FLSGWtqFV56fIRscLG7OMaw6cv28
	 w8az9QbTIE5QLmn8JQUWE+XL6hEnCowBfe9dRy8dCY0OSpgFWAnHr4n/PGVJ3MkjiNRZeqjGatRz
	 wIxxZHb39wRAbo8IXzkoV1T96NrF8P+OJ/75MI2sgekwXBgx8EcVFu5BToVyI91DYEXR7vtPPmlU
	 7nzZxSVB+Q1bggAJJz4aijXfosjMU81a7x1F2/2APV/JwtDHhjLKczMGrRlotvn3j4kcAuPWll8J
	 0CWJDuum0y/y6ngL2EsS3vVJn1iQmRurEFgtk3yhgcxjhk/o5MjGm+YBc0/q8tB93FC+Po40OokI
	 AtizXO08v4BvPSzHPm3hXv0dEEf2fvuQCd0i4mc+gk4OrsPCW1c/O7aYQhj2kkmUyqxExgGi2+is
	 BdXIV/Fu+nKkeja+GJPo4lzSJbEpy/trS09LnWwvbhvt9lPzLXp6Hy3OpZyut3pDOs5qwtvJhloV
	 NNYbfijKesX61xESsLTq+V4xj6dI5tr8bPJQzVlylNhKVCaCuyZ6adGKfkQvfA8xF9Uc3oRAQvwQ
	 2hTDkhca4pAk/yzjUcZnXouIXaN9YCpFYs3SmLkJnTpVdVQ0SlN11J4pBm5fyALZ1P4tIRP3uNa7
	 KUrZXSl+O07epolF5sNY9cDit22AoyxdFfFflc+wzJ4ypBg0TibLucwmwqBzMpED56OOLzJo+c1h
	 XTJJbx
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
From: Xiang Wang <2502644103@qq.com>
To: Rob Herring <robh@kernel.org>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Xiang Wang <2502644103@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] accel/ethosu: Do not call drm_sched_fini() on drm_sched_init() failure
Date: Mon, 28 Dec 2026 15:03:03 +0800
X-OQ-MSGID: <20261228070303.1382-1-2502644103@qq.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

When drm_sched_init() fails, it already unwinds any resources it
allocated (freeing sched_rq, clearing sched->sched_rq to NULL, and
destroying its own submit workqueue) while leaving scheduler fields such
as waitqueues and delayed work uninitialized.

Calling drm_sched_fini() after a failed drm_sched_init() operates on
scheduler state that was never initialized (such as work items and
waitqueues). It may also destroy an already released submit workqueue
and dereference the NULL sched_rq pointer.

All other resources acquired earlier in ethosu_job_init() are devm-
managed (sched_lock, threaded IRQ) or require no teardown
(dma_fence_context_alloc()), so return the error directly without
calling drm_sched_fini().

Fixes: 5a5e9c0228e6 ("accel: Add Arm Ethos-U NPU driver")
Cc: stable@vger.kernel.org
Signed-off-by: Xiang Wang <2502644103@qq.com>
---
Testing notes:
- Build-tested only on arm64 (W=1, zero warnings); verified against
  drm_sched_init() / drm_sched_fini() in drivers/gpu/drm/scheduler/sched_main.c.
- No Ethos-U hardware available locally.

 drivers/accel/ethosu/ethosu_job.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/accel/ethosu/ethosu_job.c b/drivers/accel/ethosu/ethosu_job.c
index d4fc714..10f1fb0 100644
--- a/drivers/accel/ethosu/ethosu_job.c
+++ b/drivers/accel/ethosu/ethosu_job.c
@@ -353,14 +353,10 @@ int ethosu_job_init(struct ethosu_device *edev)
 	ret = drm_sched_init(&edev->sched, &args);
 	if (ret) {
 		dev_err(dev, "Failed to create scheduler: %d\n", ret);
-		goto err_sched;
+		return ret;
 	}
 
 	return 0;
-
-err_sched:
-	drm_sched_fini(&edev->sched);
-	return ret;
 }
 
 void ethosu_job_fini(struct ethosu_device *dev)
-- 
2.43.0

