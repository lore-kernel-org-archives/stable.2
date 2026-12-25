Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798166048;
	b=2xj/k496R45FeZ9yxHrJcVMmxHByMKS5A44GxVB5OYNtddTjP0UBoWvbjEEgaFmSggE5
	 b/UIdmtJQRTwSgI4ChwryU0uwau121/z63Ate4f7hIW+hVS4PSexz25H2stCvwBmmqvrQ
	 fvjsfrRku0/LMcDJr9sHIttLC15YprPn4rLV+gvuaY2jlrCLLmsNJZ6HRrV6Awi+ligXB
	 WAYbmi0PPTAS6tUo3094PwDNueql1u2dnGSuhqV+rN6YD8VJ0W5f75hbVNi0yjg5Hm91T
	 rh9TnEOS0MgCag6uXSN2vjmwJtDreWzafSvWRiNaG1Gjz1LaklajarJYS09i5Hr/GCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798166048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Xw+/7czkyu6R4O6BE1kvxDR9kp7caXlukN3+ZGyO05g=;
	b=WJfhLLQ4EfMP+ESxHddo4puF/HahwEqOIbXJ8/m7Gl8q7kmZ+stXCn3Anf1uiWrYv2Tz
	 3HOp6135OuSWZo1fsXAysQ1oHsLmiUpwr0Fm+d2OKtNU9zpoy/2Mjp9H30SJoGyXoRX+i
	 E8Bnz6iYgndQbosn/khDiw2fBDxVDqfsK9Lz6NWxaqDbIFQgRI3c/h4ekiIrf+RX5msGw
	 ZBinffgw1TA3twLLiYvTi+0eijACWsTws79NNwl5mC4jLwBmUP2uY8pou8Rmg3It9H+lm
	 rC1tUv+eoUFbohvzSN8h1YFSrNQ+MlUdozvWJzojyHIxAF5vPW/l0CFy9G9dFzkzB9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8974606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:34:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2CDE1F000DE
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 02:34:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798166042;
	bh=Xw+/7czkyu6R4O6BE1kvxDR9kp7caXlukN3+ZGyO05g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ayEfiXeTsDs8n44r0f2zBp861u+Dv+R1oXQxsR4bzw6Lj5CZ2Bnprx8cJaycGzraB
	 wHJzKOMBLQjDKv80ANLAz0lP4l/r14tD82wac3zqXx1kwdYm0wte7fPk4rFd4umywy
	 P5mj2SDlTgNtHjNGPU+y0NihXbbQ094hDzyDQEUabcDTKihzAZ94ijEPTBMy02RD4l
	 Ns3f8gYKzda2Q3/qpmQFwagLh25oF/rtFINeOUBK0Uspm6xhPYgZO0gtd5hsqczLAW
	 8G18p8Po/v8gvyHeGccb5cJeSnb7Etym1AS28DsX9y6O6lBE3rt5vmkuHBJn6EEF9M
	 k/z+ftoShJU/Q==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so3995836a12.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 18:34:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHMHatAfftYLse/Qf2I1IMo4O/Lm9Y6gG1herznzIBEBo5kMRlfel7whaSTHgXuvr24OhYwd8c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGyDcj9rY13HpAbj+7skTw6Ch6/skhfxZT1iiryb8QECjMiUvyN
	Ib2bJX6QSun+YlNRvc5sIk53jGq8IGMAPzDd9lxonIfk0a+HtBuXtRCTSzhv9zDpP2qdAwFCvKu
	wekuyLX9Tg0lyUJRKCupjbNJrs0OC2Uw=
X-Received: by 2002:a05:6402:241d:b0:6d1:c40a:d1b6 with SMTP id
 4fb4d7f45d1cf-6d2ffabd32fmr6382366a12.31.1798166041334; Thu, 24 Dec 2026
 18:34:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224102628.1988111-1-luciano@lucianonery.dev>
In-Reply-To: <20261224102628.1988111-1-luciano@lucianonery.dev>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 11:33:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9VOXG75A4JxD=97O_yr0uVmDhbTbiMN-we6Z5TG1sN9A@mail.gmail.com>
X-Gm-Features: Aa3M54phYgy7JvqCRG7-UC9K5g2W9FhU_pweK_87o43QvaONXS5uwsX51N8rE10
Message-ID: <CAKYAXd9VOXG75A4JxD=97O_yr0uVmDhbTbiMN-we6Z5TG1sN9A@mail.gmail.com>
Subject: Re: [PATCH] ntfs: fix mft_zone_multiplier being rejected on first mount
To: Luciano Nery <luciano@lucianonery.dev>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 7:26=E2=80=AFPM Luciano Nery <luciano@lucianonery.d=
ev> wrote:
>
> Mounting with mft_zone_multiplier set to 2, 3 or 4 always fails:
>
>   # mount -t ntfs -o mft_zone_multiplier=3D2 /dev/loop0 /mnt
>   ntfs: ntfs_parse_param(): Cannot change mft_zone_multiplier on remount.
>
> ntfs_init_fs_context() sets the multiplier to its default of 1 before
> the options are parsed, so the check that is meant to refuse a change on
> remount sees a nonzero value on the first mount too, and only accepts 1.
>
> Do the check only when reconfiguring, and compare with the value the
> mounted volume uses.
>
> The bug was found with the help of an AI coding assistant, which also
> helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
> Opus 5.6 subagents.
>
> Tested in QEMU on an image made with mkntfs. With this change the values
> 1 to 4 can be mounted and show up in /proc/mounts, changing the value on
> remount is still refused, and remounting with the same value or without
> the option works.
>
> Fixes: 6251f0b0de7d ("ntfs: update super block operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
Applied it to #ntfs-next.
Thanks!
