Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175059;
	b=qNC46fxwVBfhO3onrCqq1FOhLUmpqse3sRk4EHGa1jFMxPNRth9uU/gpdsJ/VZsXOcy5
	 hOrx3It3d8Zn6CGFiuEjkpijjZ38SV9aI8GzLJiHeKEIiVf1kYga+orY1I/scRof0Su/v
	 +iGSTqUEANHlOZ3KvzYZOldgn2iw5IOZJMEWxfWGXXrCD0g5hDBgNQZ0uT+7i9GxqBn35
	 tay1iFiEv3r3XYAb3r0i8+6e0/31KxOojC2mlrdz3UuV5UN4iWC2zqHXnWmB1FbZziBPM
	 4Sh1sQpWmBsWgbjR2i4ekd151C/+fQxMU1cdLfAFQD2YjW9MqYs6gp7cJ82N3vJgNWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TDrYi/LlhWiarZIGF4gw2Thc5cecLLh62Zg6U+F/dvA=;
	b=COZ59Nc5F6c99/STuORm2j0phOK2CeiVzvfQs/BvnK4n7J0H8KgvCz8wtPQMGyN8PE/O
	 ejorcFDrQ9N9o1asnsGeKCJqmwXsaK9YDBCbGhGc3/TI64hays/yJ1qwY+NC892AMR05x
	 PUsz4wMmgoOgrTMlh597sumn7ETgynD8qGqARouVo5/j7blggK1SSWuXozPVOZuOdjBxz
	 WtBBXHAwGC/Neid1viQMIpORBHA+GOWko70OiHUergMxbCxczZls4/53CyFF/G1WMXFcH
	 rKClgnReVvmXxiBnWTPHsqo78Cdu5HLkDQn+nElJdQc9iZR2w6C44SS0eJsnOOV2mWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FY8Rp+iU;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54584606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:04:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54584606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FY8Rp+iU
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b271e573adso1540257b3a.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:04:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175059; x=1798779859; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TDrYi/LlhWiarZIGF4gw2Thc5cecLLh62Zg6U+F/dvA=;
        b=FY8Rp+iUrEJi4GjSgXrOxUeb18wFDh5SI+hOIoailOv6RHl6kUnR+VNc1dcvpLgMiQ
         9IEN70tK8CNGN/5AIwDT4dz3mAFZxjJHOziOmfj6jFr224Ar7BJzmJ7ZU/JmSU7UJ3Xh
         jvdJUOzbUPiUg2ButM+oY1D3U5lLEf8O5mmJux7eNLT7nsVXHcO9FRiLbGzSmxR1OzMz
         +/XswcJ0Wyo29/XpeD285p7Ggy0PzHJLVHO5L3nfFRRsE4/SfKs+CJCkQDUqjS4wPjgZ
         kV+x7KjAr3jCoaBEHIGWNLGfE4lFDjYJ8rcGMQanQYRROKE2CgpFYKBfhrUK3RCQbtIX
         lEdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175059; x=1798779859;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TDrYi/LlhWiarZIGF4gw2Thc5cecLLh62Zg6U+F/dvA=;
        b=vUjDZbPaI7xxKRCktrjLvrqSmd3/lpyK/tB29enyORbAUlLonpoKQ6YOHWEE8HCjBk
         2eUlqN7h8xhGzMkWPbj6nnZdPzZ5pmZLvb8cVuAqV1qWoemlPPLhwvGurCx9CO2tWmnI
         5jcYJli+EF7oYV0eoCUtAema4guX7qo53ZWt4hPiDXO5mtjZwraVD1JXtVCn+ev3yfMJ
         Z1hPQ8vGm98cIE1J2Mj7uSSCuJ6VMIqOwqezku0UNodOF6KbTy1PqdVPhUYJ4qx27jwG
         bugeNOUzAYQbhbcNPLr+RRYFwObvpGlM3HOVCAKw4OHmKldwWQwoJgmfluqYZV1/qzZT
         uGmQ==
X-Forwarded-Encrypted: i=1; AL+hErF143w0ECLBWuzH3DT7oZ/aDeGMi4YyiCC/tZ1bCLQI+ehIw7LwXsS5Qv86A8wxqVDUfkm28tg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqumF22CIWn/GpFUveZfxJtwFQO7uPd8excO1b07nfZ/eMkK17
	6lJQ46Guw8gjThUjgAiFPtNmtjRye72P191jyCibagloPjYxGGOoaxX6
X-Gm-Gg: AZFdTZdbHVVrHFt/ERJhP44ZRwMCmpw/FaQSjw6idFO13WlmfH4EMUWY9fWX8uOAZf0
	ufLCfuvKgeWU80J43zDfvGgTHaanm+SaEd3uQC96rGAUGrgh+DayN7paQvmdaDxFuVF/ONxbsvT
	ZdzuyykxTwx202aPETHBi9EGYksSiRZ9KXWm+OG+zhOjdagiFZZrIrq16Q4QUu3Ly9EO2UCF5jZ
	pqj4cB9nS7NWGZY8oWAumWfmTU4gaaVrCSo3n7Xkl+zfGMufGan/M/vw/gGf62tImF001+mY1ru
	9/VN0Oiqi2Nv+7Ak0LohZdKfW/RB2kK3i3VBFD1epIHy7QQ78bMkzjTzDpgx1KBkNgTyVK3HjAS
	uK9BzQQ127jMu3PCHs1EpFMRtFAR8SpRYrK3vcsEBNxS/jLiN4fQ0Zx7+2Dgr5eikusAf7YxWik
	BSenJzw63pvvs3hS3+AE1qaC1Y5+5MI3dQtblrcb6sfmhGnrtVl873l24SgN+/M6ZHUoOHtxJ9H
	uIr9nBHNr1QMm/x2pbLDHQVtjuoH1o5xkReFQ1hvp/Z0/ahHFmc7/5sWEEeVRiWfEsKUfrTG2HL
	SBmgzn+3FUNuIOpAbqRneTo7vcOH9vDxrq+PXWbBWCwff59Z5cuPnWVl0BVxYjCj0dQosv/YhOU
	NpatNcTLN/67HNwKbZgvo85GaqK+YUn985vnSCy5aZEIBBUd1fmfOo1A=
X-Received: by 2002:a05:6a00:3685:b0:8df:9f99:edf2 with SMTP id d2e1a72fcca58-8f274c64f7fmr8494009b3a.16.1798175058510;
        Thu, 24 Dec 2026 21:04:18 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm14170401b3a.30.2026.12.24.21.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:04:18 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v4] x25: call sock_orphan() in x25_release() for every socket state
Date: Fri, 25 Dec 2026 14:03:38 +0900
Message-ID: <20261225050338.513-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221145751.1143-1-sid753855@gmail.com>
References: <20261221145751.1143-1-sid753855@gmail.com>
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

x25_release() only calls sock_orphan() in the STATE_1/STATE_3/STATE_4
path.  When the socket is in STATE_0, STATE_2 or STATE_5, the function
jumps to out: and skips sock_orphan().  This leaves sk->sk_wq and
sk->sk_socket pointing at the about-to-be-freed socket inode.

After x25_release() returns, any path that still holds a reference to
the sock and later invokes sk->sk_write_space() will dereference the
stale sk->sk_wq pointer, causing a slab-use-after-free in
sock_inode_cache.  One such path is LAPB: lapb_kick() clones skbs
charged to the socket via skb_set_owner_w(), and when the LAPB ack
arrives after close, the clone's destructor (sock_wfree) calls
sk->sk_write_space() -> sock_def_write_space() ->
rcu_dereference(sk->sk_wq) on freed memory.

Move sock_orphan() before the switch statement so it runs
unconditionally for every socket state.

Tested on v7.4.0+ with KASAN enabled.

  BUG: KASAN: slab-use-after-free in sock_def_write_space+0x94/0x120
  Read of size 8 at addr ffff888006960388 by task swapper/0/0
  Call Trace:
   sock_def_write_space+0x94/0x120
   sock_wfree+0x124/0x130
   skb_release_head_state+0xa0/0x1a0
   kfree_skb_reason+0x85/0x1c0
   lapb_frames_acked+0x65/0xd0

This was found with AI assistance.

Fixes: 4becb7ee5b3d ("net/x25: Fix x25_neigh refcnt leak when x25 disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index b15046beb6c..eed6969c2b3 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -710,6 +710,7 @@ static int x25_release(struct socket *sock)
 
 	sock_hold(sk);
 	lock_sock(sk);
+	sock_orphan(sk);
 	switch (x25->state) {
 
 		case X25_STATE_0:
@@ -739,7 +740,6 @@ static int x25_release(struct socket *sock)
 			goto out;
 	}
 
-	sock_orphan(sk);
 out:
 	release_sock(sk);
 	sock_put(sk);
-- 
2.53.0

