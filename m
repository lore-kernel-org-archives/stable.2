Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795927817;
	b=Vt+TIEegKoTRzbadpPuD/0k+nXcdIM/MgpoofXZb7KfDFj/qQJgngkVdZPh0+Dmg3kkp
	 Wk6ziXJX6pWUaAj4ebB4FFz3Ev+qMszUeaYB5t3pQSAbWW/p1VBHHhg65zsmPORFDCjp8
	 M2GdzIG5r1BNkhHhfWaGcD9+yMBxaxvhbITBa8Wao7KbximxM2c/DgjnhvVJEiu4Quuu/
	 f4oQHBUjR3GVp71SMfwmcB9q4chKvR5EX6dzuNfsGKWj2nmYnG5DUQqKjLk0+0ahWrD+8
	 m5sYzfBUgI0x+GKUIuBBTrXC7wWZIs3dBwoF5gFZdNhz1BOUzIp+pAS+5z34WSWFdUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795927817;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
	b=G/kB90XxvtKVpybzW1nCnEFezYFIQLJcxq0G/zZEbbD54L0bC+1vXtccQyDnN4u1R2dJ
	 HWOjVnOjriT8T0XoMuatH7IDVWWQSxXjShF2+BCuAvgotDACtbkwv3awUNuCwCAH+xJW2
	 PT6N+l8eGkF8r6RloNrypSJWlORRn2iZGDcueOR2spcOFnqr8yZi+CYXgAikG/duhDVV/
	 KxN8y9RpzWwttbnXda8rmLZRqEdxLu2IwzMd2cJMx/Nfw6wzBitn/vBfNzK+Ao/2Zeg18
	 o1qH1Akp1gYw0lbIn2E0DHnBbpHdpToBvEFnbim9wbrl2bO2m88xvSBjJ14dj91v6FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=dr8hvMRH;
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD110606A325
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 04:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD110606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=dr8hvMRH
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-38431138772so12419912eec.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 20:50:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795927816; x=1796532616; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=dr8hvMRHaeJ1tD4ucU92fQXz0+lTkkvbt+HoYwjVvFlbbCTjs0BX3gZMJ0fdi1E4wA
         pZkKUpfb54yfUxRDm2wyHiSANoME+8lmHUv4pbCzYmuTkz+TodnJmnpm05zO3mZg6Ffd
         X0Vi7bCpXUkSoPK6ISePPjLt2mhrwQ0pwusTRZFOLG2spxMv2NcoCaK8d7IjId7zXAZJ
         tryQ4xJsy2paUPQDzvtgfyTyZgQpi3NW5qgrwHej5rywH9MDSJ9TC8ZVaYLuu+hk+l0k
         PwSsmWJHhM1bepYHT4s84H2YAI4MijNXuORE44XPyGG9U926eUmW4rI5yMkDtAnhCoTx
         xnlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795927816; x=1796532616;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gbrXwQs8XUqOqQsXAOf+RdWxjtot3nXgdtzKGTEtFjM=;
        b=sKdjK62/JEMk1j4neVh7Je7AkuUcgt+vh3S91a2P4keJmO5KJ/O/50fbZDEm/KGcD8
         eqIU/2RbVBRjMicKm0dVErTG2VKLXIRkl9ZZsE4jmZslnnX936EpIfX/LAJ+fuDpaOqv
         rPUNY96/6eI+7F6Lc6+lgVnfgtC9oMi/4UkWis67RJ7UblbdEeWGItG8PVfDyvp63oet
         6crILdtk0qQtDtdoLgEyQVMAuorTP1kGeYVLO7t/2q7m/LaI6g/b1RUWE4gcU2NJPHnH
         KfJOp/+K6jE8kgCaAgXAY/Ws2fmv6JPjZpKvvGAZV23pyv1/tjxR0FgmM+gebpzFT46F
         bi4w==
X-Forwarded-Encrypted: i=1; AL+hErGlA1YkyVY5hZOn0ioOoGGJS9eTkOTBnG5OZFffVFimFnbepU6P0CXqdnuR61M+/B/QVWZs4ig=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M++TrIcoTb8rDJggziyitQHTZwl7LgRDUrzks47LpM/NSl7vX
	Z0sjaihOxytRzj38W2qm1awiK9vbLKmoTLjk1Za8PpudOvgCHvCtglMYSUBsRy8zWYVGQHzuz9u
	xgNCrkvoyOWwKl5i+DUv4xj09MUxTmvD5di0I5aZ6oqwhEwQxerm8
X-Gm-Gg: AZFdTZdWExHeqh9XtLIj8tZ/zM6Y8i/UUdMD/nxqm0PWJgjqiZcxYosutYRoerM6fBU
	Ge0veAWXbqpKr18QeBm5ep78nChEK10eBhlBK8+Lu2goYPb7EzOKo8vdxLhce1sshEGoKx3jasB
	seZne9hsCZ7LcNQxwmAl7A3Ahu8wbgQY8OrHRAReQQvrnKPeZ2LU39IQRRmYCKIrzM2fkC88rfi
	hSXQdQVXE8bvO+uASB3Fg6bRbklCIKahYRPJiYZ5rnXVbF4gJDz4cp+F0LHlG6uuLky+ZmNonF8
	lp8qFbIWUv/jTijvyCkpiJbexJ5TA+VXZY5flbXRQCfs4RpE0sDt7OU4BBt+2fpViFYY5FZ8BjB
	E7Rr3jMQrSqjMfVBjx9lsQxnxRpk=
X-Received: by 2002:a05:7301:160c:b0:382:c1cf:163b with SMTP id 5a478bee46e88-38571419d38mr27216705eec.32.1795927815999;
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38566dd1e87sm4856399eec.11.2026.11.28.20.50.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 20:50:15 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ipsec 0/3] xfrm: iptfs: fix the outer packet size arithmetic
Date: Sat, 28 Nov 2026 21:50:08 -0700
Message-ID: <8cfaaaca-0668-485f-bc87-f9fde6c4b25d@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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

Three bugs in how IP-TFS sizes its outer packets:

1/3 the inner MTU wraps around when the SA's overhead exceeds the path
    MTU; with ESP offload an unprivileged user can panic the kernel.
2/3 ESP pads the IP-TFS header that the inner MTU leaves out, so full
    outer packets of AES-CBC SAs exceed the MTU and are dropped.
3/3 pkt_size leaves out ESP's padding, trailer and ICV, and is not
    converted again when the SA is migrated.

All three were found by an AI code review agent and reproduced on
ipsec master in KVM guests; each patch says how it was tested. 1/3 was
reported privately to the IPsec maintainers and security@kernel.org on
2026-11-20. A selftest for all three follows once 1/3 is in the
stable trees.

Andrii Tereshchenko

Andrii Tereshchenko (3):
  xfrm: iptfs: don't let the inner MTU wrap around
  xfrm: iptfs: count the IP-TFS header in the ESP padding
  xfrm: iptfs: keep outer packets within pkt_size

 net/xfrm/xfrm_iptfs.c | 50 +++++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 18 deletions(-)


base-commit: 1213df0bc5993e479706c5eba5830243d778f164
-- 
2.53.0

