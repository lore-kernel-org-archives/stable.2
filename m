Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410149;
	b=VZGzXOT6hHzcFS31BfaWZiDEvhU0u1FFYVtOfCv/5pYO/RqbrOnWM/JHFP+yEPu2jYNZ
	 86oCZ2MLaxLjRzYeiOq+j1c5pNXYjVsVE/i/UZwEJRvvXWh/aGMYiXG49UNrkyinnZp99
	 ChgCUL+1AKdZOd2umphbDfv8/sS88lP5UmimTOjV8pkubTuZj5VVWFJsLXIIoeZO9W2QN
	 LfuisoQsZN9qQisCCAdI/AlLKtM1tv0T7mNHvYqSsgHAfJNddOc5qRxGJ79F0bt9cacEz
	 8PGs3KJQN1XSnZZIPjIUeheuffKB2Se6NO3/+mZADbcqnGvJ0N7sAwukXFTfapsHrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=46Lo358KyT2BiDBrCF+oXHubf4ZL1HhLfTDLIUNoSe4=;
	b=JLR9h15DxVM+Juxlpcgy70ueOgoFpqj/rg6G4cqCYR8CEg7sS2TkLGdJRQpL2MGTfMYB
	 IW2RT/r/kFfDkNUyed1wB3fh+NzmpS2frI18e1w+ElUut26z0ZZ2AvsMaR9ahP3Xew1os
	 /etmiCHdGAYJjLFEB0Y0H0WWeWDxKBAGd0FvaWnkmIJQBjaDYTz5aJoR96VKibwIIpcj+
	 blmpA16+/U+KEqAJJoMWySMp0uNKMIXnR+zmtLJj7A5SCuwLwDnIi4WJe4ztWkSXsf2Xk
	 3FcRqU+sGkk8W54xyhksbr5IjHSpnH5JhvgeNP83LAiiNYOpvd1k5BKEhb57RUWeRrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaVO8zH1;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B404606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B404606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uaVO8zH1
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1488364c88.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410148; x=1797014948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=46Lo358KyT2BiDBrCF+oXHubf4ZL1HhLfTDLIUNoSe4=;
        b=uaVO8zH12rpjYGT/AB4RFYc2flkEerPcnwLVwCwtMDMnmUTnh7pE9F3LnDK+ADXw7i
         nn+DCALYDVpZAbxbIP0uwcph0QYxKYP2xmhFTvCbMmZAQeY5ERcm9d1KiCf1lTrr/njd
         GSMIuDX1z1+typPw0M9B636AjZXewuuL3dkn0K6xBqIiIXpx0/abmyX9tgZIlItI6hcD
         1Dz75qNJMISI+FB0GYwaodJM5ZHiOwgszA9vTj2MlZElUhRYvHBf7UlUYFlb8cv6nYIC
         j5vNpfFi5fB0YmsVjk3s9SROEd4fPpEulBfOFE+3I2gNoPQKg1RcLa7NWm/BxjEnJwKW
         rjBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410148; x=1797014948;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=46Lo358KyT2BiDBrCF+oXHubf4ZL1HhLfTDLIUNoSe4=;
        b=enAcwkF58Pts7TCYoZN2KM8jrxb/IQ/NPyZ/dwhifZAFfd/lmVeCeEgOvQDluuNE5t
         d8uKYGkr00N6nwbETnpPKvauPHKdDh1wi8llkRgackq29nhD0MlIvIvRx14mThgOOgVb
         6Dj87jMedMDCgsnrxglh9RDzGEDHeMhPKDNSucEDnxpnehkYuxI++z4EKT9VIILmA3Ad
         t1BcrBffHfD70dHrKVLXIHRWrJA+fjszhZACSkdFFs7PFk7tHBoGC915UmB9t6h8iRcx
         FVNLjfhs8k3/cbQqV6RFWW7ALB7EdhqshH79ztF9V7ApShf/SNCxJew+AMHf9WkluGn2
         u0Nw==
X-Forwarded-Encrypted: i=1; AL+hErHnkCE01UQ3hqJPejKCw6ZbS1th2a4A6nr4BD3zX47r4Yd1nrM3FKC86vPH0uNll0dQUNCCOZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KoZWUXK/JkfzPcrwIJzaL4K8X33kcCyim0QVz726scaPZkXmZ
	3RLU56TMFn0Upt5pjV1nHyQmNlEMUeH3g38a5uz3c9I2O/u8h+CRDq1F
X-Gm-Gg: AZFdTZeUDEkqcSbUd3TsOjJiCw5Kst/lLw18RBT7kYcvfNfcHQWAcloFUJnES9SQqrR
	Uv8NHaosg3d6COHyWQgJHWufxTy1t3Sd7dVvzKn9bXzjdoxk5YncGWGP5uTBli4xxU3dhPD4qcV
	CRaX/gkzavBlrUbKwVhpUR4jjkNGBf97N45gXGFklzwot52nOd2wkaH4f7F7StcDNY4YFhThBTP
	B7bscEzf7DME0rlApr9tlHYEOQYo8LzNf+shNvPyaHeqmizjq5qxwQDBLSdwVw+g0WcTagKJYv3
	y1rO9fs/bmJ4P6vB6r+4y2ecS6MPSMQXJm/GeaSBpQtvvbHIkLwJzIuGFFUFi/8V408z84bmnTc
	Xi+IfTINM4ViBSZlxnxdEXTAfRspyyWAmnm5sDzfjDKpvv9KLwUnKEojYDewXm3ZcAMJhHWxsX4
	9vPk0yiJg/BwiYpDvHAsIuKXdmFeR2+ODw2D6QrNgEWUgdA4/ZA8ttL9nnIpuAKnkfyHFIdNXGX
	YXic11GztrFMwNabzGlJMNuD5kwchpFdilItg9fLDWlacG/9LKZTDoGJJwgpCp/rN68fxMFaPAN
	s6Ntfsy36Yl+nwkUnQ7wTh3wDF/hbyDk0SRZ0t7tY8ttghz/FOVXofdWpsJ7JoPriGo=
X-Received: by 2002:a05:7023:e49:10b0:19a:8e3e:530e with SMTP id a92af1059eb24-1b5d70ccb48mr2507478c88.8.1796410147709;
        Fri, 04 Dec 2026 10:49:07 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm10166434c88.0.2026.12.04.10.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:49:07 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] ipmr: Take mrt_lock when filling the output list of a new MFC entry
Date: Fri,  4 Dec 2026 10:48:40 -0800
Message-Id: <20261204184841.1686426-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204184841.1686426-1-praneethb2002@gmail.com>
References: <20261204184841.1686426-1-praneethb2002@gmail.com>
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

ipmr_update_thresholds() reads mrt->maxvif and mrt->vif_table[] to fill
the output interface list of an MFC entry. Its comment says that it is
called under mrt_lock, which vif_add() and vif_delete() hold while they
change these fields. ipmr_mfc_add() takes mrt_lock when it updates an
existing entry, but not when it fills a new one.

This was fine while every caller of ipmr_mfc_add() held RTNL, like the
VIF updates do. Since commit bddafc06ca5e ("ipmr: Don't hold RTNL for
ipmr_rtm_route()."), an RTM_NEWROUTE request for RTNL_FAMILY_IPMR holds
only net->ipv4.mfc_mutex, which MRT_ADD_VIF and MRT_DEL_VIF do not take.
A new entry can then be filled from a VIF table that changes during the
scan, and its output list may match no VIF configuration that ever
existed. Traffic for the group is then dropped, or later forwarded
through a VIF index that was reused.

Take mrt_lock around ipmr_update_thresholds() for a new entry too.

This was discovered by a static analysis tool: Clang context analysis
checking the locking rule in the comment of ipmr_update_thresholds()
(an LLM was used to turn the comment into a rule). The issue was not
triggered, and the fix was only build-tested.

Fixes: bddafc06ca5e ("ipmr: Don't hold RTNL for ipmr_rtm_route().")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested, and I have not observed the race
    myself.

 net/ipv4/ipmr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index edb6038ce956..969d5fd9f053 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1305,7 +1305,9 @@ static int ipmr_mfc_add(struct net *net, struct mr_table *mrt,
 	c->mfc_origin = mfc->mfcc_origin.s_addr;
 	c->mfc_mcastgrp = mfc->mfcc_mcastgrp.s_addr;
 	c->_c.mfc_parent = mfc->mfcc_parent;
+	spin_lock(&mrt_lock);
 	ipmr_update_thresholds(mrt, &c->_c, mfc->mfcc_ttls);
+	spin_unlock(&mrt_lock);
 	if (!mrtsock)
 		c->_c.mfc_flags |= MFC_STATIC;
 
-- 
2.25.1

