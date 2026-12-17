Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470306;
	b=UHs7VROm4c7FNwBMYUxzSaMWCVahXRXsF9HXy4zCNIF9lYl2Q2Rk3yXXoUH8hBKJoc0T
	 mr5Ui43FFAMxImBkB5MCmVPpE3diNpBczj4C34oicaXmb5rgsUymiXQYR/eLFpPLWmr20
	 ZVd9ti8WRh/TJ2+fISRQm8/b630wDOwqJhQxHU+OUHgbppIWsdkY9MEPeQsVIQVn4ibEZ
	 ynzK8M0NFGG+i77l9T58iV3ag6XpfXBmqnhnZEIGrWneg2BGq9aYxRqNUVgtMBvSJxDX9
	 RLm3ilCA//GAEAAY8unMeAKVIDjYjzEvDbsZq9CdXrKdarcLu0Qdc84IG4crws5DUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470306;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:Received:X-Relaying-Domain:X-CFilter-Loop:Received:
	 DKIM-Signature:X-Received:X-Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-DetectorID-Processed;
	bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
	b=yt47QLnaZptQ75w1KU1S6oCLAZ8RDsitWAVa7TgDmslqcvnawBwfjFwCefccJ8Lj5vla
	 yFZKiFnUvSg99bCksswEeFWBiz/66+1ThSyUyme78jEcV9bSxTQDomrHw9yKTsFrQDPQa
	 JoCg1+O4PdHumE/Z1cZSu30dsBd+z26iVV7L44S82P1Jg+kQeOTTXODIKr6eVE2zpRPy3
	 xK4/NXp83vGI5/CacBen1iG1Zc9+LaWp+0cYYyqP73iaIhbj9zjPwHkSz2OVtOjvQy74a
	 FLRto2YLDd0mOLzUFcmOSwJ40dIOH6ii8hmZNMAJmYkHxxnFn5BWaIIbo7CyS+39tQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ElGo7QHQ;
	arc=none smtp.remote-ip=209.85.216.98
Received: from mail-pj1-f98.google.com (mail-pj1-f98.google.com [209.85.216.98])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D86606A326
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 01:18:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54D86606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=ElGo7QHQ
Received: by mail-pj1-f98.google.com with SMTP id 98e67ed59e1d1-3b95681ea37so91460a91.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:26 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797470306; x=1798075106;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
        b=Sggc7Sx0wTabLg34rEuzThPbOUKn8h7lHqTCMTN1PdkI/skgnC6ZBdNrSz0ASog6FP
         vXbxe3mQrNywKNH+w+/85jNjVHFEXLxXh6jYiu/QXf0uFlLZiZ6YcuCe3IR5TNgw0/6m
         rmLWxmC3kjlt8wxQBGFSbbFHoeF65FVQaCMo/9NKZqHiomTBTqDwKkl5TU0iFYEXrF0M
         3cU31G/QnQsN8CWNDaiqpAANgSYaOLejfKXf02/+q973SGXd/0FIW6bG8R+LyPNwFK13
         04qv+qvGCH0hMfUcufA1adwC+uBPiD7CqMeShRrxY1ljzpuq4rMpNfITzehDeo3B97MG
         jxOA==
X-Gm-Message-State: AB4q+uGjSWONtEIwKpgWHSuTfBV4VQh+rN+nq5af23Ry/vmQZss7j/YX
	1NfK6F8w8hlfqhLhOb5Y77bhGHc2AteY/W96iY9O5X7iLlfM3VbPS7FWRk5qEYQ8un5hN/m++p1
	jfJhtfEecGZ5Mb4jd20hsU9UFiRmL8BzDcKn82KgXlGk2v1L9+dRmW3w7lrFIhZdFXcKGDSdCBx
	sLjmmoVIlMOhWWaKfo8dbUpM8oS+WnxmfPyGUNpeBuRiAVJjsWUExw5r/llukXt/C+KADQzP6/U
	c4OdZEAZRdztV5/
X-Gm-Gg: AZFdTZc0DTPT8USLL2CkyS+HePMU31rHFXzRZsJl18VHYd1cN4I89AhlwCbYpq3JtV9
	1QYVUXueuDU5o0zvxu5vQhsSaTVu75OjFgX5zHAgjeEf1V8AsGBtgzgp7DAso0ohfdumE5YYwOM
	UrNePKRhNEsy0V0bbiVZLm1dIOL/GwMxMvGLGSepoEaN6FnvEu4Vz0KA1sZ8Jn915VWOmrYJT/6
	lBWIFfM6/JhJ6wL6LUHxKVfn3NnAjty/+H7FcgDTeQWjtOg08zwdaN6YDLN04UiiZ3GP8cSfBwC
	SHWRGd4P+5l5KDh7BU+lPRnfRef+Jr2VMIiLIELqje3r0lFSTEIVocjz9X5/OyrgmzUtArSOd0d
	m9p/rH4GZj6ovSmkBIFiubiYO5Mvhzt/yzCrCtjizGpmdY2WRiPcs7EAO4fLw2fJJjp8ilF+pCy
	UvLJpNhFd7eBx5c4EpqhK59YdgJoPDh6AbZNlP86WMZ+t3QmhXWKU=
X-Received: by 2002:a17:90b:1a84:b0:3b0:99f8:eba8 with SMTP id 98e67ed59e1d1-3b9702162b8mr66038a91.66.1797470305703;
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-20.dlp.protect.broadcom.com. [144.49.247.20])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b935096477sm2891608a91.5.2026.12.16.17.18.24
        for <stable@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Wed, 16 Dec 2026 17:18:25 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-921286add9fso2830996d6.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:18:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797470304; x=1798075104; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1l8d3+JfhzSnW2KZFmjdALr63UUU9LMFbHQIFSzGkgs=;
        b=ElGo7QHQ77kPIA0lx/emFFKYQ0esm77udVQqAapYCJauAxwjU1HajvCY60FUf8v2Nf
         QgOZnMZeajOpluuuyIpktoKmUBGxYxh9wdemqOX6hiXOjRQ1VJmA7/EFWPPBepQnM0Hw
         VlNgyqZIg2R81R3tsWGFYv4znQpRSSeK1qknY=
X-Received: by 2002:a05:622a:489b:b0:533:9381:7603 with SMTP id d75a77b69052e-56050ab2b8cmr1149391cf.12.1797470303861;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
X-Received: by 2002:a05:622a:489b:b0:533:9381:7603 with SMTP id d75a77b69052e-56050ab2b8cmr1148821cf.12.1797470303257;
        Wed, 16 Dec 2026 17:18:23 -0800 (PST)
Received: from stbirv-lnx-1.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd8a8dsm33078501cf.2.2026.12.16.17.18.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:18:22 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: stable@vger.kernel.org
Cc: Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	netdev@vger.kernel.org (open list:NETWORKING [GENERAL])
Subject: [PATCH stable 6.12 1/3] tcp: Remove stale locking comment for TFO.
Date: Wed, 16 Dec 2026 17:18:15 -0800
Message-ID: <20261217011817.3157695-2-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
References: <20261217011817.3157695-1-florian.fainelli@broadcom.com>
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
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

From: Kuniyuki Iwashima <kuniyu@google.com>

commit dc1dea796b197aba2c3cae25bfef45f4b3ad46fe upstream.

The listener -> child locking no longer exists in the fast path
since commit e994b2f0fb92 ("tcp: do not lock listener to process
SYN packets").

Let's remove the stale comment for reqsk_fastopen_remove().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20250923005441.4131554-1-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
---
 net/core/request_sock.c | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/net/core/request_sock.c b/net/core/request_sock.c
index 9832f4490d2b..31389f875b19 100644
--- a/net/core/request_sock.c
+++ b/net/core/request_sock.c
@@ -53,9 +53,7 @@
  * a simple spin lock - one must consider sock_owned_by_user() and arrange
  * to use sk_add_backlog() stuff. But what really makes it infeasible is the
  * locking hierarchy violation. E.g., inet_csk_listen_stop() may try to
- * acquire a child's lock while holding listener's socket lock. A corner
- * case might also exist in tcp_v4_hnd_req() that will trigger this locking
- * order.
+ * acquire a child's lock while holding listener's socket lock.
  *
  * This function also sets "treq->tfo_listener" to false.
  * treq->tfo_listener is used by the listener so it is protected by the
-- 
2.56.1

