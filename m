Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588491;
	b=zNN9w4I7bT48u8UEY4+QoXeznNuLEEzxZNh+XzIG9AMRVOT/5/mxQT8TfKx6/01I4Xcz
	 3/h8buGLVmHA3Nkz+RH8SUHKqh4zMdkI7AA6ptiDMtxobRNlnkSEQ2D2LD+f1EFretgZa
	 6NnqedfPPA5g+yRrp6bIhalUUSogFZopxUTsLI+ElPd+pH1iUjIcjsjMYkDs+gb+e83Jh
	 a5qN7Vv2ST+kedj/cNGFI/7nFDCfu05lfZxFNTJEpnJ2a8Y6d5+KDTOOusQNgqz1MdGnN
	 56JjUzPN2q51tcI+hIfQdE44KfVFZN1Zdj2GQHV4VrTUITpXzAQz5DBHAf0FyiBLLbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588491;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/OzYwmuWgPrnxaqeAOPsfuVqzx6dloTg3l6CbDzW6Gw=;
	b=UJc8UrsElXxvAQDkXAyFQcop+izDkVI7mdn/0w7yrIEooeys9tCFL42RbGLqw0bvSWUv
	 g7TVgZu+HD8S3GMu9KiVG4SSZoCcaOJNSSKnU7y+BEXYxpekG7elPkjhuaDUfNVavKMOP
	 G56gYb9GwQS1Pe++OGvkHEgSiY3rQ+CbQ2fBWwrbEtKUGTpmP55INsQ9R2sQ8hxKL0qDO
	 NSLJbYNccZRP/R68uZUZRS9FN0IRHfG1Dk3TcbImV1IN/pbrwMEaprs4iEE7WjREcwUws
	 i42t36oIQSNtQVOGhIrIbkb/aFM4OW+idzEwBEsVyVnQl4epjOH/lB3/iXerCRSGB8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqGRloPc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EA2606A334;
	Fri, 18 Dec 2026 10:08:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bqGRloPc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB6E1F000D9;
	Fri, 18 Dec 2026 10:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588490;
	bh=/OzYwmuWgPrnxaqeAOPsfuVqzx6dloTg3l6CbDzW6Gw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bqGRloPcFdwQybOi/h0Z9GXD/I5kgKeAfnZBPUeDgmcL9ks9LlCGppF+YSF3eQSF8
	 +jTjzdvuX0i7erlnuFD5AsWeHMTELSNOb+FGN8Db7p4Ot8JsGwVNY2RrlkX+9XrIb8
	 dnyPCdvZN0snzzyg5FGnCMygCURdzu7D7MIohK8QoEbO/+VXMrMnx8/aX8vjnSK+md
	 9vhKsZ4/WlHSVqpjmsgL97W80ZuvFY6gBdBX/8jh/1YKjshZzVV9uSiiIWmVXGSEer
	 TlwSHBzqLiAjUFsLd9n3pZnjWXc5i3BW+JCLarIcOai9qa/k9aLvWpX+feIllRivfE
	 4djW8haBMbvjg==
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
Subject: Re: [PATCH 04/10] tee: qcomtee: Defer tee_device_register() until
 probe initialisation completes
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-5-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-5-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.11528336203569545864.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=754; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=z/bt+wj+GUfBeEgXD1hj2MbkukwRmslQKHzmESn7gJA=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf8ss8k7udeDfX/CJZ9PfR1XOGZE7VzfmKki9f7kt
 g6vfK2mjlIWBjEuBlkxRZbUr9+mbRP6VxtqdYIHZg4rE8gQBi5OAZhIzBOGv7KWXru5uTive3y8
 Zm/i+mhO2oenkZue3351tyQpwX/XYR9GhhePZojxyT90tIu/2XVa8Lx+47vdT1fsnZO//W30WcG
 ti5gB
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> qcomtee_probe() registers qcomtee->teedev before allocating
> qcomtee->wq, opening qcomtee->ctx, initialising
> qcomtee->xa_local_objects, and querying the QTEE version.  If user
> space opens the device during that window, ioctls can dereference the
> uninitialised workqueue or xarray.
> 
> Register qcomtee->teedev only after all driver state is initialised,
> and close qcomtee->ctx on the registration error path.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-3f8363f0-a31c-45d7-93bd-4688fa9eb7f1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
