Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588494;
	b=CzR9PPYNAtoXijOjJO2lRq//Ou1/0YCXLjGHMNX1SN5WQ3v6LsGjLhqfSgxRSeeNCE+h
	 YET2xmM/+Ff3yWhhS9XRWfG/fbW15ionYU4F0BPCTSICWfrrz/DBssUPyh5UzGK1YVttl
	 nOXGrL+BzroFa5Y/8MptCJplVcBs4B0Z8ir8H9RM0tsfHoUDlxZXFx8/Lhj+YW9YKl1yX
	 qWYDVxh97AjNcXyTNEkUkpAc8BcQSTd/oj6dJejrkey8IK3T0gl3uIcfc8PxxYrDY7kgN
	 6+jCIIZjP9fI7+Uldywn1L3LJIZJJsjX0vJd70e5AZSlwTCGY6SCgahbSYOhBq8Y6Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588494;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AzOOg6/xXK+hczK3OoxWgmTme1FqV+DIxwuqCIwapqM=;
	b=tlVeNydQoN7xI4Es0Dc4CQGscefEpnKRR79DBQqS+KB2iIxy9QPiuXiqJnFu4HfTnwkX
	 YX8DOFmQzi0r2xJib9d5veo7o5jdUMjNmw6Hz04Avm7qXlIY7I+ztO5MwOI2rfdUIFgn1
	 Cpqt6NywHFr9H/a/hIMXzfgz+wp5KP7oMDCeYfiXO9RGvbqdGvqSi0yMG+ch4olkSJqOE
	 Xep9PCHWJMOYF9hG17BfRYCq0F/bgxt3+dwbs4rEYS1+eAcFg1txV+7DgLz/ay/ocdUIc
	 TXat2qNbIlS7sMHvXtzhPHIpkwBgMdJX5nRi2aFgzMtvJKsF2gbVHKQb4Hc0cwzNbPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLQupKzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21764606A334;
	Fri, 18 Dec 2026 10:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLQupKzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A26E1F000D9;
	Fri, 18 Dec 2026 10:08:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588493;
	bh=AzOOg6/xXK+hczK3OoxWgmTme1FqV+DIxwuqCIwapqM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=oLQupKzTfS3Ce1wewmTVZ9nbz5U2IKXXUbIj2xnGFjiwn6s1a8hIpMUDcGohR+OZO
	 VVMvoDvzBY0CClkt6DMdw65GQyyOm5UWOom/bc6Tkupejd+dT8k3BXO9E7ZNiBsTEe
	 0Ay57Be9TyCmwjK05+/RqGDO69ZNZBLFan1hkQUgY29EbeS3gbZdW1LemUB2GER00S
	 35m9Q/L7pnybdaYdkBC9QSPvKsfPOS1fembm0TyDZ/4h8gn1BELYiv5WmEdJ31tXLS
	 IDf7nd1QXvnMXqYfz7FWi5aGsqkBr6pWVGD+NuXRWFWULOMlWBkPDLOlPbghhOzXey
	 MB+gL7LEuhNRQ==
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
Subject: Re: [PATCH 05/10] tee: qcomtee: Release callback input object
 references on early invoke validation errors
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-6-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-6-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.13565634679525132935.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=771; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=y/6ycz6AttkAjyjTIltRQLHeZ2Q97w1FFMZmkmg3QVg=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWf+86Hqdut1ri3Krmea+PX99C1Xqd188X+hWtEMpc
 gqnRZRpRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAExEbyfDH95JJmflCqK4i598
 F/9xjumA6a0njy5qHu14Eak2UUhN5Swjw0ODawG6/mElnx92ml7dP20O4/+Vi3w09r7QXrDrd4r
 EcR4A
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> Callers such as qcomtee_object_invoke() transfer ownership of QTEE
> input object references in u to qcomtee_object_do_invoke(), relying on
> it to release them via qcomtee_qtee_objects_put().  The three early
> -EINVAL checks in qcomtee_object_do_invoke() return without calling
> qcomtee_qtee_objects_put(u), leaking those references.
> 
> Call qcomtee_qtee_objects_put(u) on the early validation error paths
> before returning -EINVAL.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-37b1a606-d2f0-411f-bc35-04267b8f4624
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
