Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541045;
	b=N9G9FlQBuFTWuwX0dGLQwFOQFqdRWcPax45iU06opr+84FPnMqHBNJ8rfTcBkvGZ2T2H
	 6p5luEwW2W8UxXZDu4aKnYnQKM58zYGUvJ65a40puZ26P/vgAgJhZ8kCLEbaMHAl/I9CW
	 j1k0RC/QwCnmYS30S7CCrRhqadDd22lyNfaS4lXVhSFuid/IRjR60pby3YzO/5Ku7OlgW
	 y4PmfChpsDuNVljn/4SS8y0ewetc9DhewLdnbydXFdn9+O4CtDHtOlksHZ/VVzOI9BNYO
	 7HEyIsKlqNiUWkFUqp4msPQx+g55flkHHoKtY0CzxOLT6y2FU7V3G0SIWtymT1MO3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
	b=1DhSwR2fWIX8UoKmSQTt225fmxTiCggnNl1veMd5DnSFTtsn7ceJKF7499wDmWRVk5L6
	 DrdKZMV8VC07GTeNTrYk7R4BnnVkh4yiX6ZlWm+hs07XBiyOCKE0bw4/CedkYSbwFK1r/
	 akZNjas76QP3K3SMCKPwIktqvDd7p4h4MgVurNF0JZGw62bIfVuC8/PBxiipp7j6VZMvq
	 bx/DQbcwy2Ox9DN3XjSpIhXg07Znczvb55bVfv+Ajr1iH6QR4rKOSAfcWz4VoG2HFzheY
	 D8P714wQCmru4Pm3la/woap5waOqABt+g6VJh6HUAL0hDdbqFYeApHFgZJhBptHEuJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7ssg+Ug;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E244F606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 07:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E244F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7ssg+Ug
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-863bc454a85so1474647a34.1
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 23:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541044; x=1797145844; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
        b=A7ssg+Ugi++6e0mxScHMX4zFoG5tAftIfmndjchypy8V1JkA2q+wn9IVN94bRo8Tzg
         mNVRMkZCIgDk0Xxx7tXd8/9u7GHSgyYMmuYQte2tBdtSrn4yg5aocz0pOeyXQn+YLiyw
         vdP5MIrydGdB7p2O7LaKs/FirPqWfBFqqSUf4NelvDYLPaYE2Iuo+XTnHJRXv3Iq3kAk
         WuIisAdL8SAIMbwn5f0kg9YR8vDkCQO7wRfX3/5d0VM/0clqb0e0Q/iXgwdnGjSLTp3L
         kLSJ+5frrKLfUQ5+hrbER4IHcCSVQdLitneNj8fRCJQy3yS0VBJ66Bpdm3J7jGwSHpql
         J+xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541044; x=1797145844;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
        b=fls9Yn5O83X+er3IJLy3+0qNoG2GraCa4v2Xr1HvivfKq8qSFS/2N3twHL/nUT9UAq
         JowHcV++aIjijxBlEWjHGNVy4JC3TEc/Dvt9eYQ7lVaboefvAHHT9So9AAtS7CmoA+p4
         qHHjyNh/LvYDMJGW8dRsgWpjphFP4BJmClQcgiSUOwOujkD0Zz4QmhtPK8t3KivRrcm0
         dibzLe9NnFaI6odciKHjzXii7YZhVswqDCjfH834zLkQxeeKgg14/20gIEYw/QQC7DD1
         7LUZGx7muuzanmG4qMN1r/8WyNKfu8G1jxR+dQ+kFL2BhRDG2xiOyZ8pfVhZ3c0ySHRq
         JA0w==
X-Forwarded-Encrypted: i=1; AL+hErHHdYfg83ocYVFPOIFA040/JJn2ugmYnPwyxToZGg/I8g5xzUwgPEMM8D7XLm+G7tQZ//0C+ts=@vger.kernel.org
X-Gm-Message-State: APuU4Z8sSSG+EH0hp28MTavq2hmz4CMGvohs3qThp1nRQydyxtpOKU3P
	evF9NUX6y15NyX885mybKNZXUi9yEUQJ/JmXSqcNifqhWDDkvhHzb3u83PGTXYE9
X-Gm-Gg: AZFdTZf54z9sMCT9fwA5O7NdPH0FbXUuEtv0LJxQ5OFfHMNj7kYY4vIguDVTKQgjDOA
	gfxov0T1luwi4UD9Z3qZ5b8eAObop1FyOk3qyzLrLzQpx/A2P/HIUtGOLKh6tOxt299mOwg1JEv
	Tyy+4cJB4zIlSrWJ2Od7K9L0U+lFk9fbu1DP2LA5m/EnaPmFF/SEwG3Y5yjh+/KJzJxLub7ShCc
	/nnXuI6LeawQthYSHbsIPxxmeA7NYKytY0W+UuYN0GcJwqQ4hxWE2PIiH3NSbUiVWjm3qpx/uMh
	Ma5FvDtLHVwFpCxOcy+wYzs7DcyRGJZDRgVVZMvjg9C/g+Ta7Y+u+7DVH6PnmDVuYyj/u6xRwFV
	XR07KUBf99NgkKgepEtkV6fOFPzoKQfAQM2auWwMMcEW9jgZYjMwKRpmpwOy4c4f023CZLdQDt6
	zEzb4oji9jViYEQqJmCHK+5i4pG+RKe3ZeeLDnv38kXQzSUvjRz+WfGkZe1DdbV6Yg7005SHIEr
	ZQLwdIEKYO5Ou7GrBUgtvDH5cb0diMsIa+V4kcJp6uZ5BMRqLuRjYB2K1igxPnZOqoRv06M4h2C
	rq6N4UEf2Hg+cHwHRfMX0i1n/mTCbWgoh2Gw5v7ep/GDKvPuYtIRkdzdYS03FyQFMsjbqOxJNZw
	lQY5zYHXzqGN6MygE9Lh5xVZ65LUhqyh6hCQAJcS6+ZKsdRsRYg0CyyxyU8g+LQHfwm3f76Vpgq
	rDWrBfaNB2zDhKYS/KpzruD3AU1WmhWz2gu7Hny9SbxpcDoFbG1WWFjQ==
X-Received: by 2002:a05:6830:4428:b0:80c:6371:21fb with SMTP id 46e09a7af769-863f89ee5a7mr7821248a34.16.1796541043857;
        Sat, 05 Dec 2026 23:10:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/5] mtd: docg3: fix spare-area transfers and ECC
 reporting
Date: Sun, 06 Dec 2026 00:10:33 -0700
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OTQ6CMBCFr0K6dpQWwZ+V9zAs2jLAGNuathIM4
 e62eAGTmcWbN9/LW1hATxjYtViYx4kCOZuE2BVMj9IOCNQlzUQpGi7KI4S3MhShc3qowDkFPc0
 YYOJQSc2RX0R/PgmW+JfHzUv4vf3pBD9QxxyYP5QMCMpLq8d8MrE75LU4x2yPFKLzn63bxHPMP
 zXSlICyVH2j66rW8jYYSc+9doa167p+AYkK4ObzAAAA
X-Change-ID: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
AUTO read can return ECC bytes instead of those free bytes; an OOB-only
write of all eight free bytes is rejected. A later page write can also
pick up stale spare bytes instead of the bytes supplied by its caller.

Use the selected OOB layout for reads and writes. Retire staged bytes
after programming their page or when issuing an erase for their block
pair. On full-page reads, correct BCH errors in the buffer containing
the affected byte. Report the highest bitflip count across all pages read.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v2:
- Keep the requested ECC mode and default spare bytes on data pages past
  the end of a combined write's OOB, including across MEMWRITE chunks.
- Invalidate staged OOB when the matching erase command is issued, even
  if the subsequent status check fails.
- Link to v1: https://patch.msgid.link/20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com

---
James Hilliard (5):
      mtd: docg3: check whole-page OOB writes in the selected mode
      mtd: docg3: invalidate staged OOB on page write and block erase
      mtd: docg3: correct BCH errors in the buffer holding the affected byte
      mtd: docg3: return the requested spare bytes in the selected OOB mode
      mtd: docg3: report the maximum bitflip count across read pages

 drivers/mtd/devices/docg3.c | 276 ++++++++++++++++++++++----------------------
 1 file changed, 135 insertions(+), 141 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

