Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953870;
	b=AMzsPz7zRBlcOHsj+BmSasX8XyFfK7fkbwDN2BVkJgHtxRmKVY5O/eQq+6a1/NDosLN/
	 XMduLd3zti9d9/qczyadTL1kt98iLJ6NaLmn+fC3DtY1SnT3m9S99MdHaO+pBiaJEkOKo
	 wvKz+ptZAnANj0rF/BBfxfqPdHSi11mWFTiSrAZ43XIa+we/WPLFYQLUzl5EC++Fo9YXr
	 Yxd438Wmk6tPEKXvgpsFxWo6s/PyASMPR+W04N0awlNdqV5wyOdNNdIEi4y4GHBSuHH/L
	 as26lO1KrMXHsY0yOnQnWAvYICE3Z4xXW3fJ4KsRA4k55pbjAbZEHdBLktSNkmbYWow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1VGIc9VTa2GPYnhMqHuBrvn5j1QCxG2nX0wM/X/fS9E=;
	b=3FfC7JCE2EJiYkwmZZzjyRD59P6nUOmDzWi9+FjB/3H40qhzNzdf7Oz4UXb08BiM+vfs
	 KL3g4M7dx1ZnwxAzulTqC+CCD1wVId65cN2YkG4llM3AfSWlDFB6pmgwkHJaVqtqeP4y+
	 l467Z9nksmT4dVSDS3R7eqp/XQ+FVquXAUvEYQuch/DmVMW6tD5H6RIPl5lkxSIAIqd9m
	 C/YusU7mv0UCAHAfCfz7/GCUk0GfjatiP42FTy5OYvDHhPve34+ICDzftw+tAVkgPutJN
	 EX7O+VgMD545iSZ+tc7b/WhxKmxnJpIOVqjBzGaHw2eCJVesySKcIokCMblvMUOlpmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho24fonk;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BA9606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:37:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3BA9606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ho24fonk
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f3f8e00920so5393935ad.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:37:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953869; x=1798558669; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1VGIc9VTa2GPYnhMqHuBrvn5j1QCxG2nX0wM/X/fS9E=;
        b=ho24fonkYjUipjwpBjGgT/tmE7Ht3QIYlSguTi9iIVxj1UTKtvhnbYyHI210T7DSFT
         GzU26BblZrqSZmHclqgeKA/ZNvBslEfaJAcce09n83cT9BHnHdr//gytGg38DsNrpCXj
         BdYcULd9P0nvT5GeKgRFDzJm6y9AU46/8wWgzy11j8WIUl2QkPhkH/zSQaebJTqOgjpX
         x1ZQtWuzgT0Q6Oi8KYvL9nEXyAl7ChuCx7JYULUZn+JAibKyfhhEGfWSdCI3mzc+E3wK
         Lddib5ef7s/5WpMj863NWtKforDDp5TJeYnAra5I7DacSbDf720Em7d6ZsK3MQPOT1wc
         hERQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953869; x=1798558669;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1VGIc9VTa2GPYnhMqHuBrvn5j1QCxG2nX0wM/X/fS9E=;
        b=SGBa+f3Gam3yVZ8Cej/cZGsOb9G6y8a1HraWxHq4unzvdTJWlxzF3nqa7/T0ZG+h3Z
         YWWRSTJPliHPZ5FYu19j86j0a9Oe74qLIXz3Tt5kxB8o2uPYsIgGItEMUpzql6bzbeNh
         V7Zz2tzVdqmG1KL+HofNaoYW/gAASDFQcxs7fm/Be66fOXkoLqjoNHxITYiUMsFiL0XB
         JcWoJcQ0g/3y4JpN6Zbvu9ZP4NtBady9Joog7W61uKXi8lsbhihwaf7M1TESAjKuKCmd
         d0BNBfnIESxlq7CQEx0wFziP1CxXG477xyYTz4cDf8cd6pQOkq6BLJ7Z980Am0cDRcCf
         aJFw==
X-Forwarded-Encrypted: i=1; AL+hErFEIoejBQTGOK5GH8RlvyE15eEPCQILo8N1uYJeDavIawCDutkTZ5oQOtXBFaCc47qDdQrx2VU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFoe1f30Azg9xQXiAHXvSlX5lGphCJI800sprAQB9tWdBdIsivh
	yh/jFol1v8GrecrQRHvBvuQaRi/teE2olID/Js6CLm5ddkXWwcDL6Plg
X-Gm-Gg: AZFdTZfs7smtteH51ox5gCOeJNm//5gtzWFkdoIP0ayU9451nznIWk05d6Cq6tz3IbU
	cCWfdr1t9NCYAWi8UCsW1qLTPwN1MCzRGXBea/aFWjYJ6Ozf0mq6g11zkYu6XMYO7pu5MAmQDCe
	9vritD0PH0jplLaQ32ynxazLs9MwXg0fDqylzeLI9edtLLT+sc2B9dLnN20lh2pLoEbi5Y+Donk
	MJFkc3mejVYzj0T1rdwcGw4W9/sZbnccxahpTbfeTVuagAoR4bBlTFGzjBBeyuduBnJa+EY+C61
	b36/PBx9lDarmQTOgFBznhRY1Tr8ltaQlo5Cc539p1fSKRzZZTB/YRjjjhafap93ydjQTWqiYSm
	gu7Z1YrurT2APZMMjSJJEu8LRhVsNocvHy4dJet2FDocwxkl4BT6MNPBXjam3Nc5WrPU47os/BA
	XR4DsvvSTPHruEzx4UcCHxvvzmn6ongyUtZhIrKiA9FRwWYDGJOiH8Rsvk51EU9RouOhrBYuNgi
	nVmiHYP3OwEThCB7g7M1Mytlb1Q5lKXzXioMnLFmbWuuppUvUbqjAgf8OW4fwzdArAeJ2YPl0sh
	9+TxBfSlT1PHh0HHEVMcZ2hQlLI4V8DSGLvOm5pESY+yx0mHWdMH9rSebC6D8+zbaJOKZrYltcw
	w4fv+fcJ94S8t+U9Lp32biyZc1IX3CU6k6HwfIq0k4+1TZNel6uij4W0=
X-Received: by 2002:a17:902:c94b:b0:2f7:64f8:461c with SMTP id d9443c01a7336-2f7659c8c3cmr25843885ad.25.1797953868944;
        Tue, 22 Dec 2026 07:37:48 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm43188335ad.76.2026.12.22.07.37.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:48 -0800 (PST)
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
Subject: [PATCH net v3 0/1] x25: fix slab-use-after-free in sock_def_write_space
Date: Wed, 23 Dec 2026 00:37:39 +0900
Message-ID: <20261222153740.522-1-sid753855@gmail.com>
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

v3 (following Martin Schiller review of v2):
 - Moved fix from lapb_data_request() to x25_release():
   the root cause is that x25_release() skips sock_orphan() in
   X25_STATE_0, X25_STATE_2 and X25_STATE_5, leaving sk->sk_wq
   pointing into the freed socket_alloc.
 - Rebased onto net-next main (73726e7bf8e, 2026-12-20)
 - Dropped patch 2/2 (x25_sendmsg NULL deref): already fixed in
   net-next (v2 change, kept)
 - Marked target tree [PATCH net] per netdev process guidelines

v2:
 - Rebased onto net-next (was ksmbd-for-next in v1)
 - Dropped patch 2/2

Tested on net-next HEAD 73726e7bf8e (Makefile 7.4.0-rc7+) with
KASAN in QEMU.  Build #47 (unfixed) crashes; build #48 (fixed)
runs clean.

Hyeonwoo So (1):
  x25: call sock_orphan() in x25_release() for every socket state

 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0
