Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762826;
	b=sboxOzqeV+d1h+7YrOzq1u/JaaYEFcKeYm/WrYGFEYngn5HlKSbaSgbOdkZ/uMK79Qby
	 HAMzGwTdoTatsg1016NGsTUUir39lE0i6hss+HzW0kiZj4lmz4ROA1EVlaugbJ99mxbc7
	 7fmZ3RT8VK834Wy1GEFFvzeGd61LcUtI2R1387upZxuSzOf/QjPXZKcb2qDc3uKbg/enM
	 /rXhJc+aACqAi9U9qrgi0jhJG6UDupYAD5oTtvsWP+0X/BuT+fyVukhn2U8MqpMmpEATL
	 Xcb2MxQoCsM+FjZ/EMIyNBmFE7ekOhPQ7HZlJE2061pw0w/EewoGycaowRP7N237rhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
	b=08CQIWoDopA7dkvsKnteHTkW/np7S+yUXjHtP1L8MYwO617eTGbVPPqadL8JG4au0oa/
	 7rl2/YsYfw5lkbUbwJJ/sEhuWn6EPeczB6NqZr2p3N8qEGecbnMaa+XKT5ymm4OiJLtig
	 tSrp9m+u1PHixHHjL2L3q7mqzYYxEEp5hUbg6i96wUUes0x7kN36yg1XZLvS8KsQQUXEg
	 N0VBrh8wUQbMhkBSRJeQVNQN3WqoJ8SmRr2XhfwncOdbFV+uc2GSw3LaiERvRkPUr4POg
	 2G6ZO8PjuFGKJMkS0Ge5W1bmIfk9RSSxjI3eXc73+tj6qdi345QweEJoB+Q6SKmXxBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRrLBlXI;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2B53606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2B53606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xRrLBlXI
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdd1aca7c7so52518265e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762824; x=1799367624; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
        b=xRrLBlXIz//r83A9nacC2mztRObrh46Ydi7bcBsKePsZ86djQ6f4DKZq2h5cf07cFc
         GjzpMG3+GPNPtv0TAwwD54Y+U40J0T1s9CRv+EnpShPESB8E8BFnDae0Zkz2EUyR9GDf
         LF/ECzq2GfqZV9Qwv06EAl7vCFjzeapsyR0Uutrtky0OZBtbVv3klnkDCgcezNC6PyQm
         igrMJ7aVNsdgWpH/qQ+tYqqDMmqt4dG4E8qvmyRdrq/XkhopMse+40G0oYnLuPbiOW9m
         p8r5NBaxkeJul3wt7cBlZphJA3BjasPmu7tQQQXG9n5Ld1yY3SojzKx1EgOCbmMqkDJY
         V3NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762824; x=1799367624;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NvenEw4glLD4kX1qitCxynJuNS8ZG1bH+2QG3OdTNis=;
        b=p+EicOFnFkDBnArvd24GMTA824A9Ri3IQtqAjFaWZOFGMOrZJbTWrsaAX7Lonp5py3
         Uf+SigjSIpwgYvruuhcPULGoZjuP5zG5aNmGYVIge/Vg35ok1sSP2I7tFawyvAEbvMzC
         zwbNaRH5EKNbbGImkY1xCgYCG+fbKRAr4uzt4cILV8j5WgrXXSgek4Q6pXoeukdzauVk
         gU8UK5LifroIe1u3Y07qTQDXq9pjYh9XqtuZCyLCkMi9oMpNw+ywGxB2UHo/6xCp9wLX
         U0dH4Bi17bKSwEsgCAUHVpAbjJbHg84HJeV1lQXrkiOLh3i4tIPGf8x+hr0l/V5z0/6k
         XzRw==
X-Forwarded-Encrypted: i=1; AL+hErE57tIQiVv3+vlka2VL0DSGhHUUOTbh681/6ICMRr24shrsxcIo9C8V8oa97KnxOiVtdz2QXJc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbBKgwOffS9v7YMzCkrcsuccXqhI1fhm7otGxrNuZON9/fmOPv
	W2IQeGu10T/hR0nTCsUfJbCBadp9pXRYzbrQms9qMWZHE4c63XyQsxQ2
X-Gm-Gg: AZFdTZfMVBmohL1nSCYaHfPl8LAShmygUfXNRdU5PesmPmjTLm4kT6WQt0aB5pEo4h0
	77v7dpHUu7L0kFdZWtr/O0IM034TRdKmk8CDB6/npat5qJIARGiq+rke3ZQ5drvcCJFvqO30CD1
	Ps5lpO8Mgs9aIMK/F0nlzRuKqkDB2xOQhGWGJwCYq7tGrLd1Gww4D2AnQZQ9fz5ciSPf32hjjWO
	jdTqkHm0iqdLiVS3d0cymROG4frD4YLWOpXIZdBj8RiWRjJ7gLxhAZavE3RtJbXUN1zLU1fkM+q
	rtuMvaaycx5dHgAbbqwUUtlgZyJmmB0D886t14kOffOdKXYJa0ZJ3bTljNYCNTqQRaEvBzWkK9c
	M6+BSjQCpQHckSIar+qwl+rJMq2gRKTLLHO9cJjmmavMinq1Igh/78IxE/20OAHytolsJIygyEZ
	UyfWm3z7M8ph/2ALuQ7eckV3Oxuqr7QEQLFqvWkQCSUMENnJx1dXlwiadOvTXfOouoITPd9zN73
	FU1GXtA+AC3TpKSmmma1n/qelhhCzn6cS35wklNqS0BNB1Eeic58Z7BDT9RXq9aQmkXC2oF7189
	EpkgPOBNEt10/vmEsqsnESlSD5L6jew65e8ShL8O97SY8ebw1IP8zZ5PFA==
X-Received: by 2002:a05:600c:e544:b0:4bd:993b:bc0d with SMTP id 5b1f17b1804b1-4bdcf8e87aamr355425235e9.35.1798762823896;
        Thu, 31 Dec 2026 16:20:23 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm93255835e9.4.2026.12.31.16.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:23 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Subject: [PATCH 0/2] wifi: ath11k/ath12k: Fix the tailroom check when
 reassembling RX fragments
Date: Fri, 01 Jan 2027 03:20:17 +0300
Message-Id: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBA0avIrDuQRLTUq5QuxmTUKdWUSVoE8
 e7GdvkW/2+QWIUTdNUGyl9JEpcCe6nAT7SMjBKKwRnXWldbpDxh4EFpxEzy0hhnvAbja0M31/Y
 NlPKtPMj6u94ff6dP/2SfzxXs+wGxZZ27dwAAAA==
X-Change-ID: 20261231-ath-defrag-tailroom-7d0c30a926b5
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762822; l=1186;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=C16q2Dn5sefRGLZgUL7kgqz+4l+ilCkWV9myWikN47E=;
 b=F0TGfW6SLYTCarKs2ZgEdpJHXWzWctW3ImZDzwsQUaEBHQa20WpP7l+A2ZKLOSPotq6NYNlVr
 Jafo6Qrwf7+D0dCElaRX/fqlaQzEjfYmJsDquBAgp6nmqpvfYsUcyiE
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

Both drivers carry the same defragmentation code, and both compute the
room needed for the appended fragments with an extra DP_RX_BUFFER_SIZE
that isn't there, so a fragmented MSDU whose later fragments don't fit
in the first RX buffer's tailroom (about 2 KB with a short first
fragment) can end in skb_over_panic(); above the old threshold the
expansion is still too small.

The arithmetic is from reading the code; I have no ath11k/ath12k
hardware and didn't run a reproducer, so I couldn't confirm which frame
sizes the REO exception path hands over in practice.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64.

---
Orkun Emin Sarı (2):
      wifi: ath11k: Fix the tailroom check when reassembling RX fragments
      wifi: ath12k: Fix the tailroom check when reassembling RX fragments

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 3 ++-
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)
---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-ath-defrag-tailroom-7d0c30a926b5

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

