Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839561;
	b=zKdMt5ItGPmCXR6NakvZNS6d1K5CQrUFE87sf/3hux6VXEWa609JuSfv1uOE0vwgAjZH
	 5stFG4NFxCUEW+SxCcyndKJHByxNCtRMAK3dszHOpmFIgHHsV6tp4o02k2jRuEEXut0HT
	 31vuiGVIVhGLLGe3ZajxUQOOySSOA7rhlWr1Z1CchdeDfJpVL4A0dS0RvpxD82PA3zafB
	 HOk+scR59PRZXaZb4D4jxNnraL0EmFnChbLJAS0WIxix9f3is74W3FXB7FAdp9XqtQsHl
	 xGZUeb9xVad9ffixVEWtKSKZ4jXo2SScDaPGjOSNv655cFmKG0bt9ws1MZBGT9Vuwgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
	b=WWwAriM5Nu+92yWMeugVGon9+Vleb3DG3bMTy08xd7kCa44O39UYTxrh789y0BGh30oh
	 X60nemhfg1JthGNK13U3DG87tRRP0BhQUSjvZ0+4MwiFr3R7LBl91YepvqatKw++L+WIx
	 W8QLkd3bSAekGdfTXYj5ecnRs3xidzk4TSk7RNdCzts33mdJKnMoDWHIMj2CczlTROgxm
	 qSvkEpq/vL24BL4GROL9d5uPGSwlx8TEGC/jPwbiUIGsR3n4uAkES1ZvF3JLJKJG0N9i8
	 cQBiWuYjq2sOdiVLAP4wIxwUYoXoXtyeiccuT/4XzqwMkP4GJFyFXiVKL/42M2EqNDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PHA8xJaV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3BD2606BD5C
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3BD2606BD5C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PHA8xJaV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso1913533f8f.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839559; x=1798444359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
        b=PHA8xJaVKxkS1DgkTo5ojv2aOSzkCrP4vvRMPMT2bo2fcOw8R4wPAhVs1GvpqxbV3k
         RaC9mL0tQ5vF/Hs4gYAM1Au7CX2sMWjZDxV34rhzb081J97+UXAsJtIpPgx8Y6vnKEU9
         16vy0Tsdt32QSG2PkbMvdu9FgOm1Uo6OLAoQwHefcrQZVJrHCSnUpsPIZ+LI3EFlTir4
         WG+0zGNtChDPHuRWne8TB53qDnVjjel9dgyxrSJDyAVLIdUPuH/ueK0uv3BfwkoN8lW0
         eN2yXSbGvh2WpBRoOme7Qlycqd3rwmW6zgGns9TjZGvWkCq+yJ93cMyM3SRCSJlAgKyq
         WFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839559; x=1798444359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i+40q3xDZavNwUlgmpePQwLGmNMeXho4iNqXUu2HUho=;
        b=xwoHIf/bXtERUR82pb8/AitdbnlId2ckxoMrpPwj8W3DSY3KReBRQJDPaEK6Wf9WNb
         rIwgA8nJdpN9O1PLQtJam+zXmr3n6Tbl6MkQAJYA90WfzI4NiSiRLYLbxDCA59sZDYBd
         u7R/vTWCPWM+Zt057KUQszlW/nOCcJME4bGuFQQFEob/8GibfxrpbUaXIZZebZBc1A4g
         6wkGfMZBiKpT9VLMujdofk+KRYGYMgWPvl1RYzVhfy91Cje6PEJB26Qk3xHDttWSCJ4v
         vUReDqi7roNCT7VB2I/Ian0UXkPuIp7ShU+HQEJ6tMlJnFzTa/Hup1MrNT5Ej9CeSbTp
         LLOw==
X-Forwarded-Encrypted: i=1; AL+hErG7AZdJLQNAlaBUJLa7F05n434+xOQzevzwQ3RdU31rZt7YYvv7qCmh8TdTzk+xJw5PSbnH73w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEED/YxsDrlB8GcEw/MaBeWafnh3IlaSy+qu3mlElhM+dVuxwR+
	FnQznMJeHZVzAvT3L1pkvkLRvzpCZYaKEt9e1evsBhnAdqibtHLkgNv7y+sZLd/2ac0=
X-Gm-Gg: AZFdTZc/xIkp3cuR3EIxRI91cJJ0+GTk1Aw5wdRI1YIQvR8b+kzUzIC+9yLzX1aS4Nd
	4tBt2l+OEqI03WmoxGS89NnlBMPjk2ek+mp5uoh+eILGijaGZePETkEOMh9PfqmLd4aeLbqpe9d
	POp+Z+5QiW4J4OVLYcyBaVhY9psthuOVets1NP4Y6MNuEJLXC4X31G3HINdTCEv9TBFim07eHFu
	9IWq4eSIar/OoOkHQm4OKdFckvi81ydcnX1b1YevllLhI2DR0QNyto2QDlccsgr97sbcnFWEm/l
	sHhUGNdr+vOnuQTxKCmihSKG9yKT+sRgtenEXcRAxmyrupG7qaHS2ZElVPpFoVzuUf/mW2D2vrX
	pqwD3Lq3awEVARl/vm0g5LAlc2FZexYPlUtiDSMhsvwMNy0Rmvl30EyKHKfklcIvW/2Ayf/v0xq
	eUpGIXV2Hcq7n9o3os0vt0nB/z9bCenIhjE+Q0YlB2FTKYEkz00lI64Zs7Yyfpd9FwOFXaVd1k+
	1VPIne6sCHi8VGPVZy4UL2ZW7TE5KW2tgZs1QllK4Lb+D8/gFmWuMDk3qfSWWQBgs1uu6TMiqhz
	lG1Fqx9SLdc/AmfvWNkoCd1Z1+gYCuWGcRj8veKRwjtivPD2CzSecwHhIrdyWgt9/9Oz6uJ28eb
	X0E0PklI4ZdFQrNMN7WUYQgOujz3px5rPIxahyc1pOzD6ff6oiIirpsYdo7z2Pv5s804dnG4=
X-Received: by 2002:a05:6000:454c:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4eee37bf86cmr7038237f8f.45.1797839559185;
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:39 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 19/64] ceph: release the new inode if ceph_get_inode() rejects the number
Date: Mon, 21 Dec 2026 08:51:24 +0100
Message-ID: <20261221075220.308494-20-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_get_inode() consumes the reference to the preallocated new inode,
but returns -EREMOTEIO for a reserved inode number before it does.
handle_reply() and ceph_atomic_open() then drop the pointer, so an MDS
that replies with or delegates a reserved inode number leaks one inode
per create.

Release the new inode on that path, too.

Fixes: ec9595c080c6 ("ceph: preallocate inode for ops that may create one")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
 fs/ceph/inode.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/inode.c b/fs/ceph/inode.c
index ee7074f0b69f..91ea0d87f9d0 100644
--- a/fs/ceph/inode.c
+++ b/fs/ceph/inode.c
@@ -286,8 +286,10 @@ struct inode *ceph_get_inode(struct super_block *sb, struct ceph_vino vino,
 	struct ceph_client *cl = mdsc->fsc->client;
 	struct inode *inode;
 
-	if (ceph_vino_is_reserved(vino))
+	if (ceph_vino_is_reserved(vino)) {
+		iput(newino);
 		return ERR_PTR(-EREMOTEIO);
+	}
 
 	if (newino) {
 		inode = inode_insert5(newino, (unsigned long)vino.ino,
-- 
2.53.0

