Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924821;
	b=Cl8rL3R+kHD1J5TtEDld8LW+t4BrqwJm4kGtxLtMcxZLMeNW/+M3usDA6tcWm+OoCzw2
	 Nm1JDxd2vt93YgpnQYaf2UZa9lAw3hjQC5858mY5dTAuCIkhqw6V8jkqlD9P/q8d48tt/
	 h7zSqkEkdxICEgvw2BOfGdiwQmmTSOLTmUFM2YC3BhMTG8Yc6fxaldxw78+5ehuEkKa94
	 fhfcV95k3FP+i64ajwdV9+4hqbDBXpJTDa1e9A8RMHBWAJVj9vNkBriWE6CvIrg3c+yep
	 obMnK2WI9pvHo8rkPI1KVmopcT/eMK+iQXFUrEIQhQBdCggXs4LmdD0xhYTZBJSQctg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mzf0pkc6XBadaQOxwsFx+jerKsd7asPRKHTwkANP91o=;
	b=5SZjB6BvTz78N/z36O+mI8CV4YPxrHzgSfJPYkocpYScmv7nGVAdBlFfbqmeDg862Umk
	 3R2g6ZRliR/h3GGd1+utjw/pxSQ1OJMEx9Erq9dTjYY/jkq2bilk37Wvu3lpDkJ1oiPew
	 mwOhhJEyKbXujFqPYOaQgn72GLGJiAR6dC362VASWVCHmNHBR7rC71hUIXHPAvAWMbPeP
	 Er67OA3pQVic5ewMycSpb2UDsvfR4wSbpGcvCl8epWODk8q1Ls981EN7gZmt25tA7tbCD
	 nkA1KMJByY5vH/wJWQIArqIKXxnQu0GAPS+oLdoib5P4jfmdbYLcP3LRzepOmg9d1Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX7bOHoE;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03FB606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03FB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZX7bOHoE
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so191037a12.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 23:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797924820; x=1798529620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mzf0pkc6XBadaQOxwsFx+jerKsd7asPRKHTwkANP91o=;
        b=ZX7bOHoEm03I7vpjrMpozuDpvvmln/VtA8RmEVRINzjpsD5+gR2Qauwxt5wfCDWOqe
         xFW1AbAzE3+oRwRfKSzbYdbIKJuI0nZ0jio2fx1nqEzbh+gS92WtoyBCSxuhQ00VvIJP
         gBC7P4+/TLwyTFbnxZpukOkm2w2sOxiTKOerkurwk8R1iZDo89jWF8KaP9/IfhXNCfDt
         HkZTX+YAzWy4D02FQxirEoOP9Erc503UNiY1BykpD5FyYTOmnWHCXOdfu1zYSG3vAHdc
         EDLyCpS/4Kge1W2oitvBajweWVMsqUn5ROr/+/uJ1+iFZ33WC7Z2KnH3teDTqBesJTdY
         rtew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797924820; x=1798529620;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mzf0pkc6XBadaQOxwsFx+jerKsd7asPRKHTwkANP91o=;
        b=JqFg498yiW2kLezn9qJc9KfUfepFTKxFwIfMPuEID0Ykr3biVgHAwgUdNqld8rk/ZU
         1/QhA5voLLxFoF6BgFVQdcEKHp80Wafna0+dGC5RHKDfABIU68K7c4kzu5XJH5TegM+E
         xipwfRIc0c2fPVEksGkGbm9Fcob/hMvjArSj+w6f4HDKJOlJ9hpRPh+OUgGflTm1//Ui
         L+ewzJTuSc9HS/WcEVWP70v/WQaoQrYgs9guXoE7+aQ7YXQflPyQhbehFkpzOTF2OPu1
         IyZjBQ5ETt1BT/yGDlkgkam5S/Y6dhOtjt7TrZdFbSDxuu4J1gPu0SE4/1T9ImNueIKK
         kKug==
X-Forwarded-Encrypted: i=1; AL+hErHzBBMQbKefBnY0HbwNOP83zravr/YFb316EgUo8hZsu1jGp5zhCqhSkIiPA9F4c2gShBSIyx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9ke5Ao0F/TDGIs1KOrE4h/hKH1Uh9/JTEWL2wCqPt86wtcpB3
	DQNu3B0FgyURvh0PD3f7PXthLZjOLNOK7EQ/ADT6viP52PV+cIxFr2t5OUROvW1AquA=
X-Gm-Gg: AZFdTZdwPu1sFK/WADJE2/3yhV+bLaOfonWYm3pqCgMQpaSBUPWo48+0A75rlQGs2hP
	pw6tThG0k5PHRm/WE8/JqM938brZJLVoYHl4ypwYABA7IBGUEemn3eOFRfPt4A+t0WNwNIUFcgp
	mfTMKgrUimgvA8NXXFMH4aK4pGDrMFoEE11W/+7hnJGLtxKdtHWda6QNAwzJtCjzgv1BGOKy37i
	aNOfBjgoAtjfKnsipuXCN0EOpkCnTyedcux7SzTM8OjN9WnPVaIn8xTDRAzWNtx+vYoQSnOSwHx
	cCmJCiQhq0v2us+Q8cOGbRneE/d9lr2v4JvSH+9CcAxOHAqD321429RuOcFYyGrNnzV2qysj6+n
	GUzK5cQmBzWHJ6aKsFcG7Irx05VO5IbL59Rgpx6DoBCSJpoq9XK+zTIsrfZ7kKKR15Lsu37t+6e
	ytWvovApe+QfOxJrwQR4dbGJHREvKL8Nd+l1HvjgFkDmc7ZLwzV1c+I7yLu/DK7ecbS193lY2I7
	mQFPBW/LwPzuunoMFpohlsjaTtLqcfaOys61qDTH8RvvNsMT36BKmYpcG94RNIfrUO0vKIPE8xs
	mUUkOpzbwu/DtxAwpcsfTEwySd+fQ7vQHV0UtUq30gxxoazp15Vlow88R+pchrX8yIx+cBcyVxr
	SZeJi+Tt13LWTcCZRizYO3Zz/gavQVI5qlGoX3nUKEm0L6o/t3PcS93s=
X-Received: by 2002:a17:90b:1c08:b0:3b9:70bb:e858 with SMTP id 98e67ed59e1d1-3bbbb7bdd27mr1004971a91.33.1797924820098;
        Mon, 21 Dec 2026 23:33:40 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b5c49esm16259260a91.16.2026.12.21.23.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 23:33:39 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net] atm: add sock_orphan() in vcc_destroy_socket() to prevent UAF
Date: Tue, 22 Dec 2026 16:32:41 +0900
Message-ID: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() never calls sock_orphan(), so sk->sk_wq and
sk->sk_socket remain pointing into the socket inode after close()
has freed it.  When an ATM device completes a transmit after the
socket is closed, atm_pop_raw() calls sk->sk_write_space() which
reaches vcc_write_space(), triggering rcu_dereference(sk->sk_wq) on
already-freed memory -- a slab-use-after-free in sock_inode_cache.

The race window is:

  1. vcc_sendmsg() charges skb to sk_wmem_alloc via atm_account_tx()
  2. dev->ops->send() hands skb to the hardware
  3. vcc_release() -> vcc_destroy_socket() runs WITHOUT sock_orphan()
  4. The socket inode (containing the wait queue) is freed
  5. Hardware TX completes -> driver calls vcc->pop() = atm_pop_raw()
  6. atm_pop_raw() -> sk->sk_write_space(sk) -> vcc_write_space()
  7. rcu_dereference(sk->sk_wq) dereferences freed memory

This is the same bug class as the X.25/LAPB UAF recently fixed
in x25_release() where sock_orphan() was missing for some states.

Add sock_orphan(sk) in vcc_destroy_socket() to clear sk->sk_wq
and sk->sk_socket before the socket inode is freed, so that any
later skb destructor or write-space callback finds a NULL wait
queue and skips the wakeup safely.

Reproduced on v7.4.0+ with KASAN using a fake ATM device that
delays TX completion:

  BUG: KASAN: slab-use-after-free in vcc_write_space+0x97/0x110
  Read of size 8 at addr ffff888002ca37c8 by task kworker/0:0/9
  Call Trace:
   vcc_write_space+0x97/0x110
   atm_pop_raw+0x73/0xa0

This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c | 1 +
 1 file changed, 1 insertion(+)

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
-- 
2.53.0

