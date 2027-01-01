Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809578;
	b=NXOpdWlvP4mLQX+4p3YPK3w7gfdkKIuNEkc3u91vHjkQOUkaqfTyAhbC8bStW5uB41rT
	 /BW0FkKLOttBHm27iVvgI41gtWiQVpfFrJnWlYiK5RB/Q8EV9bl/qMoKKl/q17aOyg9J2
	 Evp6x7uFs7Mwg7aBPRbdfv+rwuKVDiXzWgWQendwYy0tPHXgKmmlsVqy20BYOxVrDQXJm
	 fiP4vpw74HhxOfjV2yMpouZxNaG83cBgBuouTvumsOO16DX/OuzjnedX8kB/OyomoGFB2
	 Wt5AlnRNt5VTyVcZcX8fgzUvOBGR/ZSTrYVc1deOAdVjXmf4mKrVnuqdvDRPcrNVESA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809578;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=39/3fRw4n7fip/MvLnoxfhrwU8NivFc3YH375ztYAFg=;
	b=p5zdDnEh8fuvMHpFQj3EZmU1hhwbKstfaRT3pfFdts8dcdjls5q9L5B1hbcF7Hba+MiJ
	 ppet/nCoHgxC6Z6TAS9MBBSmSo3+8/dJBJ9oGAmAv7c5LtvwZQYIyHV72oea/7U9GkVKe
	 hor7xsidJOZ5F1f12DVVJCVcSx96z5I+Y661MDtochOnK3YzW1ou6lEAZxA2TGcPU42Ft
	 MWbh08VVPd7kGobf09HPF2TCiPq7pumWoQ5e7AuFifowdldZ5lAKZtphKj6ZnJ1r2UN5o
	 ly+U742HzHRoGX8GTYV7sVmUHYsCYS03fqmWyy2Crbflhi2BGPxma/3/GfaBVx/ZMUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jvm0n1xy;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BE49606A31F;
	Fri,  1 Jan 2027 13:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BE49606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Jvm0n1xy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=39
	/3fRw4n7fip/MvLnoxfhrwU8NivFc3YH375ztYAFg=; b=Jvm0n1xyMS6Vq4dL+E
	+ZWKuqMbkOyWIIp8/qi8wW9xCrMnyqC9kSND49YjpN5mCWD8a9TufaCB5JtKcxin
	MTTyPhID9vq1Q+nHwHdKRpmJ/a3ySQREy7t+MSCGo+MffRRDHXsokoA6i4qwZOAv
	Ds9TwdcInYihYeDs0bLsWjh3o=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCgvCgAHhKPOpzdrU4enPA--.23552S2;
	Fri, 01 Jan 2027 21:19:10 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: kees@kernel.org
Cc: tony.luck@intel.com,
	gpiccoli@igalia.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pstore/zone: validate kmsg record length before header subtraction
Date: Fri,  1 Jan 2027 21:19:10 +0800
Message-ID: <20270101131910.3169408-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:QCgvCgAHhKPOpzdrU4enPA--.23552S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1ftw4kJr17WrWfZFy3CFg_yoW8CF45pr
	ZFka45GrWkJ3Z7Z34DAF1fW34UAF95WF1jga48Jw1Sv3WFgr1vqrykKFya9Fy5trn3Xr1I
	qFs5KFn8Xryqyr7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jnAwxUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7Q-FFms3p8+1AwAA3z

psz_kmsg_recover_meta() accepts any non-zero datalen up to
zone->buffer_size, and psz_kmsg_read() subtracts
sizeof(struct psz_kmsg_header) without checking that buffer_datalen()
is at least that large.

A corrupted or crafted kmsg record with a valid magic and a datalen
smaller than sizeof(struct psz_kmsg_header) makes size negative.
For compressed records kmalloc() receives a wrapped huge size; for
uncompressed records krealloc(buf, hlen + size, GFP_KERNEL) can shrink
the buffer below hlen and psz_zone_read_buffer() then copies up to
zone->buffer_size - sizeof(*hdr) bytes past record->buf + hlen,
causing a heap buffer overflow.

Check size < (ssize_t)sizeof(struct psz_kmsg_header) before reading
the header and clear and skip invalid records with -ENOMSG.

Found by LLM-assisted static analysis.
Tested in QEMU with pstore_blk short-header image: unpatched triggers
WARNING at ___kmalloc_large_node; patched passes cleanly (KASAN +
PROVE_LOCKING).

Fixes: d26c3321fe18 ("pstore/zone: Introduce common layer to manage storage zones")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/pstore/zone.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/pstore/zone.c b/fs/pstore/zone.c
index a3b003f..8d29362 100644
--- a/fs/pstore/zone.c
+++ b/fs/pstore/zone.c
@@ -963,7 +963,8 @@ static ssize_t psz_kmsg_read(struct pstore_zone *zone,
 
 	size = buffer_datalen(zone);
 	/* Clear and skip this kmsg dump record if it has no valid header */
-	if (psz_kmsg_read_hdr(zone, record)) {
+	if (size < (ssize_t)sizeof(struct psz_kmsg_header) ||
+	    psz_kmsg_read_hdr(zone, record)) {
 		atomic_set(&zone->buffer->datalen, 0);
 		atomic_set(&zone->dirty, 0);
 		return -ENOMSG;
-- 
2.43.0

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3

