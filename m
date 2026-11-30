Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047162;
	b=EhUH4oLF8e21ZjGaTW2rYbOJt9ACzQLzA4kKh7zIo8G71p2kZtcWd/Xdlv3QCmOVACzn
	 rOei+wIvM92kzBKpZ1Tt0grRlv3S1nGG7CWu8zukjWVI/VoGvuSt/wGjBdpHml3nV+2Ht
	 wmo4ZB9lFlegqco5aTtui9IYu7wQNsA9bvyCcUinrjVGsAt0FyzJKUu7VhjpnkIKj1J+O
	 puEgAjGwF4dX9+fLIVSHgayUD+LBQ5ISeELt4PfKOlQg/hkABHEzojBYwkbKhFYRwHA2o
	 gMIx2IrwsvswGyMxYhZsCFlEOscnzKoSDl2J3+n8JrNneHdPyk33BzNlelgaUaheb6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047162;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Rspamd-Queue-Id:X-Spam-Level:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:X-Spam-Score;
	bh=WEl1eOy3W1hFWqYzVmLpC4DjYgMn5UCP2HebwZB184Q=;
	b=cu9kpQkbPxufHKPM5vnSXCW29YMlaIfOsmGvRgHDWg6x9Z8KeVV9PBlzZRVb9Yk+dDbC
	 U9yQvUeaEIU+S5dq0o9geNVj76CDtt2UQf6BpUR8hhs71bAgB+t6/1rhx94CQH1K6lz/X
	 olVIX7ZNXvwH9KteMMDlAdNbt3HL+QmZhFLvFt+E2zFtziw1sPTV0U5kaEWyJJhv4z1qI
	 a+BcBptE1Sc2MhHe/PpZDioiTG0AYoC4au7UPXrbFui4k/XgN+EXKQS0z4QEDySOISTW1
	 gY2rH01rhZ2NlBOjuhE5lrWwLt1H5ZlPRt9aO08unOtlWtm99Bsn2wJf06yBpEBtGGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uy+uvZiG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oD7EeC3Q;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ClCqJdUO;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ps9J7T+J;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6E07606A6A9;
	Mon, 30 Nov 2026 13:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6E07606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=uy+uvZiG;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=oD7EeC3Q;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ClCqJdUO;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ps9J7T+J
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id BE6581F444;
	Mon, 30 Nov 2026 13:59:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796047160; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WEl1eOy3W1hFWqYzVmLpC4DjYgMn5UCP2HebwZB184Q=;
	b=uy+uvZiGKajjoN6ITlv09Q5NYgOR3mWj9fKmh4TZYWCh2IPipjozXqPx2vQnn1av97kfh4
	zxGGaIjOBe5zy+/dVey3OHCZHpWgR+fAspc79TGHAUsfmQTpvN/OX8xtJHt2ukV2ERMJM/
	0889ToHWM6Z4P+/gO07dPlKGCm3cIsI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796047160;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WEl1eOy3W1hFWqYzVmLpC4DjYgMn5UCP2HebwZB184Q=;
	b=oD7EeC3QSUHglz741oq7FC+guIid71X2jWA7iRYf1LSNItl7U+cRNdkbxV0FEakHNdFHpx
	e3NxK5oZ5zkTmgBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=ClCqJdUO;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=ps9J7T+J
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1796047159; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WEl1eOy3W1hFWqYzVmLpC4DjYgMn5UCP2HebwZB184Q=;
	b=ClCqJdUOp5g+EAPoFfjF8lDR1kz/PQrhW3ESg7OEl14qAnPwxFJdYR4VuUj8RC3cfpM+w5
	FYphSxRcAzSr3Df4koLqnW2kSV2nJq+wmE94/dJ9rbD81r0UAS+zA3X2u23uW9+0GsZHXj
	tu7beLJRsy589Hp6VE0bSU44iyA/5+8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1796047159;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=WEl1eOy3W1hFWqYzVmLpC4DjYgMn5UCP2HebwZB184Q=;
	b=ps9J7T+J5FO7GzGw4UVOp461iwNnLRFg4yZYoxRC+D5ITTS02zpjEwUil7zfYG8MHuGfis
	2R36n9yjClfFKyAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 88C5713408;
	Mon, 30 Nov 2026 13:59:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id QhleGTeBDWuacgAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 30 Nov 2026 13:59:19 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 229DE51393; Mon, 30 Nov 2026 14:59:15 +0100 (CET)
Date: Mon, 30 Nov 2026 14:59:15 +0100
From: Jan Kara <jack@suse.cz>
To: Xiang Mei <xmei5@asu.edu>
Cc: Jan Kara <jack@suse.cz>, linux-kernel@vger.kernel.org, 
	co+1911453fabc95dcf@bugs.sh, stable@vger.kernel.org
Subject: Re: [PATCH] udf: clear s_partitions when freeing the partition maps
Message-ID: <okppdncjnhkdbi5ot3k2zyc3wp4stsfihdg4chmeati5ps6vlw@jz42qcowipwa>
References: <20261130002530.444258-1-xmei5@asu.edu>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130002530.444258-1-xmei5@asu.edu>
X-Rspamd-Queue-Id: BE6581F444
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-11.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_COUNT_THREE(0.00)[3];
	MIME_TRACE(0.00)[0:+];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_FIVE(0.00)[5];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.cz:dkim];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TAGGED_RCPT(0.00)[1911453fabc95dcf];
	MISSING_XM_UA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DKIM_TRACE(0.00)[suse.cz:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.com:email]
X-Spam-Score: -11.51

On Sun 29-11-26 17:25:30, Xiang Mei wrote:
> udf_sb_free_partitions() frees and NULLs sbi->s_partmaps but leaves
> sbi->s_partitions at its old count. udf_fill_super() retries
> udf_load_vrs() at several block sizes without resetting the partition
> state, so a crafted image can allocate the maps in one pass and fail,
> then in a later pass make udf_load_sequence() free them before parsing
> a reserve sequence that carries no Logical Volume Descriptor. The mount
> then continues with s_partmaps == NULL and a non-zero s_partitions, the
> "No partition found (2)" check passes, and the next statement
> dereferences the NULL array (udf_load_partdesc() walks the same pair):
> 
>   Oops: general protection fault, probably for non-canonical address ...
>   KASAN: null-ptr-deref in range [0x0000000000000050-0x0000000000000057]
>   RIP: 0010:udf_fill_super (fs/udf/super.c:2383)
>   Call Trace:
>    get_tree_bdev_flags (fs/super.c:1821)
>    vfs_get_tree (fs/super.c:1881)
>    fc_mount (fs/namespace.c:1282)
>    path_mount (fs/namespace.c:3910 fs/namespace.c:3986 fs/namespace.c:4337)
>    __x64_sys_mount (fs/namespace.c:4350 fs/namespace.c:4563 ...)
>    do_syscall_64 (arch/x86/entry/syscall_64.c:61 ...)
>    entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
>   Kernel panic - not syncing: Fatal exception
> 
> Reset s_partitions together with s_partmaps so the array and its count
> are always released as a pair.
> 
> Cc: stable@vger.kernel.org
> Fixes: bff943af6fe3 ("udf: Fix memory leak when mounting")
> Reported-by: co+1911453fabc95dcf@bugs.sh
> Signed-off-by: Xiang Mei <xmei5@asu.edu>

Thanks. Added to my tree.

								Honza

> ---
>  fs/udf/super.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/fs/udf/super.c b/fs/udf/super.c
> index a81a8509524a..670b665880d6 100644
> --- a/fs/udf/super.c
> +++ b/fs/udf/super.c
> @@ -380,6 +380,7 @@ static void udf_sb_free_partitions(struct super_block *sb)
>  		udf_free_partition(&sbi->s_partmaps[i]);
>  	kfree(sbi->s_partmaps);
>  	sbi->s_partmaps = NULL;
> +	sbi->s_partitions = 0;
>  }
>  
>  static int udf_show_options(struct seq_file *seq, struct dentry *root)
> -- 
> 2.43.0
> 
-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
