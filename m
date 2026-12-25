Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237562;
	b=tKkRBAkc/UgdhANvLHh2iF/caM+gGRNVWsVTIclK5LNs4uDfiFxWefO0o4TCrGDGqmvO
	 oQZyh46KZ/kLP+63D1yJi2fg4gp2h0AHbhKKA/jA0aW4ze7oVdjK6df3JQGP2g70i/1r4
	 FRC4kU7dlg/Lqd1TgDAUTZusL2chy/rUuAhbBA5s8LqudgjdKOKLgdx1/Hvub3Ygoystq
	 LsCZml9qtrHbC8YiXW5VU2nEQkzqNfkK0rtDPm+Zzcg+spRzNsDmhYX4MjVSABDsTwbRZ
	 iLL7Nt4COZsLTCxMmdwFNgRkkafXNvTzIBFhhgOrGyH2a8YaEN3cWrJQohYWEt+e2Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jgowUUesBOPfDyG5456jISNJd75nAPjulScK0Uj7R4s=;
	b=XLWHaTgqQkodoiiJ6dlQJJeaU86Tz+2utUHR0kZDx0yRJNhx6WPAk9ZUukUG1zW/GGWo
	 Dh42wTi2QtOC+92g9b1kbEyuZOc6hyrj5/ak5GXUBT33m/3NNbGK73poO0O2a5qgVRlkQ
	 NyfOZ9mqaOnyOndj3wPx6/5jmh0zeRp1QWsufusetwaORgBzivN/DkRHIt8h1S4M+0VKL
	 jUp6BjOc260AMlu8BNgkZh9IzWUkwkO8SM2/gILEaFTYRItBG+2uzgxEOwicXiXPNdqvd
	 k9WZqWRI/Qy9pl2NBylOvfjwh3puYCKFC73zem3uPJBZucOcoYy6QspzojdTBIgXwaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyoDoWFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EAC606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 22:26:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DyoDoWFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957AB1F000DD;
	Fri, 25 Dec 2026 22:26:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237562;
	bh=jgowUUesBOPfDyG5456jISNJd75nAPjulScK0Uj7R4s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DyoDoWFKig2kfNtRj7k7arTcYjumnJ6rOOQ+nEB74rAqWf+XswCX/XDCVRAVv2nEi
	 muND8bjlP5RL/6Hk0mNioEDcub5Ty87QtLaY1SpManL614dVEOpVGGnCU5lKTruCPC
	 +E8wPb6rcmxoOZNxYKe49NhIi8+etJjjtOmgRZcqm4rvGYc7zNnvaUHSiUJ4h6fuoK
	 FsppCmefcsT/R1KzIAg2aj+oUxy5ElyUDnqxFEcOCntKFQfkLWmmwyayBi2zi9122Q
	 m1itxkP2X0MuQMvi9Z63oftzznyIyPz15vbW9830g5WlDYWZJ6LnrJ+odDeQDOJXW4
	 UkaHcf/rZwfZQ==
From: Sasha Levin <sashal@kernel.org>
To: Chuan He <riverhe1001@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	amd-gfx@lists.freedesktop.org
Subject: Re: Backport request: 04cc4aa3617b to 6.1 and 6.6, 3d8c6f26893d to 6.6
Date: Fri, 25 Dec 2026 17:25:50 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0003@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAD7igARKCzgR_NKb9SuXy5hXTpHQ+EmorRbUXL7AgVF4UAt+Sw@mail.gmail.com>
References: <CAD7igARKCzgR_NKb9SuXy5hXTpHQ+EmorRbUXL7AgVF4UAt+Sw@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 25, 2026 at 02:13:30PM +1100, Chuan He wrote:
> 1. commit 04cc4aa3617b0ed67e859f91f09de5d896a46f3a
> ("drm/amdgpu: fix lifetime issue of amdgpu_vm_get_task_info_pasid()")
> CVE-2026-68245. Please apply to 6.1 and 6.6.

I'm not taking this one for 6.6 and 6.1 as it is. On 6.12, 6.6 and 6.1
amdgpu_vm_fini() drops vm->task_info before it removes the VM from
vm_manager.pasids:

	amdgpu_vm_put_task_info(vm->task_info);
	amdgpu_vm_set_pasid(adev, vm, 0);

In that window the lookup this commit adds can still take a reference on
a freed task_info, with the xarray lock held. Mainline has the other
order since 74ef9527bd87 ("drm/amdgpu: track bo memory stats at
runtime"), a feature commit that is not stable material. 6.12.y has
carried the fix unmodified since v6.12.101 and has the same window. This
is from reading the code, nobody has reproduced it.

Alex, Christian: how should 6.12, 6.6 and 6.1 close that window? A
stable-only change that moves the put below the erase, or something
else? The fix waits for your answer on 6.6 and 6.1.

> 2. commit 3d8c6f26893d55fab218ad086719de1fc9bb86ba
> ("RDMA/mlx5: Fix implicit ODP hang on parent deregistration")
> CVE-2025-21886. Please apply to 6.6.

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
