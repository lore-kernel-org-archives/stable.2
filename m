Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798749112;
	b=jCDBGcXFmEye27/aC3xAjkIhRRBu8hqGXz9M7nGmD72UJy/5mC6QJe8qT/XhwJaGo3MA
	 yM0+1inZxJcdy4IRsnsA/e3Kz/scGsiM0g3P+hkHZxZL2Q4wuIGRTE/CC9n9u02OUz0yM
	 GxMabBYCYfTKX92o3BoP2hZQX0o9D54D6AuUOV72/abHiXwgIOp5jMtJuzQEo4P0oALn1
	 z+kVlXmhNvE62yBXU2cw4/V4skJuE8kocj+JC0s7u7YBgzflelPMp2j9PWGeJSZYeq3c2
	 +XZVwTDlrCMYsKL9qPZXWYML/cncaE/Jf3/ZbTY+nZKE3k701Nu1v2MsjwFC0z867ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798749112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
	b=X9jam/NO4E59CyPURECuCdR6ug6VCb3/kciyOzrHjW7xRV6fFy1X5rzcH9UQn8kfC3+7
	 uHJTV+aoMCrH0RohrsnTiVOKEo4Tn07Qb7mRmWNg+FuyQJRWaKBa9zqv4tkL9J4K1B3x+
	 wD9D2usfZXBoEOWN5P48d3zx9ugvHi7Y7oRnB0n1oLmm7IUahdihTZTvpKPz+UNCaTBUN
	 i3l/a+T9VZvQtyEltNC1wXYfCCs5nbFpzIfp0jg3l1suQI3F+pLqPCnVWmflTaKvKUUiS
	 sqPUpoSMpo6JPAF/+VDIzIwrv3lpieQqQGGxbpBABtKHtJxzhDfO9ffWFC3IpTRmttw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddxTrYEe;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2A4C606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 20:31:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2A4C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ddxTrYEe
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bd0f5f2336so445698a91.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 12:31:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798749111; x=1799353911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=ddxTrYEeiDHorTqfHZXsToftaDvBgTH5p01yozrMUKc/opWWoPanxAOO4mIUFRnPKh
         +EOWRGHT2T89t087tcsBHiAwAwSmK8ssA44Tiw6IlV9sWr4sVWSBU+eitMvW68hamEm6
         MF3lD4K1tODWdUxDB6N81GA+VJGlBsoNQy7dy11eDPSpuwsgROw3ZcFKymQLGYjaMmmb
         U6d+tis2OQVTxd/CNSRxTy0xgpqPCm/Kl971di3d5J77psKu6vKxHFNboQvw+FfBY5MC
         CEk9+6EY1VQDcP7S/Mom+HG985W701LjB4QjyYMTeRd7dfRvzYoqvrbz5GDMjwhPrNUW
         1L6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798749111; x=1799353911;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8Gf6343huZk51XZNX/qWnzZir9Ic1XoIr3GwjNCkm3c=;
        b=smpSkAjhUaQFVpFYppi98yhykgsWGKClhHMR6GdItJ5Or/0e3zzS5MJFIWsEIOmthX
         q6nUbEbifU3rBXt7/r11t2mm3uGycD/EFzW2wrX1bpODlqeryoB3EFSXI24qiGHBq66q
         B/xKZ+IUOpQjBhANhEXh0eMa7pDSPGZgRRO+YfuiUNhwmNDOIaXm+r7U9Bh+iDqe1GHH
         c5hi2DDXq5QO0Esu3OlzqUV9h+QUUTdPWot6VD4M1jIm/9M1uY8AJifI2FwYe/cLB6rE
         mGR6RbFAQyJycDAxAQTqvTBixEia0Enw3l0BjGF+PGgp+4qc7e0YSsPq6n5lr0DpcWO2
         +GxA==
X-Forwarded-Encrypted: i=1; AL+hErFdKHOkHMAKBPO21t9KPJjJJOHUSVLq7E6p+TUh4QlsOUUhEY6itHKYe2UXtxFZkl/Oriww3os=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTEQmn/hVTRZToIASukigS8CUDtupYvWQpQQL/gWa7D0n2c4fL
	WRNTUSjrV6AvYUhqUArWi8p9NVaLCC7EJUGfyAx4sCHsIRdnGCT27mCz
X-Gm-Gg: AZFdTZeKoaaTOgbNo1vs289tGyFRxC+wlMGqIFMLM/2vuJbEuDTbEyWv2g0FkDq/e0e
	TcaKGzr8ABvzQk2OnaeX6dCU40cMFqwBVDaFkY3YevTWFatDjezBqCXV1KMHTJhG0nTLJAowS4u
	IIugv98rv1EDgXi1MYJR8JNlbVsZ0gvA+6MT/3UA330Oja7mFaLJhuB4ieM9NoguNkTLUwmRBfE
	bdWXNYSdUxTwELZKJOxcfX0znnXzy1VLZkgsJAnd2oPc3YhpnkwW/KbDAS+3INvq3o8mUEBsja9
	7/6FjgK9HbwI+qAmtSJIneFKKdyrBcJMe4M5tUaKQMgSbrrkwIWj8AJ/f+93hfLAwpnU7dmfleo
	KFdVx1/OntN0HlP1+L34WcwdUmnLx2QZ4ZoO5qnDldDdjxBg4qAtXgQoxBFa61CVPbTz8ZwBVq6
	EyaZo8fSzvYzZG2yIk7VwEbiqRz8+ZRaInIO2xs3mFHDVrIOxLKy5xeeNcOsjkH+SS/3HX9K4ZA
	Qs9XmA8mhMKk6zr2ygWF6uOz2VkNn5cNjJsILB56/N/Xw/+D4j92g/A38S1tLqdzNeA431o5Inz
	+urgczBET4P6yHTEurcyRJ54oxkU5hi7F6s=
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr11428575a91.42.1798749111055;
        Thu, 31 Dec 2026 12:31:51 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc7d6f20afsm26516102a91.6.2026.12.31.12.31.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:31:50 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Date: Fri,  1 Jan 2027 04:31:45 +0800
Message-ID: <20261231203145.3228893-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

vhost_scsi_release() calls vhost_dev_cleanup(&vs->dev, false), which
skips synchronize_rcu() before vhost_workers_free() destroys the vhost
workers.  A concurrent lockless vhost_vq_work_queue() caller can have
already fetched vq->worker under rcu_read_lock() and then queue work on
the freed worker.

Pass sync=true so workers are only freed after RCU readers complete.

Fixes: 5efd97e6f0c7 ("vhost: synchronize with RCU readers when freeing workers")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 8beeff0..62c4a0e 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2448,7 +2448,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0

