Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.194.8.81
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492268;
	b=punLVKAzx9Oo5qSqv02VfGFnBslvh8LmhEcG526TI4AYt/iJDNG5YD7Zn3w7G8ALUdAq
	 TMY0+aGhrsBnFwC8vj4uHCzLqDhgYZzVlv+YkK0yEbG8NrTc6CPT8SxHYqdYsIuHXy8hb
	 seupVnYqk4KhL3UQTH/Ru4g2QZ5BZTKHh2lOervkEdeOZPrWjhWpUVdjMR4ZLdAe1y60U
	 lIgLx2scOAw+ZvneepT/Bwnm0f5LK/PoxwKTgaq1uShRXqWMEO5/4otO49arVr0tkNtel
	 pLOG5NmMs0FcxvzFNB7hq+f5VZY6G8jNwiJSTff0xIuVzsisMvaGzBk5krvchVXn3ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492268;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=LQoB+A0/Ui7mBeojyLEOyHrY4lvSc1/+18n0TK0JSGE=;
	b=klEKWas28buok7EyB6GwhmPkzNOTVz1Q1F8kGA6ZocfcpkAX/jsYu/7CDtFKGC2cDU2F
	 C2gAn40BGXg5InuqzFzyuaaxg8VxBsSBcjXtB3DqYOSO68pzlJ3Jxs98sPOLpa08JOfoO
	 fQhLqEDYSqUEHA8+fOtLTukCtsydO0l1azz4DeXoFkG4w0CMnLtSPVd354TegbLwgG+qG
	 asmPeCQt6A5m5Nq0jiOGXoEzG0pdRn2oWzFAqJmX8tIQlT9b3zxRAQKfMQkE9+E7w0NbC
	 Qf5SPQ0fG8XWx7Ltc0utTk3ARt7h+picca7euiz7e7j3tlUa2BpGcunFD7A+NIZfHzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dolcini.it;
	spf=pass smtp.mailfrom=dolcini.it;
	dkim=pass header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kZzL+F65;
	arc=none smtp.remote-ip=217.194.8.81
Received: from mail11.truemail.it (mail11.truemail.it [217.194.8.81])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D353D606A32F;
	Thu, 17 Dec 2026 07:24:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D353D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dolcini.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dolcini.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dolcini.it header.i=@dolcini.it header.a=rsa-sha256 header.s=default header.b=kZzL+F65
Received: from francesco-nb (93-49-2-63.ip317.fastwebnet.it [93.49.2.63])
	by mail11.truemail.it (Postfix) with ESMTPA id 81EB31F939;
	Thu, 17 Dec 2026 08:24:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dolcini.it;
	s=default; t=1797492265;
	bh=LQoB+A0/Ui7mBeojyLEOyHrY4lvSc1/+18n0TK0JSGE=; h=From:To:Subject;
	b=kZzL+F65zFgGqpWIbFrWgLoPuKG6B4DsFhAADgQvtWQ7Z1oXzXdU99lcrFubKiuwV
	 HSLQGrNr+gR1PSF/JjZ0T1Re4itERnahcn2mymYNndeDHf4XrLGHRkbmkcnoP07czX
	 5b46rhWFoCNkhL9YqASYa9pXNoSasFmKGbCjw/GbjORe8sX5vWbviEm4ZKpjr8/aoB
	 5245j8Lx1HFn6XSJ886m2wRPmjfs423IQi6Kaq8N/e/Kh9Hfed3fpxFnxay0pKZJ+d
	 dZuVLdcppL27LZd9eoCXoSnE/Gl6Knt+VUKRpUd8x9fC80hLhMTmrL+8n9zdzh+ueE
	 j4MYuGTI3liTQ==
Date: Thu, 17 Dec 2026 08:24:23 +0100
From: Francesco Dolcini <francesco@dolcini.it>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 6.12 000/747] 6.12.123-rc1 review
Message-ID: <20261217072423.GB16118@francesco-nb>
References: <20261216145305.510565757@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>

On Wed, Dec 16, 2026 at 03:41:10PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 6.12.123 release.
> There are 747 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Tested-by: Francesco Dolcini <francesco.dolcini@toradex.com>

