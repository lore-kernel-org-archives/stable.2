Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717861;
	b=AaualR8v8mQt6SsxJAE7/BcJiFOTLDL0spVh5J07GsMiw6c1dYhxRig/MvVW6EaWPOuQ
	 X+k+CqZ+Yf++En0TAIU1vROiQn2/HmawfZuEGhxk2wRW0dMe7/iEuwFxuXokHoS7a3ziE
	 IwPnVBtRLgwxnGYxSNRDYtEUGlZkOl4y7n6Rwl0L+wOHa2wRs8nypsIZsyc1ba1RvpidN
	 gVgCTIWV3c3wktKzWc7b0DPXFJ4r1gC4/Skug8UsC5lg3SRh/GQsT3iCO90yAz4ecpGuZ
	 0p1QNrTpsNSe6wo5Qby6h5GW+BtxbBkKA8/XodfvuxPSzKRg0zYYdHM4Do2F8O17oOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2e2NypI429tkJD7PmWm1CZJuS7rW4OySV3bIOw2a5ks=;
	b=FoTnNOB00nvkeviXg0dIGjxUqLMm3MDhG4MvDef9BhNaG5POlrjBbLvhifI45Ne1IpVg
	 I2J0xzTD0/KxcUPNDXMRp+yMLpwt8UR87aOOp5rmUGYC+UYYWqUEoc+3IHMaKg/G90C+G
	 zZcb6dalLdiHUuqUcklvdNTM/SpCGgYIebJ/Ejq3Rre8DNehTpni2x5EB00FaftRRenwG
	 trCsCD/W+61Fn5+UCzEWAw7Edz6TMvEb+wuV2as8q49vzsD5uJCs+MtxE+V28B1T72u1J
	 ALv4Nvwo5klFe2ikxmV/10ReQHQQw4o2hGuIqzlRYvYYFELNX6cBlTFX8xV2EkSS9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ekSOmB+G;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B47B606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B47B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=ekSOmB+G
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so17204065e9.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 14:04:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797717859; x=1798322659; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2e2NypI429tkJD7PmWm1CZJuS7rW4OySV3bIOw2a5ks=;
        b=ekSOmB+GRl/X7ssMOFUN+QmsrOKtVnI87GDjJMTk170nEg1JF9VzXOqGhLF5sIKR1L
         pCl0tzM5iTALaFnE3SmQSyPnTP/2F1MBJ+sOP4laoe0VUZ+ziKqR9OrpKIsiBC7/7PVN
         NjwJYAGgo2m9QNM5c4REpmRYL5STQwpopw/tamZ2a6BlGKFvIt7FEosp4ZciClOXmdsa
         gSYgnvnI34DKzz09Z6zoJJtjkLpxWmzdKT6joHznOcvG01XirBV+3rOxnM7nay4F2hPK
         I2tN8ZbS1nIXfgW8tXsQmrerCMoBkfGqEuhJtl5XkamrdmmnKrE/CdnD7ccd7yYaJrS5
         SpuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717859; x=1798322659;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2e2NypI429tkJD7PmWm1CZJuS7rW4OySV3bIOw2a5ks=;
        b=SETUYLirK7rGjWJOSFZQdmBg7YLwkcvHh0I2Uy5uz5eaBoTvO0i6v9Ho//lxrW2Urq
         y8uTiEM6mw5Obw49zUNXGQZYLsBhKbEq0WQTRTGgTgrxRrz+jtkueFMn7Mo2cSM3WoGm
         ocwsZ52Hx+W2H/JGfUZ+Gd7qB2pNHMp1w5KQSl9bTTqdluFjcN+IiMbLs7DnefGeECgP
         4L7bB6L9bNQDHevtmiqA9y3gjc6HIlcoqR9w6tE3Gj9HBcqTGwX61lmaeRS+iTSIVSBy
         Yu4ijenVGdX9O4R9EbW5J49t9g2nS3Qbt+6KyGaZ7rW1EUJRRLsVAYgwvXUkD3wXPo4o
         2jSg==
X-Forwarded-Encrypted: i=1; AL+hErF2dgxy5dyKytdLPHZAjm69cA9dsESrzEHfA43xbbxiFvCXX5oFf2yFQI51VKsU+itLrbfvCqs=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3pxZ7S60Xt+5QxfqWQDm7Ru69SKIoGVqG2X1PJtChvE0faBOs
	XA3D6GLPLZrnboxVdwapwJUxjN87LigPY7/N4LXbnfYXSPAw0dobJ3UQFVFVGtl4o0M=
X-Gm-Gg: AZFdTZf+KpnIF3gQU7p5jhpWjNIi2DaS+1sj66YkkfBnKbWlq6r4BkmMyXvEVgNnQj3
	t++vXijtK1R+lSc1Gp8eF7FrfZhpdh7K1EUnd8tc3ZElhxAtFU9v7IUTYzYqdPpFCoJ8CybSNP5
	ZzJBaSQasfTqAPagL7hb8DsV6xukz2X3c9mkVomhw8SlY/bC1j1J3z5ljgaBwdmn1owkjrtf5ow
	8hgPnAzzKbgCmGILgYPOkUTCtYMTkZonnkhuSEYNq4FO5d2vmA8NT+NF7EtXg1awuoSly0uVlqp
	euLkw3mOejBOtnf0rnDoJlE0ReYPur3YFtXP0yqIn2qdSZYlYlu/GHKZjQu+S1wIIkM74E1f0cZ
	MBwT9JNw5aFqKDgUmQr03XG98nxfX65GD95XlTnAJuAYH3zhxfpJSZw1hHBhniqq9mo378QPMJI
	8p5dAjJ+Jnl01SVRRfEWTk30Zai4DJjDLG5/CzQJwqqwi6ttY+59Ax0hGBfRn+cA+08SxClZVK8
	6Qgb1QQVn4gRgY0l4l/Go/4pS+iEa9mfa+0EOvYeQ/jYNxdAb6bLx3RHka0jO2AVZkDFEfpnwBD
	g6TpN1mxOpQKKLbJIQ5n3MNkSaujqXewXPujtE86v1vf
X-Received: by 2002:a05:600c:a09:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bdb258ba00mr46053665e9.16.1797717859526;
        Sat, 19 Dec 2026 14:04:19 -0800 (PST)
Received: from fedora ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm93790855e9.13.2026.12.19.14.04.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:04:19 -0800 (PST)
Date: Sat, 19 Dec 2026 23:04:15 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	linux-ext4@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 5/8] ext4: convert regular file inline data through
 the page cache
Message-ID: <20261219215414-ayb9Bl8tLbWe6ObR-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
 <20261214130526.1892040-6-petr.vanek@e2b.dev>
 <bdzj7l7jboug5vu2ggm2xlyeiezdrcnhay52u7pi5uxbdltuzy@vo6d7jij2x33>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <bdzj7l7jboug5vu2ggm2xlyeiezdrcnhay52u7pi5uxbdltuzy@vo6d7jij2x33>

On Thu, Dec 17, 2026 at 04:11:15PM +0100, Jan Kara wrote:
> On Mon 14-12-26 14:05:23, Petr Vaněk wrote:
> > +	ret = ext4_block_write_begin(handle, folio, from, to, ext4_get_block);
> 
> You cannot really do this. Sashiko outlined details of the race but
> generally the problem is that this can race with direct IO read which would
> expose uninitialized block contents. And also there's no good reason *not*
> to allocate unwritten extent - it will get converted to written on
> writeback completion.

ok, thanks, I'll drop this part in v3. I missed the direct IO race.

> Otherwise the patch looks mostly ok to me (a lot of Sashiko comments on
> this patch look bogus because a file i_size == 0 should have
> !ext4_has_inline_data(inode) and thus we bail early).

A new file has no inline data until its first write, but truncating an
inline file to 0 keeps it, so those cases are reachable. With v2,
fallocate(FALLOC_FL_KEEP_SIZE) on such a file exposes stale data:

  mkfs.ext4 -O inline_data /dev/vda 64M
  mount /dev/vda /mnt
  xfs_io -f -c "pwrite -q -S 0x53 0 56m" -c fsync /mnt/old
  rm /mnt/old; sync
  xfs_io -f -c "pwrite -S 0x61 0 42" -c "truncate 0" /mnt/f
  xfs_io -c "falloc -k 0 4096" -c fsync /mnt/f
  xfs_io -c "truncate 4096" /mnt/f
  echo 3 > /proc/sys/vm/drop_caches
  xfs_io -c "pread -v 0 16" /mnt/f    # 'S' bytes instead of zeros

I'll address it in v3.

Thanks,
Petr
