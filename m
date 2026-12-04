Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796423289;
	b=yLqZojrlvE21lUDc6Uw+30A3/0TM1iUqpuwhx3qUSomr5yY462WNygEe9LI0WqUXyrMu
	 vl1EI7LMxEIhS+BKvdnwPMqDjC+1dnA4dGTSqG7ESF7yBYhOB+d4qDUvAryHXpSQeMu9Z
	 +i+hF55PWKpfbrjlezM9ehwFSpRNxmSvAkqsGmZg/e3fWMEhQMhRWWuxH3Yd4Cuq6/T+f
	 bNVFJLbT2wDaMXOmkyaURfDemrhs96tCr5LQFm1Ec1TdQDUthb4DPsdu1qFOwd7EPCTEy
	 9HADhRQ0GIzzDBk9f/8hHr+2F1ZLm4RcKwDHkMsiCEJ62Tvbq/NP6iX6fE5milbEE7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423289;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
	b=IFqm0naGlNqkRkTbJmuhQi0xB35AlZursJTnRLFeqX3jrv0USweSgfMPdzgGRwWS8jvB
	 f2uKbduHBZ1kaeqnMscu8r7WarYysoXUXUvbyRIWmGY8GQBrRm0ht7kJN79B4kmdZx47P
	 dUu/DSs6oUoGtxH/fCMZVBY2LsL5T2fjyTMrMv6kr4b5UDyeMcSpJ2LW9o+xmJSmR2elW
	 YWUBz2WViroTyqou4QmoymlZOPXbpfavxVdLAlyMc63rLPoXqCPxp1Eeydtd2Y1RW5FZn
	 OinisXDM3FZWjL6kDMnhwL0UZy/xDhzTgOSXJn373Q6ZWDOq0REas83mmWks5hyD2nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLT2g+hd;
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A5D606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 22:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A5D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nLT2g+hd
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-85a5455bd3cso865253a34.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 14:28:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796423288; x=1797028088; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
        b=nLT2g+hdzips1IXcCKdD1hQWQzMUjZnvkR6VgiziGjHneumjqfH/GT3rUz73J1pZUC
         HCiZcnf/cGxcyCeB1MB7Nzp8fTPdSk/HR4qVQXQty/Tf4qo7uXwQd/LGGYBXajk/IanZ
         aayZGWddMr0FFfuGjgyHKuBNVyqz1+3kAoAGcfLQn8FcO9ZvwdXwsaJ6Naouy2++DbAv
         rIoqffbVT3kILWemhpni8xZWi6uJN6sE0g6BkTY7PPDRRRmWwxPPnnkL6loPg9ofOt1Q
         xN0UJfak9s8hLJl5YRVUdHpsuYOhB1EBIjbreftChwwWiDtX/LRMyS4BCOAZTojOWziw
         dYmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423288; x=1797028088;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2gjuRXdRg3Ue47V394WvSlgLvU4ndEdoBTZjHHjsEwA=;
        b=luhcEEk05nkxyJUn44wIep/JexEi2zEqj/uVI1L9xou11DAi/6I23tYgqj17clV4JN
         WQ4vJYM8oLXvTJrqEzJKxvBZ0Wtw6uiGuQRWg50NF56zeTp4OqMjsIL/7Th6mIaHYWyU
         Ttp9K3EDG1NvgREBnNtPsIy4ZkNbO7wEBp7Wz+/pgJb2YxoZcGLSTFY5zr7arh7t/7jL
         /GFmOvIBxIUv/8Yltb9KQPP+yCq5maadvIRxI82Pvs97wcGicPiMoJwmK/1AfCtjIOSw
         LDmrI2morixfzoTk5VH5hxCwn4zp+wKbOt/vRT6O34qkl9Lr8lqBjuYx+omVExf8nqoe
         veIQ==
X-Forwarded-Encrypted: i=1; AL+hErGq691v4FLObHulfGiNRFaE+dW8OxvS0KncVHRTj9u9pKGuVDtFvk6lmeZm4XYMFcyYHU56I4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z+n4wpwQWgQAdb8dxuydZae+QjEpQ1WSkK78HBcCMAoWIo4W2xF
	JruW8CoWcEmTlaVo+Jq7pCcRB9lbtnPktHuHy58Sj6ZvNV+sAiXmcUK7waZ/cmSfUKo=
X-Gm-Gg: AZFdTZeQOC61xZAgqJphOaUM3xiFqyoKDvlod9DbfS0SuZL5wbPbMatCmVPEYhHx4ss
	Ft/1hfwOwLJqlaWSrbKQw6fqlehKOfM5Emzmi6N7MCvfjE2NTOHEh7M68RVX97ODRsvOiQ+RD17
	8GE3t00sVrUDY2ofAfDq5jW9jf/BW9DFg3bmyfP688aFKWvjc4p7wn8KFLLESbNQIhYAGQhOsdB
	UyaQ6JxArU7dLSZk0PAeC7bxGO2AfeMDeeSxoHH7AYlIG0NuUXPrMDPLwkAhRq8MIe276jNL6cF
	8BsQ+4+mDgsCZ0NdZ0hFlzBFUXe0qGHfUq9nEyGcRhV4tW1TwEgu2dJuD13De3qnKlBXrbPKjHn
	fUvctv/ZPuvnTSoW5hrlIoAjiPT5TE2IzKNAYA3yHk3XmocxMaoHU/ZvtHwfD1U8vZHsAjGsX0K
	NbMH7itnr8VfxS64PQIhp7ZL9YnyFtLk8Nf+G4TgiXzoZBvx9dMzhjjQQP7bRjUPM3NLihWMDRl
	4QVlts6YsE5JVe1+PRCMITfg+9vHLmcv+LCvgEt9pK1TRQGKtTzoafBdJvkuqtnmGlO/rhTPHES
	EffCwEWPj6rThX06hojQ4ITqRP4U/NQS2UOPFO4OtwOAQMqT/u00ZUNHxX+0Vy4BJoIvIPFJWJk
	iQRF4KPRCWQghourIuukG21NMMBfPdS3qDt2+rEBmXj4J/85csxdjwTInCnwO1pmHh9ylS+xmaW
	h+DeC0OZ/rob2MzHuLhKBdOPeMJFf4ifIL352YdWi1i+TqtwKHFLYPYyXyzSjjJoZz8YzkTqCnY
	x9J
X-Received: by 2002:a05:6830:912:b0:863:f35e:bf85 with SMTP id 46e09a7af769-863f8993cc9mr3831507a34.8.1796423287656;
        Fri, 04 Dec 2026 14:28:07 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f815f24dsm3380060a34.3.2026.12.04.14.28.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 14:28:07 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v4 0/2] mtd: rawnand: serialize OTP and BBT recovery
 operations
Date: Fri, 04 Dec 2026 15:28:00 -0700
Message-Id: <20261204-submit-rawnand-operation-locking-v1-v4-0-8478be1637dd@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/5XRQW7DIBAF0KtErEs1gI1pVr1H1QXGgzNtDCkQt
 1XkuxcnXVhdpRKbLw3vo+HCMibCzPa7C0s4U6YYamgedswdbBiR01AzkyC1EGB4PvcTFZ7sZ7B
 h4PGEyZZ6iR+je6cw8llwYaE3Hjujh4ZV6ZTQ09e15eX1livzhq6s9DpxoFxi+r4+Yxbr3P8a6
 wHe6hYEeNd60z+Pk6Xjo4sTWxtnuTGlvM+U1QQFvTO68+C6v6bamvo+U1XTDap7apSSXqqtudx
 Wk/DjXP+h/O5rWX4AwgHGq6UBAAA=
X-Change-ID: 20261108-submit-rawnand-operation-locking-v1-1a0b8fe786d4
To: Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Arseniy Krasnov <AVKrasnov@sberdevices.ru>, 
 Kyle Roeschley <kyle.roeschley@ni.com>, 
 Boris Brezillon <bbrezillon@kernel.org>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

Macronix OTP reads and writes switch the chip into a special mode.
Another NAND operation can reach the chip before it leaves that mode.
Run OTP callbacks under the same chip and controller locks as normal
I/O, including the wait for a suspended chip to resume.

Bad-block table recovery also issues NAND commands outside the normal
read/write wrappers. Take the same locks when writing a bad-block marker
after a table write or erase fails.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v4:
- Rebase on the accepted Macronix OTP error fix and drop the external
  prerequisite.
- Link to v3: https://patch.msgid.link/20261126-submit-rawnand-operation-locking-v1-v3-0-cd3794332f23@gmail.com

Changes in v3:
- Run raw NAND OTP callbacks under core-managed chip/controller locking
  and resume handling; keep target selection in the device-specific
  callbacks.
- Keep helper visibility changes with the BBT recovery patch that uses
  them.
- Link to v2: https://patch.msgid.link/20261122-submit-rawnand-operation-locking-v1-v2-0-030bc867f0c7@gmail.com

Changes in v2:
- Rebase on nand/next after the BBT logging change.
- Apply the Macronix locking change on top of the posted OTP error
  propagation fix; both touch the OTP cleanup path.
- Link to v1: https://patch.msgid.link/20261108-submit-rawnand-operation-locking-v1-v1-0-565010fc5f8b@gmail.com

---
James Hilliard (2):
      mtd: rawnand: serialize OTP operations in the core
      mtd: rawnand: serialize bad-block marker writes during BBT recovery

 drivers/mtd/nand/raw/internals.h     |   2 +
 drivers/mtd/nand/raw/nand_base.c     | 110 ++++++++++++++++++++++++++++++++++-
 drivers/mtd/nand/raw/nand_bbt.c      |   2 +
 drivers/mtd/nand/raw/nand_macronix.c |  32 +++++-----
 include/linux/mtd/rawnand.h          |  24 ++++++++
 5 files changed, 151 insertions(+), 19 deletions(-)
---
base-commit: dab547f4666f6649360053a95104b8c4480f46a8
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git nand/next
change-id: 20261108-submit-rawnand-operation-locking-v1-1a0b8fe786d4

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

