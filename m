Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239271;
	b=aI6NdCQk9qAwUgLvjTIZLAQ8OLkNsnjffi0lzPB+u+2hWfofGZelp5/a/nXklgPpUXT+
	 tfW9ENqloRRux416qNj8i6PTCrunIZFiL+qbRQtSVduWSK0fyfp9+FiX1npyzhFB/GR2n
	 JRggte7FUAT9V6kp4xmzZLSFFZj05OCc34lOYUMAEMa9TKqNb1NM4oXQUL3wD2N3TsC6t
	 3gZ612FYNJ5cC57Ppk8jP6riZtS6hQ5DcZa+z1lpLNG9/j0+ps5vhLwV5YgivKQSD6eNP
	 P5T9bPz4reIKXVGVSC6+roYmk4FFxkibeAC+o/eQiCVZHU5AAPvG8Pg0/luR7uyri4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239271;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dznkn84mASQUIzcvV8UOgtnk0vFiah/uWruLAWMYSPo=;
	b=j5FlOXg7xfinFp/C5VVIh7yBPdSjehhVVnrKD5W19/KUxY6zJZbMrvFmEwaOLOwaw9GP
	 kECE00856TUCLcwkaTe8D2l+caSwGk6khsYVbnJ/9QI6ntNGPUJdi4hLqp2c3Q6s0MByQ
	 kOXhg8T+VxltVKdLoNRHrVQ3pDx0yWfHml3zUhY7bHjWuldSUk1+pdmjfpBDBSflBuWw9
	 /PTJaJLwaionuUg2ApYGeMPvDTafZnDr+RK+rWX2dabTa7BGwgge5L/l+lQWm+nPM103a
	 pCy5eWo6fe+0Zs6toqBnTC/P2lEIcFW1uqHMoc4+Z44ewV6AAg+JgkMrCs8jNjcmndg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwodUWz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9FF6606A693;
	Mon, 14 Dec 2026 09:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwodUWz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1833E1F01569;
	Mon, 14 Dec 2026 09:07:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239271;
	bh=dznkn84mASQUIzcvV8UOgtnk0vFiah/uWruLAWMYSPo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bwodUWz0nj5fkeJB1VzTCV8K0hPH8HVnNvyDyg1KVsjPPosSsC58pfeuiVUoTuOMK
	 p6V/kfnwsC74CSKeeeMwzlEx2ubtsmVlJS/NXelEF1yCFsuaoDru/VIhLySWF5jaZN
	 4HwRQRffSdWEx8Hw4f3fjBDkif6bu4lVD8njOKw3rSgJKVpZW2Ilfc4xlhGGNdZXb8
	 xH55pBxELlVVCCIb1aQwl5iIJe90GFlIbfbEKBL2fBXlTboNFywfjkPYy2E+DVwV2T
	 kIDXOeoClhcqFziQCnnABLoC9TkNr4l0PzK9ctqG5xG+rTH2yxnQPsIoxNe6FtJ09O
	 4Zx11RonebhcQ==
Date: Mon, 14 Dec 2026 10:07:49 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Richard Cochran <richardcochran@gmail.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, stable@vger.kernel.org, Tony Nguyen <anthony.l.nguyen@intel.com>, 
	netdev@vger.kernel.org, intel-wired-lan@lists.osuosl.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] ixgbe: ptp: init timecounter before registering the
 clock
Message-ID: <20261214-prophetic-granite-dog-3b4ebe@quoll>
References: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>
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
In-Reply-To: <20261214082939.2497544-1-yuanfuxie@stu.pku.edu.cn>


On Mon, 14 Dec 2026 16:29:39 +0800, Yuanfu Xie wrote:
> ixgbe_ptp_init() registers the PTP clock, and thus exposes /dev/ptpN,
> before ixgbe_ptp_reset() initializes adapter->hw_cc and adapter->hw_tc.
> A process with access to the clock device that reads it in that window
> reaches timecounter_cyc2time() with tc->cc == NULL, and clock_settime()
> calls through the zero cc->read pointer.  Initialize the timecounter and
> ptp_tx_work before ptp_clock_register().
> 
> Found by static analysis; compile-tested only (no runtime test on
> hardware).
> 
> Fixes: 1a71ab24914b ("ixgbe: (PTP) refactor init, cyclecounter and reset")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Compile-tested on v7.3 (c03c1a14507d) at the object level with the
> default and W=1 configurations: no new warnings.  The patch applies
> cleanly to v7.4-rc6 (292ac9b693fa).  Not runtime-tested: the PTP clock
> is only registered on 82599/X540/X550 hardware, which is not available
> here.
> 
>  drivers/net/ethernet/intel/ixgbe/ixgbe_ptp.c | 14 +++++++-------
>  1 file changed, 7 insertions(+), 7 deletions(-)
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




