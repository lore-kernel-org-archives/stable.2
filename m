Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878809;
	b=L7Kvs2CFqul41ba0kIA4mSYlYnP5yYR9uTuX0WV4nBx84c4GtyqQm0nO2BKm20Mu3Txz
	 PpzS6Z4aQtIM+u5U9F0QSa0LXDd0i/Xl/xI+1HJvqzh4YPZOmLbyC9mv1GESfamMLrxs6
	 aP9LlUTWCSZmjhWAmvQ7rjjgHhqXhe1REtpc+OrDAe7aYpovJ2dshbJV3kKgKlOuaMTOM
	 IqPhtqDsW5chVE3aZHkAkpLYOmGOsuujp3a/dOKqKqY7sfwuFpaqe9xAhcVFwrHkh6e5U
	 4pSL2xNUTOsjusPmxDi44RY6iVZq8PG4c0ghJP8k9JStk5H0azt4k6mIDb7UPtka9IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
	b=qf2p2DOJwzHjS/uoBJ3AB8EO+CYUbyxNdswpS7LlxGBmCI9zbRbU5Yrxy9D5cjf/L5/x
	 FUCJ2JnMgQpkcopJukM09ObKDkd7Wes8Xjk1jpWe6XoEFmDhKm7jrJjqAxbt8Zy1gTaUZ
	 gZ9vmPwK0jRrKmyhBKF+U/uyPnZQ5U060dCLtrdEDDoabiGJLeK1g4fn1wgxK6Ax+7PuU
	 6PF9nTNXU9iCPeFmwlISX5XuzFvNcR27hI394uiT/YDOMbvlFpHMLb/5DozV7rLZUfheg
	 4ZdjqypHyP2KJtRGIAj0g4IIdabQwvx6JUABv92qT+WWYohhQvOoNCJlgcOyofUnY+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H70h+5ok;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70DA5606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 08:33:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70DA5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H70h+5ok
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38ab327ff1bso5794267eec.0
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 00:33:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798878808; x=1799483608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
        b=H70h+5okbsmAKbd5S8ydRxPyauBvR3YgJVctXmFa9ajGTIImIdBBBH9b3K1kBeB+31
         GeUgCugSZRkCAEDwSEur0duxB2iHZi8fe/Es6/6V97S76tYnO1qljYjLU4wkNAcNJnMb
         3h73azuMYv8KL6T8mdzuMusXI2j2/Lq8XfWyDRMGftIVr8hbQp7w7IKN3dHZ91/KySWA
         JRHeacg+AUFA2WFpP31J8Obt51XLbrdoA4qPZU7sIMKVRFRPT3cV6d5ZEYQUqFXLdq2l
         7hk2m8BP28y7NK6oh/jJylfqP1ULofISVOvKvu4N1wV5Aq+04tloe6XxE1lGqE9u1PbV
         KA3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798878808; x=1799483608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vGz1bAmmRT6AoKMMwfMo6XIOxTQjVVxFTdqe1O7ngfY=;
        b=K97pYOcXD4YQAauRh8PaXkEmOd4y+c9Qa3vvUzKpuV2/GnR6oGThD/E4TSkegqSx4k
         eb6H3TXMyjyJ99ZkQpWEwixTpWTG8mlTaxZX8lmENolE9Nb82CW/qA3YwDXH1QSW4Qxa
         msV7htAjJp1kgSwZVX9uFtkaI/hzdfQLDE20EdOif8bJbyKKkVvvDcQLdICDXtQFyRGn
         uLjsgpeZpAmhrksNC1xPF8Iki26dkX/Iu0oAL6Wc36MJP/wbRK2VabX27syfDM31DcD9
         sHycfYVzoh7Mao4BBT43UqmS5C/8kg4ScbdFnpahlKZCoCHvL8kvDFhUTl8/qJZvqgtY
         J/jg==
X-Forwarded-Encrypted: i=1; AL+hErEh0X+Eto7ByS75GtrgAl0CFnOpozJiJdrWP3ZwEuafeGT4Q6sJsmzrcTxNNj6DVpsN/tqipSM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCH3Ic9pQ/wiyFWcL8vqWewyNSRLodMw6egvWoS7DV/MT8TMb7
	padazMbvoNefLRCbWQKPfSyeEjdwRVUy+anTeDFLurZ2g5prrRRdYogq
X-Gm-Gg: AZFdTZd/UlFfejz4fkO2+UtvQOelGB897GTVSOes874T8oIJCKTjww+D0WjTpKOiycC
	RHoYVIObYnj6SZJJc4WwgyB0LohEutZFOEbinjceuJYFcqcKC55Zp+ObC6HcW7aUF/X6bH32V4u
	J1tTjRyzBcDKlaf2rZZ/C4w8cebMGR2iSdTQwSAb8aCT1paZnQ3yQgQyoDZD22RLTpTQYCR9+PM
	8BF8HGcd7lEsa3ikQXUKRZ9kHmj4N9OnFh0yE8lnGysnhTLvjg8DHYYrdB4fAHdw5jlb268Ef/K
	tECTD3IrAEhgl3O1BhgkVj8mH2fVZwX6rLmB9Y00eR7KZh1LeSMKVmkF521X3AbXfCK9DvSpHuu
	ppFMr+wS52Nh5lqGz9HYnEMKQZ7Eg4TV5wiVsiuekW7/yD/C5EhUM/4Vnskczn/BQPvloEfI1ag
	nurQhde8KrStAme5kVnHatTDwuDA1G+kdIQctnOlxZY/H56irqn3X2CIfKhiva3KxoGcbNQq3fw
	FO06bSZafACdrO5Id2nY1zkxZubcHnSxh0Pkz0FaIQG0bvJQFDIFMN18lbE8mAoOiMUus5keQ4V
	BOYypdf6lBLKMBxTRVkbgpQjED+taHS6vn+c
X-Received: by 2002:a05:7301:d185:b0:38d:e85:e413 with SMTP id 5a478bee46e88-38d0e85e6bamr36081255eec.3.1798878807090;
        Sat, 02 Jan 2027 00:33:27 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm78193639eec.13.2027.01.02.00.33.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:33:26 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>,
	Jason Wang <jasowangio@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	=?UTF-8?q?Eugenio=20P=C3=A9rez?= <eperezma@redhat.com>
Cc: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Stefan Hajnoczi <stefanha@redhat.com>,
	virtualization@lists.linux.dev,
	kvm@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] vhost-scsi: sync RCU readers when freeing workers
Date: Sat,  2 Jan 2027 16:33:21 +0800
Message-ID: <20270102083321.642245-1-0xbeac@gmail.com>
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
skips synchronize_rcu() in vhost_workers_free() before freeing the
vhost workers.  This relies on the assumption from commit 5efd97e6f0c7
("vhost: synchronize with RCU readers when freeing workers") that
stopping the virtqueues in vhost_dev_stop() prevents any concurrent
vhost_vq_work_queue() callers.

That assumption does not hold for command completion.  The target core
calls vhost_scsi_release_cmd() from its target_completion kworker,
which queues svq->completion_work via vhost_vq_work_queue() ->
vhost_worker_queue().  After llist_add() and before
worker->ops->wakeup(), an awake vhost worker can run
vhost_scsi_complete_cmd_work() and release the inflight reference,
allowing vhost_scsi_clear_endpoint() to finish and
vhost_dev_cleanup(&vs->dev, false) to free the worker while the
kworker still accesses it under rcu_read_lock().

This is the same race fixed for vhost-net in commit 803b45f83129
("vhost: synchronize worker freeing on vhost-net teardown").  Pass
sync=true to vhost_dev_cleanup() in vhost_scsi_release() so
vhost_workers_free() waits for RCU readers and flushes workers before
freeing them.

Fixes: 228a27cf78af ("vhost: Allow worker switching while work is queueing")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Changes in v2:
- Resend after mistakenly withdrawing v1; describe the target_completion
  kworker -> vhost_scsi_release_cmd() -> vhost_worker_queue() race path.
  Thanks to Ahmed Abdelfattah for pointing out the reachable path and
  independently reproducing it.
- Update Fixes tag from 5efd97e6f0c7 to 228a27cf78af as noted by Sashiko
  and Ahmed Abdelfattah.
- Rebase onto 4282ca8931bb.

 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index 53fd58c..964caba 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -2444,7 +2444,7 @@ static int vhost_scsi_release(struct inode *inode, struct file *f)
 	mutex_unlock(&vs->dev.mutex);
 	vhost_scsi_clear_endpoint(vs, &t);
 	vhost_dev_stop(&vs->dev);
-	vhost_dev_cleanup(&vs->dev, false);
+	vhost_dev_cleanup(&vs->dev, true);
 	kfree(vs->dev.vqs);
 	kvfree(vs->vqs);
 	kfree(vs->old_inflight);

base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.53.0

