Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.189.189.57
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798323400;
	b=cieP2bbJrMCJSadY3Gzg1HMInSqBQtPiBBA5G5JtJPyUJ2ec1KaN9lp7kUrUFEbUOfQb
	 N2n9mcc9pvBeq3a2XNdrziM/dbmMM8OYNCFJsWg6EKXW98sAC/Oy2C2Fgi0ugViEeUtJK
	 80n+d3SQMOAVasiLTTLxo4rlfMgteQWrc+wnXuTuhcVHvqsyQqQpvSy/6igW1THJ1uJgq
	 1ULAEo7xs3AaY5M+e4QkmpEtXC3bU7Y8UTWOIb+llGL4BwFErm5IMKIgVmXnKjh75KblD
	 vetxa3f3hAtV9VCnkE6wq8jfJzPwmSzKrGm1/68M1V2oIO3SyIxRLicM+NOdokRtclg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798323400;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mOXeu9p/zfli33tVIR6XoOOTPTZiJ1DVAzIffUaQ/M4=;
	b=TqM+G5LTucjo7tkDNHxzcHsZTYX8fti9x9/T0FusvcILXbLqVonfbQh02w2K0JjftuhK
	 49jw0YZqSBwNDs59T8wyL/CO/9nIdijRlebIONEMXVOVOqb5pJRh5r3nHREU9VvX+IRN7
	 aYPfjR4xr+I+GLOKIhbEfIfirEjR2y9hJOgG59SBmilBFjkK16uPT2PeiDC7Qzr6IuRfN
	 20ENphX/e6TP4WL/uuprZZ/r8oM0myqv/b3NcSKqDla4BW5CEHz2fZ4mfp93tJJihviAj
	 ubc7ljlOlO8YomeklqkvSyWvbp9FaNy5KIQwyIhzOgRUZC57UpLeXesOU9yzMVkYysw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ten.jp;
	spf=pass smtp.mailfrom=ten.jp;
	dkim=pass header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=ZQ7Vqgni;
	arc=none smtp.remote-ip=103.189.189.57
Received: from b.same.jp (b.same.jp [103.189.189.57])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 032AA606A31A;
	Sat, 26 Dec 2026 22:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 032AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ten.jp
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ten.jp
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ten.jp header.i=@ten.jp header.a=rsa-sha256 header.s=hina header.b=ZQ7Vqgni
Received: from b.same.jp (localhost [127.0.0.1])
	by b.same.jp (HAKO) with ESMTP id 43DD5164C20;
	Sun, 27 Dec 2026 07:16:26 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ten.jp; h=cc:cc
	:content-transfer-encoding:date:from:from:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=hina;
	 bh=mOXeu9p/zfli33tVIR6XoOOTPTZiJ1DVAzIffUaQ/M4=; b=ZQ7VqgniUlZe
	vPCIKilCD9A+uP8n03pu97gMKjIKjuNVmw0OjgUzYWw2Ih5tIn1d8TqBvSPZRkPn
	AS6dow/k6Ai/S2y81426jpdK0nTrcOgnLImMShfV3nKevzfdATuIdBQXLonUUbsH
	UgDWKG4gjjTCKd0nssq30z+3Ljg65dmL3ZBHU92aSe7PwAc5yVNoO1VT7vpzxQlc
	YFTii++VMOznmKBapLvNyVqAciT89Y10JHv1xOesr9y9/KXsjkjKNMuoelZhWMCm
	hEJyzXLdwteF8q04OVz+0onU2h4VwICApf7Qx6xjmY0dTp1dEkPEEOaMQo6e71zD
	8PrQr2ntPg==
From: haru@ten.jp
To: Sasha Levin <sashal@kernel.org>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	patches@lists.linux.dev,
	stable@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] fs/ntfs3: zero newly allocated clusters when the request is smaller than the frame
Date: Sun, 27 Dec 2026 07:16:06 +0900
Message-ID: <20261226221609.24269-1-haru@ten.jp>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261221171316.1184659-831-sashal@kernel.org>
References: <20261221171316.1184659-831-sashal@kernel.org>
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

Hi Sasha,

please don't take this one for 7.3. With it, an O_DIRECT write can
overwrite clusters that belong to another file.

I tested it on 7.3.11 in QEMU, with only this change to ntfs3. The volume
has 4 KiB clusters, its free space is all in runs of 3 clusters, and
ntfs-3g made the sparse file. An O_DIRECT write of 5 clusters at offset 0
returns the full length. After a remount, clusters 3 and 4 of the file
read as zeros, and the first two clusters of an unrelated file hold the
data. Without the change the other files stay intact.

The reason is in attr_data_get_block_locked(). When zero is set,
attr_allocate_clusters() gets ALLOCATE_ZERO, so it allocates more than one
fragment. It then returns the LCN of the first fragment, but the length of
all of them. The run_lookup_entry() that corrects this is only called when
vcn != vcn0. With this change zero is also set when vcn == vcn0, and then
the direct write runs past the end of the first fragment.

v7.4 and mainline already have the commit (4ef75fe99826), and the code
there reads the same to me. I haven't tested those.

"fs/ntfs3: zero new clusters that a write only partly covers" from Zhan
Xusheng [1] sets zero in more cases. With that series on 7.3.11, a direct
write that ended in the middle of a cluster damaged three other files.

I found this with Claude.

[1] https://lore.kernel.org/ntfs3/20261120133604.427285-2-zhanxusheng1024@gmail.com/

