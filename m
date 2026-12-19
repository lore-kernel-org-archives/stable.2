Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655246;
	b=TPgUOaahyJ2VGeHf2PFqaWw0Al+PWt3RNdQcRGqTWS9kL/FE92nDvppIgqmiXPIRDY9c
	 uf7YUSge0Rw1H6B5L3nZB97e2baQPjr5SvwQQzDH57Vgz4+6s2GXTXE1V1W9hdYufVPZX
	 Huz/yfFmvEd15YgCqf0lcSalo3EVeeCTxdk5se5ThcvOLJkIO9ZHfYLF68u9ad8A+tXJD
	 fi6+L/hM/vBBiOKXHEsgBeA3tHCi826DhMVZ7Rq31m3sYrcXr1iN7iApP5xWAhXmMbPlz
	 dNEj3ibX1McCCSd3SkaLZIYE3kwK/9SVTK4vLTyiu0w5o+2OyaXYdC1+kazoXZX56pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=ZOABNeY4gCYuQnFvabSnhTaNwv20BxUSxStvRCVzFKxLKv03KrtRLf5m7PosNxAjmeu6
	 2+zqW2fJMSl48LYGeLuqKQze8Sn6NrQA7J3ZST6xP12zx9cHU9bauzVMJbDqh9OmCu7kU
	 T6IVlID7w2hnpiX8Er9CgvIr6IVRFgTyzyWRuWoHEpqgBGOl8EMBdpiHgn3Sko+znP/pn
	 KjXR4BZfqtORIY7dchbvXlSnCFf7ML5UDPkdHqbm9k63KLfcnCn9K7ynSeYF8w9snUFVw
	 fbJz7vCBDI25NyRwnr55UWkXOkq89loiKfsJT9CnfjjxHGoWSK1pQuI8eCym83ibkjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzNri1L8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B93F606A32D;
	Sat, 19 Dec 2026 04:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jzNri1L8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37AC31F000D9;
	Sat, 19 Dec 2026 04:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797655246;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jzNri1L8pwaWvGAQt2fR+RcQVhzWrK0shBp1RViOLTMzNG3EBjnqzTABlRoTEjHki
	 H5Q3Gte2K7HuHDe65a3Yp9mi+CL0p8AQGiclS3ti63wlrFWeBpzzNcA8hStG2Vlua5
	 Pc7SQ2BE51VcVADWO3Vp3CAvSOfcJiq/08524cr3W/Wi3FrvInYgefaHmgsrzYnwEW
	 8d90CT/AgyBLT/aZOLqq5udg5maqSc/2IXrVnzRbM2oNDphcNCNh9bURRIPB1GC7+m
	 sv6ytbjp0ru+BxT9ZBaZYjCXneJNgAz52cG+Q7lALNywJ/S1sUX9K/dTtAPbYPk897
	 ODWr6LU10v+ig==
From: netdev-bot+sinfo@kernel.org
To: l1za0.sec@gmail.com
Cc: aconole@redhat.com, echaudro@redhat.com, i.maximets@ovn.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 horms@kernel.org, netdev@vger.kernel.org, dev@openvswitch.org,
 linux-kernel@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>,
 stable@vger.kernel.org
Subject: 
 Re: [PATCH] net: openvswitch: only export ND data for zero ICMPv6 code
Date: Sat, 19 Dec 2026 04:40:44 +0000
Message-ID: <179765524472.382735.10746955999223823198@kernel.org>
In-Reply-To: <20261219043310.3857143-1-l1za0.sec@gmail.com>
References: <20261219043310.3857143-1-l1za0.sec@gmail.com>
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

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
