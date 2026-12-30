Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798600282;
	b=c+C/1Pbz/p/0YF9djiW5EwPtoInOCxPAXcFZ7F5AAl6j3/k5wBTqrhTQMEGSXYeIdo7+
	 6heLy1I2V7eV9Qia9ZwzlWqjCwJq7SEHl2oNtbojg0+tvgnUYflftuyNxluT5pjVMlGSZ
	 zHDHFTK6uflMAE3cH6cvKYPw7IompCrESjxqRln+uO4oHEagJm6ETqVrC81GqEb9CLjw0
	 coyO2Y1yXHAh9VbOBxyhCc3BwdqsO1+jRS5bZsQsOz9QqALhSPTPPDp03OCl01OsXIMEX
	 diOeDdcfIUwhckjkbr6b8vcBnvOQjGHZyi6Gjb/NDRsVlfBN00Zc79QEpaAXbBM63Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798600282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TZSjLzn3abQzoyJq7FtWL9MBFn+wy2ZBJTCupZYjAds=;
	b=ryrmMgHiUXeN/S9cY+ku9QiT/z2dBLW2F2dHkZ+ZC1i7pMoVhaoV3cOSjmL6h7l8G0xQ
	 xyBtKs2gZpEINPy4cMX3yzma+5v2mXrn+TCJRbqzc3wZnuMhG9A+WRaGTCJv+TP0fQuRs
	 5jNftsHTeHcnRlD7Jp+UjvBdIxRLxSAySQ+ab/EjOj0zqQJGt1iu2qgSm3ldZtESG8IK0
	 gPiGozqOvL7W6e4AgS5d5HNcWzPNPiSho6ENcRnuSOU9zm+vnquEA9isOL5FzbIN1R9MD
	 oFmd8bDfhkkWsH7jdAw0OJSs97hZVkTyT/eAaJV+yZBTwySiPKtgyHrnOnpw1xsUmBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfl3YSjh;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FA0606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 03:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FA0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hfl3YSjh
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-cd69954c755so5197377a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 19:11:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798600281; x=1799205081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TZSjLzn3abQzoyJq7FtWL9MBFn+wy2ZBJTCupZYjAds=;
        b=hfl3YSjhXJKyldmPivqoYIMGtsuxq8sX3B9SIIYl+fijBncGX4iySswBaYcKvOW22I
         ASG7OqhFNZJ8u6XdtPy9/TYQ6i7WjaWkexbsR1l5liwJQPlWG6CVwMy9pA3+IzDXKqAO
         NUORPjtpabHqGNcnDZVWw3MN0jtSGr7OM8PoM2w+4YFBHbPK6i59QXvMGp5Perqm/JFW
         dYKegFiKK7mOHmMOBWalfjPR8durkZUmy2uXh5hVVnBXUqfDuV9YsOGGr6aQjKbp7/Du
         Pl+7lHkqvGzdfnPir9zvf6wmjXWbWET2fjrKS01QOkbj4I6kmo+vwJfK0y1iqiBpw50x
         45oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798600281; x=1799205081;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TZSjLzn3abQzoyJq7FtWL9MBFn+wy2ZBJTCupZYjAds=;
        b=AuxDWJjApYZSlYFLu/RmtILkykkJfXb2GwHfDvhEZsFpTpmlTGzfkIP5jqjgb1hZE/
         Jd2c9g5bN4o++ts/qIowJx3EstZAlRU/gffAVyCRlzL+JAeSh/tdQUQfe8yAfTV0yzmm
         7vKrITfTfMaJSlMFYAdqJ9OZpHeY/+Jz6cscfwdVu8iTRS0w4pTKC5zb6CwGNuHJqR0h
         KK3bLXFOQMEpN9FwYySIRqquoGutcmuFdOpR0x2EYLqbSo1aiWIBE+Cw00pkpJA7Ind5
         Y3OWaX42CKEW5Vv2R9eTuOVO/8qT3byj9U4xYT3TRE50N2GeJfxn64mlv+LYTIvPZE/X
         p1ZA==
X-Forwarded-Encrypted: i=1; AL+hErGo7LU7sEcBC0o4iN+j82a6ZYbr0IoHMCK4vgZ+k60n8gyX8IqG1ZwUs0iGx8Ck5e3lF8t14yU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcdZP3PMLZLDIB31TNjjbxNXMELZtxOtofGotrakyHpNwOmnqB
	MRNK0i/KicaHAGgWbmozzcKB9m7s94QLAA0EkvfuEqPw2JXlnCZcu4Wl
X-Gm-Gg: AZFdTZdyn1dgvQV2qh9fx8JNUXrDVFXpVWLioFNOsR90HvBfKn1/vtoro4RhbGDUVWH
	/krdsSc95dB1pMKhiqOHkNt6GUbwELr4YeUDBpc/uQNrC1tNYzOp4K1kfHaUuD8c/GneGgXNxEx
	2b5AGT5ti5A6bC5RjQcKVkjfmPk5+ni4B7PsVB+vAT+yNdAmhoHr7sBEdezF8PVJkhhyohgAhRy
	6FVJ5zXrIrNjPXboOdqVFwalcuW+/4Ju6cMf8N0EHja+vfCow1WS7oZPRCNKMplJjkO7+lxwREV
	RZlikZ7fl/U7Dj5dGXOGmiizD8pkxEkesQZci4W++cSkNqCCqtvVikHVrtYmVpVqXyRy0qlhqRW
	qKrBzcCn9biGkgNlyH+O3pfQfzomoOLaxsL5e9wF5v6EkjyViQpcpEBsHoB6H3Nr2HWdChikep4
	o612S/XYAy3pTDiAH3jmSkdH+ee70KwtVsticJpMilk2uHu+LoThbGnyN1BKe5lAF9ksAO0rHik
	nH3YjoPf7CNtpolmjDujAeMChb4bRzevpi22cxVT91hNziWbtNsTXdsbhGlw/QnyeetVLMhkOjD
	SckkeCpGK76smEBMcWYsgoJpBzpKuAauTGwDQTSNg7b56E6v/4M5dB7/Y8g+RslmnxJFBnxzoNm
	uIPpY6pF7MZFTrUdgJQF23RNIMpSvGxPYb2rhaHEajzq85q7ICkkQVp8=
X-Received: by 2002:a17:90b:2e52:b0:3bc:e423:9df0 with SMTP id 98e67ed59e1d1-3bce4239fa1mr1329119a91.8.1798600281031;
        Tue, 29 Dec 2026 19:11:21 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc659bf16fsm9587823a91.4.2026.12.29.19.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:11:20 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com,
	kernel test robot <lkp@intel.com>
Subject: [PATCH net v4] atm: fix use-after-free in atm_pop_raw() and vcc_destroy_socket()
Date: Wed, 30 Dec 2026 12:10:31 +0900
Message-ID: <20261230031031.599-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073241.492-1-sid753855@gmail.com>
References: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() does not call sock_orphan(), so sk->sk_wq
remains set after the socket inode is freed.  When a driver calls
vcc->pop() after vcc_release() has completed (e.g. solos-pci
pclose() failing its allocation or timing out with a TX skb still
in card->tx_skb[]), atm_pop_raw() dereferences the stale sk->sk_wq
through sk->sk_write_space(), causing a slab-use-after-free.

Fix both paths:

1. Add sock_orphan() in vcc_destroy_socket() after vcc_remove_socket()
   to set SOCK_DEAD and clear sk->sk_wq before the socket inode is
   freed.

2. Guard the sk->sk_write_space() call in atm_pop_raw() with a
   SOCK_DEAD check so that completions arriving after close skip the
   callback instead of dereferencing a stale sk_wq pointer.

Tested on v7.4.0+ with KASAN enabled.
This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261230014622.yeBJHWfL-lkp@intel.com/
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c | 1 +
 net/atm/raw.c    | 3 ++-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/atm/common.c b/net/atm/common.c
index 81195727fa1..488d309b481 100644
--- a/net/atm/common.c
+++ b/net/atm/common.c
@@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
 	}
 
 	vcc_remove_socket(sk);
+	sock_orphan(sk);
 }
 
 int vcc_release(struct socket *sock)
diff --git a/net/atm/raw.c b/net/atm/raw.c
index 87d136c7554..7a47cd476ca 100644
--- a/net/atm/raw.c
+++ b/net/atm/raw.c
@@ -38,7 +38,8 @@ static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
 	atm_return_tx(vcc, skb);
 	dev_kfree_skb_any(skb);
-	sk->sk_write_space(sk);
+	if (!sock_flag(sk, SOCK_DEAD))
+		sk->sk_write_space(sk);
 }
 
 static int atm_send_aal0(struct atm_vcc *vcc, struct sk_buff *skb)
-- 
2.53.0

