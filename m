Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672140;
	b=V7JTgxohs644PepL65H9L5LY/D4XzAAIe3dbuHkuJ1dWldHYVk43ebeW3THnydZgq+N9
	 ZvO7kGmqHAuOdV1/Lse5QV6aetbLAZoRoEqT2aRty3+ChA9GAR1KFT2TeodnKLhkzlURt
	 /KRLMC6eLQFPdbj1CdFhEbky/Y1r5a11hPmWU2vl5DQ3Vyly/KEE+L5kspfk73fn8XW5z
	 X9kKS+Ey6dDfPYmkCNtCaFmyxHEnwsMlQZBxB8biv5AhXgDD3mMPZIMh4ClZ4vW5o3eo4
	 xfcCrjW7whsnQNQw//DMUBumbIfmDxVp8fUt1adLS0FAqrU5WP4LRDR1ESy9CDMIrwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
	b=iIhH6vi0NVPAhY21Z2KXgrdXOkzFLWZMpfsuSMnYAtaDN/2dhg3mhrcQyKeSXpH7fIap
	 7aEROWOjqlgcpXNF97qsrOwkKslBgdcfvjzh1T4b+SXHX2CbsmLOxgf8c18dHJtUAQaYQ
	 uRXSBI01ZLaQPjAUM9SyIpQHjq/R8hl6um3vrM7MnUZ2I8FSX1tLDDUhLIhxCv9gYyAFg
	 Xy1nYBDTESX7P2mVj9sLmHnaMbqQyY/6wd1hY1DVYrk9G004KQigG3tX75Ny4Xp3QZVuQ
	 o2UEih7UUG6+Ox6ARU1TapokYb7z7DKaQxk6Wfg5r8dMtrR1fSGQLS/vt0yHRJIG6aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O0Hr2GyQ;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0950606A336
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0950606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=O0Hr2GyQ
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd8494aa62so23604965e9.2
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797672138; x=1798276938; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
        b=O0Hr2GyQEpHhKRPPve2ddQfCYaBntftPonTLKeJz0klbvDXtPlPtoGbGA0MuV7mkoG
         ASZncNXJjPnSMM44fwILUUK+fzZhaCsFyzzSRXzskRI8NqS2lJoDHrQXxcQrvDNu+gW9
         CkJx5bAnGDQ2esv1VTK+yUne56HmbORFCj3PsK1w50wbOXfQ91ssFO4EaQ8i04ZK0xjK
         zBdUpwJ7xMLrRMxbQws0gs9JK7jNOubDy4jbIKW8jolSKoCIMpzuKlAjuynUyG7PcifG
         79ty0q2wuMXT1xm8/lhP7ieJag3SgaTvLnq6AtQbNCbWI2jEdJA0cGTg0kDl6wMI4kRp
         ifuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672138; x=1798276938;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WdDsxDKUFA2g6bXuJCoulBrvNeyhERGDMZMzovc8AQY=;
        b=XX8fFFKujAQdYszAbR+0kdOl3hR8fuqtf9O3CQscOsL/Z+CK124D/Sn1NGVejt+qhQ
         YLVZN94yddnthDEGrNU7kkqGYt5DCxAmK5dh7J1HlnAIyhwKqa7h1xJ3mA4E2TXmkdN+
         /2UD1ZC5nZT3y6qixQvXGMqDBTR/uOg5mWoiBmeao/SKspevRN7P+ruAcbaW2kQMpWhT
         mof+cBxBMhTvlEqC1ru/RjKG2jK2vuMBFy53wSTkwIPoy0ECAbqwcy8XAeixrqPhrswZ
         tTGe5jczF/AMZjQEeQZMbSUYsey1S8RaJw5rGQpXQOD+tguRwfuLesgGngmHNK8ZUDYg
         aVbw==
X-Gm-Message-State: AB4q+uFAgspEmdOhZEj+kvkznuT0GXCDFspBv64oiGIgfwieuMN4yevu
	x8HvonSSVJTU0/rF/KfevYQbir51x8pLJnksrBWS2NIsepq8TTfFjQ7G4Omoa9kK0vo=
X-Gm-Gg: AZFdTZdHPoSKdZBjwSNszfwbeQ8V/ZFC33hLHrXj1GHRwGx835Awt0gIbCMBG22ZE8F
	4v1Ca6wQ4A3G6yzEl5GTiMhVxci34lN7l30gSk6wGTGmGiKPlTxOIVN8W5bfzA7dbEOl5VqlGci
	DoDG99lOtLyTZxgUPqvCfpYGrj8TEyNv4TNeMPkwGWIbFHelgaPCpyec3z6Nksuo/QAGi9Q0SWZ
	JpJAFeR8kQYCAItCBQioFPiZAbgAShWG7ghsIGOin8lB/qKSXtRZb50XF+jpgQe9TP2lJu6I5jn
	lx4PCxwytsznAFjp2np65ncFpEfKnTxZPnIl/JtoKpKg8m7DBCoZi7olujKq2VsntSQLLOdqLDF
	bQn8gkOFpsGruFzSFp9a4WGZJZ2SuQThvl8lipiYBPirPcZyZYbXlbcCe2+0T1pSeNUxCljTW7l
	vzsynSxKMOntAfRhE2E8WJ+OtVb5ThM1y7ru/rYAQ0MdNEhakA02uKvpx7/pYRqWwLGJNaRCLyO
	i3Q373ExOLYqchOhe9VkTUnKAHRH8S16u3z3uraFjQEqAslmpLgnmLjh1ZnLPHYi1w4mBHxUlrE
	VT2QSM3PZ/WRZoWh6rYoMjuJL9CNvhmyk2ejP1C4QOikZO4JvNJ5D8ieYBgrDrkHCaH2lTBrH8p
	o6qJeauLdA8S8eYCoHDBEaTCIKZk59PpS9RwJGnGQzftz5Yahq809OuHVgBaGU6/ISdB/swd1iS
	VbGuKvSfI=
X-Received: by 2002:a05:600c:1990:b0:4bb:6ac0:6dc1 with SMTP id 5b1f17b1804b1-4bdb24f0a13mr18647725e9.2.1797672138153;
        Sat, 19 Dec 2026 01:22:18 -0800 (PST)
Received: from ?IPV6:2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce? ([2409:8a20:4a10:5fa0:dc29:db57:722d:e0ce])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afb7besm3156621a91.4.2026.12.19.01.22.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 01:22:17 -0800 (PST)
Message-ID: <95be7d01-1676-4903-98ea-070a8ecc12f5@clyso.com>
Date: Sat, 19 Dec 2026 10:22:13 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 18/51] ceph: drop a reply if its session was torn down
 meanwhile
To: Max Kellermann <max.kellermann@ionos.com>, idryomov@gmail.com,
 amarkuze@redhat.com, ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
References: <20261218122526.3429257-1-max.kellermann@ionos.com>
 <20261218122526.3429257-19-max.kellermann@ionos.com>
Content-Language: en-US
From: Xiubo Li <xiubo.li@clyso.com>
In-Reply-To: <20261218122526.3429257-19-max.kellermann@ionos.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Max,

On Fri, Dec 18, 2026 at 01:24:52PM +0100, Max Kellermann wrote:
 > +	mutex_lock(&mdsc->mutex);
 > +	if (__verify_registered_session(mdsc, session) < 0)
 > +		err = -EIO;

An unsafe reply can still leave its request registered forever when it
races with the teardown:

1. mds_dispatch() finds the session registered and calls
    handle_reply(), which has not taken mdsc->mutex yet.
2. ceph_mdsc_close_sessions() unregisters the session and runs
    cleanup_session_requests() (patch 39).  The request is not on
    s_unsafe yet, so it only gets r_attempts = 0.
3. handle_reply() takes mdsc->mutex, sets CEPH_MDS_R_GOT_UNSAFE and
    links the request on the dead session's s_unsafe.
4. kick_requests() skips it because of CEPH_MDS_R_GOT_UNSAFE.
5. The check above fails, and the request stays in request_tree.  No
    safe reply can come any more.

I reproduced it with test hooks.  The unsafe reply of a mkdir from
mds0 was held for 6 s at the top of handle_reply().  Meanwhile a
corrupt SPLIT from mds1 fenced the client, and its teardown of the
mds0 session was held for 15 s between cleanup_session_requests() and
kick_requests().  Afterwards the mkdir stays in debugfs "mdsc" as
"(unsafe)", and umount waits the full mount_timeout with hung task
reports.

Since this branch already holds mdsc->mutex, it can unregister the
request as cleanup_session_requests() would have:

	mutex_lock(&mdsc->mutex);
	if (__verify_registered_session(mdsc, session) < 0) {
		err = -EIO;
		/*
		 * The teardown may have been through the unsafe list before
		 * this reply linked the request: no safe reply will come.
		 */
		if (!RB_EMPTY_NODE(&req->r_node)) {
			if (req->r_unsafe_dir)
				mapping_set_error(req->r_unsafe_dir->i_mapping,
						  -EIO);
			__unregister_request(mdsc, req);
		}
	}

With that, the same test leaves no request behind and umount returns
at once.  The async create, reconnect, failover and corrupt reply tests
pass with it.

Thanks
- Xiubo
