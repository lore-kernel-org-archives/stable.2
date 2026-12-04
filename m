Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796413812;
	b=zr0lnp39zLrQs5dpFh7Yd/87G2ogPc+uHbfYbuW0xMLsyFoF9bfOb1MmZ0wkLPM93635
	 QolFOZ9TRVaRYvgOLsd5aliBkurP4XZFLPQHlMUOIw/bjLv7HOU/Xa3TW8m7cj0Mj/xx2
	 zMTHyilIS2weyF8d8QvebwSTQ+paU4QyuumUMK00L6S3FxpdSFEAukbnyvf3Qdx8InPYH
	 mKbOQQSzXPSsaeuvOOsBYBhpW8vUU+GRRz98FcN+8zj+gAOVoGt8KzqAmpkct4q4i/LRI
	 0SMcdXD0THrFQdQdGorXLc+6hQaSBmHNFp4IquRaL02hsgM3CNoQg+KtQZVAT8Nmutg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796413812;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mUYpsO+rYUgoKxVGvXwxF99XyIHnHi8o/GirM8kkfWM=;
	b=Cd7zK3xITZvG+PXFWaH6DqKL0WU22As0LZJBYzg1WKPLkOo4JFnaXpQNuC7r9V8eOjUx
	 2TC0yDFMYE2+A8UwxwiC6r7zS5kfp4cJ0k9/dk0/Xhx7me4cExiRTcPHG7OEofIDazIh2
	 hUgeebwWqzC7d3BTxGJH+2xkag7LXXMiPzwzzV+VS/6MZ8EOkJFV5txFOBgPZZk5Ab6sk
	 AMjZ+h88CS7p4uTgDAwslIA6UP5Jyc72sLdnJWoe+1oAm/YFfAMGK7PtnR3fYjehF21vH
	 TLBk/uxQPKuvm1aF02ro39A846NCLHOF9Gq9++oGbWYJUzo6H4kN6JaQBRtmjQGZ5oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1TL5JDK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5017D606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1TL5JDK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3941C1F00A13;
	Fri,  4 Dec 2026 19:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796413811;
	bh=mUYpsO+rYUgoKxVGvXwxF99XyIHnHi8o/GirM8kkfWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q1TL5JDKl4+aRfnOuxTNbotKzmfnsmzZ559Mm7v8iS2VBpOFsAfUEIT0UMi05d5xt
	 ZAnqNaJxxvGpOl5Pue5gkdtHNH8EkGepS5l9bAGX/nvv4CwGIBk8CB+Llk68klHT8o
	 LzokTPW6+gCwOd5bfk4Ww7jJJjGV6CB827mRtg7NgjQUaj3xqzbM3X5neBBI11LEt2
	 lrNSmoQ8Pdex7hxchp2I7DGN655bv5r6apeF6dSdqu/FEQL0RsUzYNwOjvj4A145+3
	 sF35tv9OsNU6UL4weLwy1RMxzF0mjRZQC5pjwpdN5pYLh6oeLMZBbGjnvoq5jGkmse
	 QMpqW6z0NH5Qg==
From: Sasha Levin <sashal@kernel.org>
To: kernelci-results@groups.io
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	KernelCI bot <bot@kernelci.org>
Subject: =?UTF-8?q?Re=3A=20=5BREGRESSION=5D=20stable-rc/linux-6=2E1=2Ey=3A=20=28build=29/tmp/kci/linux/arch/powerpc/boot/types=2Eh=3A43=3A13=3A=20error=3A=20=E2=80=98bool=E2=80=99=20canno=2E=2E=2E?=
Date: Fri,  4 Dec 2026 14:49:50 -0500
Message-ID: <2026-12-04-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179638554512.581550.998347835954554146@kernelci.org>
References: <179638554512.581550.998347835954554146@kernelci.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /tmp/kci/linux/arch/powerpc/boot/types.h:43:13: error: ‘bool’ cannot be defined via ‘typedef’
>    43 | typedef int bool;

Queued the mainline fix, "powerpc/boot: Fix build with gcc 15", for
6.1, thanks.

-- 
Thanks,
Sasha
