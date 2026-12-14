Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239276;
	b=4N5qE968sNBtlQb37z+MkUwfiYe7qR+VkTA7sF2D5jRfin6jVqtu+XHJ4+V7xYsXBqqf
	 STp+I+04xPbXUmXGIUVZHCRxRAqLRxfr7xyH/xE/5M765Q+3tK9Q7AQH/9ouo6h9Y4Rnu
	 FuQjDHgD8bxXDarZY8/XpNgN2XoJqlymbD5Y1kLk0b1OD2mQcgLyGWo1lh5OWrF/Ibvae
	 XX/iRLWxbY1T4NYO6hIpOp9KHE/+33sCZ80EnnlYlMOnONzaLaTd6dYN+dc8ag4tIgzuL
	 EqxcmvoV7CeL8X7Q4hkMvrWRUjNwLaPwEIg8t5qNmkb937d9kL3P/cXD19BeL18lZYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239276;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tQIcLfwXuSlpjOO8SsVlnaIRatzbBZSWt/b9BQL8/TA=;
	b=ruBlE4Aph7HllbaykS1k6O32HFIQSXCHx7RNKs4cUwZ3g5wCLgMpTGvj7gNHFiarzfzw
	 SAIT6A7taRsKuU4OmGrC5jZqQIJZLtSX8PUMjiPEH0a6r5kzmQLodWwhEcJGzEUbwLp3A
	 UGqHObqM0O+BMKjCQo0dBWS3DNY5FXumPZ2tXUTdDV+Lskm0sGGCTIZSw35CFJYPcutHn
	 3VQSr/rhLSYIVBRJLZSv+WfZO5L2t4fStTnakNuqi2ZO2xCZRHy9RWdu9TrRYv/ZxqdJg
	 1k4YHEf6GdXc3fIZQUTUvQC6BcMKTny+V5GQEkeLC8gGMU1HcWnw+YYRcmFSpHZSLHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlB4qu4q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 431C1606B5A9;
	Mon, 14 Dec 2026 09:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlB4qu4q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 838531F01801;
	Mon, 14 Dec 2026 09:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797239276;
	bh=tQIcLfwXuSlpjOO8SsVlnaIRatzbBZSWt/b9BQL8/TA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OlB4qu4qZ6g49f/G59SuX7bSClWfYaXltx/gfIEzBc/o4x1TlCSGm7TVTpeWUpCTm
	 /YP3A4ldRXdL73kw+FbJHHAa/kYk8XDcHFTd06pF6dAytUKkT0H8yTIHGuRVIhH7sz
	 WcCXDbf0Bdr+q5Ylr+O6EthI5VpeC7dWtqsJL4g21U9i3BNMW4hohFpQL56JTt6ZXa
	 FvqQEYu7CzbbRUK+mLDUGpyb8PLf+QYxZmSXb4QwuF3uFZmd1MmvPb+rLtjvmN9YCo
	 1lSgAg1/7J2griKL1AXp/hS4zPElanNcx6TmS0eAzj43IQH4s2uwtb+vFkgwVe6zt9
	 766BY6o5nVQaQ==
Date: Mon, 14 Dec 2026 10:07:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Cc: Jochen Friedrich <jochen@scram.de>, stable@vger.kernel.org, 
	linux-i2c@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
	Andi Shyti <andi.shyti@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] i2c: cpm: request the IRQ after mapping the registers
Message-ID: <20261214-dolphin-of-subtle-glee-04135d@quoll>
References: <20261213-b182-v2-v2-1-3567d531b3d9@stu.pku.edu.cn>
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
In-Reply-To: <20261213-b182-v2-v2-1-3567d531b3d9@stu.pku.edu.cn>


On Sun, 13 Dec 2026 16:21:25 +0800, Yuanfu Xie wrote:
> cpm_i2c_setup() enables the interrupt before cpm->i2c_reg is assigned,
> and the handler dereferences that pointer.  Move request_irq() after
> the register setup.
> 
> Fixes: 61045dbe9d8d ("i2c: Add support for I2C bus on Freescale CPM1/CPM2 controllers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
> ---
> Request the I2C interrupt after the register mappings are initialized.
> ---
>  drivers/i2c/busses/i2c-cpm.c | 23 +++++++++--------------
>  1 file changed, 9 insertions(+), 14 deletions(-)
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




