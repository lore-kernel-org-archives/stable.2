Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796401732;
	b=PznjtToIZ08LXQRLtDfhxjRv1XwbQIanL+yKGNQGBE0YCSxtNRI2Lt3jE22TqtVBSjsK
	 OH2WJBAI9/dxlezAmVVoVs7mmPcu6Z/5IV1LpLLa7BPAjL6UoHeOW5rct6jYkVT1mJpkO
	 4G2cPC99XZVALH5pil+6Sw/ScevFc0DFjlNFbpHtCEaj7y2AlkOm/tl+mRQnYjDooC4aE
	 IR0CL6V1l+dzveMzJurpMUVlDS4kaOnulZRnZzZtTVtRg+wld6VpkmvjPPpzo3UdMimj5
	 sW03PdDiGJH4bgI4u8PkEQYiGd7NEyEoHIxsGKW9+j0AMa3aNOBxrTP/EdzLXJ42+oA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
	b=wv4fHjPDwJkXlTkLwhK3+r1UJ8yA/s7xLP7HsI2TWgE6vYbtGHzc67Kvv3I0KNUfT3KN
	 DTxKYI+paxeeE32pHBrVAawH1/HsEmjgN7NcjoL1wWgrCGduE9smMj5qTQoJUAM66MLj4
	 1TlVvnHKJcr3Hf3xOf9euDY+iuJIg3wKy0Hwr7gTYvrJQwch8ANAPNJbgRTHxeYfJ2tNs
	 i10Y/q/BYTMc+VEU/riZ48AuNFFyqJ2i2PYk2GPTttC1lR3v241JSh3eBfrHbiAE5EGP6
	 UIPmApk2e+T8ZrRFmljcep9df3ablRBVbBr4Zfia27BhIFwAQVxmHlqfQqjAuhZI1pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VyhIqRna;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F32E606A696
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 16:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F32E606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=VyhIqRna
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67bee1f693bso803511d50.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 08:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796401731; cv=none;
        d=google.com; s=arc-20260327;
        b=YYu6JsqLBUGGky//XMGeYNZ1L9O32XEwyL00UHhayDMjqmHuNNOWlMqvpNqldjZpOm
         WLXfj/YFTFjOKaxS1XfMVzWWonmbc5khp/9Z530G12hqiD3RnPJNB4Q3CpOYiRoq0Bei
         oX7bNx82fJ3vayMgmQKE3q73Y3Jo0X6Qo8I8SXoZ6cfJAfKpPle3wbX9yqUyHgTSu7w3
         TMCG5vXedqUFeORKz7smc52azC5I5QPvRzRCC27P56yygOq+5+H4twSvyv1g00UGMZOJ
         N2DIgt1r+5h4/KeFdDIu4jzGxmQhvYg8/hr+gNbMe0OCLSnz+61pxOLx0m8bniMqT92K
         XTqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        fh=jx28F2ZqDtRcz5o+QZfiQqvIP9BrBH6mN51DjJnG1Jw=;
        b=hjYg6r3StRZVMrKq/O0Re9vLFJmnym++o4Uk4RFAIa/F+IDPGYIida1tT3hSI8sM12
         fpAAjhG9DdPHfQbknJ/aglnpsAdeXq2bB4g4u5MwG1ZOa4QKAtBmYBnG49p8lPDBj6MD
         QNctih1rkAb+FIrFPvKKHZUjdDxrQyAr2zceAvaeuAcsJmDlSKNJHzjnfFYycGocJndF
         un6OhG6GiWHY64ym57VIpaBhTZixtIox8NZgzA5G5dRTGWULHX5GpqtBjjtzfU5ZEeHn
         nAeAgPTpcFOTMFIV318r8/uOCMBqPA1PDvQivZ7EfM+7JOs4f56tChQ5tUePXkD1rJU8
         Z4pg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796401731; x=1797006531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        b=VyhIqRnaLVZMkOaPW0Iw6VS73CGTGA3eHhGSyv0MJhzQq6MXU0JoweBq0YyHnyixu9
         W8lhgI47TiABNcB+a8TraxLjIV3+LdIS6xVcCUy/wq/ZYXlo+Vp3x3QD69jAUZAku41z
         XpZT9MO6BLjebk92KvHxJLisujpDaipiZ5qdE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401731; x=1797006531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SXYG9wJfQ0ZzFO7nT2KbMYw+MyvsILmr4lfMAht9Tsk=;
        b=UgkQ6rVTb6fRZ2Uc+6uyx2ldtSkZbYJZlICqrLkEHY2Mxi5Jw3MgPCrjz6BVTe+T7x
         Cpae5YiihKwNP1rVScPDZCPePRk+6LQtNFJW3n5thB41nCJagZWOu9ITAZ4VO5T1xNZ/
         9OMZc7cKa6pG+KHt3eBpbnKk9u2Ldzikt5bYZNC8ItwfumUXXEtouwRBi7LHamSG1jjY
         uxL/q7OYDC3JjyEaAhSK6enQE6croL2o4AUP0NGfYuqzK1p6f6ERpK9GfElQCmhIR1vW
         rrzpj+BhXxhopeJW7/zYfDfGzIoXshM3Ce9tVBv8djL3HOq1OYjLu/LNPMKkwF5ph8lT
         ZirQ==
X-Forwarded-Encrypted: i=1; AL+hErFu21xkc32bVXgFpiEgdIIYcvt32J+Vq9ZC006ebqIMM8XsALeg9GLRO99KbPFrs+UfkuOn+ho=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdYhIxLB5+olsqdITNF35VwYGYfNa4by0cGcmGU9eqEEhI6HLg
	UQxQ9sOkD6ybE5DehgzLQAcPLgm/KljxnkvktzPLAjY7v4tNe1TOwSrkMKbRYCgrzCN+aaDPNQL
	R3gTmNZVfXtrL4Ax+3UnYonPAPeWk9tYYzBzWaogUc5H/azkbZHiUtMk=
X-Gm-Gg: AZFdTZeY1AfppUw0OJGhqv/h5wczUnZS3gLjTRKD9/O9Vicx9bB+OhZumhRWXcNWxek
	EP1i++auEE3iRau+sKt7BeKrLXBVmWCigyMErcBcBW9rcQWWOYcVyCO6+MGPhfDTVznENvlZG7O
	JHyoWCoS8ofvh4GdUGc8M0a/dShlxejwq97Z/N5Lc1AJbCR0HglAbLfIobv5GD5hBUHXfXvdu8Z
	eFxchgioclXzh0vpYZT1z+y5H++28yDCFfTXC4wgngQUnx4u+xNNhE9/0Pa8kXOHNTwvzxiJI99
	Sk0x6VPo+Etn/QWJs4hiebfBfz4pW0mYjZG8P8q0+WDggIDsgy1SWE1DWdF9xVUwOxv7jRPYc8i
	wY/S/k3B7nB2yeuAkaZtRCRc1RoLCFWzQfruEMAVA7zmtuspWxn7qEF+MFz+YpzgXdaY=
X-Received: by 2002:a53:ea8e:0:b0:676:7f47:5e19 with SMTP id
 956f58d0204a3-67f724721a4mr1021898d50.93.1796401731150; Fri, 04 Dec 2026
 08:28:51 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120174231.2024897-1-dario.binacchi@amarulasolutions.com> <20261124201357.3497730-1-arend.vanspriel@broadcom.com>
In-Reply-To: <20261124201357.3497730-1-arend.vanspriel@broadcom.com>
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Date: Fri, 4 Dec 2026 17:28:39 +0100
X-Gm-Features: Aa3M54oXtM4wuAprYPgrBsCBdXsJQ515gDqLYR104_T48XLGi9wSYILp15HepHM
Message-ID: <CABGWkvo09cN78YmeW7+LVuHEs0rzV3GiWZCyQwug8nrh2p0KFg@mail.gmail.com>
Subject: Re: [PATCH wireless] wifi: brcmfmac: fix use-after-free of the
 watchdog task_struct
To: Johannes Berg <johannes@sipsolutions.net>
Cc: michael@amarulasolutions.com, linux-amarula@amarulasolutions.com, 
	stable@vger.kernel.org, Abdun Nihaal <nihaal@cse.iitm.ac.in>, 
	Benjamin Drung <benjamin.drung@canonical.com>, Fan Wu <fanwu01@zju.edu.cn>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Matthias Brugger <mbrugger@suse.com>, 
	Runyu Xiao <runyu.xiao@seu.edu.cn>, brcm80211-dev-list.pdl@broadcom.com, 
	brcm80211@lists.linux.dev, linux-wireless@vger.kernel.org, 
	Arend van Spriel <arend.vanspriel@broadcom.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

On Tue, Nov 24, 2026 at 9:14=E2=80=AFPM Arend van Spriel
<arend.vanspriel@broadcom.com> wrote:
>
> On Fri, 20 Nov 2026 18:42:27 +0100, Dario Binacchi <dario.binacchi@amarul=
asolutions.com> wrote:
> > The watchdog thread exits as soon as it receives a SIGTERM, also from
> > userspace, e.g. when init kills all the processes at reboot. If the
> > driver is removed afterwards, the reference taken right before sending
> > the signal by commit c623b6358088 ("wifi: brcmfmac: Fix potential
> > use-after-free issue when stopping watchdog task") comes too late, and
> > kthread_stop() runs on a task_struct already freed.
>
> [...]
>
> > Take the reference before the thread is started and drop it with
> > kthread_stop_put() when it is stopped.
> >
> > Fixes: c623b6358088 ("wifi: brcmfmac: Fix potential use-after-free issu=
e when stopping watchdog task")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>
> > ---
> >
> >  .../net/wireless/broadcom/brcm80211/brcmfmac/sdio.c  | 12 +++++++-----
> >  1 file changed, 7 insertions(+), 5 deletions(-)
>
> Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>

Thanks Arend.

Could this fix be picked up for wireless?

Thanks and regards,
Dario

>
> Regards,
> Arend



--=20
Dario Binacchi
Senior Embedded Software Engineer
M. +39 328 0625246
dario.binacchi@amarulasolutions.com
=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=
=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95=E2=80=95
Amarula Solutions SRL
 Via Felice Cavallotti 25D, 41012 Carpi, MO, IT
info@amarulasolutions.com
www.amarulasolutions.com
