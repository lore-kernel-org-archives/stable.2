Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797834167;
	b=47b4eyvANTcmX71uO728WnteKcNy+Zbs/4s7Bdqit85ZRtRosu2nTHKlSdfwznor0j5A
	 ql2bURzAJBbSQXrQZqTV5i8vRBmd+9LvrYvCRel8l1TPOpPwkhPtRaZ4K/etyo7qCMeEF
	 3wpfFIllTCKhQFOIK4dQ6QB4cigCds5/neiSrG5TAR9w9MHI51O5NOy/gVTAcEcPitw1R
	 ZZxO0LyGN1S5cjRKIHlAVMqoTIII/ckqKnyaoB/+jeYIBJlDifQZ3MUjaIHU4IEmI5JWr
	 N/ziOXNP6jwkZIoiVgEi9liOdfJ2xS6hQDWu3IrIVDahDG9BMvNton1Czer5Io++GSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797834167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
	b=YCUiFKRWL4bYg602pKsNQ35EVJ882lrNFTavuh/8Uu1YmJp1MD+YupD7bhhix6ZWOeI3
	 dhAbys1zL4oVQ6DjJ5aSQz0p6sL2/eshKSn+zQoDGRie4KBqunIrvr6X5VPv4xqdEiRZu
	 MrAkvwpWHcIRR1wchg44ETt9ErjtavRGhD9bqY20DaBkOmuh1b9Nhw68rYAslOVTRScGX
	 DuwpGJ/a3oBB2GGpnf7U01CFJ7KtU3SH0CEFQF9sXbj9KkCCVbkdSC/76H8WRARGOeYBQ
	 57zorEv9chiybPsdz/6V1ccGUi7/67algS/ozV7Bkw/DBinVSkLVeyKfn2VycjCdmew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfoJ9tDh;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E6C606A336
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 06:22:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E6C606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfoJ9tDh
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3ef831928so2161255a12.0
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 22:22:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797834167; x=1798438967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
        b=TfoJ9tDhz4Mfa60rbPY/fPr4Y18ehVhOs5osDQqdpZP8BmMcDmRpAukKLGTB5fTbVg
         k7l8qI72VrPNRRR8BWev5eNP7XW6gVlCVzAWp4DB+nlaZHY20w8+xjNleBXqfX6YKQUf
         FkrTzhvYTzwPmfEKevZgrABseVUD7Rbsg1ySc7zlZbkhIIyctN2NCP2ZA2tZD4mCEGqq
         DC4ZRsyGA+kSp/jyDttj/k12ngI89qIZOPZNPz0BthuUqZu/2e8RF4lftIQWvimHKMJH
         0eDrENoHoxQRmN/nwMKtZoNDpfOYrbDY2PGD4PmComU5nGENi0h4aJKRdF/0AVghmcm8
         VyOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797834167; x=1798438967;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z6i2CFlzlToXJKTZpNYiEjQxMQ1IcW4++mX0eoYwGks=;
        b=QI6ly1Cdij9drFv/olsnWsfDfyiIfl5rpsH6/1qRMp5brs11jymB9SuQeyIUmphIoJ
         /WaD2w0wYUqri65n+NkikL078MliMKviEUqPk8Zm2M0rTFcQyL8Qz1uaLOl39Jmp78HA
         kRobUZ1TIkUCNxdYHRjgmhVwp5sRnjy+VhgO6rcVxKQzJTAsttfWytkuF7yPukJh8AMi
         w0qUMUpFnBRZ+WGmRJjaJpEKbiY+jlbK3SJYW9p9qSjHXU3KgjHpFq6LPKg+StM6sE9S
         PFTuCIcto4cDdOeYziDVZyvbAZo4LWiQ12hKe622cMICMDRvWcuvq4He8EgHvxguzRtE
         XBvg==
X-Forwarded-Encrypted: i=1; AL+hErHSj1RbQpEIL5Rs65jl7+d4CY06gClaANW0JztCLTuI0/2zkZgCHO4pVUKwj2Ha/EEKDWGudlg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEFmeKpG6CbAmHvGsGGIhaUlfK8AOyfLexFIKbfSJNqGJs8pwNp
	6STPlfiAKeKp+bVN4f4Z2d34XHRsCa2dbxhp0IX60fNhoYQHvMQ1n42k
X-Gm-Gg: AZFdTZemw4DIzdtVDzBjybIOIXOKfyzP4mOdVhrOoTGeT1190kEVjulOohmNjfL+EXt
	GYZi7GZ4X3kBvmeZIkze/jfGoX817XqAO788x87TWrzxE7a24nq8hgzWvidvJh1kkcKKyt+VIDZ
	jiA2zQClz4T8OKRK9T8DQPb+RyYj4p9fkwbDtpTYwBIG5TINiWwqjX0+zT4Ie9KYkog8P7Jpxiw
	wTP+TDooy+rWkCrzqnxHr3fcixcV/jS0XA48OzY0q5NJFuQ1Z302pTEtvrf958uGnBxNSZ1p5yE
	+vVBMgCpAt8IxFWakavYvu97G58yTzJGVqHKDR9XNKHVKdCN+8YotBsKIVT+IRcXl7y5ww0kAHT
	/QRFbDnACWv4X5kJxIk9jID1WfuAxbRvBKfa7osn0MPa6AjQ6gVZ9QSpo9qRJJJwhMJvF1vTlFi
	rMPAJE4v7kp6gCg3y5c3wRqTGMNEAmRNC1gHZw+GCcmCQZS6PwNQUgoQbwZN9PcrjZRD2VR1D80
	q0JP5glXs0GjC/Uoz9wDeJFjKGh+PKaZVPI8PCCRCUFmXmTdKALqw3bWw1AxrelWpiIHgsUSJkE
	2vB0S55NvHMN8v+cq/+YBvmZKgSmGb0Meeh0bOO3MOQHzWQJEn7YKs8oqdZojHaF9SmoqOySU0t
	uknIt4DMIq6M3r61tAhV9NJnMscXkrTm/gQ==
X-Received: by 2002:a05:6a00:1390:b0:89d:eb23:4e83 with SMTP id d2e1a72fcca58-8f246da4d47mr4718575b3a.30.1797834166891;
        Sun, 20 Dec 2026 22:22:46 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b244sm4507346b3a.12.2026.12.20.22.22.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:22:46 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Jiahao Luo <luojiahao.fs@bytedance.com>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] f2fs: reject fallocate() on compressed files with released blocks
Date: Mon, 21 Dec 2026 14:22:27 +0800
Message-ID: <20261221062230.3151139-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
References: <20261212163756.2906324-1-luojiahao.fs@bytedance.com>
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

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

Hi Jiahao,

Thanks for the patch.

The new check only relies on FI_COMPRESS_RELEASED.
However, this flag is not cleared when compression is disabled on a file.
In f2fs_disable_compressed_file():

	fi->i_flags &= ~F2FS_COMPR_FL;
	stat_dec_compr_inode(inode);
	clear_inode_flag(inode, FI_COMPRESSED_FILE);
	f2fs_mark_inode_dirty_sync(inode, true);

FI_COMPRESS_RELEASED is left set even after FI_COMPRESSED_FILE has been
cleared. Therefore, this patch will make fallocate() return -EOPNOTSUPP
on what is now an uncompressed file.

Maybe we should also check f2fs_compressed_file(), for example:

--- a/fs/f2fs/file.c
+++ b/fs/f2fs/file.c
@@ -2373,7 +2373,8 @@ static long f2fs_fallocate(struct file *file, int mode,
 	 * without the accounting F2FS_IOC_RESERVE_COMPRESS_BLOCKS maintains,
 	 * leaving i_compr_blocks stale, so refuse it like a write.
 	 */
-	if (is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
+	if (f2fs_compressed_file(inode) &&
+	    is_inode_flag_set(inode, FI_COMPRESS_RELEASED)) {
 		ret = -EOPNOTSUPP;
 		goto out;
 	}

Thanks,
Nanzhe
