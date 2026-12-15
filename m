Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324641;
	b=SioQKFuB8KXQdRikp1iiynPWUDpujNrENN9Yu9fgfv0ArDKrlNofTlLfSmJjNj7RJktL
	 iyiAUL4iIFh5DgmWA0M4vV2rMA3YIP27QiVrY0MiG9qRJ5rQ5hBlW2kCFpeLYsSYBpqDG
	 JZRVfzHY+OCIEDSMdPGT2susmNWTUcwgSLIvbJY/uPkTpblMXZ02XQLGLFQaQDhtPvzZy
	 shtNj5y/v+UMHnfBCBTzvIbIIAY26F0KLTvUhjG74Uaq8VM3rtrvUUNBydy/DMvegBysK
	 KlbA0nMvWVBXEHKW33GDJ6U8/IQvdp7B2buYY23vU7A7u3lptFhkX0/SYHeiEHRNIbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324641;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=KZjrVJttiI4gooXjfSNWtV8T0J9LjHQgzCGxFHytlmk=;
	b=VzzJll8Ph3pCkLm9Rr62/sY8IkEx3g/2vG6wmWp5nm9Z3PknSFp/8waGIsd3RYubMYl8
	 SJfgDDMnQoQSOsDetG3Qg0SvF/vwGYVlUQDJZ4PEgEPVof2I9gXzLjiWK66BJyVVAgUzl
	 2qD6BRc2E/SBZXGkriP9eHpw3Cb4NsovfafyOQk5PMI5BDc4CEDvjj9vuRXolZ5h7jD3c
	 f57rFVL8q5QNthbutjdXJIdxY7putMBO5W1Q1qFBTTLo8Sk4LatMTnOUjSJ7CQd4GPi1Z
	 gujZ0iUUBgczVrhiaoQCaiUHNkKStepQHIMpLLGdb1bnEDmNJFMbbPGA3vVHTPrIYVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDdCcqxT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C6D606A321;
	Tue, 15 Dec 2026 08:50:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hDdCcqxT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3481F01567;
	Tue, 15 Dec 2026 08:50:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797324641;
	bh=KZjrVJttiI4gooXjfSNWtV8T0J9LjHQgzCGxFHytlmk=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=hDdCcqxT4w1605vQynq2a11aJGz5i7TTX3xUeJK1zDghXnYgtzWkaPdnImH6ZjGE6
	 LMUW+LE2jIJkotvSFC6FtEvVozyYMdvK/hlIoqc4CGTdB4zAhTauLqRQsta6LB+Vnx
	 pcuK1f8mXgThRp+OiUBw6giSjsQAXfc6/yHqw798aeHkBuW8snmWwZq+c8oPy0dMd1
	 FbzVspIjNvHJEQxMtXaw9LqZc1dNAMQQ2hIqbZI/xZpfytJ+ERElJt5b7m23N9naSz
	 JmSPMsOHC4ejf73I0wRqBtseeUfXb2gRojM2gvIvcTdcWU3bQyWL9/hrLZFTHeUYwd
	 hV/HDcC6fG+CA==
From: Vinod Koul <vkoul@kernel.org>
To: Bard Liao <yung-chuan.liao@linux.intel.com>, 
 linux-sound@vger.kernel.org, Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261212043928.2933393-1-yuanfuxie@stu.pku.edu.cn>
References: <20261212043928.2933393-1-yuanfuxie@stu.pku.edu.cn>
Subject: Re: [PATCH] soundwire: master: set md->bus before
 device_register()
Message-Id: <179732463872.204293.11732999241324225084.b4-ty@kernel.org>
Date: Tue, 15 Dec 2026 14:20:38 +0530
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.3


On Sat, 12 Dec 2026 12:39:26 +0800, Yuanfu Xie wrote:
> sdw_master_device_add() attaches the master_node_groups attribute
> group to the device and calls device_register() before md->bus is
> assigned.  device_add() creates the attribute files and emits the
> KOBJ_ADD uevent before it returns, so the "revision", "clk_stop_modes",
> "clock_frequencies" and the other master sysfs properties become
> readable while md->bus is still the NULL returned by kzalloc_obj().
> 
> [...]

Applied, thanks!

[1/1] soundwire: master: set md->bus before device_register()
      commit: 782af0c9b6c765623c2c13a680b1069a1017fbef

Best regards,
-- 
~Vinod


