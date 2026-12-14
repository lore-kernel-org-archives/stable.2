Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253536;
	b=OlG0M4dXCOVytN4y72afS8+merd+PqbzA2wiXjjxQRM9Jyhg8Exgu8ot6WgXlcu/k7vB
	 zu3QSC38+T7JPyRH80BGbxJHbuXOkiVn8oTnwUGg5/Om/wryz+Ti2yF6MBb5O3na/dFHf
	 ddS4o43Hbjppavb5BlwHM4XqcQnw5E1500tYne89GZf9wg09iN46q30/i89Z9t4pRpRPw
	 LciwFnW0GHGqVvyFSBH4O7D08TwAiM3jsihaNt1IvyouIm9gCtNx53K08jjYieLdUvEZh
	 1aObgrjQcxVi1JJlwIb00fMquRD0B8ZgzAl7+mj/WPvV+z2Mc9aFDtc+UTJgirWznGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253536;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lk4IZQ/BVPzuRTFws7SYh6VzedTc+AmREgaMhF3qxKY=;
	b=g/acjwQX43Q0VDArd+BZl73BKVuowiH+/YMBr7dNVryN846uNdMaGND5kP+beP8t9Q7v
	 opA30sIERNpahN5tNgKDZwjbA341BRNZWBp3tQbCtxWplbkQQCUc2wIJPut4uv+BPy+4E
	 oFzGOLgFK4jH6XnsSDjycWK1sMIc9yEh+peRhE7fEMIfjQkga13PBPEClta9/OQcI3ZXE
	 Oz7A5VJT+Z1OIxMytUOVnYzxZknSdzCsIydyEUoonCGshzHvSx5HyiL3+JQgAlNBPX6kr
	 HYZ/NSUeZK++JzX+8EM6YjJ0hdy/yG2iKMqkB+IhRUAb27PjCZ+67QwdCJQrHgX95Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=QZJe0BU0;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEF0E606A32C
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEF0E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=QZJe0BU0
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so12450995e9.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:05:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253534; x=1797858334; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lk4IZQ/BVPzuRTFws7SYh6VzedTc+AmREgaMhF3qxKY=;
        b=QZJe0BU0dNiK1JaegGDZYrSYLWMTbyy+TktdEDS05YJ7TY6AEI5qIx14y2mooGAjyB
         i9b/ioW59OPGRsY4aOgMM3ohFVJFHoJRZOBR4+F5j9Oe2YH9pavB5LpMuIah0tmK5cLM
         sMjcDVTAi77eGvwRK2yXXkt4rJ/EoWxsWrpT1PkNEvXVPI4YLkuZufQkILdnCcrk9eeT
         4G2/TAu6lEd+tfFab/eGit3rAJ7lvd41XC3uWD1f4JJe2ZwAC4QhYsJl6NJH1rvvjMov
         EsmV6KiwpkSyuB4a+uLBk7Gb5kT3yHr/jI+oYkGPfaHSOj90XpRN39zPm178JHa4mUdj
         MiwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253534; x=1797858334;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lk4IZQ/BVPzuRTFws7SYh6VzedTc+AmREgaMhF3qxKY=;
        b=V5TC3QcZ52Jb8yj0cJX+pi1P+DkqP0b4slNhNr2kfWlrEzgpf6OxFyNH+j33HuZwsK
         fdxif0BNSYntkqP7uBR5o66Xtip1kRaezZe+xg9206BaVPQijXo60sHdEqyLJO9n8fYx
         8+3FiN/HTMi4dwZ+MyhbQufWrhM5dzqfrReCDZKXNnQWJBBX39H45lh6YjBevorCMVku
         PvzjH757TwB8q/NFDo5NvIwJwxMd/TarBd6HHCyfKh6ke2+K0+m8XtHZBziiZPZaIHuy
         4TwrPPp3hMSr3/IRdxKA6s7NSxPrvW5H2HhvYIU2RnuyXGDEgAsnkCK/rHtMa/qtn0Vb
         YYUg==
X-Forwarded-Encrypted: i=1; AL+hErFVuJH5giFKS2+EUMDUctVhdzvLQGyNF3T0zZvxajrQedoj3xHJKwoILreONSRJANY5FG0zB8A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8YIIXAuUR/e52HxLXvDKUsD1ighk0W5aFRWkfj0tSDJ0gQXk6k
	esAjCygKWfnik1zK3n7pEosT29b+3ePaM+Cm4j717mfKmOl9vWXWmwyZNIeZ/d62RQg=
X-Gm-Gg: AZFdTZcd4hUOKRC4pDhNHeClhKfDwE8MbTJEB4avxm0AfHvzMLu/xOU06FRgFOJJP8A
	Y8078tVAzFQfrnkX9xTEySK9IC/r3Q12RNrrC0Agm/iQDu6BVyo6Uqvf6KLQl67S+isS/VPmvEN
	LMsPZxt+nc9T4QDiKMG6M7QQhP5/gzLUDixeQwuHtnb2d/qk0SIuyfBCGgfZKehUU2iTBcZfKIz
	lj3DD1P4+fRCIo2PnC7+3DJmwTeY04yUbhd6xYgCL6/Xvrou4/Tj59WK2gdiPBHpjhltwOVuAI0
	x1Urg06qpGremv3L0BFG/IB3i9EXiq/NseMaczwrKy6RUIb2sxLfyK+lPp/HNsb4C0dW0JkvdYr
	cJnlsWxVZzbI2ZfoQbNSs7FgyzKZ3p8bjLMJYhg9bky7RUmKjbkc9K3lB2AkuA2dlzFEA7gqs0g
	Etyp3Soemd2c7g4XTIJsV4aQEX/IBhFdxHMdrDHp76DRXDVgqP4EdU3caWWhe2/3+iZAudgvhKQ
	HQI9BnHbtQf7aeJ17vQO8NVF/E3QN0v0EPrOjJ89tG91MM+s8Y6FU9SDuWNdsTlvmbIntmpW48B
	YX/ZQPExa2aOKDZzoW7RsUM0aq5K49Zsc6HX0amukGeAjQI=
X-Received: by 2002:a05:600c:64c7:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bd828c258fmr53569705e9.22.1797253533979;
        Mon, 14 Dec 2026 05:05:33 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:33 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/8] ext4: recompute the inode checksum after restoring inline data
Date: Mon, 14 Dec 2026 14:05:19 +0100
Message-ID: <20261214130526.1892040-2-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_restore_inline_data() recreates the system.data xattr with
ext4_create_inline_data(), which marks the inode dirty and so sets its
checksum, and only then copies the saved bytes into the raw inode with
ext4_write_inline_data().  Unless something dirties the inode again
before it is written out, the inode reaches the disk with a checksum
that does not match its contents.

Failed inline data conversions take this path, for example an mmap write
to a small inline file on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill                # ENOSPC, fs is full
  xfs_io -c "mmap -rw 0 42" -c "mwrite 0 1" /mnt/small # SIGBUS
  umount /mnt; mount /dev/vdb /mnt
  cat /mnt/small                                       # EBADMSG

The read after the remount fails with:

  [    1.203967] EXT4-fs error (device vdb): ext4_lookup:1635: inode #4097: comm cat: iget: checksum invalid

Mark the inode dirty again after ext4_write_inline_data(), so the
checksum written to disk covers the restored data.

The Fixes tag is based on code analysis: ext4_restore_inline_data() has
called ext4_create_inline_data() before ext4_write_inline_data() since
that commit.  The failure reproduces on v5.19 and later; older kernels
were not tested.

Fixes: 3c47d54170b6 ("ext4: let add_dir_entry handle inline data properly")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
Unchanged from the standalone posting:
https://lore.kernel.org/linux-ext4/20261125143841.928615-1-petr.vanek@e2b.dev/

 fs/ext4/inline.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..360c06441c8f 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -1111,6 +1111,8 @@ static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
 	}
 	ext4_write_inline_data(inode, iloc, buf, 0, inline_size);
 	ext4_set_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA);
+	/* Update the inode checksum to cover the restored data. */
+	ext4_mark_inode_dirty(handle, inode);
 }
 
 struct buffer_head *ext4_inline_getblk(struct super_block *sb,
-- 
2.56.1

