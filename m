Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614007;
	b=o1fYdBazFT8uVAnzCpZWSyoHYgst93YPXGWC3sHCybjf2V0mtLyZ+6yjl+f8dVmteHOK
	 eKDDzbSud2vKsXvQh5xBoDgvHOst2cG4oC20bvwxykp5npUojv04NxlcYIPflo6fr9y3j
	 Cpi2wdycAFlXMMtr5ibfiRtx2AI0xEYnM4h6LDM9qaKO3EEcOFcOaODXrW1S8Wj51UXkx
	 +iZ5CFV3NmqrZA1ONYv4PTxOGf3zPQ/6c9EnLwsmZh40P+qb7TCHn+VkfTF5Ub/8uv3D6
	 S0pzyVDSmuo9w7aypl66cJcmyN6EjgXJcURAv5CGN33pLpQoRr/QFVNhpi3XX6xHKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
	b=DI6gm3iG5N+4CzgAtsPFchzNhwLwziZBmb1e+LSQXlDxOENC6SY5zWH5GuxAzr1Mbu0S
	 Etp/dEAla3OsTz7Ov5iewzybm0zxnusjW46HEnuhzEjRlNYqblvh5Z1QAvdtH0P4Ai4jb
	 KG3A44cAcPLzS38DnBF0Nvr4GYRAuk+E2ZxeIHblgevk1VQCfi0hNZBYKjg7vT9Rdk5nG
	 DgCQnAtdK0Pwq4TX6pjg61XF0SOuz/9mQ/UGSodJDlb5YGYJEXpNfw+bddvfcLrqPdkD3
	 Rybz7eeWquttpchb2mdBWLL79/oz9LBDj+lZHFqDcl6dV6lU5W4FbMGMiA12jcXT+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=MASb77xu;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C71C606A322
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 03:26:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C71C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=MASb77xu
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso2924685f8f.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 19:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1796614006; x=1797218806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
        b=MASb77xukcJYHAta4KIm6QgLFK6dvqYnDY6QC6avIEHxGTeBubMEoNk9PZcVJDA/Y8
         ixI5Ac16INPLX0NN9nK89hgrUsw+7iQ0CJoAjLlOf5ZauMYczicH8LZV6g5MWanHiIL4
         U/sW4EkYB7iNUrq0/0jSLLqi+vflWmkeNZzvV7cXr4gi0LXe1XJHtv10T+6x4V6cJVfQ
         Wu7JW1j4g6p6Z3xVqrjD4irnwwP4ak74qNHSyjgj+tPEOBxIMjDWr3/PIa73ROiDnp8a
         VHMbdaIPdoFLJC2axj8n1ieSmmRlmunDK9M0p+lcAz9srWuBjMTlrzWddDqJbbEqAL6h
         ytjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796614006; x=1797218806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6cU6IhOVZjiuRM8IwcxDPbo3SvgTvGobAlsaq4w8YN8=;
        b=UgZZIYG33wr9nsY/kEsm63RaX/rDVkGxbvnUNI+Z/0+++Zs0pWXKHSBrhF55V4/GaI
         Mpa36XggqbzxEFQBJC5+n3YS4vvll1BSf0UzeT5BBwG7Lm87EZC5b6rrcdv7CbzOlKI1
         VYDUupjRH0fQh+2z1EeoW03VZMWisOkoZH8abVGXywZ6jNwbsqEcu4eEyTR+dwRx9kLe
         ewjM5+CdxWEX8ZZx1k6WX4ed3u42I0h3KqBgQRzzzCBEDln7BKAMPDMJUkOrbRqb5lM3
         T9yk2cNjAockXrToGArfr4uMn4RRIAYDXMMZjgCgqvtlDG5upHXs8SsA+g4diUb+Qdy5
         XboQ==
X-Forwarded-Encrypted: i=1; AL+hErG6CLHwfP5ppb3pnb0T0AsUoQmU9ngItVPc7rgvt1ystPvZ63BCYbnKeZ5FAEyHiEOxOdcfkZA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHiyWyhXL9j44lECMBsTlF8UxtMdli/jms82gnF4QEI6BmMQOCR
	bHlN7Z1urtrM2py5jB9Rd9wPSmwFDcGkGpCYgO1R2N9V1r1aVe3ARuDOjGtQ0QxHb0Y=
X-Gm-Gg: AZFdTZeYsInOml+E3lSmvW5N88PYdyy/6B20nJ+BW3WKjcngOZXRtAin81A6Z9XCizJ
	3kX3amZbvWorO4CcITrYgcjSHNcMbfUGZo0Fk0tK9Hcdue2bV0E2RnI3Cw5xSGasX87RpfgX0Br
	fGM28C8NW2xu/Icsf3TP5M7BMWgI5m0IpD3AUs0DnIHpbf2z2ta3WuzCIIiO/Pw2D8MLKCrNbKu
	1Fgzyr6N9ReEJs9VWg+sWAdeUwMFdENDXBpA78TOZVPa7iZtUIfq8X/Ll6bxP5wKQgqNfl/+6y4
	SxnUnVS6L7GOZpXi6gxqnnqReop/hWPiHtFEa//DnulRHrVZ08WdCmcjwg+ScKMTQQfA4KfKEvs
	WK/PlF3WG4J+C7z0cEv8I9c74Mf2nusYEO3EHWDPlJDukX4ZLBUM5UTsfVfEPdrpu/5cM3WXX/v
	Vm2/J3cxicj1GOVZYYJyUqKzmZigXHC0fqLSM5IQFUFNk4kHwmDHEQJF5RuATEFuBJl9ZNameDb
	Ryb3tyu68ET9xJetSXVepotcd1srUqSsYWpU1uZ6HghJvb0CI/oYYsDuWjQhRtfrgj8mBDUoP69
	/KM1Qr7m3tkcsM1SfwpQHDN1
X-Received: by 2002:a5d:5f46:0:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4d1ec0764bbmr18286672f8f.42.1796614005793;
        Sun, 06 Dec 2026 19:26:45 -0800 (PST)
Received: from dev1.kernelcare.com ([2a01:4f8:172:1c85::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8b6fsm22184819f8f.10.2026.12.06.19.26.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:26:44 -0800 (PST)
From: Andrey Misiurov <amisiurov@cloudlinux.com>
To: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Cc: ntfs3@lists.linux.dev,
	ZhengYuan Huang <gality369@gmail.com>,
	linux-kernel@vger.kernel.org,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] fs/ntfs3: check the next index entry header before reading it
Date: Mon,  7 Dec 2026 04:26:23 +0100
Message-ID: <20261207032624.2697939-2-amisiurov@cloudlinux.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
References: <20261207032624.2697939-1-amisiurov@cloudlinux.com>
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

index_hdr_check() walks the index entries and reads e->size and
e->key_size of each one. It checks that the current entry ends inside
hdr->used, but after moving to the next entry it reads that header
without checking that it fits. If a non-last entry ends exactly at
hdr->used and hdr->used equals the buffer length passed in, the next
iteration reads past the allocation.

A 4 KiB leaf index buffer with used = total = 0xfe8, de_off = 0x40 and
one non-last entry of size 0xfa8 hits it on readdir:

  BUG: KFENCE: out-of-bounds read in index_hdr_check+0x9c/0xf0 [ntfs3]
  Out-of-bounds read at 0x00000000a411196b (4104B right of kfence-#114):
   index_hdr_check+0x9c/0xf0 [ntfs3]
   indx_read_ra+0x35c/0x400 [ntfs3]
   ntfs_readdir+0x1fb/0x570 [ntfs3]
   iterate_dir+0xb9/0x2c0
   __x64_sys_getdents64+0x76/0x110
   do_syscall_64+0x105/0x580
   entry_SYSCALL_64_after_hwframe+0x76/0x7e
  kfence-#114: 0x00000000d0a8493c-0x00000000e98b60a2, size=4096, cache=kmalloc-rnd-14-4k
  allocated by task 20030 on cpu 1 at 76.568440s (0.000516s ago):
   indx_read_ra+0x1b3/0x400 [ntfs3]
   ntfs_readdir+0x1fb/0x570 [ntfs3]
  CPU: 1 UID: 1000 PID: 20030 Comm: ls Not tainted 7.0.0-48-generic #48-Ubuntu

Check that the next entry header fits inside hdr->used before reading
it.

Fixes: 98d6e5d9dc1d ("fs/ntfs3: validate index entry key bounds")
Cc: stable@vger.kernel.org
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
---
Found during a review of the CVE-2026-97438 backport.

Reproduced on Ubuntu 7.0.0-48-generic with KFENCE (sample_interval=1):
a crafted image with the index layout above, then readdir on the
directory -> the report above. The same image on ntfs3.ko rebuilt with
this patch: a kprobe on the next-header load shows 120 of 120 reads at
off=4072 (end=4072) before the patch and none after. A clean image with
multi-block indexes still lists all 2000 entries.

 fs/ntfs3/index.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/ntfs3/index.c b/fs/ntfs3/index.c
index c06b367..0b0c1b1 100644
--- a/fs/ntfs3/index.c
+++ b/fs/ntfs3/index.c
@@ -656,6 +656,9 @@ static bool index_hdr_check(const struct INDEX_HDR *hdr, u32 bytes)
 			return false;
 
 		off += e_size;
+		if (size_add(off, min_size) > end)
+			return false;
+
 		e = (const struct NTFS_DE *)((const u8 *)hdr + off);
 	}
 
-- 
2.43.7

