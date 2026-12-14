Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232747;
	b=SMAoixEmfsOo2oMie+B//rsCEOS31DotY7dj8XMqPM0vhngR+6fuUqyqRKkmBe+YcyWq
	 UthqwH/JQrzCigFM6I/xUA/VOlQY9C2BiT7vlm2z1YFxeMT4ReTTMii+8uRSLrx3HXhuY
	 o1WTIxzxhHmT4llx+5iOyhXsgHcdK594Lp8jYW93RmTV4Uo73+iw/ORFKKZFOCN31ElHN
	 GxNdOM+lKPvIuzlaSjUjHEPIyG7wP6k0dQbDQJqbFC2e99lMI6KIsWAdoVgbOOIAQjJDe
	 1jgIHeYhw2AooPHFA6kdPNzc3P44QbAWDWo4N2Qf8JSs5YagrGTdKMFTPIAgaYJaN7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232747;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2tVpW3zCY2lkhFFinDjSU4qNIFP/7YD+YXAGJbbrefc=;
	b=C7ANQFktzod5D+5o3C1Kod4xoZMtv3vi51KfxCMU5e/sfEmiX0/trvtCWoKNg+hbBbDT
	 c9Kx5hN5SWSWHOr7M/KL/YcMsBgy7WIYI2nB4ZwytglD6CA2WiUMaa2Z4SAQqLBxFzOnh
	 Da9awyn+5l5yAd4PrhienYb8lk/KxGqjBJbthPHPUvb4h/74vsF0yKlMvipkFk7XTzvXT
	 fHGWGBuftI6+kqnZrTsdIMFDH4zSiNG3zFaX9zr8HmK4LiRq7/CD3yxJ5tPLybVL6IK/U
	 SUzxBN+Y1M2Zix+hmMi+sGHecPNVQa6HcBXMkcTu1lndXqF4ewwp6kxt0CoqFCwol1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qwdLpFI7;
	arc=none smtp.remote-ip=115.124.28.149
Received: from out28-149.mail.aliyun.com (out28-149.mail.aliyun.com [115.124.28.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56A70606A33A;
	Mon, 14 Dec 2026 07:19:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56A70606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=qwdLpFI7
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797232734; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=2tVpW3zCY2lkhFFinDjSU4qNIFP/7YD+YXAGJbbrefc=;
	b=qwdLpFI7NzKoaOL1wOE8DQmypX+UKSuVgH1W2M+Kf0bkJC4W1a5SGxsvAAWpvIYe/yprzpVxX+CJbWBZ8Ghr+VLRpXPgbzG0QT4U2FevIpVVXks26IAxCE6X98vQiVeX7j2ROfBnvGCkDuBbd0nmh82sOC71+wYKrTL7Oq7Dprs=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0705368|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00674557-0.000356817-0.992898;FP=16998900189281141363|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=fangxy@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kNLpYWi_1797232732;
Received: from localhost.localdomain(mailfrom:fangxy@xiaopeng.com fp:SMTPD_---.kNLpYWi_1797232732 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 15:18:54 +0800
From: Fang Xieyan <fangxy@xiaopeng.com>
To: jason.wessel@windriver.com,
	danielt@kernel.org,
	dianders@chromium.org
Cc: kgdb-bugreport@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] kgdb: Fix handling of zero-length 'M' and 'X' packets
Date: Mon, 14 Dec 2026 15:18:50 +0800
Message-ID: <20261214071852.78850-1-fangxy@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

v1 deleted the header check that 13962ef7021e added. Douglas Anderson
asked that it be corrected rather than removed, and that the zero-length
cache flush be looked at rather than dismissed. So this is two patches,
with the header check corrected to "if (ptr > buf_end)".

1/2 changes nothing a mainline kernel can reach: the check that 2/2
relaxes is what keeps a zero length away from the flush today. Apply
them in the other order, or cherry-pick 2/2 alone to a stable branch,
and a tree takes "X0,0:" and runs cache maintenance on an address it
never validated.

changes since <20261207173304.21665-1-fangxy@xiaopeng.com>:

- New 1/2 guards the flush on a non-zero length. v1's notes called that
  flush "at most one cache line op", read off powerpc alone. It is not
  cheap on arm64, hexagon or arc, which 1/2 spells out.

- Evidence rebuilt rather than carried over: the arm64 probe measures
  the window above, the x86 cases add two where a header names 8 bytes
  and sends none, and gdb 9.2 was run against both kernels.

Both patches carry Cc: stable: 13962ef7021e reached the branches that
took it, and the flush call dates back to 53197fc49549.

Fang Xieyan (2):
  kgdb: Skip cache maintenance for a zero-length memory write
  kgdb: Fix rejection of zero-length 'M' and 'X' packets

 kernel/debug/gdbstub.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

-- 
2.50.1

