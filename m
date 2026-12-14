Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239272;
	b=hEBRZvOv6Eqz9Xhv9WcOoRgInrjWCMjBcmCMKgIwolz13a6cG9gacKNSeJ769oOBH5bd
	 AyYC9BduD9c4jUh5IvaqF4BJN6YHG5DsWXmNJPcdVEMM6/f8u7f8+PNOjGoGF+qkMyizn
	 qtaHwvV2VItv79IzW7k56gZnoRvan8g5KsQVx2yT9fohiZfpG5FQmmEQVQR+bAgPbVNKo
	 N8NRR9y1ozxomC6I+VPjPYxje37VBpdVazv834IVQKaienTJVEDcEzXOHvKDgJxVFkG18
	 Rbn3sj8dDbXJCgb/bj+6myCbTu6EhbsRtFTmY9mZXaon8Il7n1DnKtvNBYdFEiU0dqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239272;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=U5AoiYoVKWkImSwXmDJIBrF/uaqO32ZpERS8K+DDxkg=;
	b=JhXPHg0t6upDrwkcOAenO8F3wnONUoAkrm1DkV3tMun4BzUGfQ4o+e/5sASWSevJYLl6
	 /HJOTPsLlY63BjjBYSOBm+KlW8tZys3jN8oguXx7XmtetUaFEkjT5WNRRwU9PEHRpTRRB
	 YPOglGD1qm2Eb/Zp8S/r6yeHOay51JGAzMZyIiOo3S/aHTWScOH2dpQ7GU+qSdmc0TGbu
	 39oM7cbAnfLzs6HlcR7n2Bpkla08S7HaYC4OY70lLLWM9h37GOa2sR3sCPhqwyHuH3wy9
	 oxYZkt1fO/xbvpWb0QDIk7ard8ndfxY1GvSJiFN4r6DV6ZqS7BILBhhoz5h3Qt3egAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5g+GKKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40915606A6AD;
	Mon, 14 Dec 2026 09:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5g+GKKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 426F51F0156C;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=U5AoiYoVKWkImSwXmDJIBrF/uaqO32ZpERS8K+DDxkg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h5g+GKKur8W8K6lvV6b/LaW+PUvFs2ELHhsxJ/dB++Cz0Znv3wKvNdE2KKJca1mpQ
	 QZ4nklo6eyQa8cQemDr1Pdv5yxiDC7/G/PiRQGloQOgnUTMqfX8/7VHECiECzxPPkz
	 WvTTy7HyZ+cnLDV8TbP1C3DlNRJAscImr6sy6YWqNr5xd0KhIookNNWQ9hlJWovE4b
	 V/S0qMo/+tW44V3lzGWZwucLFuIp5RvIIl0sTMSo9xb7d9oZDdwhqk+AB7czpmJ7ne
	 OGoFSoG8FTzOl8rT+eSPYNHmUCWGHOvtlWv12PsQLd6Kw/3mqcCM7NpL61epG2xXt4
	 2dunmCy6IStzg==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Paolo Abeni <pabeni@redhat.com>, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org, Eric Dumazet <edumazet@kernel.org>, stable@vger.kernel.org, 
	Jakub Kicinski <kuba@kernel.org>
Subject: Re: [PATCH net] qede: publish ptp only after its state is initialized
Message-ID: <20261214-musical-agate-meerkat-b8831f@quoll>
References: <20261214082932.2497450-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082932.2497450-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:32 +0800, Yuanfu Xie wrote:
> qede_ptp_enable() assigns edev->ptp before qede_ptp_init()
> initializes the spinlock and the TX-timestamp work, and __qede_probe()
> calls it after register_netdev().  A timestamp ioctl or a timestamping
> transmit in that window passes the NULL check and either takes the
> zeroed lock or schedules the zeroed work, which invokes a NULL
> function pointer.
> 
> Split clock registration from qede_ptp_enable().  Initialize the PTP
> state and publish edev->ptp before register_netdev(), then register
> the clock after the netdevice name is finalized.  Disable PTP again
> when register_netdev() fails.
> 
> Found by code inspection.
> 
> Fixes: 035744975aec ("qede: Add support for PTP resource locking.")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> 
> Compile-tested (default and W=1) with the patch on v7.3
> (c03c1a14507d) using an out-of-tree qed/qede build; no new warnings.
> The patch applies to v7.4-rc6 (292ac9b693fa) and to the master
> snapshot b3b75d4f18c4.  Runtime testing was not possible: the probe
> stops in qed_init_pci() because QEMU has no FastLinQ device, and the
> driver needs the qed firmware.  checkpatch --strict is clean.
> 
>  drivers/net/ethernet/qlogic/qede/qede_main.c |  8 ++++-
>  drivers/net/ethernet/qlogic/qede/qede_ptp.c  | 39 ++++++++++----------
>  drivers/net/ethernet/qlogic/qede/qede_ptp.h  |  1 +
>  3 files changed, 26 insertions(+), 22 deletions(-)
> 

You sent multiple independent patches, to multiple independent
subsystems. The amount of these patches clearly suggest this was
AI generated and most likely not tested.

More importantly, you sent all this work without properly organizing
relevant patches into patchsets. This makes reviewing difficult
and might cause multiple reviewers to address the same issue.
Replying to the entire set is impossible and requires handling each
patch independently, instead of applying or discarding the set.
Maintainers also won't see the bigger picture of your work. Quite
worrying.

Please read kernel documentation BEFORE posting more work. It will
explain you how to identify subsystems, how to organize your work per
subsystem (so a patchset grouping multiple patches with a short cover
letter), how to document the issue discovery method and what was
or was not tested.

It looks like you are doing the same approach as infamous last try from vulab.
To remind: some maintainers marked everything from vulab as spam. Lesson to
learn for you (my expectation was that you should NOT repeat known and obvious
mistakes, but clearly doing any homework before posting thousands of emails is
too much to ask).

Best regards,
Krzysztof




