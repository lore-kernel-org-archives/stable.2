Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492449;
	b=huZU4hDGj451/xHrtBIRv9sqVmfpm8/4K539Xp930KUAcc64qjWntYsKo/xONxJTz4IP
	 F9zIRQ5wrCN4aJZUVqgkf7wvlc70xrIQyoCqU5o2s/6X6N5+uAgT8qffjkzMKT51IjXjs
	 /2zxC0Jw+vJfLqHotqR5My4r1dlY3LvUN7P+zt1C7qqEL4XtwyAy6f+cV7QcxAJloKsJ3
	 0Og+MZCs8+WHSBZaUbE/vWX0GdjTS2e9qgCC4HoSBnTbpaVMGq0kKU+i5Wf2KVZyM0Srw
	 wkdLLFJP/OduyzxXda/q97VLszdXfmW/g/BWmRKgR0l3xlJLdkTN0hZNHFngBydmsMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	b=YN/pdy6oqbU3DOJBHSVLj+f7z1A+aiw+hMxGfsePulmLl+uWd5Zq0RXba/1Cx4zsbbJJ
	 pvbr9R63NGQmRGkJohO/jCL+zKyFoSAS2TGwOCCpD6GhG4k4FA7Qkpsg9j+Ql49B9tpaF
	 40X9vWiFs41MchuLUxBgR+Qcqs1aBMDxBNxbWbA2FlEGkbuXvXyLW2UB+Oza7ue1j9+i+
	 cVrnczZWEfcPTA90qbYDRAS+4JlmbPpSjhAYE0QLPty28QikskZikzSSbKgrgXyb5BzxU
	 X1T0usBN/+VQrLx9hMMGLmf4ur1nDGR7JCQ6trsrnhpgAIVxUp1AcQar9+tClsUwbyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/qTuPX9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 452BF606A334;
	Thu, 17 Dec 2026 07:27:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/qTuPX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2A91F01568;
	Thu, 17 Dec 2026 07:27:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797492448;
	bh=CzegLbUsquqVtpOAinxNanyANEg0qEw7szKZZfc7AyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/qTuPX9o+77tj0STbh4qgFssmMvMvbgrop9wpuFLx3XDZWeEZSZdIJD8dhZSvU8Y
	 R6GDthyVjosi06P+3+3p8+TMFJvcAkEhKq+Vc/vIcFcZ34kCLyHZdbzTy0iddZidYs
	 D6Y/NnglE0vFeB6wMM86ThxVWzJtHhWK9Tv6PAAI1AhgwsYbKDttxvAQVTDI/9Zzy2
	 iDr+4YwuTK8t+XkqYDEWU8kko1WdmFy+Q13XiBY95rja0lAsqYwRcGEpenZiOOhUMV
	 4k2pfh/g/Xzb42Xe6PU/Fsl1eaLm5XcGSI/iMie8WxvooP+1mtcO1BM05pbsaIePI8
	 Cq/xWxCq5KPmA==
From: netdev-bot+sinfo@kernel.org
To: Guo Zihao <guozh23@xiaopeng.com>
Cc: Arthur Kiyanovski <akiyano@amazon.com>,
 David Arinzon <darinzon@amazon.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net] net: ena: reject RX buffer lengths that do not fit
 the RX buffer
Date: Thu, 17 Dec 2026 07:27:27 +0000
Message-ID: <179749244772.3303.5032816609900267833@kernel.org>
In-Reply-To: <20261217072119.2322363-1-guozh23@xiaopeng.com>
References: <20261217072119.2322363-1-guozh23@xiaopeng.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
