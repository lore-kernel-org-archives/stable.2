Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748299;
	b=f/137L+o6S4CMuUWr2iM44hAZiD9iogQojLn/P5U0n7dyvOnb7XsUISSSNtgxdwGmLtt
	 O/qP02+NbrEAC1VUVN0xOA92xhNL2yHiwxxJ+WJpWBl3KnwFr5EHkDyoaTKqFliyMT9ZX
	 ibXH5clJGPKD8FW7+XJj2L6qjBIe2690mH+GgqF3JtncHey/YIcA2iKksQm9QLPUXVqAc
	 +VzqlkwnqYmYzNywEbqRpTQSAy2n2y499nLBDNjtVdQPT3sD04+3Ln8Brk/r8fR8R+pN4
	 Ol60+dpst0sVEUnQfD1fYY5W0IsZHd26avMf8v55LW4kgjxgWWMDnH9X4VEqroBwtTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=j9qe6DSdydNm2ni6CzAgib5S9eAfdCoUb4vhiP36tkE=;
	b=YAwUYy8mzOrqXm/edNDTszJYIB7LRYaFPha1fUcrPEquvVp0TDpK0qQquu+HLJNN4AWV
	 3hSeJVRjRS17LtMgKIY00eN+vc9Pja6pqUrWhvkIHrN+sJwY4Fp/acGqRzmjinnuTP2Nm
	 U6WuQZVewsae+lS6rzyYD2GREMiCbdr6/Hduj3ps7ayKiA1pZZjr1Y3TdsUgiefTfuBEd
	 +zsfSM86NVuvu0NnUrHCHTyzvU7BqYrziiKmpuw0xK8TS73XGEKlLau+eHplBg6pOjUul
	 7pOxQie3DI4eIoTF9xvyEVsnFDrmO7xHhRpUtgvCqFsAZHcGmR5Na6pyinwNZNXreoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny8M92En;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E00606A31D;
	Tue,  8 Dec 2026 16:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ny8M92En
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5D11F00A04;
	Tue,  8 Dec 2026 16:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748299;
	bh=j9qe6DSdydNm2ni6CzAgib5S9eAfdCoUb4vhiP36tkE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Ny8M92EnANdmDAwv7VpNc11S9CCNWplzvcLWq/0tjf8bf++tz+mYMuTAs+aQYtYXn
	 6c/nJu8VxL1fafKfBkqYpZOcnegqW9Ec+5ae11DG5uufcqUKD4U3GHAFiMChu2pv95
	 cehz538GksRxylqfV7T7r3rtxshj+ZsP6jrCTXMQBRwa0mBx9GKMOMLentdBsxcNla
	 8TjYlPFW12NRm8homTALuDtSHV02p9zY7z7fhC9TQCMzZJ6zGtBqtnBHK/f4Q5l50E
	 lj/MukNGpxLdNsCoowQssELjDhLTr1GT2m6DHpZ8TU3DgSr+E32LTuBvT9+6cNSwiK
	 GZqCeosKWwhcg==
Date: Tue, 8 Dec 2026 17:44:55 +0100
From: Thorsten Blum <blum@kernel.org>
To: Andrey Misiurov <amisiurov@cloudlinux.com>
Cc: krzk@kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] w1: therm: restore kstrtoint() parsing in alarms_store
Message-ID: <axg0B3uM3K3XDTL9@kernel.org>
References: <20261208034905.894692-1-andrey.misyrov@gmail.com>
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
In-Reply-To: <20261208034905.894692-1-andrey.misyrov@gmail.com>

Hi Andrey,

On Tue, Dec 08, 2026 at 04:49:05AM +0100, Andrey Misiurov wrote:
> From: Andrey Misiurov <amisiurov@cloudlinux.com>
> 
> Commit 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in
> alarms_store") fixed the overflow by dropping the strcpy() copy, but
> it also replaced kstrtoint() with simple_strtoll() on the sysfs
> buffer. That changed which input is accepted:
> 
> - a leading '+' is rejected: "+25 30" and "25 +30" no longer work;
> - a bare '-' is taken as 0: "25 -" sets the alarms to "0 25";
> - junk after the second value is ignored: "25 30abc" sets "25 30";
> - a huge value wraps: "18446744073709551615 30" sets "-1 30".
> 
> alarms_store() returns the full count on a parse error, so the write
> reports success and only the kernel log shows that nothing changed:
> 
>   # cd /sys/bus/w1/devices/28-665544332211
>   # echo "10 20" > alarms
>   # echo "+25 30" > alarms
>   # cat alarms
>   10 20
>   w1_slave_driver 28-665544332211: alarms_store: error parsing args -22
> 
> Copy the buffer with kmemdup_nul(), which leaves room for the NUL
> terminator, and parse it with strsep() and kstrtoint() as before.
> 
> Fixes: 761fcf46a1bd ("w1: therm: Fix off-by-one buffer overflow in alarms_store")
> Cc: stable@vger.kernel.org
> Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
> ---
> Found while reviewing a backport of 761fcf46a1bd.
> 
> Tested on 6.12 with a small 1-Wire bus master module that emulates
> a DS18B20. Before the patch "+25 30" fails with -EINVAL and
> "25 30abc" is accepted as "25 30". After it "+25 30" sets "25 30",
> "25 30abc" fails with -EINVAL, and "25 30" and "-55 125" work as
> before.
> 
>  drivers/w1/slaves/w1_therm.c | 25 +++++++++----------------
>  1 file changed, 9 insertions(+), 16 deletions(-)

Thanks for catching this and sorry for the regression.

The changes look correct to me. Feel free to add:

Reviewed-by: Thorsten Blum <blum@kernel.org>

On a parse error, alarms_store() still logs the error and returns size,
so userspace sees a successful write. If you're up for it, that could be
fixed in a follow-up patch by returning the parse error instead.

Thanks again,
Thorsten
