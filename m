Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526832;
	b=gDZdi7FatxF2DoVWSvX61Fv07MqXOQR7cZy9B4MMiJV3knsy8PfGkIhlxbojhh102Ipv
	 8jq+dYePbnv5Oo2NT+AwhfNplSn85iZRuk2DoABrT5kwgswpzl6/cPT1sOphYKBv3uPIi
	 uE+Y/+HZiDbzvDkQ/Rw92fmeXrjN+OueXvHBqwyx1d+Ap3vvKLD9u41q4sO8Jnh31grZO
	 zZtNzBC3Alb5lqS4CejMIES7DJKpri9kPoJuwhSbPbF4pl1nfw2Dx77GX+T58sqmg6BjI
	 bn2iNtYYtVbzzG6XGCbXQ8OKrTOxHkhCxvzEczbVSmqB2eN+mIPHE4PJ+5pxcKvmw4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
	b=3XnkWAJhEESe1AGwnmiP8fBM/sbnrnDqA/v2vZyacgWkGzs618gvYLkzHnx5LFAOZgjJ
	 LN0sWCSy6D1FZcAZfeqcfwFL5+55v3ifg33Sc+BOCPFtHogW2zI2GX78j6blARGVVCAO5
	 vaLh82IlaJZzMgrEWMIdJz5C9yzkXBc1oWd4cxGaprkkDmo3Am8QjVoCw7Ykj8ZTjxSDI
	 1ts5qzQfKs4ycOghXB5WdieVK6JvC5ApE04WCkH/BLuFhhEIpkAF97XwaI9RtYqqb5o7s
	 cjsI7on8997WsFWVEq8lPySTIt1abEPAky88SL1Y7kzpZ52UqoXO1+Uxq6SMet77XRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X16r8FfN;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E23D3606F909
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 17:00:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E23D3606F909
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=X16r8FfN
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so8635505e9.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 09:00:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797526830; x=1798131630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
        b=X16r8FfNH24mfrZA9fEaeBJoq6BUgs2dcZJTB0Fxm0hpUUGGIZV9/vITOjinYFG14y
         2upfD4Dnu7DLsH07hvyLUEfZ3N+dRtw/tfd6mmRlMPIgvyBRAPcG3c1x3LIbWJa+Nndg
         NTu6LN/LRJM2rZfKk9DOBggFSMe1hl30uzs8oWBWj2EO0ss6cm0OlWpxkZtJC4e+1Y0X
         nfpQei6VOwtLqQXPoP6HBXdxtvQw/GxUIGXMURnsBMKC94L5io3jDXWe9gwO/p4X3xgl
         8aNcVygjc2nJGGwYxu7ZAgVqnKKfUDBQiqKFdJtC1axUCH5G6TUGf88xEFlzRlFxzaJq
         hJag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797526830; x=1798131630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BbkjKXxRZdiSHLzrYGq4TempLGsqT+P94DUPqxzQTog=;
        b=lrITy++Afdhs1iyS0Tf4SITIFLdIXG+OkvRveWltKwRXBlm4ULUAZZJxbO2zO0uyHq
         cwKZQgxg2wSHKVnYS8fpS0UnuIfgu1a8QXyI09InRqhSGxZNkeoR0ZfNREZxNJhRBnMU
         ElcOCo1pXBMAQYoX9r52LysI5tuBNMIpI7VRRUrwwzKFJuG7mza+l6eYJbZHL5pBEZ4z
         UICjWNp12u0V9pS1DkE74Ps76OKhEWiXlLXIi78Q+9LJ3DIl1KfNcXk52SriA7Fmm5OA
         xwJCimIAAqEU8pV7ZfsbtYHKEeMXsxQHkAvLhgce2ZIFRD4KFMfEiUs2UD5lwud4zg6Z
         koww==
X-Forwarded-Encrypted: i=1; AL+hErGeDHZZIHCcM8VxUiU0THPzlvRmyiQ67/5Wr/ZGaJ+xjuz3GYmuX8JKF1Y7pONS7YV6YDY+4ns=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCOQ6iSFE+xd9rCzVSOTzl5CYfhOtSImc+IgPIxJbB/uuxwC+f
	D7Wu7QNELm9NYJP0yptVgBw0YlwhEk5lifi5wjTx8b+fKaarXdqEGgFwhMrMCFLtbna9nyR4N98
	T3MPH8pg=
X-Gm-Gg: AZFdTZfMRPlIri3X6k+nZLfAuWPXQwWoxfIaHdp3qzo0DxzJuNGRqlYVE1Oqpe3Xc3Y
	nQzYHSmwhhoeM6EJzVplQsppJmgYiQziTJAVoR3+XZFbAIWtz6qW8LE5SXv9MEK4Yeg/+1LW2zg
	DRWz80e8m2ooSi34gyCuGFYHRfEUgAgIsasWR9m/FN1ht85ng42bx77QdiMR8I0ZQLjIN6YfpIp
	DH2ZHikHXlPqYB+lWklR2E72OVcvDdwgHhnA1bn96A+1KnwNUw5w1AKJ005pgQvt71aCpbGHP5k
	wBrwx2djm/862x6DiFHcmBTI3gDJnun7l3gEcP9bd9xAYraXe9rHzsgmeeuxdy6cV1xiNXnFFoU
	9dAj7oxcEH2nYRL868HcTMftck/cxLtygjhLod44RmV0scJ0f9iBpVkK9vvYklSw7QJqPoibAH4
	EaUjHVVC5zCd8kyjJmGLda702Uw0bZpjUsEqABe8OORfPy3UF0KLGAvlfQHwqLxmMbc2Qf9Dhny
	yN6Vkm1br4BiXP1fzjVoy+iiVCRnkdhhiofIbMDot+1xqNRiQP4zH3XYKELapzwzc1zIA7G6ZJU
	2fw+7eShp4M7Gx5z2HgwMHgA30rH1bjt3NG3PnfMSPVJPps+f3gujlRkYqDyWrBjFRfVQGd/eLu
	ngLycRfFWW1fYgsXJN+twmO92jlu7QeERFgvddcIcSKJCkmjHAwI=
X-Received: by 2002:a05:600c:828f:b0:4bd:a234:fc32 with SMTP id 5b1f17b1804b1-4bda234fd19mr20074635e9.6.1797526830236;
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327725sm14026552f8f.33.2026.12.17.09.00.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:00:30 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 32/43] ceph: don't wait for closing sessions when the client is fenced
Date: Thu, 17 Dec 2026 17:59:44 +0100
Message-ID: <20261217165956.2732454-33-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217165956.2732454-1-max.kellermann@ionos.com>
References: <20261217165956.2732454-1-max.kellermann@ionos.com>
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

Since commit a68e564adcaa ("ceph: blocklist the kclient when receiving
corrupted snap trace"), the messenger worker that received a corrupt
snap message fences the client and calls ceph_mdsc_close_sessions().
That waits for the MDSs to acknowledge the close requests, but a reply
on the connection whose worker is waiting cannot be dispatched, and a
blocklisted client may not get any.  The worker stalls for
mount_timeout, or forever with mount_timeout=0.

Don't wait if the client is fenced, like for a forced unmount; the
remaining sessions are then torn down right away.

Fixes: a68e564adcaa ("ceph: blocklist the kclient when receiving corrupted snap trace")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/mds_client.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ceph/mds_client.c b/fs/ceph/mds_client.c
index 84dc0bc8d6f4..10bcc614f86c 100644
--- a/fs/ceph/mds_client.c
+++ b/fs/ceph/mds_client.c
@@ -7075,11 +7075,15 @@ void ceph_mdsc_sync(struct ceph_mds_client *mdsc)
 }
 
 /*
- * true if all sessions are closed, or we force unmount
+ * true if all sessions are closed, or we force unmount, or the client
+ * is fenced (the close replies may never be dispatched)
  */
 static bool done_closing_sessions(struct ceph_mds_client *mdsc, int skipped)
 {
-	if (READ_ONCE(mdsc->fsc->mount_state) == CEPH_MOUNT_SHUTDOWN)
+	int mount_state = READ_ONCE(mdsc->fsc->mount_state);
+
+	if (mount_state == CEPH_MOUNT_SHUTDOWN ||
+	    mount_state == CEPH_MOUNT_FENCE_IO)
 		return true;
 	return atomic_read(&mdsc->num_sessions) <= skipped;
 }
-- 
2.53.0

