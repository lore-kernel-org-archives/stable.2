Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797839569;
	b=hxtjYDLpgzxwW1tY5MlpyKHXVKeqsuiN+suaQduvja42HVKKaI8Tej/zXxBUT0K4yKkA
	 ktNlfAOfPmtFWKhUtzrKk5f0of8XjjvSw/oV205prv3h90Yu+wCh0A0KBRMQRzO3kk/YV
	 EpDoGo3sfcGQURHyzX9kTjRGqNjvrttZto8qa9lORcNtbKuV1PpMg1ySNN5IyTD4zTLxm
	 hbS2LWS2YIcD72u0yba/JdbuWJH9DKyjwl7k08JjtZbQHzG9AvVIuPmiPB0t2yeU9Uk4w
	 xGO0Mn54ASGQjdYYZvbPU5xFJgGgNtLUC7i49sw2rJvYuHWYhiCXmYGy11ML+GrwLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797839569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
	b=E8g8T8NAaXfAner1dB5D9eDEP4WMjbdgmEacFNF1c0JL1ogUN0YHHRKVGu339aSEW1Fh
	 h0T7fxAZSHte/XHzdHnjunqzJKfF64cwd73e1z6FycKnFN9xuER8wgjg47wCE8ErmC/WK
	 kNTiAQkKVuuO0UsiRvOaFuAjS/aTX3syl96X0AqVL1qRmb7qKDA0nglQuGES2NPhqgWEj
	 sXx9CLDFJWv4kn2uePJYFEyjKWmCIrmX8NoYb0ZsrPrT+LCANwP0WGXSE32subbusMsMe
	 onMBU+dg2l3DOGB9A0lkjSusBCuHABWd8mWIQMSfoDC+Uwenh/9bccHQe4+X0/KX2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PGnnLv1o;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F39E606EB14
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F39E606EB14
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=PGnnLv1o
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1706811f8f.3
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:52:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797839568; x=1798444368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
        b=PGnnLv1ovc7a7ZznQvJLotks4U8jQN3ovZALUuTH/0FLd8muADbTAEXB01M2C7IDRQ
         s1Qh2DMjI3Q8ct52yDLtMmVzvoZRmgb4jpFjl0SJ67IV/VyTONNMfssOc6i2vq788rSn
         02Nv01gjLkyDygSzlosx1rAnmUEcJ3EmNyMVBOlFHYhm65BPSbimNFY7JSyNBXTIABnR
         uwECFMq5NhCntmj9HelBXAZmggwSNlXbkxnv18tjGnlnWOgUSQSUqTnzbPySEak14cXu
         JoYhfaXVBxF57IVrsP7pNcfB9lnnjmOQq711o5odu5t7acfMwdY7zOTGW214c6BVEbuC
         5+SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797839568; x=1798444368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZAc4umQ7vh/pRTbXTlzvsC5AyKwNgOOJ0UetyFqwXrc=;
        b=j/PFYpSdOatmb9LUv+dPU3SkmvQbcc0YV8n6sp6xJhDT7b8rQ1rtfFNuvvbsXGqtOI
         gF5JM8mqcwWEKZhl9dKHF2oflpNUdwfCpf0555Ng25b8AYe73HuWMd6GfxcvExN4GPi9
         FzNH94AorgW4+hY3R1McZ05kVzV3cvJKH954SWLsmRA5giuTIdhCdIEK1pfpvb08ZVjk
         G0WETgAc4uH4JJbBtshiX0NoRYpNm9CsP1YXPvj6bhvmtRW4UF3zvLCDboRV3lGtkkdB
         5K3cqMd+WAQpwg04dyYlCUBL1Elj0x+JVFTu1urefLIDHpCjiU9XaVsJlQ4z/Z1D6dXi
         gT+g==
X-Forwarded-Encrypted: i=1; AL+hErErv0xboIdSxGtEE9brHbK8tidq1F2M/BiDBdwElBjP/LOx5UaJsw+xnbhHkRb4o7Q9HfePaO4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQyH1a3QwGWCJi2G5vEmZsqcgTsWSaYPJW/xNAnTj6F6Ud/19y
	XYXYTiHgAxKlBEM9LmbDgUz1BpwKngjXokgl8q2JPR5x6dAGUDtRRV9O8oTMaRjI1bQ=
X-Gm-Gg: AZFdTZf1UWmNxX7KJwG/hvBBHOiaU02cnw8Q0NRhAC9O/OBl5Q4V1J80bUUzYGdr4Dv
	47IBOOrXLuyQAQH4oWFj1m4e3B1B1GfYpYTZnswvpoDF4YJBtz/gY8YDAI/FZZnLuOgiqLhMges
	eNk1KPEe7UTAxcD60kWdVTp8Uh5rw7E2vqqnn60xJizbIyUJmFwOlIOXdivNnt43RhS5PIS19+/
	VwNcHkht2fzqkbUM8AF8qAQ4IAtWLJvQ/HfJGGpuChau2YSWyHtuBPDOqW4MUy56DM83NNAarl2
	FquuNBRVDNJZgVxaPDDVoaokPVJVafL5d8qUOqzX2qMX9kl25YBbSf025yh9oiEue0kIvsVScW4
	0X8ovUh9hzawbW89cuzmQ1jkJ8ypsRnTYl1WDZAf3hHn173Ui1MrQrhe0dMKOXmiGUkitGYreuV
	7GhAdrtjzzUnjXhb28pUpFptht/hY6iUpc2wodacOuFnK9wR2NTkfTvoenTr3hL0SHXAxGUaLps
	6rckfiC7OBp1VMCqOvST3ULkVzbVRAQmdMT29+y526jlRApyaIrgFRvCu7mu9RQBTba+S4iNL90
	EfYG/UUR0bVUxuLivCeMAkYXZe+6JdvjPL+9fFlBQbVDB/MTdqRqaHZvAA2YVLAEwt/zmeu6wJx
	AV/UZEKMP8vQAYK/i5Uoo5G6fgkjpeLEZJDNnCaK86k1ZzpuZSHCTyYbqqDUrK7/ZMlXpU67n
X-Received: by 2002:a05:6000:22ca:b0:4ee:48b6:c0b6 with SMTP id ffacd0b85a97d-4eee3107366mr9997118f8f.36.1797839567846;
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
Received: from raven.intern.cm-ag (p200300dc6f011100023064fffe740809.dip0.t-ipconnect.de. [2003:dc:6f01:1100:230:64ff:fe74:809])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efe04844c1sm4335439f8f.6.2026.12.20.23.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 23:52:47 -0800 (PST)
From: Max Kellermann <max.kellermann@ionos.com>
To: idryomov@gmail.com,
	amarkuze@redhat.com,
	xiubo.li@clyso.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Max Kellermann <max.kellermann@ionos.com>,
	stable@vger.kernel.org
Subject: [PATCH v6 31/64] ceph: queue no cap release if allocating its cap fails
Date: Mon, 21 Dec 2026 08:51:36 +0100
Message-ID: <20261221075220.308494-32-max.kellermann@ionos.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221075220.308494-1-max.kellermann@ionos.com>
References: <20261221075220.308494-1-max.kellermann@ionos.com>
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

ceph_handle_caps() dereferences the cap it gets from
ceph_get_cap(mdsc, NULL) to queue a release, but that returns NULL if
the slab allocation fails and the reservation pool is empty.

Skip the release then; the MDS revokes the cap or the session ends.

Fixes: 745a8e3bccbc ("ceph: don't pre-allocate space for cap release messages")
Fixes: ce72d4e0f179 ("ceph: issue a cap release immediately if no cap exists")
Cc: stable@vger.kernel.org
Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
---
v6:
- Fixes: the commit that added the unchecked allocation
---
 fs/ceph/caps.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ceph/caps.c b/fs/ceph/caps.c
index 45a7310ad825..da1f56e62e5b 100644
--- a/fs/ceph/caps.c
+++ b/fs/ceph/caps.c
@@ -5080,8 +5080,9 @@ void ceph_handle_caps(struct ceph_mds_session *session,
 	 * along for the mds (who clearly thinks we still have this
 	 * cap).
 	 */
-	if (do_cap_release) {
+	if (do_cap_release)
 		cap = ceph_get_cap(mdsc, NULL);
+	if (do_cap_release && cap) {
 		cap->cap_ino = vino.ino;
 		cap->queue_release = 1;
 		cap->cap_id = le64_to_cpu(h->cap_id);
-- 
2.53.0

