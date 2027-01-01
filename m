Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798837502;
	b=YAEtPVn8Ga+ZsReAchG37b6izLgAeFZ5u47gq2ofp4+jlIXuz1qn83vI+GQO88qIAsVK
	 0nFwWpaaoGRr4+QY5/FH1lGW3Z83n/Hvh+r1TwmD63Y72lrACPppldZrDYR/16pnG2BFl
	 UgvtC6pjcYXsDzuLHYlctRXQytanA9BGrFdcBIM89fOEJB735WtN5rG3MUOSzAzaMIm7J
	 H8Irr42Lt5gL3ZZfRZEN86aJa/so1G4jDUTjliGWJNEh9qSwCkNqxROoQ3SW8MAq5QdyB
	 CZ24U2GGki6tbnFhPo4RgdUe02bT1BjmX9/fD5nkGUXw3qpcMm2a48ubvKFnjRm0YVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798837502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RusUpsAwdbbuUuSW+KfEZuUd9V+sMnYCF4d+TjOC7pI=;
	b=CFRgBnIz4np6Asandcr44AZLtgdBFvEyQvw0DEKdo2wXB6k9KHgg8wrHoF/D+Kflx1Ra
	 yJRu210iyMNEfMOMTSvIhewE9LkUzvOCGb1Z+Rt0cwCHwtC05xnwMxpAcYJiiVxVS9P9P
	 vMtjfW2UomctdW4C3ipP7OlhIafCtQal4b3OZuFgAcWiRuT3+nld8QFP1NV47ok2XZGSt
	 0i9jntg01QANd7GRHDUlovAGXF+s5gRvbscpoo+130gxBE1iOXujvPjtboF1HyKsYTxAL
	 MDgjG4TtlvxWNGYxFXmN1Vtm46JJ7WKIor96FkGVrRaH+3Zj9EH0zQk721CwkEFNQ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQiomuxX;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10AB606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 21:05:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10AB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQiomuxX
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so64394405e9.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 13:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798837500; x=1799442300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RusUpsAwdbbuUuSW+KfEZuUd9V+sMnYCF4d+TjOC7pI=;
        b=oQiomuxXfSgnRPtnoaPhIrzDaG2caBJCT2QiPn4yn8ISDv9uqhd1auFQ0Db/dm4l3T
         g0zjjCHKXmjEzfqVsci0s5ekwEbdMaqW7lVIN5B1/NNXA/XaOiytwyBj9GiUttI5739M
         FFeCU2U0LaNZ+0frWzsUVnsfeFmyH+CZH/A1rokscc87N5C2vrRlmmOwNIfwFdLdKQRW
         NkIuf0wZQTXQwiedXh/npHnJm6LDUbdAvZ4XKQjjRy8zzH0EDaY1yRdb4gKAju+dNk0/
         fic+y+QJdW76b2Q7LnrdWv+yo7RL02zwpkEcR04M1shbgubHQCeDZ7bPsk4vGupOWgHS
         ToNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798837500; x=1799442300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RusUpsAwdbbuUuSW+KfEZuUd9V+sMnYCF4d+TjOC7pI=;
        b=O130c0KKxNG0LDcqDdhkeoaFHlxAUetKpjE6Zmo1ltzFaK8NEd8JlRcT1Pl0b83e5d
         BsLSmOTSoktmRgmy1ALzYPL8qMlqcnlTnepoc4MHTxYoExaamnv2SRXSTmIoV31FZWBp
         YUrXk6ER9k6RY/pruJHZ5odDYVLHfhwIijVErkGvBiFivf/qEFRTWUoFeXxcBU3NnCk8
         ooYodc5wXKysAcQl3ET8EljbmyUYNCy6aj/9+P4YVs3PgE9ES2DKbh8dVQYSRaGg/wwW
         UD3YrJ1yRnnv0yksOEiqzmdKSGVV/Be8eQa9bauFPmUVdKnuNCnrS++r82D6BY/QZA+V
         LlMQ==
X-Forwarded-Encrypted: i=1; AL+hErE1r59wSIOHMzd9LR2ypNjGHJwMfE6LUdCGcZYd5cqaUHUsor45fFW4PCk9DGS4qAgsTPD8Yq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFMjnVqk5ksXTrO3TUrQIvGhUraeAZPrt7OTRkQN0jqbrm/fB1a
	h0TvaqVHHCVL0EkWcK392bRjTclm+SZaX0gkhE44HtSg+eevbIudpi0=
X-Gm-Gg: AZFdTZcM/JrlgTfyo5Hegvyy0eiifZ9/RplUcUuQL0u+OXVPfuJ/dKb83QmU0H7FKXR
	IeVK5+TuHqXYhR7wi4MHjGG/vZMmQ/oiNiuQbLj+eLmc6V2tu80IJyBdqfKA/U12KQVsjsqbWFz
	nys5OqxIoxyxMHFRe0xJBQMq2Wyx2keahk0iDB4CBDyF+nawHu0AkRPUY4b1o7Cb3/8DAuGKD8l
	WLJLWqFlobPL+dOkHY2X73+QaeS4f8luuOGBDitbXclAd/ABPiOc0cryTHOd//0e7alVR5m9bXk
	y62mWrX4l+P6YKIKupXjfgoDM94DypBdh6kJUvsK+K0/gOCcmLb8YrenOC9eB2DAdaldXM6RWcc
	ZacQxD3d0gRHYFTlZyGRfDJxKZuHQBibqsb5hGG3Y57eBForaX//bi6xF2dp/R4qzvrQjslrYq8
	rCk30W9FVHXKfiH26rilsVUz4yo599d5+Dt4TfRsdExTNN3XEIx5Z+JJtul36ZuPSltz1P9WdqM
	bH1BG/42scs3v1FjcoGeKiEPv5XYXE68s0/wpbi2ME+gfvVWz+Vtkyd7+icDTRA1gIb/eVG8qip
	rvdD/L7YxdJt/PG2QdrIG+yBYxdlJDo5RWF+
X-Received: by 2002:a05:600c:3f0d:b0:4bc:2e89:8d05 with SMTP id 5b1f17b1804b1-4bdcf85be62mr466680705e9.3.1798837500179;
        Fri, 01 Jan 2027 13:05:00 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad9a82sm673083765e9.3.2027.01.01.13.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 13:04:59 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Allen Pais <apais@linux.microsoft.com>,
	Hamza Mahfooz <hamza@kernel.org>,
	Naman Jain <namjain@linux.microsoft.com>,
	Saurabh Sengar <ssengar@linux.microsoft.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Markus Elfring <Markus.Elfring@web.de>,
	linux-hyperv@vger.kernel.org,
	stable@vger.kernel.org,
	Tristan Madani <tristan@talencesecurity.com>
Subject: [PATCH v4 0/2] Drivers: hv: hv_balloon: validate unballoon requests
Date: Fri,  1 Jan 2027 21:04:49 +0000
Message-ID: <20270101210451.2817335-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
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

From: Tristan Madani <tristan@talencesecurity.com>

balloon_down() trusts the range count and the PFNs of an unballoon
request. Patch 1 validates the length of the request. Patch 2 makes
the driver keep track of the pages that it ballooned, and free no other
page.

v2 marked ballooned pages in struct page. The automated review of v2
pointed out that the struct page of an arbitrary PFN cannot be accessed
safely from the channel tasklet, that pages could be freed before they
were reported to the host, and that a transaction was still confirmed
after one of its messages had been rejected. v3 tracks the pages in
bitmaps with a lock of their own, which addresses the first two, and
remembers a failure until the end of the transaction.

v4 only changes patch 1. In v3, a request that was too short could leave
the failure set, and the next transaction was then not confirmed.

The unballoon response has no status field, so a transaction that was
not carried out in full is not answered. Please let me know if you
prefer a different behavior.

Testing:
- On mainline with KASAN and lockdep in a VM, with the channel send
  replaced by a stub: malformed and partly valid requests, transactions
  of several messages, failing and retried sends, and balloon_up()
  running against balloon_down() on another CPU. All pages were
  returned and the counters were back at their initial values.
- Backported to 6.12.117 in a Debian guest on Windows Server 2025
  Hyper-V with Dynamic Memory: the host ballooned 352768 pages and
  returned all of them in 11 unballoon requests, with memory hot-add
  in the same run. No request was rejected.
- Built with W=1 for x86_64, i386 and arm64 with 64K pages.

v3: https://lore.kernel.org/linux-hyperv/20270101144222.2342427-1-tristmd@gmail.com/
v2: https://lore.kernel.org/linux-hyperv/20270101102355.1971008-1-tristmd@gmail.com/
v1: https://lore.kernel.org/linux-hyperv/20261231184334.4043747-1-tristmd@gmail.com/

Tristan Madani (2):
  Drivers: hv: hv_balloon: validate the length of unballoon requests
  Drivers: hv: hv_balloon: only free ballooned pages on unballoon

 drivers/hv/hv_balloon.c | 261 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 236 insertions(+), 25 deletions(-)


base-commit: 4282ca8931bb8199f569bb2bb46752b22b6b31f4
-- 
2.47.3

