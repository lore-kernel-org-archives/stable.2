Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092189;
	b=uqH54B2qy8S/VM0BSzkM445qEqV+7u26kApqT9y0IVbzjzd2K3HVMoOxP0VaAbF3uhZz
	 NUZvGPxPz7Xth9U63OchPtvfmUDAoQYstar3qK9W/V7MfpF3DEX7WzRUY/0b6DTJDoTm0
	 Yxw+WaLIjggz1r2kMtbey7Ot+RtbveAHoVqAO7vX+FO8jvp2DuTgf73865d8Tq7FzMld/
	 FZGsIgOhZY2h7mqTEwRvIisxJQLi4J0Oc/qJYklJ+adKUIZuwLk8TLlt/WGgqp0TRvJgO
	 kFlQlOPNTxG/s+lIM3e2SqkRqQYY0DmsnOuAfF5kQ0cGuAjJZ0z2exfwRMGUs66kegQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092189;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=Kw4FMjAwv+XfM/KJ7+s7sJzjTS4CL9UAdWjaIdX+Ih4=;
	b=EfHk0H8yWXAneMCjczLkPybfKq8BCrVIydCNfMNBTrYK3ekw5boEy3sUlvHLi1uIP2og
	 gc03DEQLzitNayk4bQ8tGpuU4NYQwvCVShrrYF6A0v6SpBRjEOvS/FMFMwRAjIkQJy4kD
	 OKzlcI8CdGyK1axwMOcnhMSnV48cB0H+ZFE7+uZ0hf2Bd2jmc/0aD18I7huTY8LztOJMg
	 iQmkTuETR69ydn7nnDVjyvRv9rd8dSB+i4+YsDcv5oDQp9lJPZWu0VIvaPp8MVHp4F00K
	 m1Pis4SaFxZZg9EMbYrPgPJzUjNzMuLjGiagSuVibm1RVt7LD/qL6vy3zbZqk7evP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=a7snv.com;
	spf=pass smtp.mailfrom=a7snv.com;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DBD1606A31F;
	Thu, 24 Dec 2026 06:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DBD1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=a7snv.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=a7snv.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=a7snv.com;
	s=protonmail; t=1798092180; x=1798351380;
	bh=Kw4FMjAwv+XfM/KJ7+s7sJzjTS4CL9UAdWjaIdX+Ih4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=Y41VQkNK6uAM5I4vKrPq1m3CvsT899jXLYIiDjKGfNIU8Vmm9U0ugtdhvBedU4xo/
	 sGNdfoFpwnhSsvtP0uD0jF+dHgin79/Zp87faOeloQ3TJKpc1qJwFwAysC5wdSPSec
	 GVDc+EuHeJEmeYNnSY0FWsTBSktehwGPivFEGYb92zhtUkv64Np6KMWh9sbnyCpsN+
	 aK8O5XE08LOrdkSyRLklS0tHj+UP8f1FDL1NkridoW2NpKtLAIkv8F9s4Zu1TCfd4r
	 oGVuYmb7Ep+3xDjWhAZZZyPgGjiOiAaQPPCcgwOLVsC3APwbhDNSj/Z+Z7xLalZPGP
	 iu/BtXUJoZk0Q==
Date: Thu, 24 Dec 2026 06:02:56 +0000
To: Sasha Levin <sashal@kernel.org>
From: Yun Wang <arsenova@a7snv.com>
Cc: stable@vger.kernel.org, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Luiz Augusto von Dentz <luiz.dentz@gmail.com>, Marcel Holtmann <marcel@holtmann.org>, Bartosz Golaszewski <brgl@kernel.org>, YuanZhe Liu <25031212351@stu.xidian.edu.cn>, ZhaoJinming <zhaojinming@uniontech.com>, Michael McAllister <me@michaelmcallister.org>, linux-bluetooth@vger.kernel.org, linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [REGRESSION] stable 5.10+: hci_qca oops in qca_close() on unbind; please backport 21139b3ac62a
Message-ID: <fUgtS-tcQoRrb5UvMYdP9ohb8Ff7Z9hEDrVubSBXu3eQPyaQrX6SCBsuw8I78f5ppXyBJ13XbjPBPtXk0Z0r8pT05hLBs_ihghpdAGqGNG8=@a7snv.com>
In-Reply-To: <2026-12-23-1-daily-reply-0005@kernel.org>
References: <20261215115054.4052254-1-arsenova@a7snv.com> <2026-12-23-1-daily-reply-0005@kernel.org>
Feedback-ID: 235448903:user:proton
X-Pm-Message-ID: 53dae9698662388e06e69ac83ab770dfe85dcf10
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
Content-Transfer-Encoding: quoted-printable

On Thursday, 12/24/26 at 11:41 Sasha Levin <sashal@kernel.org> wrote:
> On 6.12, 6.6 and 6.1 it still conflicts, since they lack those
> prerequisites. Could you send the backports you tested for them: all four
> for 6.12, and the adapted follow-up plus the hci_qca patch for 6.6 and
> 6.1?

Don't worry about it, I'll send the backports for those. Maybe tomorrow.

Thanks,
Yun

