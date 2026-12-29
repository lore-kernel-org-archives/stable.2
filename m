Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523930;
	b=tk/BkUnnFLoORsSdWDtHdZcDSrS31JjPY9djEmB1zH34VQ96CP5ObBkp6Hc9HTJ3pQRT
	 XOU9PKh2Y5IHw+2sR02Jj4Oo/xDj/OZbZXPrElwRk/FxXouChR2OZ312Jlmz/vnTgYc7U
	 XBelau03m9fIZRTOHqqYGwh515xmrGMZtzpr8zAdjITL74YN77DASCeg/A/nFLk09z/sG
	 7LCguC4FhWTmt2zI/OACt4ILOJL67iF5Sne4sCzwUlhSXTvRHjqIHO6wrl6/Zl4y2UmT9
	 RofC/vXvKt4HhYygaYH++Yqfyt+o35N1k0Rzcx8RSaNCDrNihx2Rnl1xB7PnK0EeDtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
	b=NTu9M2J1GSQGIV7VHy3GEpmfi7+EjAN73m/XXr+h1JxV6sHjm8FwNVKBcu8gaF4YRZ05
	 ZxqrDlvYO2M/7vmDWHrlVV09YCrLRbePJlCF0kFcb3nIKECVwae/I2drACGLOWalI4DB9
	 02TsGl0ye6qM4D4zWLuVfCCDOSWGzFumpT/OVyyaKuAIAntKnZZqf1pUjv7R+BaP+uK78
	 e3jFJbXYBFIfak6gtTvTuXmwXkwQcZHKSRpJdZjNncv+jXGTAyYBU2VLS2hjppTSWloJb
	 /YVfnvuNPK7Dknlf5U41UEUfoZZfm03PeiiQN0CM5qCclTdi03U1LG3x21f5H4nONhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A604606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:58:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A604606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKOLYzHk
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so3040659b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 21:58:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798523930; x=1799128730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=yKOLYzHkXEiaauq2cgsUib/drAPFCnPkKW7koutU8K0NXDSEtHaMKUgbs75KYjQ2oV
         MMsGqqbhWcWJmpjYY58pJeC6Z70PQI2hclBNqCChXC2wbX23DJUZDuYkQ+gl4y2x0l4y
         2GyXCHGQXkesDF1URctmWWntj+EYfDcb0DHEGXpwYubE5ZVOBed61ngo8aZI4IlLbE0k
         JOe8Ppa3z3I6YLiVM2ZrVR3YiDG6GIEzMfGQ5q+umpiTzI2w22VfyM+475OygpE6FsNG
         1Cq550pBg1aXnrd1NB6+PcEftn7pevSgzsJi06gCAwJt6TDaQfFO+wMMiKSVgSaMdIgs
         Nu6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798523930; x=1799128730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lfzis1bLT++cMLFySsXwMR0pG+w206lOkbysh9yhqoE=;
        b=kzAWGkKOu6gaZpG1Ej0UN5q1F6VNtO/D0LCYBXYb/6IjHObHZ1g1SE1sEM3IiP+qhc
         R4ew53qW0OG5j+Dgx9plyFNzLHWu2/1b5Dh35EP+s4JTLd7LjdGPAcBVEfV86qTnlV1S
         oQ96DOdduy6LXFcmnVu/jLBaPGx2COJWrjIw5cr6gpFQJVVSLSvnUmSzj610mVpbh2Vj
         t6TeB8BBiMsLq5KwyNVRfhkBLh6pLZuO10Kq7yuoM4CfIORumQI/5wCH3p9oFc7cEEhL
         Sq+tdg/uUicBBr7jrtwIQtnxbAKtHMWvgoRdmgWRoBkzNv17A6m7qUQ3RLl66LZf0LUd
         bs6Q==
X-Forwarded-Encrypted: i=1; AL+hErGsaje9p520RaNy+OfD49hg9RTa0Q7z/28xMFjBvtNpIzXtiGKcbh8uu7wXUMPH0vfojEGetBc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBDU0ia9xnYq3nZGwq5V9iJ1RcBYa3xmvV1GDWq59Jki70pyWU
	iPX1H+uc8AcZW+Lj94NTLJhB0HEBK9dBcik3RklZkCJPTJww0Z35i0Kc
X-Gm-Gg: AZFdTZfS5FpyODF3+IKfLLBWqrM8Nk+BJcjY4rpMZVZOPlAIEfdcZBizlJuaMX7cd4B
	WKDRji5mBBbu3jo3plBPGrhiIl7JqH867DR+ogis1lLuqhYyGlR37pLTojMqPVrO+H4vnpAdEf9
	CDGV3C7aiZ//Hh2t52HZEXgTTOWgP2QnW3wGNnjl4RzvfrHvvYb7T7xt7q6UW/IzHyIGCoy7hQS
	K4qOMTqB3MidpLm7SUdlNy27dg80QKq7OFczB7YZO8w73rqCqzPGwBMJesVoQKgyMUT/VSN9JXi
	29gnXs1KF83bo3kfUJcb/bjSgQg+X3alx5Z4JBvwb5udwuoVbUdR+esRLi8R8XMCN3oiK2/2kf6
	X6kLyOihvR+nRVOCzJmHS1C4yNygc5G42eSoZLIR3NDRQw9g5l3O6hhzQKvz+a8E3PcZHlOy9sC
	MycIswu+YNZRrQRwEbqEKkz/TT59yzJ95x+oFp5bJjWsgzeEOX1iWVnLfNawnYx2SwaOsCU+08k
	rdC4M5r++Z6TqYxXfvJD2Dr6RXD8gPrpgf7Nnnl5NILyMngWrvCB7sMIsqtleBG1JnMuG2/QCHT
	vdxxS014NApqOMlUCCKT06RPep/Vi3vPpguRgu007N7IQlDkCD+lPKfrR/Q=
X-Received: by 2002:a17:90b:1cc5:b0:3bb:f927:d8c1 with SMTP id 98e67ed59e1d1-3bbf927da62mr12805427a91.7.1798523929234;
        Mon, 28 Dec 2026 21:58:49 -0800 (PST)
Received: from [127.0.1.1] ([216.195.223.48])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm52158464a91.0.2026.12.28.21.58.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 21:58:48 -0800 (PST)
From: Yangxi Xiang <xyangxi5@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Stefano Garzarella <sgarzare@osdev.it>,
	Bobby Eshleman <bobbyeshleman@meta.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-hyperv@vger.kernel.org,
	virtualization@lists.linux.dev,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yangxi Xiang <xyangxi5@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] hv_sock: release sock lock before sock_put() in hvs_open_connection()
Date: Tue, 29 Dec 2026 13:58:41 +0800
Message-Id: <20261229055841.218990-1-xyangxi5@gmail.com>
X-Mailer: git-send-email 2.34.1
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

In hvs_open_connection(), vsock_find_bound_socket() takes a reference on
sk before lock_sock(sk), but the out: path calls sock_put(sk) before
release_sock(sk).

If the socket is closed via __vsock_release() between
vsock_find_bound_socket() and lock_sock(sk), it is removed from the
bound table and its other references are dropped, leaving
hvs_open_connection() with the last reference on sk. When jumping to
out: (for example on a state mismatch or vmbus_open() failure),
sock_put(sk) can free sk before release_sock(sk), causing a
use-after-free.

Call release_sock(sk) before sock_put(sk), matching
hvs_close_connection() and hvs_close_timeout().

Found by static analysis and manual code inspection. The race was not
reproduced at runtime. Built hyperv_transport.o with W=1 and tested the
patched kernel with KASAN enabled on Hyper-V (WSL2, VMBus 6.0) across
20 concurrent hv_sock sessions.

Fixes: b4562ca7925a ("hv_sock: add locking in the open/close/release code paths")
Cc: stable@vger.kernel.org
Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
---
 net/vmw_vsock/hyperv_transport.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/vmw_vsock/hyperv_transport.c b/net/vmw_vsock/hyperv_transport.c
index 551eabe..7746807 100644
--- a/net/vmw_vsock/hyperv_transport.c
+++ b/net/vmw_vsock/hyperv_transport.c
@@ -427,10 +427,10 @@ static void hvs_open_connection(struct vmbus_channel *chan)
 	sk->sk_state_change(sk);
 
 out:
+	release_sock(sk);
+
 	/* Release refcnt obtained when we called vsock_find_bound_socket() */
 	sock_put(sk);
-
-	release_sock(sk);
 }
 
 static u32 hvs_get_local_cid(void)
-- 
2.34.1


