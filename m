Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994554;
	b=lfjGoKYzjbtHmd6Ie3bUTC8eQ9eUuq20LH0y6DOYv9400dTMxKfaEtvtnIAhXzwc6X1L
	 8sDpkYuMCaEUzxFzxzXT35TWgQaM9LqlQZU8yFWMQmg6xz1Ysb9QfZeSidP3EbiNrD5fl
	 g7oP2nAVT877YmQIiygXSM21t8si/nHa0B1uhHu/4HaCCvzqFw0FeNOGMJnyXYCH3SeGA
	 d0Pyh0UwmxulzbNrDDnXs6Gy4eCBIwTr/9fa2zQqeOFyck3SxPTg3Ybw4VQ8L9wXnlB5X
	 Yz45MVVQn0G73Of6qjJdhjBMkWv/8QeF7drGANvEtO3/qOI6qFrJRa7jbH/68PGO6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ogsdkl94Mn4A8vfgZIqn8gnn3BhiCcbOeF4Dg35p0gA=;
	b=ZXbh8xgH3xgJF/R+noBfPmr6TXUkQEcHc9SlN9FWCQ+mlOk0JGsI4yjsEXxEzI+cvMzT
	 eV+OFTK/fmcu+fGL1baus1cfAf1IuYV2QcFfkTwEVNC3leTTWHKY17n+iqAJLGxpLN04Y
	 NJtxI6Ou3LpeDX2rupo1RbAz0FZLGTBRxqdThVRIECesZW0bi0gULDQVAJ9/1Nhyl6OXu
	 ioGcolX8VJ4XLst3U9S60kV2w9HwoQ351YnssG45ywfbbx8AtS7wu/dSWAr76kuGtivt7
	 D1QQDBv9/29FMbE+z6/I9yf9ER+C+m3YD4sosRXU+OwF6ONxxvIKXpRpvvQ/E/62dUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PajTgwr4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE9C2606A31A;
	Fri, 11 Dec 2026 13:09:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PajTgwr4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FD5F1F0092B;
	Fri, 11 Dec 2026 13:09:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994554;
	bh=Ogsdkl94Mn4A8vfgZIqn8gnn3BhiCcbOeF4Dg35p0gA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PajTgwr4qb/EK0by9qNzhvxD887yZGA5zLmk+kdlbEDHzQ2co+ivRP2aQSRFWoJdf
	 vYwXHfHzFCTqIuRCdZ4SrJ947eGHcEV7zd2O3JO6x6NPMZSdj80FHICNPmw20DsrqV
	 RFGoQHXDs5C/aSSFFb6sP0ftqLEjZIljNiB9Q7uBbWkecHbfJb3ylSSxH1KAC99bRr
	 sN5vY3HfWvZSzZaZUW2QrKnOlYLWrNFxxUiwjfa9PO0tdeGAOMhR+lpYigE96bSTJC
	 kBazHok5WQ9UWfZtOyYVKFEdXnbtXS0O7mW+3kKu/pRsQMaFk0SoGvxw8sJkt60isJ
	 hlL2jQi/OG2+A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Karsten Wiese <fzu@wemgehoertderstaat.de>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/11] ALSA: usb-us122l: Disallow writable mappings of read_size usb_stream pages
Date: Fri, 11 Dec 2026 13:07:13 +0000
Message-ID: <20261211130835.3757133-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

usb_stream_hwdep_vm_fault() maps the kernel struct usb_stream pages
covering read_size without checking whether the VMA permits writes.  A
writable mapping allows user space to overwrite kernel control fields
inside struct usb_stream.

Reject faults into the read_size region with VM_FAULT_SIGBUS when
VM_WRITE or VM_MAYWRITE is set on the VMA.

Fixes: 030a07e44129 ("ALSA: Add USB US122L driver")
Closes: https://sashiko.dev/#/bug/linux-10c21728-4d4d-4676-8927-1abb11b268b3
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/usx2y/us122l.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/usx2y/us122l.c b/sound/usb/usx2y/us122l.c
index 6e491736ca5b..ac24d8640946 100644
--- a/sound/usb/usx2y/us122l.c
+++ b/sound/usb/usx2y/us122l.c
@@ -104,6 +104,8 @@ static vm_fault_t usb_stream_hwdep_vm_fault(struct vm_fault *vmf)
 
 	offset = vmf->pgoff << PAGE_SHIFT;
 	if (offset < PAGE_ALIGN(s->read_size)) {
+		if (vmf->vma->vm_flags & (VM_WRITE | VM_MAYWRITE))
+			return VM_FAULT_SIGBUS;
 		vaddr = (char *)s + offset;
 	} else {
 		offset -= PAGE_ALIGN(s->read_size);
-- 
2.56.1.987.g2ec0ab4260-goog

