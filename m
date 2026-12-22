Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928151;
	b=FrhDEOtcOWWWbiE4OvfREpkqxN6CpP+LcxMj3lVTlDM60JGuqWzENuRHP/tvq1JoE6pI
	 74CFQPNeg33ZmD920zTgF0UknzN3grvfu5bphFyldp7NVn569FSmjaNSyQj41is5u5quw
	 281VXsKXOYhqugVgj63P8bO9Mkq9piKUS8p0NdqJpBw09pbFTD/wxLmkr31vdtfyLmq66
	 3ctusngA4cMzhnVDJd6aahqM0Osryfqjxhxa7qVVIaMMvepoFo1bJJMPx2CjSp+kG8CLl
	 L7UJEHENRQdVlM6bI4+D0DAjKYZwBO2RuebsJCynmYNy3RxUsQ2f1BUFuZVoytARwPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gGQr0PbYGX3wmkGvpCJ5+W9TrYYjIHiwYFO6zjz9WwA=;
	b=QhUwX6cGHP+rd5JEQ9ErVd99QXTr9CgT9NLWHHcjmab32i/KyCopxpiqVWtlW5LmH4Sg
	 Q3Nyd+0aRJ7d75aibb9u2f6a2Cbm1z0fMZgcAajbQPjAa/+n4T6h7qQMcc9pBAOHnLBuN
	 M3erQHWm+9Kh2MwboyoUk2VRx+0Ka+V3qy1K0pfBMmKnfRannAe8o5qJPeo2IlfiK1ao9
	 sj3M1CX+ZMnYPh6F2fxNInekN6lY2mvfaXKemwvU7LDTmoaRU3yYTPiQFliZfvcaFpspC
	 7t8WU1Jxm4Wj/JnZ7FHgsXjDVg2maPWuldL/p5ZN71Q/OpglzaxPyYAhK4VglkkXBCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GpHAo6su;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8A3606A337
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:29:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8A3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=GpHAo6su
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so3463875e9.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:29:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928150; x=1798532950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gGQr0PbYGX3wmkGvpCJ5+W9TrYYjIHiwYFO6zjz9WwA=;
        b=GpHAo6suFwqYU8TjbJnXm5Pirjtya9iA4djxA2pL0IQYmE/0iXdRoWf48lpfAxCQXq
         ojB+3rlF3kLNmwQzebesR3RkGeuTNpuINpKeY3bPHJs25I0DaLCk474+gkXga9vSvORF
         IZlM7QajH8RHfekm5iegpV/5ltBfqSpT3itCfOwTWJmvKkPYheTPK7Z4A4CrGNuh1kcN
         X6bm9fdQ4/sqLbZBsS7T8LZmHEHgGyscv00bPf3ynPNy2yuAAzr5MX3a/haD4TQxm3j9
         SmrGLo09RVxj3LshIZGA104ZfGDRbKOh5VLFkM9TYqtjR+nzixYrG2ioT+RN5yqBENxz
         Famg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928150; x=1798532950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gGQr0PbYGX3wmkGvpCJ5+W9TrYYjIHiwYFO6zjz9WwA=;
        b=axXAV/HMXP7F2IFqm4lVG4dq6IwjhVkJ/bEu7NeYa+qnPGbb5lXIKPkpKcMvlpK3vZ
         Il5kAMtwo5T6m92L9w9LV++N5xuWvaVLiY2m/Af0FSmre5qjRXlj9RfUlFp3hjVSEvQN
         yqxMs+RBKfISaLdEiNKBaxMg8iMaP7A8WJM0spDspMMfid0geBAwI1fJV+uvDvC8uQTi
         5+g5buPWdU6ak8kntk9hGYFtTN3Qb0X3THKG68BVAumGmMud2+d5I9GkCmRU3j3skNtu
         ZXlfvhal5VGdUkNRZ6oDZjT8NxYx9zn3EgtY5IGLbF5PoWJYseWYFvGUbCler+MNvHxn
         M+mg==
X-Forwarded-Encrypted: i=1; AL+hErFmLckbfyHxZOamxrXqJa0O5KKx/13TOuoWNcuu23LMRv86zDYLL39/v8c4/EUfrB27FI/+TGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJfIq1HhHyWcOJZnCi9u94eq6ZCGAoJQeQVDuW9VqdpNJVBHK2
	1lvRbrER4eSW+WwIZSIcyB+Q026IqGkbOYSpj4TVXP5+QGprjeu/8mn7YqbZZeynv2Y=
X-Gm-Gg: AZFdTZc1YcFyYP42UUrD3+KcISZY/IovfR0w/W+0z1aDrriJN0IhznoMuE8nRyPlQpo
	v6qfZ1urRvbgSkXtlUcLuebGIiW8GXSNUkJUXizq41dwOZZYrs8bBoHVjgSULIdt0py1J9H1S0U
	rJM96Zq4nehNAetU8Qu6L6i2pcAPmC3oluDOs/Zws85KKIUC3sQLArUGEwHXbGoNiDvj1G+7xwm
	WWZlVkJf++/GVbUJAOGwVs3HeCoUP9JBjlAux+eaDxM5Ea2v0Xs/eD0M4e+Mk+h/ylxAz6mw++l
	IATiLbIbkQUKLLz089CJBp81edTlxqp/RlA95ZGxtAa6Aagtkey7ByoLK9oXqWBTrwHSYt1kgrP
	pie682S3w6/Q8v3Mb3j4sYXF5HmR3EjVo14z7z4DrOPzXSfku9xqT5CwoPWKAPjxu3VBxBmtCjJ
	mYVwwtDNdh0bpcc58vAfX7uMVBD7yY5jlzKMufdDF89X3hadZcXSjfZozPDXlCYZdjpsv5/B8G/
	lykKdOZ5p7a974uW07Ye0rMI0po5QNo0hztKoJWg8Tn2fGnWBxezXdfJ6zNb+w+HvOKNO3pUU70
	CqrWvpNNakiy3bs/pHF0kuxwvVFyXXdsEbzIV7XnJoOZb44Wf3bGxwTkpJnYwjiadFhe1w==
X-Received: by 2002:a05:600d:830c:20b0:4bc:366c:3a34 with SMTP id 5b1f17b1804b1-4bdcf8a1aa7mr13714385e9.14.1797928149244;
        Tue, 22 Dec 2026 00:29:09 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:08 -0800 (PST)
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
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/8] ext4: recompute the inode checksum after restoring inline data
Date: Tue, 22 Dec 2026 09:28:50 +0100
Message-ID: <20261222082857.734341-2-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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

