Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797579141;
	b=zyT6FwRvqgv0EGUiHXOlF3FmM5RGsrsFu4kY9gV3q1jxvtiJefz89w5YhUWsOwPwOAQx
	 qc0Jl204sG8WVPBUhjvxq6giiR+MlKB/DfLpFQEeLgUcOC9ginJzn3KSWHikw3Tl8wrOU
	 p4XG97Xp1BaCsHkG+7ZrQ5BHkY+eEIWl/Jg0ithUSq0+P60+7ozCv7lpcDpyOYMDD8yCe
	 zCIho5clhyWOYQaFuoVGK90sLjhxi5U5KHb/+K5fLxDG0JkdAi7kJ1C5tZiusNTJs1bZ0
	 iSmHZpwYvmKAFdu5nOLK3WAlnBQLo2E14JEgwshMyFytnRThbY7MS9a4QZUdT9Dr3kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797579141;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=o7wYg31xYwpenbGone7InJcokM4LIDsDYgEOnrqxc5A=;
	b=gIie/eEgMU7y28sg7Rz2Y9D6yninsOFCqNOnWWP7nIG4k8j1dquYAqt9lVF+N6jNIMqA
	 ZU83yCVtdBP6KC6yCt2Uuk0i9LUAJ3Se4Iplre3ctm/QMntAsw1YLZ0jL699XEdm8J4ku
	 T1RXYzyzNgBox6vUUNFTIUcnCDuKoqhsLy2wtJYpcfr/fLNFkPqjlaGxHbts8ZkGHE2Az
	 uImGnIt9jcQY+ERq8tdKg2ovC7R7UxZZJTf+7yFdY3sk1LvimGV+Oag7Ou4EKYIBQ3eGb
	 7x07MxcyJcd/UTZ3ExSvEKDbmkG3JHocRjKn3XSyG31II99LoafM/6Jlpuyue84Ljcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Nte0R3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A93606A32D;
	Fri, 18 Dec 2026 07:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g9Nte0R3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C679D1F000DA;
	Fri, 18 Dec 2026 07:32:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797579140;
	bh=o7wYg31xYwpenbGone7InJcokM4LIDsDYgEOnrqxc5A=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=g9Nte0R3ZrHHgvnizLcQIONBm5QAW7oPXSy8zu2rQQXtA19YhmLCCck147aWhznsU
	 GtkWsUx17e7CuEsZnA83+tiC5ALTox7Hq0oYCZ4qVUevOrHaP1w8ioRzIbAp05a4N2
	 /HJ9lcfJGAz+d6ThxCoDtMUtSGQXDkL5EUTF/kCXcsqJPC4dM04yS6d1g9VGmf8hfq
	 oGaPfOv3iL28xVJMUsXTy8GnoGlSKQcTLfjrqLzafWpaNyNky8ztTbUDinDTsM+5J6
	 ELvAFHMWVEg84+71JZSOcccyeD9oPCZjARwD3wFOeBiMHNOO2HzAX1FvvmtjKgKSBp
	 5XtNMxN+eh2VA==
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
Subject: Re: [PATCH] tee: optee: check for the supplicant under supp->mutex
From: Sumit Garg <sumit.garg@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261120-optee-supp-toctou-v1-1-d9a2bdea1c90@gmail.com>
References: <20261120-optee-supp-toctou-v1-1-d9a2bdea1c90@gmail.com>
Date: Fri, 18 Dec 2026 13:02:10 +0530
Message-Id: <179757913076.13118.9940199540943840895.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=647; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=gH19FmeVxngmwoIoHzHoWKGd/ClgOyESzKC9JfF8cvA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVHtY+1p5YpDPtocbzrXpX7Y/3q1dvtwi9aJhQf2TW4
 ZjjMw9UdZSyMIhxMciKKbKkfv02bZvQv9pQqxM8MHNYmUCGMHBxCsBEOFUZ/sfE7gt+OOEw60T5
 nL7D/nfOhOobXq64M/WF2NOnIVH5JwIY/rseeF3zesnNeZ7v/q/7526iXH6xvifPPJRr8pY0H92
 L+1kA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> optee_supp_thrd_req() checks supp->ctx without supp->mutex. If the
> supplicant is released between the check and queueing, a supp_nowait
> request is queued after optee_supp_release() aborted the queue and
> waits until a new supplicant opens. For in-kernel clients that can
> be forever.
> 
> Do the check under supp->mutex, together with queueing the request.
> 
> Fixes: 42bf4152d8a7 ("tee: add supp_nowait flag in tee_context struct")
> Cc: stable@vger.kernel.org
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
