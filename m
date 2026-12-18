Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582768;
	b=ZPf5yjaNFzKQOIzd5KiXEBT7aySWMdUTiMUp6kAL5WVEGbFxuO/hBnTlFRLJcbtDehUi
	 6hg4TWl/lUX6RRprSBKZVYwWlL4lNk8vvQdurzjHLcfbk/R4BlHJMF/91W9sCRRln2oVN
	 dKCHREKi3jC7XtVHkJMotMWw2R0Gxf4plHzEtvOeThscU02meR816OXji6WJAkvETnoE9
	 EvNOl5vKH/wmosHP4mo/piDT3aaZnzxB8XpNhpGGMUqC33KhZ37Z5fYkp8iURCRHMkOI7
	 u1YJgTfQa7G1UKwssvQfFOtPVvvJ0y9YNSkSU8g4vZQmxhI3gWUyl2OSPxdHqEsDp4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
	b=DjjoVwJZ/i6PGyQeoALcfMQ7F86BeI/uCZNZJaqyv7o3iIsdtJErx+/HZJciv8/eIurS
	 /XqgKIEp9q1DXnrraEKBKeAl9muQXP88H1YYCRmt/I2dGH6sKH4GMUm4gE47zaYeQ6asH
	 h7YhlKtds2WO2Kyh7qcSb6cbR0wvK6oToPFyasI+0FVLuradc3KeTRyDoolrEuecjEJJs
	 mgCQBFZW+bVs4XFRrS4y1PVLPN8otghVvGgO5O5C6L//uzffV8OwkeYM5kz4i2SsIx0sf
	 OblVFM8fSY+zO644af/IocP0+VaqBdeqz4bexI7rKdyPfJrqWw0wWOmdb/ePxtlHQcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZPqFkE0;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCC4606A333
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:32:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BCC4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HZPqFkE0
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so804665b3a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:32:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582766; x=1798187566; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
        b=HZPqFkE0+Qpq4hquviytyil5UFxwh+qVdFaqpUWH3NisGyAeSDVoKpLrp+NB7u1rZ1
         oxKrRy79OWULydCv7gnC7uraDuT/86OSy03DBH8L8QbL3xjs91enOZ9LbRNepM9mE9aV
         2bBQ+mJtbEARKxCxIdIKEN058lt0r5U2IF2nzgjycCpMuMPruKxlmB3RbCw7bcaHxxnB
         CIKxhBZd2MwXjsXnD82KYPXWEy80nA9QGWiShkhCCWCoI5tyW1qpbNosjO0Ui+QhMFrJ
         tdL/vgowK+ZlsSlW0a19D1dykCMFqbI7sbb8OXuXGRJ9d6oQUj5S+56f+L485a0e4hKW
         SBYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582766; x=1798187566;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QQxTUBFx5BVOy7ebScshQZnmR4ChIuDUKvJHogtNIO0=;
        b=ea9BAqBWcDk46jYK+U9MrULDFRMSwYz8bOxBk+pbv8q+q3vGqAYPJw0tYrrbxtP6lc
         gT4dD9/M3N+btUqmx5ZK9XQJvG9VAOPp6XST3moWFbmgYve6ZoUdwJi07rc7fcr/VLV3
         FB0qWbOaFmdVML2p5wdRyLdGi/GraBW+uZKjJEBTg3ettt3rJkjDtx8/1LGgYAi+iEEy
         oGbIR39AffY0vQNgeZWwjhTs9AzFo9zPDpuWDcL0bB5GYk+/6rGzJIyyELEqXw8IDKMh
         jBegLZx/OzpCaicQ7PDmoGH0xvLlvHXlhFT3y2VFEberl6iNjXE7XyiuI5zu4raW12yD
         cx6Q==
X-Forwarded-Encrypted: i=1; AL+hErHrmKP2f5KMNtPcM1udjxVGuomGStYE3nJUYWr+GV8qQlvka9oiHUQSNWe2vbIiTHCzxjxFpmA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPA5LL/5fz8/QvJDxg6FzSdSMdb5l6DhQeQ14mMPxHNpLHmQ9O
	zMioDrFg8SaZbgiqRVtXpnsjnc1zwiCaoLxUJp8NZ/W09IDqTxt1AZmP6EOsKL28JA0=
X-Gm-Gg: AZFdTZezweZvVhGI/6E6//IDWtRYq3RS9U7E+vTL5J39ArsP0HmPXDHZLuEM7lNsafb
	SN7nwjMa0QGLi8mZjZMBXFniXjJAxh+sdXJSabe70u8MPhUuO7ME+X1pWCf2Yc6GQ9PP0KhQQwX
	9gClYGEMUgOiQghsHJYukF1edwd8o/ZCaoavfB0a+1p1ZqsJuPMOilb6MuI/jphfiMgQyZroa4C
	FgQqsDsrkOkTkuUuCDZPLXzMZbsFNf+2j3foTdqpFRgprxOL/adBNh0Pvd6UC8wdSqdzyrQrt4H
	aLrix02fPGynH1tlAO+lVkEYZm9Q9ad+FqP1auCfbYxSlHpS5SCZk+q7EKwEE65iPhQODx66m27
	6IbOdHIuXURn2SGxravUOIbRdGFX/ty5YwxhBsSBgG6Kjv5lJyx0EsKTqhsFwNWCGp40UrHxY7E
	Gk9vq0iE7MtTVSn+o101InN/BrbQ8sf8t35FMaqbNWjpKeGojGg63tNkOgwlOiGeKu1iGcU0jx4
	lmCbspMzC7TMF2v4LC31rPeWuWYBW5GCjabBeaDWq+8d4tjOM+hOpJFAMdhrMTFp1o9Hfm3JsrB
	oXrgpVmAhik/RaLSiCh3QA1Rms3JVJqGoicNHxGSE6+mN3Go2EDx5VYV2UWaJ4/P
X-Received: by 2002:a05:6a00:4f8e:b0:8e0:feb:2030 with SMTP id d2e1a72fcca58-8f2113266damr3790045b3a.60.1797582766261;
        Fri, 18 Dec 2026 00:32:46 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:45 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] gfs2: discard mismatched I_NEW inode in gfs2_inode_lookup
Date: Fri, 18 Dec 2026 16:32:32 +0800
Message-ID: <20261218083232.251194-3-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083232.251194-1-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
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

When gfs2_inode_lookup() instantiates a new inode with type DT_UNKNOWN,
it reads the on-disk dinode via gfs2_instantiate(), unlocks the inode,
and only then checks whether no_formal_ino matches:

		unlock_new_inode(inode);
	}

	if (no_formal_ino && ip->i_no_formal_ino &&
	    no_formal_ino != ip->i_no_formal_ino) {
		iput(inode);
		return ERR_PTR(-ESTALE);
	}

When a stale lookup (such as an NFS file handle lookup with a cold
glock LVB) hits a block whose on-disk dinode has a different
no_formal_ino and di_nlink != 0, unlocking before checking leaves that
unwanted inode hashed on the LRU after iput().

If this occurs while gfs2_create_inode() is creating a new inode at
that block before insert_inode_locked4(), the cached stale inode causes
-EBUSY retries.

Check no_formal_ino inside the DT_UNKNOWN instantiation path before
unlock_new_inode().  On mismatch, clear the glock object and unwind
through fail (iget_failed()) so the mismatched I_NEW inode is unhashed
before waking any concurrent waiters, while retaining the existing
post-unlock check for already-cached inodes.

Fixes: b8e12e3599ad ("gfs2: gfs2_inode_lookup cleanup")
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index b8a06007e62e..bfa30b1fa06a 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -215,6 +215,12 @@ struct inode *gfs2_inode_lookup(struct super_block *sb, unsigned int type,
 				glock_clear_object(gl, ip);
 				goto fail;
 			}
+			if (no_formal_ino && ip->i_no_formal_ino &&
+			    no_formal_ino != ip->i_no_formal_ino) {
+				error = -ESTALE;
+				glock_clear_object(gl, ip);
+				goto fail;
+			}
 		} else {
 			ip->i_no_formal_ino = no_formal_ino;
 			inode->i_mode = DT2IF(type);
-- 
2.43.0

