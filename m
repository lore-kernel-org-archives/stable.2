Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798510696;
	b=Y8hLN91sj57wRhkwhMFKLaNg76T2v5n9FKoGZkpCZJSgKraAZ9ORN1qffWrE5vI4bVE1
	 G1gSqyPUcVv9R9ZznOT2V3hHzOEsBWlU5zUwn6vX/NQpgWGNxx6jM8m5N1cqyJScsazSH
	 CQGBLsFxB+JgllwfKr4WQSSofk6r0lREL2QDwdbNs8jjJUrYaD8Q1DNwPeGKW2MlN4hUy
	 UDENKpaUplK/WOPthAF0gZngrGFbA22X8E2hpCqWV2cOqIgWD357Rq5LXrwnzBturwwGe
	 f+RDe48HyP0nqOQ64TowPMFn5c9ypz5WUjtAqnFAfAOFEP6OyvGJ84o3mVkdu+IbJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6ym9v9Vx62h/eZEZicHRTTnFXvlbZq5XVPsr4Mnj27Q=;
	b=eouTStoQGWchbjWvl06aKWjTkWGf93zJAeRFS+aFkLTT2piplWEZpksPkmVzO2kH8hvf
	 xvNGam5KMIkw+WvM7Uy84YDkdxbLsqKDPttyVOyt/xBsET4E7N50jny/Po+hwELWZUcvE
	 Z26OQ4SNzh8k1ldk/6sLbVE6PLEFTGCSRvAxRFbT1t/FwRQSJja3jPyPFc7QEoi3d7z7O
	 oTIjjof1OKqgf1G6Ndu055YdlrOLPBIVjv3U+kRUXyJjqsiQu+A5LWtptHf/3O3h/yntA
	 k9hwkCe/bHkzKTigcEgbH7nFd1/Klo7HE6onUhyC8U9YiNaa7U/l+HbSfBo/Nnn3MHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+UcXVwX;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA73606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 02:18:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AA73606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+UcXVwX
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-56078cd1033so89028411cf.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 18:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510695; x=1799115495; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ym9v9Vx62h/eZEZicHRTTnFXvlbZq5XVPsr4Mnj27Q=;
        b=b+UcXVwXCvAe6/PAa2gra9Y6oc99cJKnrcoVcijQCggvyTjN08Yv+GqM+cwOV6ujh3
         F2BoXZaDfiCFLd1vFVBJ3QFsgIVTjwTiIp/SEEGoGklmv6zRKrGYp8Oo/KLQg+ED2+wQ
         NwDrOsfl8x+W4TK9A8XVtZ6kyxPbIpVIHnbwxQVK0RvpsilSfVc0/Kv9aOOYIuMt9UKl
         5SCgDbmLFzOpYj90G7UpCuu4Vm/uNIMCdrI9U2fRockp0xcPhzWNUCBB8MpODcqe02XL
         K0cVL+1XCYXvAXtHL7jo647t0abs+nkxQBfTulf5JixOJzuVAZgA2kbGuKFd3pMXkvUz
         BJ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510695; x=1799115495;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ym9v9Vx62h/eZEZicHRTTnFXvlbZq5XVPsr4Mnj27Q=;
        b=YHq8fOt69C2C04kiFABmMjCf972TISnMnQof4txOHWtR526Kg4+Lkz00vx0q9/PmrM
         PUI8hbVfW+oL6PvMtMQzn4vHAGVl4SoJGn+QtpQdhVr+lBe3ZJVw0KIK9/t1YEWFoWh4
         lHQZ5CbylRABfymukXl84gvG4u0VZhwS4Tx6ar64FqoFE7+bdcAIAVhJhZyar7XDnwBK
         7bpR49ND8qjTeseAnfPtgK6PkeJBIpLwjDGXowR55LeIPC49XwdJEcSIaVYYmfjYZZSQ
         c4TiPmi6tO0HfEdpeyztu3Ag+vriAnIJXAcpYU5kG9WJHCWFFAQPs+qFQTNjgyCIl70U
         /i5g==
X-Forwarded-Encrypted: i=1; AL+hErFq/UTL1Vu96YSbHNaZVVfA1anBq5G3UHe4qmsNnFeG6iIc6KRaz67vklPsIfi9RcY83PNdfMw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHptHFUpi3mrROX7snDExhG8m+aVe0x2JXuTIGDmn/Wbb//JodS
	3vyYPR7CHvpYtu7DjElNC0ysTyYdWNhK+/wu0zqQ2P9K56N9nOtKmIcY
X-Gm-Gg: AZFdTZfTxoxVIQqxdR/xE15rgIUToOYLEdW6PicPyyojlN0O4mwCJxsUlpVRhMORP8Q
	51VvG3YouXc0IY5GqUxrKhfk8gVKTzYCRVooFXvV9o3QTBsP6j6a7YXvF7xp7z7Mn8655wMHjn6
	w5g0AGDsAeO04Dm++5QkQFrvUF82Gxk+hJ16mMSaIVrkZuo0mM023y0h9CSk3KPNQuLTJfHeVgq
	3evoVXCbdPynwDgiLzLBII3F8+80Yd/7YH4sjfDz5zX7aMABwRmhIAqeIyMFJBZIZQmEjoeTR6v
	6HIY0VtJqAjLr7xgm3HJJ/ujhIdxqDuBYcT3K9ZCCkSKIFB+0HuLXJ4lfz+v+imBFm+NErdeX02
	wlox+uIXGc2/Lswpb6E8UdPyprkDG/uTDnNOkb0uE8EUu2z9Q7L2+Vv4xLCj77B5WQzm/ZgjhYt
	Id2NatOdJeq67cB35faisDPL4spqxxJL2nrYWGRrC+UeGYqr24jnLwiKxjTPjJZJQUfbqjFHSgJ
	0Bsi0xXfzGtGJ64RqmA+ACuGAAoKZoMaueS691Z7B54vjEM5FhlDXONCw6whTu4S+0Xt7M9MyUC
	YDIk5zbfMmFvg3BZBiBes7TJT6s7TWtTeZWJAskTqA2Xj0x2Fkp3BbVqtKzgjQUsu+1v0OU5FO9
	956QqucLu00ssQwdbtAbE3i6K1/ssbUY4jIPhreNcT2q5HhTqvDPrnlPCsbmxnDCLJrES2034HU
	y4ji0LkNim3D9Qj7oKH6SW
X-Received: by 2002:a05:622a:44e:b0:560:8b79:ee62 with SMTP id d75a77b69052e-5622cb3a6cfmr150747731cf.12.1798510695520;
        Mon, 28 Dec 2026 18:18:15 -0800 (PST)
Received: from t3-latman-hub.tail9874dc.ts.net (41.114.70.136.bc.googleusercontent.com. [136.70.114.41])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a66c3c0sm247700911cf.21.2026.12.28.18.18.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:18:15 -0800 (PST)
From: Michael Latman <mlatman@gmail.com>
To: ocfs2-devel@lists.linux.dev,
	Joseph Qi <joseph.qi@linux.alibaba.com>
Cc: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>,
	Su Yue <glass.su@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] ocfs2: recheck group layout in the reclaim worker
Date: Tue, 29 Dec 2026 02:18:13 +0000
Message-ID: <20261229021813.506729-3-mlatman@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261229021813.506729-1-mlatman@gmail.com>
References: <20261229021813.506729-1-mlatman@gmail.com>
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

A queued reclaim request identifies a group by allocator inode and
block number.  If a group is freed, reused and freed again before
the worker runs, two requests can refer to the same block.

After the first request reclaims the group, the allocator can reuse
the descriptor block for a discontiguous group.  The second request
can then find the new group on the chain and mistake it for the old
one.  Reclaiming it as a single range can free unrelated clusters.

Check the current descriptor under the allocator lock and skip
discontiguous groups before taking the global bitmap lock.

OpenAI Codex assisted with the code, testing and changelog.

Fixes: b4cc0016f8ea ("ocfs2: defer suballocator block group reclaim to workqueue")
Cc: stable@vger.kernel.org
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Signed-off-by: Michael Latman <mlatman@gmail.com>
---
 fs/ocfs2/suballoc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ocfs2/suballoc.c b/fs/ocfs2/suballoc.c
index 00a82bd..3eed05d 100644
--- a/fs/ocfs2/suballoc.c
+++ b/fs/ocfs2/suballoc.c
@@ -2955,6 +2955,10 @@ ocfs2_do_suballoc_reclaim()
 	if (status < 0)
 		goto out_alloc_unlock;
 
+	/* A stale work item may refer to a reused descriptor block. */
+	if (ocfs2_gd_is_discontig((struct ocfs2_group_desc *)group_bh->b_data))
+		goto out_group;
+
 	main_bm_inode = ocfs2_get_system_file_inode(osb,
 						    GLOBAL_BITMAP_SYSTEM_INODE,
 						    OCFS2_INVALID_SLOT);
-- 
2.43.0
