Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797147664;
	b=3borDER2DTlmsZqmQCtRPEIJaLd/HdRti4Pxd6oy2On64g25miHeZXLkG4U1zrKSfdgV
	 I//6C0KSyLVJBJpa/n1JgNyuybfZTF+qULOryb8Rl2ANsW+wxJxvh0QMqaaKBVLeiMD0q
	 UzBUqRPvoYYMNJRs0CEF1ZwvwjZI6+LCsGxJMqRyWQBvNSUTtqGict9U5D+yHMM1QkS1P
	 r6M4q1Y+jUGFlLJ2azxGcRBS/UlYVKxfngj/Vi6+AM2yVOWIg2iWGE1o+SrBN4+/fUMo0
	 S2odNprAsHj+9QzEgVvQ4D6Orh8X8b0HCQelmsEbOkwZObW1YWhoeFv3DvwZbuqbvBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797147664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=f1NuN+vwDl93r9omn1wQx6V49tdqyoafBZgC6vlveSk=;
	b=Slz8w+v02yW/XhO5VDfNYGOqGEZyeNILGPdyxCn9fxrXDTh/nrdZachEvq/MF2EN6XWG
	 BQjNWSEy2sCDdX0eKtDpn4jq7FKuIjRuhzbjHMedQzVTu2yk0H3fb5zCAclTPULahaeNT
	 zJiRNiyHapu2gChJp8ayfLm8GJ5VMkbBVpIOn54LEfqz+d0LZQXHJ5+dT4wOXRRdoQGcO
	 5cu9L+3e4DvshT7OiG+wmtEHT9a73GKC9+P1USsQ0UWon3P2XF67vhlt01IrD1zHlmRjY
	 zKPFqO3x0ACVYz1k68c3WrMZDb3MayscKHZ9oPAfQwJZpKTEyk3X3wX+3bigF6T5i8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnF1A6VD;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD19606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 07:41:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HnF1A6VD
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1c1fd5bfso19342605e9.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 23:41:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797147662; x=1797752462; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=f1NuN+vwDl93r9omn1wQx6V49tdqyoafBZgC6vlveSk=;
        b=HnF1A6VDWQmSkaZ0ZBzk2ZjjFm458jfNn8cuCER7wDzE+FojLPmJ0glx5G0wIKF8wV
         Mn+k9ESZm/priHlPNFLPo4fdYU9dWmd7HcHb6oE2XfNQFBQCXW9LYY+8G7ieP/ONeT1d
         KpDbLyAZWOf2uQTPEj0DxG0Pe6GhoSLD7qCZOkvPI0/VgSRY37zZ5iR+8u5rEDYG/bfp
         Wm1mMe3EttZsQDGBbFWs0rTHZrRAlMvgtbNPDdHaIiHh1e0BsEnlE3gG8yFhR4SddAly
         JrBJLLiIxYU7DvbrkSRhioyVNpSK6bo2oUyJREJKUpu8icdyRnx0BsznR9y9n0ZeshS+
         7LGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797147662; x=1797752462;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f1NuN+vwDl93r9omn1wQx6V49tdqyoafBZgC6vlveSk=;
        b=K+DK4lNo29W2H3dJ0VIgo5mYpRyunz7Bot0PR+23I2/jm5ee8rwCOAOhSqs5T/Z5pP
         W5hqrUeM3dZP9vPBjSN0d405tfnRA3Lsm2Wx4FtPEIy/2aFfw2gHvA2AY/UjfnBu0xcU
         Q7T6lSXeJ8J3wNAERaFfwkBFad3XKqc+hR0Gstz1/XXKe56BqoEQxkmZ594P5jg+LvrN
         GAIox1MZFmW/9dU7S9N9OtB1kp1/YgBSG+EALMVJzuhw/YiC6fCUEEMkNpw0QzdrzFYh
         Vdp2xvs0PHgp6AMWzsxFkhA5kedvk/abWsIesoOxGTG27VPeoCka/zod833YXpMtd3+h
         Um/w==
X-Forwarded-Encrypted: i=1; AL+hErEKnnUKdxQvzgpUGw20+Vab1e/kB/+BypJCVrdLJpaFnYbT/2yA4OJHZaT5PBzu0Mp+jYlcIsY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/MuWJAhoKZ8GvRPNdbwQRT6PLkwJC8t6WemaUspzqpbMsOnCZo
	JyfDmpr0XQny7O4zPdXyrqWAkxYyRclrCdZ3AXW0s0tmzc+lRrgaM1L7
X-Gm-Gg: AZFdTZfgfO4Pcz8R31wiOXw9nNL4KamGz8HyAazRvtl6ekX80AqVE1KB0+Uh7WdETSl
	MvxZKvB53srI1mT2hm0XEU9PJ/9XN784kr0g06lPC+6D8S/YxVJflFN6D+sc6m/gJNwdo99OXW1
	RJxRdh5rl9LpECoDIw1CwFkRq3oLjDYshHcB+1kkd2pzYOZsU0mu9zTQFkAX78vmx+0CDFVrbjf
	LKR6C7dONAv0paM13dnaWj35gKQ0dFCKzO+OujTYFuymP0Dpcz1hisalrcwQ/gsgo/JEBzEdfee
	hPVY64BlHsSP4nlNRYjLzlYhNEL32u0kg5ZK2oYHIXcwsmXtHODbHPHGMok7BoNcyiA8kW0jss0
	g+Ig9HgPpdOmHC2Gf61deBe4jzvGULPZ7Am6/ct9+nRWQPCC7tI24fpJpmdVu2Btb+qSa+lluR9
	VMj+M0RpcQG0p1ptJiRV/GWcdlEOVtqNICoJTGclQZ6Fci4mAlgILD2P6BjNC0xaMA4gFMeinez
	Lg7c8JU7gJB2qVc+coDOlFcjxCw02Q77yMJ2wJNEsemG3TfDEs/aDzmZYHJcD3RmM/zVWnJ18h2
	0BpRedFGuMqbkZIlG58NqeJP/nCtrEuFAxGPVZykROCDu/7IrPH4x5FAP+XH
X-Received: by 2002:a05:600c:a08e:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bc67b9d2b0mr19932945e9.35.1797147661931;
        Sat, 12 Dec 2026 23:41:01 -0800 (PST)
Received: from [127.0.1.1] ([88.247.33.16])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm183172645e9.1.2026.12.12.23.41.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 23:41:01 -0800 (PST)
From: Mehmet Gokcay <mgokcay@gmail.com>
Subject: [PATCH 0/2] media: vicodec: fix warnings on manual request
 completion
Date: Sun, 13 Dec 2026 10:40:31 +0300
Message-Id: <20261213-vicodec-manual-complete-order-v1-0-42e8e1d5f328@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAO9LHmsC/yXMzQrCMAwA4FcZORuwYf6+iuzQplEjWzvSbQhj7
 27V43f5VihiKgWuzQomixbNqcLtGuCnTw9BjdVAezo6coSLco7COPg0+x45D2Mvk2C2KIbBHdo
 LtSd25wD1GE3u+v79t+7vMoeX8PRNYds+gap6tYEAAAA=
X-Change-ID: 20261212-vicodec-manual-complete-order-b1549247c18b
To: Hans Verkuil <hverkuil@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>, linux-media@vger.kernel.org, 
 stable@vger.kernel.org, Mehmet Gokcay <mgokcay@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2391; i=mgokcay@gmail.com;
 h=from:subject:message-id; bh=V838KAKYWmsTAHxVnE+xgGfV9B+g9awFSXmf4fEwuQ8=;
 b=owGbwMvMwCX28tePZyJFS20ZT6slMWTL+TBcKa06v9Ra4JhD4xveKQL6r1qlD+1ov8D0SEju8
 tv12corOkpZGMS4GGTFFFnWKvo7nRTsOfn4xgYjmDmsTCBDGLg4BWAifFGMDJM5W9YwbNzAuVxg
 duIcdiHJ5CnbheMDNrZYhDPLefi7uDL8s/ds8vfWn3DVJ2hW37zLTfrL/Q4LBrarVKWsUXF2UQr
 gAwA=
X-Developer-Key: i=mgokcay@gmail.com; a=openpgp;
 fpr=AD214F42C9118CC9E3D8B032E9FAF8E61472A53D

Since vicodec uses manual request completion, two paths that give back
a stateless decoder OUTPUT buffer complete the request while the buffer
is still an incomplete object of it, and media_request_manual_complete()
warns. Patch 1 fixes the stop_streaming path from the syzkaller report.
Patch 2 fixes the same warning in the buf_request_complete path, which
is hit when a request is queued while the OUTPUT queue is not streaming.

Patch 2 marks the vb2 buffer's request object complete from the driver,
because vb2 unbinds the buffer only after buf_request_complete()
returns. If you would rather fix this in vb2 or in the request core
(the mediatek stateless decoder has the same pattern), I can rework it.

Tested on arm64 in QEMU (TCG, virtme-ng) on media-committers/next with
KASAN, PROVE_LOCKING, DEBUG_ATOMIC_SLEEP and kmemleak enabled:

- A small reproducer for each path queues one OUTPUT buffer and the
  FWHT params control in a request on the stateless decoder, then
  closes the file, after STREAMON on OUTPUT only (patch 1) or without
  STREAMON (patch 2). Before the series both runs warn; after it
  neither does, and the media device's debugfs "requests" file shows
  no requests or request objects left in both cases. I can send the
  reproducer if it helps.
- test-media vicodec from v4l-utils git (96d6eb4acc5c), including
  v4l2-compliance -m: 550 tests, all passed, before and after.
- W=1, sparse and smatch: no warnings for vicodec before or after.

Not tested: vicodec built as a module, and other architectures.

This series was prepared with Claude Code (Claude Opus 5.5) in an
interactive session: it analysed the report, wrote the reproducer, the
fixes and the changelogs, and ran the tests above, while I directed the
work and reviewed each step. I have gone through the patches line by
line and reproduced the warning and the fix myself.

---
Mehmet Gokcay (2):
      media: vicodec: return the buffer before completing its request
      media: vicodec: complete the buffer object in buf_request_complete

 drivers/media/test-drivers/vicodec/vicodec-core.c | 25 +++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)
---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261212-vicodec-manual-complete-order-b1549247c18b

Best regards,
--  
Mehmet Gokcay <mgokcay@gmail.com>

