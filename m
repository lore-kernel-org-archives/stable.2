Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733141;
	b=SaNUIsJMVILdTsjTTiAHhucnLkSeC5iXeJb5asiVbVZ7U8okR8kEmR6s5KUnIaZT4pHT
	 LsSWuJgi4ABVH3+5TtkaVccd8fFpOovf3HVabAUUs283nOwtUW3F076rnIBNWnirmr9Ii
	 s9lNIlgP1TYBsCI84gosv7+zJkXv9+9ogeuH6nP32XQ1xocSdL6KHIXj+E8fUz6lNZNgf
	 g0fQkODhs47GrTCzG+bz8mtxysXceFkqiiYv/3TdKwPlBqgToXwCDNrBrIXCTBK3RcFPu
	 IYO3OtGknceZtqvMoo/bk1VcAijcfk17ORfw+W7lNEBypZJ9l2ca0kvRnzHvGgBhZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5fTuJ9FWxrBcAzy5Ujq0PqsMcwcHo6qbZ8nnCTuZkUU=;
	b=DWgz2QqcYoAw7vsz2sDOsQNKPiy8o/DoW5ILhM/6gSeNFLspqwYWP2JEPhdu1Sgdc1sF
	 s57nI7gUJpchE5vrhWbh4AEEzKZzhAdhisQHeMdmq3zUwPeQpzqxTKaalHic6hbd8Dryo
	 eTsjOrFa3zd91H5ArZ/OeCKljNTR4bNOId1euiYvGZtyah75BeFETJb5yutwuPpJOlnyQ
	 XIdx8wk2jZ42Q2UdDLyu+FUf/AFo6UPpBQ4W9zHxbS9sVQa2dxrdqaIX8zfE4Sr1hXxGd
	 IAexfpbMqa7qneXcmr8fBUqIAkF3UzYeTeRpXL2pHGQaWq7sJf/kb/8o6CtAgX2IvVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAK9Vdcm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6385606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:19:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAK9Vdcm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF9C31F000DB;
	Sun, 20 Dec 2026 02:19:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733141;
	bh=5fTuJ9FWxrBcAzy5Ujq0PqsMcwcHo6qbZ8nnCTuZkUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PAK9VdcmwK5Qmmn5vOuwJOvSanouu+PadBrymRrgLX1Z6xlteZXy+DPWAFBs+EK9Q
	 49eJHxaxziXw1HupdLEyJf0SiPI83FCy9JSRIUSOaT668pSuewmXTMAV6D2aEkhOO8
	 TYcbJsN6wYfpEFjV1QTNw6DAO7mcvD0RIAN32c7odg1rq1B8nmbiL4BmWF+WtQfwmy
	 hymQgc/sBaWamnvEH3mLG4y1Xq2oHexdNt2qrykV1Q844U7E0pd+0X5gDM77wT9PxY
	 sZXV7vLbs8TOsxCrYEjX+fK9989kkkaQQMIf5rtX3cb25iTeDU4DZWKffDsj8VViBN
	 yxR4rg+P0js4A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Daniel Vacek <neelx@suse.com>,
	"Naulls, Peter" <PeterNaulls@eaton.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: Re: [PATCH 6.6.y v2] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
Date: Sat, 19 Dec 2026 21:18:28 -0500
Message-ID: <2026-12-19-1-daily-reply-0015@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218153835.1622394-1-neelx@suse.com>
References: <20261218153835.1622394-1-neelx@suse.com>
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

On Fri, Dec 18, 2026 at 03:38:34PM +0000, Daniel Vacek wrote:
> commit 6b456f4640f5319f1f3223cba5faddb5970ae809 upstream.
>
> Peter reported [1] that running multiple RR tasks doing sync() on fully
> preemptible kernel may starve other/normal sync() tasks due to
> fs_info::trans_lock turned into rt_mutex.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
