Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519980;
	b=kXFyruSzhgUe5haY9RTwqIMI4QyMQGWC7cgOD4UgOrBNFTJYQGTDoB205WgyBxj7Fbm5
	 TbhZkxn0mM7cmrbhuUQdit++U4KQyE6hq9lGBku9IAz2YzUMzX84z+gLfs8XfabyYM8MY
	 hauM9L5gRRNR8MNsNF+3f0IKsgOkCU9JV6eqHJn8prpLQizFsSrlBacYCNcLLi64pDnOV
	 kDUwN3QI97Exq5DmlFXNN0IyMG/pTXWs1ogyzLlxHjF2w051d0s8y2A5ERWW0eLch7q27
	 3icsiVueYCEzsJrGx6V8m6Lt6mywDrAY9mfa7cQe5t0Ya/Jbpwq1SwI/ly3ua492uiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
	b=i8Vg66goM3VrcSAQlWzJIK8ZBjphuyRB7V9ivny03+NSBlCicWEOBN6DUFTIEeuIACm3
	 BpWblIAsBzDIIxWdTd4+i8dhb5jCi+6jsIpH/zp8+mviaewdYppqOfxU+VEPRHzbjUaed
	 v3+NDM2GmHnTKBxFPVu7epzxnMeZDA6BvmYolQJVnvlkOPSB143ccQhPpGdNNBpWTVjvt
	 TrQ59V6e0fNBA4eL+MScw3K+7K7bGElnZuDsnp01r2/gBgh3nQVHVpw8QVIMAEz1BSGuT
	 a3EVnlTepHCpOsbQPacoy3k4YFCXTFVW6rRrUXX191ak4iYE42UHmhm3w8vp65bfUPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQc2qaN+;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3012606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3012606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hQc2qaN+
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e9fb9ca464so2607227b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519979; x=1799124779; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
        b=hQc2qaN+240H0aR7cfUn05l/eGVUwofp3sOFVzCbFaxqqH20xfsa6/Gk1ElSIis7sw
         buCtw4+EuVn8qdUxslySzrrkxf9B/ZTn4MlxO9rpHBH+/GyhaRqWiEBXGYjL3sGKa7cY
         yhzWA49+z48/68q2wdw+aJEuvHqAujnjMPedul2zUdg63rRfxd/uroYHEl2dsxuHjl0y
         tgsRPsvsRifrE4ARU1VSIIMPyA2o7KTJ5HOf3OyeE8ks6lE62bQIjN+SS6DFT36d6gxt
         HvJ6fKNgdId+ZU8scius6EXSS0xyWLAv5+e9S3ZNdJh8vhMmCuk8hyemtctHtcsCAgkQ
         FKAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519979; x=1799124779;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T6WdmH/QMVoE7fa7+g8czQyGPeA6JvUSpH/okh5J204=;
        b=IRsuDF8geG0txR2zPa5Nf47WOMsgimRblG30koK2f9YHrTDrNMn1Vd70R7TRPlIPip
         nj6dxXaoLYGAku7jjbu7hGzdptciDJ4+/UpSDIkIfzMmBcE+GXA1vJEVShsRAIDBhkGS
         OtJHo0jRViWO31POJ6ozQZUPklCH6g52NsyyKCU6SXGJ+8jNfX1mgW9ohUfGceP7fbUB
         lgor7SxCTKXEK+s4O8I869s4vqIJTGs6zTNP5eYI9YsXjL7OYrRwohSkkwspXfDMZIgA
         Ed0H8YMmqrtBRAJwwG1iRZ8cmrs/AAnkdlAPnlLn6ckY3xMZmhbYgTWry/FthNRMTVHD
         pfZA==
X-Forwarded-Encrypted: i=1; AL+hErF7rySLbMnrQAQKcRktcY/MsfSrxYgt1J0QnIYT2CSky7BKdCQv08VDubc3QigJeFI+mnfISLw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZxqOo3ivZvdU3GWWUxv4ffC2o6OkWCaTWqf/y6ObC8sbni0hI
	H+LYDKYjJE94U31HsxDsw4pTNK2zLFImYY5Z8IeTeSW5c6HfELrZO9U/
X-Gm-Gg: AZFdTZdzobr0yga+9+XsroFKCl74K7GqxiMYbbmtle6CPzMHo7P15KcUHAdPKdRFEer
	1vjlzkzkpwGmt/0VazGFtlolqVMe0QhIZfdLMmAHPm1yyDp9bBjwsW9UNaWEXATQ5en2t7aNId4
	iU6jJ2jslDC1CF6SvTkf3zaEbw0yBT9Ul+AVtBC1B2531HTrzZ1TrWA+UIDfN+aAdfsqsJe2zFd
	m4DLPNpvEzeE4yGnTezBMhNk1az66IXVvAt66nZL1/aIyyGtH8q9tNgLzmY288YCHXT6cfzCg18
	+frJ0f2WwhKNRL3SZfmG/KKos7BX0ah4pcd+3Kgttg5hsSxO1Dc6QBCun2ML7N3lxD6llgiQ1ez
	3068Gm9VcBT/3YbiLdusSeE+n4ntdA1xVJFZ3DoakoaOIvXXP3saHEMYGsfljnCubgKP7QMlaV8
	ML6mpVx8Sbt1AHdLY0BgFAf4g1i+w9yx4376Jiow+JGHOhyGgWA3fn+qI5uenHzF9JNOZ0YIdcF
	eWOu/Z3qj9QWyQboUkHvDHzU1pqLJJ7KoeR5Tgq8p00SkwqpTwK55vm05VB16HFbnOTP0356yyJ
	E0J7naNfAsE2UKohSTcyGujvC391uOdgiJAkup5XXElsecb25C4OT95IIQFSdT0oAVSb40X/4pi
	eyR/1
X-Received: by 2002:a17:90b:4b03:b0:3bc:ab99:b051 with SMTP id 98e67ed59e1d1-3bcab99b353mr1752875a91.27.1798519979062;
        Mon, 28 Dec 2026 20:52:59 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm45607716a91.1.2026.12.28.20.52.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:52:58 -0800 (PST)
Date: Tue, 29 Dec 2026 13:52:55 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: linkinjeon@kernel.org, liubaolin12138@163.com, ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] ntfs: don't pin $DATA attribute inodes in
 ntfs_writepages()
Message-ID: <azM8pxS2Ue2sKCIl@hyunchul-PC01>
References: <20261228055344.2084116-1-wahidzk0091@gmail.com>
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
In-Reply-To: <20261228055344.2084116-1-wahidzk0091@gmail.com>

On Mon, Dec 28, 2026 at 11:23:43AM +0530, Wahid Khan wrote:
> ntfs_writepages() holds an extra inode reference while it submits bios,
> so that the final iput() of an unlinked inode cannot wait for writeback
> from inside that writeback.
> 
> A named stream inode is unhashed when the stream is removed. If that
> happens while the flusher writes the stream back, the iput() in
> ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
> keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
> for the writeback that this worker is running:
> 
>   INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
>   Workqueue: writeback wb_workfn (flush-7:0)
>   Call Trace:
>    inode_wait_for_writeback+0x219/0x320
>    evict+0x2e1/0xa00
>    iput+0x680/0xb20
>    ntfs_writepages+0x2bf/0x350
>    do_writepages+0x234/0x560
>    __writeback_single_inode+0x128/0x1760
>    writeback_sb_inodes+0x6ce/0x18d0
>    wb_writeback+0x224/0x9c0
>    wb_workfn+0x126/0xc80
> 
> The flusher never returns and later sync() calls block behind it. An
> unprivileged user with write access to one file can trigger this with the
> default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
> calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.
> 
> Don't take the extra reference for $DATA attribute inodes. If the remover
> drops the last reference, evict() now waits in the remover's context and
> the flusher finishes the writeback. Base inodes and index allocation
> inodes keep the reference. A stream inode holds a reference on its base
> inode, so the base inode cannot lose its last one during stream writeback.
> 
> Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
> minute without the patch and ran three times for 120 seconds with it, and
> once more with a 500 ms delay added after iomap_writepages(). A stress run
> mixing stream removal with create, write and unlink of plain files was
> clean. The hang also reproduces on v7.4.
> 
> Fixes: 48996054b706 ("ntfs: add named stream ioctls support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--
Thanks,
Hyunchul Lee
