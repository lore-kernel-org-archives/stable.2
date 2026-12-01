Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089356;
	b=kqtdZIqPzgXxRuXJRjTK1w++iw5yZ0bXMB3F+qRzCbXAvXQ5+y6XnVTNezsM+2Rqz9Oy
	 9bfORhAb67qfRy+zod+VUH3kBvtZHyKsp00emhOtVqkxtJjn3nM01XfOtBPC/gXs0oTUy
	 HufO2eQRbODgQ4bPhqWlqA4mSF6O/IFuNyTyLnxKIAn+Yn4WFYVzf/CTckJVZilXJTFAj
	 CVNMRGI5/iwcRS9sLNQRSRHBaqzvOO5068o23/8zB2i9QMm/+2Ledlqqqk7S6jEjlBXEO
	 xHp4mB7LY4HrgSiN/4rVP8gWH+p7cvYlj8sbGUl08Na6VAh0qK3pwnBGZ2SGNE0GafA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089356;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=ItvxNp8uQXCk+486DsaSTwPlvfQ2TzEbrwdgF37PEHI=;
	b=b7Esylzz8Kg2yp57YqyvYTtUvNFi6ILTSMXeHCXD4gqAD90wrf4RIJB0OYtQeBzcuOnC
	 FkVRLlKUql2V2a7QrD/1mPVEsZkbdEVVqe+AzxFzEj8fYkLwWGEs1DhK9c5eiVWZnx4Br
	 2iegAJ/hFbq5sTyyjwU7mJRa2iVFJezyD/uM5ZJ9hSO5pe9Ld7Pz6i17QhX9lfM/4QpUJ
	 yeoq+yN8pdx0KPIuNf2RsWA70HZE6lynLSOTUEcr6cPq7255WML4eUtZg2z1n6KR/TcWY
	 FNZlvx7wnfxIUl4HY6QA4JqozWKVWDkh7wWyuQ8z1Uha1Rk8y1rT5B1rIaWgOWE10Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eorYuBia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C07D606A31A;
	Tue,  1 Dec 2026 01:42:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eorYuBia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49BE21F000C1;
	Tue,  1 Dec 2026 01:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796089356;
	bh=ItvxNp8uQXCk+486DsaSTwPlvfQ2TzEbrwdgF37PEHI=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=eorYuBiaT+5fFC72GieLAeRgOss06F1e+ryIhHA0I5dL6UGu0CVGv3UoZGDjMY3kr
	 2wB1uTQ156zFRPQ48oDDFrtwcGu6phD9hWIc0vqYkJnt9vu9p2S3QyHg2UgB/97j/q
	 Pp8EJiCVofwGqhq8dBC3nMW/BEFZLZ4BDrWjjRtt/PL0yB55ud04i9gdyk64r+fyg7
	 9VycutMl0kDEJOFZeiq5TPaZREAUNyscAGfWggLwQWR8Dl7QwCMnBRbO7wMCfgffuu
	 JXlKTZ8Bqluuek6QCNyCIo9xCdFxkvr07STKQQhzuRrYcWpZTZG/eIa699qmYcfawm
	 euJ0GJyxYr+jA==
Date: Mon, 30 Nov 2026 18:42:32 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Guo Ren <guoren@kernel.org>
cc: pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
    samuel.holland@sifive.com, tglx@kernel.org, bigeasy@linutronix.de, 
    linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
    stable@vger.kernel.org, Huacai Chen <chenhuacai@loongson.cn>, 
    Jonas Jelonek <jelonek.jonas@gmail.com>, 
    Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
    Steven Rostedt <rostedt@goodmis.org>, 
    Jiayuan Chen <jiayuan.chen@linux.dev>
Subject: Re: [PATCH] riscv: Report dying CPU to RCU in IPI_CPU_STOP
In-Reply-To: <20260622134018.817508-1-guoren@kernel.org>
Message-ID: <4c6c6ce1-d556-e52e-d180-e9551210f976@kernel.org>
References: <20260622134018.817508-1-guoren@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Mon, 22 Jun 2026, Guo Ren wrote:

> From: "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>
> 
> This is a port of MIPS commit 9f3f3bdc6d9dac1 ("MIPS: smp: report
> dying CPU to RCU in stop_this_cpu()") inspired by the Loongarch
> mailing thread.
> 
> The smp_send_stop() parks all secondary CPUs in IPI_CPU_STOP, which
> marks the CPU offline for the scheduler via set_cpu_online(false),
> but never informs RCU, so RCU keeps expecting a quiescent state
> from CPUs that are now spinning forever with interrupts disabled.
> 
> Please read the MIPS commit mentioned before for details.

The MIPS commit message implies that this is a concern when 
arch_irq_work_has_interrupt() returns false.  This only happens on RISC-V 
when !CONFIG_SMP.  So I'm curious - were you able to observe the 
failure on RISC-V that was observed on MIPS?  

thanks,


- Paul
