Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214041;
	b=p1RAEy82BfS0b2YEMP8bWNab1gj0ODqCyryBZ7/cpmr2FOOL3ycJBWKy6L+hHdb3jgZl
	 SdfoR4OFGtYcaAwz+FgjwhayzcIed6C64UShBntDr/V1zxnQ6Osdk+38onxZVBfrYZpdy
	 RoKdHl+/zxiCXZ41ymnBX/DCnd57LSIkdC+Uq5Ul2hdsLCBJXMHePliTuyfLf/enxdgEY
	 WfdqeGo0wD234WST2za8NBYy9SP7jZpdcxGhbwiCgDKbPRUGs09MG6/FnoxJSZcF2jl16
	 D8lcKMNhh0pqrYLf4rEuGjY+jGfUrnqhGo8q06oMuX0wvAe6filYBz7q+Hq9A59ptFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214041;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=J3PQ9DmGI31+jv2s89JvOTt8ShXocPDuPugixn0kSqk=;
	b=YULe4kjR1EpWUo8Vv1RQ+IQvXbTqd8fHWy1Eyt6U+C/UcJu7FLUwyEOr4LxZLMgUGsui
	 7oMiHpSiToCOMR34AOWQPZYOYDUHMjXyqpWu1HhbMqPZjox2S156LPVpRxamosemb9OPY
	 /daFogXIDZ6/KHRIIiivsq9/XI4zY90i6MFYsiUjckHPsqJxovWE8VNzazgvLpwayYC75
	 QTYetIzr++NPTw3HWEO62R647HdYLpyx24TN3ri+pxTHuE78/iXtIr8G6MhPRORbCRYHa
	 irDs2j8h/WyRhyztNLRGjij84jZy6fWiLxxS8Eq/euao8RJheSe/ME3+iJAbnSA+a6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pereq.eu;
	spf=pass smtp.mailfrom=cryspen.com;
	dkim=pass header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JTOcsghl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBCE606A331
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 12:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBCE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=pereq.eu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cryspen.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pereq.eu header.i=@pereq.eu header.a=rsa-sha256 header.s=google header.b=JTOcsghl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9943234f8f.0
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 04:20:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=pereq.eu; s=google; t=1796214039; x=1796818839; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J3PQ9DmGI31+jv2s89JvOTt8ShXocPDuPugixn0kSqk=;
        b=JTOcsghlCKc6XW0xfdOu9PjzwdfItu1ruUC53oU2Tsaq52zjpCFLc/MZmlDv7HQ/LH
         JYWKFtm1FIsLrslVrPMJeZu/ihMn2jmq1kkTy4jVIiz0uzflUyFTAtGckfouVrLfcb+E
         fI3Zzf49051EQnZfPvcoSCOYdZdILRHw+pkVM9pvWJfxP6j0l5VwJ2yO/9robUv8P+aV
         LpCCYsj7kOhklowlWDDEIogURCk+PP6RLqi+xSriiZsGdTcDLOPRHzsad0819S8mfOy9
         j9d1Y1uuMDwjjzGQio2XjUSUPMp0rJLkZ0ZfhJ+y7lKBHlaX9NfaNygqMvIPeauq0Rl7
         lBMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796214039; x=1796818839;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3PQ9DmGI31+jv2s89JvOTt8ShXocPDuPugixn0kSqk=;
        b=sFkXNmE4OSszwgwd2h1Y5t83omv295190xwgwnVJnwh6n7+pWUMAXJhxsOo4QFpn42
         XPH4p+HDaFSLgZfOHgW5NjT0LOHZ1Sn1ej79R1bAEaGf25ipuv/JU9X9hUbvM6lHRVqH
         V/g3U7lPYOByD3EmJy5qe2iHT8kM9HYA9PYbyk741EEmbLL5Rp3E8LqK0Dh/o51sUEZp
         ToMxW5Oix/jvsojLLfGp0ljXZjVnOi7ha6Mt18OtJ+HU9/7kv/ZV5SAu8qs1e1T+fDqH
         kxF4t9txDVW6w7L03u9b4oIob8WuCX2zPzUl92/dHL5sg1mLgsP3fVPW0NAB8+E0yC5Q
         0CcA==
X-Forwarded-Encrypted: i=1; AL+hErFuxaPZ5QswrhssfgiOC7eJI7esaEgkc6V5haMHE0XvIdmEIzLGxoBmkKR5uSiR5TNwuvYl3u4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e7vCB6YC0hFCjEa/WmFKadIK/+V8WcaifWqz7nuud7PHqlg3I
	V0EjsCedosx0TJ7EYH8ceKS5x5CiFDmmqj/SvJwxehjQYwAhtEC3viSi6acTiyKxacc=
X-Gm-Gg: AZFdTZd1iFDJB6zNRRm6iWU+KVShvMB7WEe87g+/v87l38xMOUegtkOCAuUJFRnxijd
	Kum5hO5irdikab5jOxnJ0MIVpLAsumvzlX0k7P+KmRpgoGtTir7xLlANOWWz+W6pn8Jg8sp/D3q
	AAdoaYs+Zk2z1j56qmj+Jq5m0Ltq/TjhNILRnCZXGKbJXpfO1tNkC7aSo6U5+BBPephOcU+JpaL
	7hom6r9Bx1RTKRByw3QLirnX/1JwbDjd1NjvUX88IrX4ux6hsdPan6iMsep1BI4le90JDZ4B2Tc
	BLQNohrmtz0VU7UFCgwkSJy/76VPP4RUlDdfB/8KkL2XdJqddvUNoEvnNnUmckfbrP2OCDOWYLG
	WzK83v8LRGK74ejQKc57LtXF4wci5n8FEKf0eQXqW63gCG10+G3EM8qaB52yk+GnHg5SzpMgqXg
	6z5E+2uqRoj9Cj2V0cpxv3ltuV/PeEWaszgnzugeOCbd8LBfJiTWwMilaqf+GFZC5bSkUcl50+u
	M9iKwgO7+HTjZzVMd/7Zfo4tqvSniuJQ/52FCgJ7aOlH119fuIMjOH0qkdG+ks1FaHJcaRpWuH3
	q66sYEoPDLJl4qjekNgpFGJl/OmYKxGgr0Dykk/D
X-Received: by 2002:a05:600c:5303:b0:4a2:1a:a11d with SMTP id 5b1f17b1804b1-4bb88785d24mr777009655e9.0.1796214039344;
        Wed, 02 Dec 2026 04:20:39 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b3a7sm1211916095e9.3.2026.12.02.04.20.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 04:20:38 -0800 (PST)
From: Dan Carpenter <dan@pereq.eu>
Subject: [PATCH 0/3] lib/digsig: fix some bugs in digsig
Date: Wed, 02 Dec 2026 15:20:27 +0300
Message-Id: <20261202-digsig_send-v1-0-2797f094dac3@pereq.eu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02MQQqDMBBFryKzbsAEWtGrFClJZozjIpWMiiDev
 YnduBl48/9/BwglJoGuOiDRxsLfmEE/KvCjjYEUY2YwtXnpfBRyEA4foYhK47Npnam9RgN5MSc
 aeL9s7/7PsrqJ/FIUpeGskHLJRj+W111WIjjPH7pKBaOSAAAA
X-Change-ID: 20261202-digsig_send-1d579b20c1d2
To: Andrew Morton <akpm@linux-foundation.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, 
 Nicolai Stange <nicstange@gmail.com>, Mimi Zohar <zohar@us.ibm.com>, 
 Dmitry Kasatkin <dmitry.kasatkin@intel.com>
Cc: Karthik Bhargavan <karthik@pereq.eu>, 
 =?utf-8?q?Cl=C3=A9ment_Blaudeau?= <clement@cryspen.com>, 
 linux-kernel@vger.kernel.org, Dan Carpenter <dan@pereq.eu>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0

Pereq is doing formal verification work.  These are some bugs we found.

* Dereferencing an error pointer on the error path
* Not implementing the RFC correctly
* Allowing garbage bytes after a signature

Fixing the last two bugs is just about correctness and they don't
actually affect real life.

Signed-off-by: Dan Carpenter <dan@pereq.eu>
---
Dan Carpenter (3):
      lib/digsig: Fix error pointer dereference in digsig_verify_rsa()
      lib/digsig: Reject a signature larger than the modulus
      lib/digsig: Reject garbage bytes after the signature

 lib/digsig.c | 11 +++++++++++
 1 file changed, 11 insertions(+)
---
base-commit: a9c48428cbd8d96b26f92631d0db6f8519c5fcc5
change-id: 20261202-digsig_send-1d579b20c1d2

Best regards,
--  
Dan Carpenter <dan@pereq.eu>

