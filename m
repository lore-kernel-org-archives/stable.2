Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449776;
	b=i7lQZQkCEcsVBIRS1eompsUHG4h5+VHqvg6PDhbc+JF4pykYN4MCPaX0Wc0DrpqptAkv
	 l0n8UBnLPW7PEKmdFT2mJBRP3OOBcGnAjlA4r2jn4a7XaJgG3sJoLEAxlbAtPg6gQJGHq
	 0rJSEPdJR4AU+BzO0kNQ6wlIHdiJZTzSNyVVijW7MrFdBr6e3gqcI5cgWNUjePTqbce8o
	 ZeIaswqjTIdJ9vvmm1Rkr7SsPfuM27BJxxIhaaB8bGM2MsPbZEcyk525Xa/4w5yBy2AXP
	 sp4IupxK6ee2TV7PMuefYBa8t1ZADnXHAHM0FiM1N9FP8cya71xJHLuTJ8XevY3cPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
	b=B/H7ynFE3clxouX63c5mXpSIbyULsan5G0SkH4qLvVse81IFxR11ahONLIYIuLWj0wTf
	 qt5Zs1cw7AZlN+vi4DywVxnSWDrub7N3skckM3WPjWR+gPoudmg7Qv/q+cquNgnNamF/v
	 GEqo4NsCadOaR3mIaFBXCJ7Hby5x+QX51fReEIwf9GRRzXgzqyelY9Rh1a4YfFg6B5ZRF
	 9bauVUPwhJDwEFj0PKbds4xn1JCiUNijb9zWi6BVdLxX3gmnclk5EwLY/H5b3p1NuRMGg
	 1rFU8CEwyA7gccBoZtQr5wHjN6aJArA/p/2B3geFfkAIO88hSH1T0DmL7lRHyCrZh6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8a64BOK;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0817606A32D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 05:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0817606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t8a64BOK
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-862d919fb1cso970080a34.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 21:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796449774; x=1797054574; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
        b=t8a64BOKt8E9DBkYUmc3gd5Cq2o2wk4Cqq5oXULPB1Po4kRgdtrF33NkPKHIgHpA61
         Bo9kcYfs2ViMEHmuuJqxYaz1JFraoe4NlKUUHqT5VQuXiM4cxyv6xryq4zbnnArSbEjv
         wyV4wsWYcBSwXkHeVK562DXp+GQql8nkhXbUc/jvKCGTIaELJjduJyQFv/RVEicGsra6
         Iqm3PgkK8gLMG3dHaf9hgbL2XudfjFxMOMkw5xnZ7TgK5SqoAGxgMYskin1GW8KXfl8l
         VDJXp0t5kWpLJUAX9HdbMMWIfNV572dlYp2qRIMhhafHhUrLTpVioUPQ1UifaGeCtJvG
         nhew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796449774; x=1797054574;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RmjBQ/mvuuNcjCDMCcwJcvXfCeTeVA2kOK1wPDiYFXA=;
        b=0CvMNylMo6sJqIc4z1DlRdKZpo2fxCrIRzu+LBiFc3E2S+fv7kN/Z+ZYxUNJa5LuE4
         4dUz/dJjipOKv36+MBBYkK+xbYxWMusuieWHpVuaMTPAIdqhX5ijc2Y5xIRBUWBQoxDL
         7MSfdD84+Hw6a1gM5weytDNkUoFv+XDE7dg7f+8u0NgGXtB0MfZJIPoCcDFLT2/L63ZC
         skLk/K3+A/o+SZSPoZjxJpc1bZ75qHJkQJMUvu2B/PyErhPiCHKFG8ky6qNRb6mVqH39
         CWldiqfh41SIDMF359M1uVIK2GRRcSWRZBuFBDiKzO5a8rEsn/2HJ5c9WAVf/nnW4APz
         iNbQ==
X-Forwarded-Encrypted: i=1; AL+hErE1TpIT8ji6QWytQwsyglNerJLomq9KCokf/y4ZWnPXOh4SORHRppLD/sSgRScsTWQZ01EEilI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lJiktpPcWqYNQzsNGo3ZNkooF2DGkrCC4DR0Q2ryV4PbeH1TG
	oSa5AO/75MKInO0Fmwo/RYpeQtDphjCvO/SVqKb8sMP5i1MRfayuiKqA
X-Gm-Gg: AZFdTZfzxcoCWp5ON95Tnq7BpSM7tDL3O8yvWwGdETmFxsDT8KdBYXDGhpygygL6zuY
	WsMj7k17Odt+eT1PHkt0PftSwTYBXAWAmoUYjS6ZuRUSuV4zcm8jqF0W0IsPbZ9aqV/keweKXM6
	wOnq6gUtmz/5Y5tiw9fJOs6MvYLEqJZ8ynBB89aaQxWtRrjYDQHykpHLHKO5Mk9OyDmhUGwmnLv
	KnTKoMPvhSjOcV/+C4Z/igqJuvG9Da0XlftLwl8KeaGglt6eF1O1ttshXehIMBDokgHEFo/Q6S7
	fbJyYYxKMdq3juDuArq1E/92HpU6KANZwq12UfmHWTgtU3CXEwQdr+d8dZuIZ6wKYH4u4vk6ISc
	wzkZaCE9xjB+b1QR59xvCu+iRJ1oIflkpvqAoAiHkXxk1YPSU+f0rVH41UVfLUj8N6cHqzPkVpk
	eRc+gk99YtSgWimuKeXLuQDjAIaZ+4EZRTqKz4XLT6/NOcmMvlhhhzM3TcrRNhw/Jt+/PA5jeGN
	kOxkL571/QluAer8PK7iFRmNzfo8Rjku2WpwiFx04CZcjyS3y3pKX+Kc25iHcte8Z709lj3HG7C
	4kXDaWpO9gZXFKi96TVPisQQNJ/llgnL1sO7IcBbnd3t7zDAnloPL4mHCGAPNOJ7UvIOGF+FmiR
	1rLhMHR/A8EkJ8ujjkxn0Ly7KVEA4tk9pQ2/5l2U6x0hTWv9RE/WgRstJ/utcRFF6XZeAB4s+9d
	femcOYQDUcnAcWzT4MJFRQzNvLs1i23btL7nJ3D3KQeQe4SQVryw/gtBmDW//H4p/z087c2Y46o
	btX
X-Received: by 2002:a05:6830:2b10:b0:81c:4784:a5e2 with SMTP id 46e09a7af769-863f89e1a04mr5668768a34.6.1796449774585;
        Fri, 04 Dec 2026 21:49:34 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331d0csm3931160a34.21.2026.12.04.21.49.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 21:49:33 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH 0/5] mtd: docg3: fix spare-area transfers and ECC reporting
Date: Fri, 04 Dec 2026 22:49:26 -0700
Message-Id: <20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMSw6DMAxEr4K8rlUSUH9XqbrIx4ArkVRxipAQd
 29CF168mXneQCgxCTyaDRItLBxDAXVqwE0mjITsC4Nu9UXptkf52pkz+ujGDmO0OPBKgovCzjh
 F6q6H21VD8T+Jjq7oz9efi/wml+vDurBGCG0ywU01mrM/1wu0Ztj3H+kSxUmcAAAA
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
after a successful program of their page or erase of their block pair.
On full-page reads, correct BCH errors in the buffer containing the
affected byte. Report the highest bitflip count across all pages read.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
James Hilliard (5):
      mtd: docg3: check whole-page OOB writes in the selected mode
      mtd: docg3: invalidate staged OOB on page write and block erase
      mtd: docg3: correct BCH errors in the buffer holding the affected byte
      mtd: docg3: return the requested spare bytes in the selected OOB mode
      mtd: docg3: report the maximum bitflip count across read pages

 drivers/mtd/devices/docg3.c | 266 +++++++++++++++++++++-----------------------
 1 file changed, 128 insertions(+), 138 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

