Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816244;
	b=w8Gov26NjL4ZnEmjol2p7ImVxFgL06liHxiIZl7O4KggKyJyS7tv/YUchDEOYoV3WIEU
	 LzRDpjvBf+lRvbTwW/6UdhE/oGt6dxLWJQdkvlsvIesoA1wXe1HyIp4scmJLpQnNzur2x
	 bRnqxxb+bMkNW1m0xFAWRRwgm+S7HN0zUrowWiYxf2Cwg2x6Lwp7FAELU2x/TcgSInpYZ
	 nWRS97W/Tij1XI7+yBftzyyQOkVXiPfv56gWF7qhBULwlwJivsWqE2V3719ma+IeHbE+Y
	 5pPDkAWMe3oV65w6Q+E54FZ2y6LPUTQhJx/oi6BFKSQwhnfyQPcmoGs3EArnivqhxSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816244;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wQAtHedPgRmb3eRf+hYNlxRCU6HyDTEHICjUzSQtEf8=;
	b=V4PIbVxuN5iIlV1/YT1jCfA5t9TB5+YgifX7KEXjjBMETNEuwJ8Y22dvwPVrUR69xh3U
	 Dm6M/yNylY6J+BoAOODr05ZiLI3OlcJ3nzX87G7O2WJIsi+EqhSQrBqPZt+7Ufo4lSCcD
	 94almDR900Kh1XzUFHcd4b8s4xkCwIJVb+GCjAe55XFFS/RDy/ZjQjHMXy0snYcW7+Vin
	 2OfeRwunkNOAp6cNcOQ046xx052zi8+g/xp1ULz4FzEJD2jCoWDlW4ZRQuc0YOViHJQVP
	 QDx47NfgLXl9WcV/j+5O974h3D3omAST0ssfoY2VxySHUQXBRCdpBVulfH9o5fuzu/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b="Ey8Y/4O4";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6CA4606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:10:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6CA4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=Ey8Y/4O4
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3c2b7c03566so62847571fa.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:10:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816242; x=1799421042; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wQAtHedPgRmb3eRf+hYNlxRCU6HyDTEHICjUzSQtEf8=;
        b=Ey8Y/4O4lJKqqFK5SmbGWOsFLDdwtS4O4dTVOh4WaIH7wT3nJWbXo4gYrC/1bK+G+N
         ONyNahph8AnjOmC/i/hOZ+7HZoRkXG4Rlmimv1InLgdwsQS3+n5CIPSVrhDNjFrBFfzd
         ICvkXz0qckr29hefpTSGbdz6VZ3DvXS8lQ7WKbjfstwkKpWfcFr8WdoM+hoSTVax6zYU
         /XhBXcsaVHl4+S+oLnLwttSwQUAnXRaCHP1gsCdZHZ0VMUVi2yTKP46AHnRti8R09Zac
         C7hw8FuIHIUcmiPZ6q3kHTUyQTkeOMlnetzOcFtbca4Syai//dk8/ipd1pCcvshfUcAB
         fKfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816242; x=1799421042;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wQAtHedPgRmb3eRf+hYNlxRCU6HyDTEHICjUzSQtEf8=;
        b=EOGapqfVRettnZGFBwiwbQVeUG44eyXhRLn5gjXDda95nYsJ6L9dzLX4vAagDpv/A8
         PDuPF5DDNCHF8irfuYc2soKQrvcDtVpgSszHRqd8UJvHzdBgQVjH0viWQbfXS6q6BjaC
         AH2AemAIX6EeI06H7d0gImcNm7F/NHs8wPKCtWW534d5l0rzFEqD5djbgdtjyg2S25q/
         hXIFfKridoLw4nQTqa07V0LvJ0LfIwR0JYsujaLgcrVyNmG5q3voPwOtOiu5cKGE0ZZ2
         3isv3smkBAc//fMkyVZwVBINg35nbaO584mU45TKNVUlLr1hyqxXgi4gl0xokIgxZZMJ
         cBMw==
X-Forwarded-Encrypted: i=1; AL+hErHYT0HKhBYJTKBsX5ZhyClTSZVNMbWNadTfJM1jKff3Nt5wMhuPjrzlDslMP1X7sB0dQAqmHbA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy55NSPX1cFxPzOy7fOtq6+JXVAKylTwze74le0nyfaSvia2bt
	hNZDPXNj6SYlZWWRwQS7HbwMvNwJumbkIrrWPQF1RanuUcQWfzKuptd1tLY4OSIo000=
X-Gm-Gg: AZFdTZdMsZd7jfZild/KH99JjRnjKBAKukwXVosruToCk6gJgRj12vqJN83fbo3fX+6
	PrZjcgTK9GJs/bXaJSdkz/iNIS/irxOUa3G7LkcbUHfX/Bl7v2LbIN+SbBhrIXgzl3TOmgwUQBD
	FLmSRDyI1+jHLyo/f41UsStPgYEc/2Fyem9U1Drz2TrA2YBo5Qcg05oAy/2yeSUb74Jk5g6C1oe
	tVPi/klLKohwGZPB4aJsZxmIcK6bX73DKV6cJQnI2YUjlM2NbXaBX/vLHuF47Sx6+WXIw6PkdJ5
	8pMlnOcXOVp/wyQitaArhiEyF8BKEg72flchyYTwJUucxN8GidlETl/AJbjVbrTqpJ0FkorADxv
	3w7dhXNNIOzfBbFVo/Lfkr5pNyEuTzvlqLr5dR1P+05T1HiChG8EHSmkBlCbksOCbKydDYX3obX
	pfnNMpFn24vxOiuuWorTNej9QiLmnCP8m4qczirOLaXQ9fOCN9LQVK2s5R1vC1Kpz2tEOWUzjZq
	GUJY4GQPnA+QL4hMIGMy/CawpeOw0Pvd7A1f482w6S1sMNuZhn5KiYRRsqeslnc7/RUCeGafvxU
	VQC5vopCPDzyw3DOJXDFxEmpPA+H16eqcOHplt3L+ymYCREDyD28ZsP3G8cTjskQlKfCo2vFWQg
	dngTfwg==
X-Received: by 2002:ac2:5696:0:b0:5c3:98d3:242c with SMTP id 2adb3069b0e04-5c5a33d280fmr9909257e87.0.1798816241805;
        Fri, 01 Jan 2027 07:10:41 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:41 -0800 (PST)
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
Subject: [PATCH v4 1/9] ext4: recompute the inode checksum after restoring inline data
Date: Fri,  1 Jan 2027 16:10:24 +0100
Message-ID: <20270101151032.1913906-2-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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
index acdc65ce47960..360c06441c8f1 100644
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

