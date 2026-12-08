Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703990;
	b=CmuTcfyiQHmsGJmd8UAgzGX3fPf9DYPerbYirfNgYJoHL5whU94W4gWqPvkV8/yg9YFh
	 fl8me327s8mrntTUeEvglJULiwAxHeR0siy5YLDUdY32oGwdDEmSbDwPBUUmgfFcNgxV6
	 KSGszrR+Zv8GkiNegMfkOCZYhCab117/rMOmZLqZoMvJTo8rPlyJRsWEdjXAshp7OEZcp
	 +1QHGVrYaONiuQY6Kwb7rYUffF/uvIGQLpSRTBz67dR9hV7Puk5XVA94tkxrXx2XQZlhI
	 /vRl96Un0URFRpUAsH8IfBK4BuzxIOaWDAP2PjA5ZJYJRQk640u/4Ff8oRVYf/o9QuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
	b=v7S43W1IAU15o0ZiKkKtnmTA0aL3SB1L9RYVFpvNedcAPFlI9iIj51b3a39yJzj5EsYj
	 3LCddvvRy8zrRoDOA/tX8IATby6EN7dTn+hDRETlcm7cy1eajPlOIAH1eC8rZQLTgLJSJ
	 ytqozJYy5yhCQSP6mqxu9AbAmAHo2/yWbzAD3oTAdq6NWptFGfXD5K12hVIQxPk5F2ofl
	 61Mj330Whqhueu8HKl+9HhuCtWp120eVcx4dDxNxD5OIpKl1xuBZLv4/QD7YRGAmbkrte
	 yWNzHUP/xqzvY/hRcF229di+ssYfZnhZLsGjNwGcDScvKTVWQiJtJ+DyYPOdeR+mknw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufNo7JMb;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB16A606A330
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 04:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB16A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ufNo7JMb
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2ed3df47bc7so13282235ad.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 20:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703989; x=1797308789; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=ufNo7JMbTBRl5bouBEIViTIIup+sOqoYpAiG9magMx8DCrBWzl6GX6z61NZ58+QXCr
         vojp83vECO9slRMznOYxK00LC8nJaf4TCyWFtr1rHUCS2kZQvU4ZY1JgAY//Nt+HyEJg
         GBEKOwVufmYUYv6oKOkYW07Fs49O6grPu9Yex+BaAffZJFWk677YCmDxVvlt46nwj+82
         ZLw4hmIHeMs19CpyXgWQQSEYhfGds6hhNyGvNW3ROCod9R/CbOpAdSvEUHzH0mQ4oyoe
         v/gff9oXjrsJCpm/Gkqq9T6H3UVmUH422CtPbcHQ1f69hReyVHsdH/cQlD/mofRuAnqG
         Ff1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703989; x=1797308789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QeyjJ5InnHKb5NoNSPNkBJ/BITzJtRq51inkIimbxAg=;
        b=Tnjm+ZABuJGhlyhYt1t5gDuxNlsH6f/OU1UbOkkwgPp9uidz1Ymu7JUrDLzxo9S+rw
         PQgym0tyTv/d0rB8vcgrkOQWHSU3FNviKVgnjxtvUHjqSzI4ecUaPJk6uQJQ96Xxv7TA
         fKT17fMQXbfDsZgIHdIzOKZQb91QwHwBfg84Mx9rAr+VGkTyIExIDcFiF+CBvPXeegRB
         PA3zhZtwU2E/2Po7OmItUuzp1PRzmLsWjea1iGmEN0ftIaL7ykG0XMAKmoDciGyDQYzC
         rsN9wqkTMOn4fkIrEDyD36wTfNuwxQ+scR3Pcsclxl4MMd0jj/dqdkuYxRq95bnEg8/1
         SpMA==
X-Forwarded-Encrypted: i=1; AL+hErHmaS5fp7PmO3b2DZ6dBkjQVpKBP7jDLrZinGxVfwrd9cJeUqvks2NdrFICcNWtsfbaK0YIo28=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhu9KGysWU5riKaBYi0IfPODo0BMc3YpgTSfnVQdSS6KbzQF6y
	9p7VFzussBGIAuf/bCVGwPacVgDbwhSVB+WYw57M4dxzFv9JMA9Xy1Lb
X-Gm-Gg: AZFdTZfynuxifM52mZliSvM6GyzrpVQR0hzu1Hw3s6gpjqVIY5oE9AKMDT1FlTfcyEB
	o3nQ9JRTA4WUQyMIaiLvBFp3WCoRuufIfSn7QtpViuaqSFfZAWb2kFfzyik3yh4MR/MSQ/ZDzuX
	GnmQuaY12e5TW7j4I7T6q3IW9s4HMHp1Ed8Si+I0BJZQFVDO/KFQhwexjOd+xDCz1uzq6GGgtSb
	3GsDh0MHHXgkikjQ7CwTJMQnLDgAOW6Bnj0rpwU+1HV6UcVfaED3zvtF40U+lXRNGqKy4lI+W0v
	tUUaInqyDNcSYCBRrZFOxMHHwlYSCpAaEMxeVLMtMO6N8kCKeLaM1zsj8xY9DxF+MGuOytDKCc/
	z1+tnDyYnXDo2vE2woOFw2cDrM9aRuyw9NeYx9UpWgHbHDDQ+DNfnZxOLUirMxBg8IhLydC/LB8
	amKnJEvmWzaNnfPB37DewbR6iYgqai/xqqN0UjxmCZXV1e8KT07dFhcSXQXmsUH96N8E65Qx9CK
	q5M2hhFHCGAFpuREzEw3jb+u+HoOEUjgkcnSx/8vNlpUG/uQpzeBE2giX9wyHlqoR+SbhnnYYGJ
	5dxIM1wvfr9AyMbQlgP5zCp1j01ZvtWMEgEJ7lBg831ejKpDJg==
X-Received: by 2002:a17:903:1b06:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1e8457076mr157082775ad.4.1796703988994;
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
Received: from security.datascience.hku.hk ([175.159.181.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da99sm59883535ad.11.2026.12.07.20.26.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:26:28 -0800 (PST)
From: Yu Junzhe <junzheyu1@gmail.com>
To: Thorsten Leemhuis <regressions@leemhuis.info>,
	Jens Axboe <axboe@kernel.dk>,
	Alasdair Kergon <agk@redhat.com>,
	Mike Snitzer <snitzer@kernel.org>,
	Mikulas Patocka <mpatocka@redhat.com>,
	Benjamin Marzinski <bmarzins@redhat.com>
Cc: linux-block@vger.kernel.org,
	dm-devel@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [BUG] blk_update_request: NULL integrity complete_fn on loop via dm-crypt integrity:none
Date: Tue,  8 Dec 2026 04:26:24 +0000
Message-ID: <20261208042624.439-1-junzheyu1@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
References: <785ea6f1-e016-4bb8-95f6-acd7961f0769@leemhuis.info>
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

Hello Thorsten,

This is not a regression introduced during 6.6.y, so a bisect inside
that branch would not find an introducing commit. The same reproducer
also crashes 6.1.193, 5.15.226, and 5.10.275. I agree the 5.x branches
are EOL.

The faulting source is already in the v6.6 tag. block/blk-mq.c calls
req->q->integrity.profile->complete_fn() for a successful REQ_INTEGRITY
read and does not test the profile pointer. drivers/md/dm-crypt.c
sets on_disk_tag_size from integrity:<bytes>:none and
dm_crypt_integrity_io_alloc() calls bio_integrity_alloc() whenever that
field is non-zero. crypt_integrity_ctr(), which requires an underlying
integrity profile, runs only for AEAD or an integrity IV, so "none" on
a loop device never takes it. Loop does not register a profile.

What makes 6.12 and later not crash is mainline, not a 6.6 stable
commit:

6a6c56130aaa ("dm-crypt: support for per-sector NVMe metadata", v6.11)
attaches the integrity payload only when tuple_size is non-zero.
integrity:N:none stores the size in used_tag_size and leaves tuple_size
at 0 unless crypt_integrity_ctr() copies it from an underlying profile.
A loop queue has none, so the read is no longer tagged REQ_INTEGRITY.

e9f5f44ad372 ("block: remove the blk_integrity_profile structure",
v6.11) removes the complete_fn pointer this oops dereferences.

6.6 and 6.1 still have the original NULL dereference. I did not bisect
6.6.y because that call and the integrity:none path are present at v6.6.

Thanks,
Yu Junzhe
