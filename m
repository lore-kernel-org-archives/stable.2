Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416692;
	b=MNTNc7UkxWeE2RvTcQ3SMmr5zwJzMvPs2rAdSnpBB/dsR4ObsogFstY9lrzum4cKwuid
	 OZH+Ur8+M6yY245x4owklx34hS+HSCI6PeDxmi6ZCxdaEPDW6CB1DBRzXRbVL63H9+SvE
	 JnWzDKMPSxx0V9gmhI8kwM2YKlJ2VRvDPhI/sKMCOJhVb25P1iw/RIgbnAhp3k2+wSiIz
	 LJXUcMhaacs4ZR6e+P0dw6eglCqJCiZWItcQx/h+OfLrBId//8uKtz5wDkdNDznVpAo4C
	 O+FM/FN+UmpNhXVGZ02ltVjd+Zhxb+qFa9ue9tNLEJh8fnyj5gdZbdzCsUipSfph7xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416692;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=VN9sb8KAWys8KOKZl9MP22WZnRYpMB8QKgaPvrxu6bM=;
	b=NBuiWhwJjeBmW8Fs1Kf0g8U7n9226wxQgsIKMbVB8SwfCsczk3swUU4u3ssQp/aAZhWl
	 txzo9yjg3AfVgFVQwdReREQ42VYSaGIkHhp0DOGeG/bUaRgc3MN6wVtJZihTmvWEKwEtn
	 CnqXKGoyejyY09iaJ2DAlKdB11xZ9XOLF9MiI55/qwDYTshsRTBiOMfmPjb9La+ASm0Av
	 hBg9CTPoStHlX+3y5pP8WrR9GhOT3ti9hz4z93e86d4+zJNw4ej30KpCKBkR0j3yX+xIo
	 nQUprcpM5Lxvze9A6dAR3jfkeQ/d4QugySybAZjVR7Nr9/yphfzEkLr+rdST34rpisA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiKSedRM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1304F606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:24:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UiKSedRM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46EAB1F00936;
	Wed, 16 Dec 2026 10:24:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797416691;
	bh=VN9sb8KAWys8KOKZl9MP22WZnRYpMB8QKgaPvrxu6bM=;
	h=Date:From:To:In-Reply-To:References:Subject;
	b=UiKSedRMR47OoiJUlkqL4cZ5SMRBnc89hzdzchrMOWr0HCysIvJKKmFJRZTPDe3Ui
	 M53HEO5V/G2D67Uh7WA54SvxbKjvh+Z1hRMWbzCXPV5KEZ96KFHIt6pAeTbw2G7CgY
	 Gn6wDR0JMMRY8EwOXGcLXqtCQywVLesF0AXy8nIxWdLblOYNxUmNOqeuZpN0WrVpdX
	 i8RwMcYqCyCIkJdJmhz+IWl68IA+Ayqn+hm5k8cAQwlaA7STr2nufUcQepHJdo7+Fm
	 4MA2hR3Y9XQ+t1kMlz6YfHtN3FarmdgPKZF/EJ8HtpZK8qbFEcHypEVFmT++4Bj/NW
	 UCmgx8mDaRnsg==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 86A38198003A;
	Wed, 16 Dec 2026 05:24:49 -0500 (EST)
Received: from ams-imap-11 ([10.64.2.31])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 05:24:49 -0500
X-ME-Sender: <xms:8GYia1Y3nBUHP9XSo-7vq6Z1lNhwwrddL86vmdTX8pG_BEFHROF90Q>
    <xme:8GYia3OnEQANnufwdxwBoPGvDoDeZiVtPbJsGbqNFZMm616GaH6k4KHyGdmCgMLLm
    p49K6jagF1j4EaTro7rvpadvUkjv2RvCROgx_JYmaL0gFzFnmOlna0>
X-ME-Proxy-Cause: dmFkZTFeEToqCP65ZaUzKDsm9lDYd7hIU/YFKbzoj7r8gshhMw2F62puWPp4cEaUGf4XvX
    B1oJuOLSyhzZyvTjfDOODXxOn5ml9g54clPvMD8H1BpyKmVCU0ct8j7fl+u6ceRQsz6EHI
    uGYUiKgIdR+3itnCPULGTTxTs7fTP41STZeBAnm8JsEI1cRuMd77BQrnnlvOPDSFNKYTe/
    VPABHbxz/e0sLvX6p3438P35zue+q1H1Qdz+14tXG8xqEgbsXsmw0gRsQxN0psksd9tZpK
    LHXEgovKVI6noajMWDL2rqkuxr9wIvE1/EI26Vn62pvGmliorNWk1KG1ZqmtfN9ATl+EBK
    nIJxBYKN8qWjupIYV7TSe70Z7QO9gHz6TEnz5Qbbu8ksQFWWkel/VIVngp0FXD7QKZjMAW
    hfveOIMNlib1TA5NXHd8RhFtm6KnFNUJxK8inDEVba+d7LpEpQ4wekkmAdejXiOjjac95r
    dxhlFGiATjSYqRZ2I5UmtETrSxfsBYRiR3CHS4xnTHPV9EhK3finR7EKsz+MVhGDhuIpHC
    YvtwuhLFHmbz/5EP9vSodf0Xag8EYWyFbRKUTriQNThdzD7usxLcmFnOsnOMc0oBCQz5fA
    uf5fmHiQcV1pRrOKb5NaoGJbExOplnCvtcGMqvmiRusaa5lL8D/2WSpB4RnQ
X-ME-Proxy: <xmx:8WYiawEgWwNcLkDfD3g8SUjljEi5kV8A6L7rnz9oHbmZwExHeYaT5A>
    <xmx:8WYia3TPU9OcC794fTbIj3gDgWK5aozUG8WUfaaF3e-4gwPndja6QA>
    <xmx:8WYiaxsKyAehXu4pdR648AbjlYsKXoju7jUF3qAmS7RH7AmQd4X-iQ>
    <xmx:8WYia-x6vGEFRGwv8JV4-ZD9okbIX1DITCfhxSLHqLXin6S0eBRULA>
    <xmx:8WYiaz4R1cig8Ua6yfRW3Ajn60gmUVHPjAk7AefZDWa4GOQPINY_cfSF>
Feedback-ID: ice86485a:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 6AAB4F80093; Wed, 16 Dec 2026 05:24:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AFjz3ZuJ39Bo
Date: Wed, 16 Dec 2026 11:24:26 +0100
From: "Ard Biesheuvel" <ardb@kernel.org>
To: "Sasha Levin" <sashal@kernel.org>, stable@vger.kernel.org
Message-Id: <a184fed3-1689-4145-9428-eefef7739134@app.fastmail.com>
In-Reply-To: <20261215213541.2597780-1-sashal@kernel.org>
References: <2026121557-subsonic-askew-f1d7@gregkh>
 <20261215213541.2597780-1-sashal@kernel.org>
Subject: Re: [PATCH 6.1.y] efi: Don't destroy runtime workqueue on efisubsys_init()
 failure
Content-Type: text/plain
Content-Transfer-Encoding: 7bit



On Tue, 15 Dec 2026, at 22:35, Sasha Levin wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
>
> [ Upstream commit 7fdccfe74edc8fed4d11bd9d8e23d6442df393a4 ]
>
> Commit 98086df8b70c ("efi: add missed destroy_workqueue when
> efisubsys_init fails") added a destroy_workqueue(efi_rts_wq) call to the
> error cleanup path of efisubsys_init() without clearing
> EFI_RUNTIME_SERVICES in efi.flags, leaving __efi_queue_work() passing a
> freed workqueue pointer to queue_work() on any subsequent runtime
> service call (for instance via the rtc-efi device registered right
> before efi_kobj is created).
>
> Furthermore, since commit 13c6da02e767 ("efi: Allocate runtime workqueue
> before ACPI init"), efi_rts_wq is no longer allocated by
> efisubsys_init() at all, as efipostcore_init() allocates it earlier for
> consumers such as ACPI PRM that do not depend on /sys/firmware/efi.
>
> Drop the bogus destroy_workqueue() cleanup from efisubsys_init().
>
> Fixes: 98086df8b70c ("efi: add missed destroy_workqueue when 
> efisubsys_init fails")
> Fixes: 13c6da02e767 ("efi: Allocate runtime workqueue before ACPI init")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
> [ sashal: Adjusted context in efisubsys_init() due to the missing 
> efi_kobj = NULL assignment. ]

Thanks, looks fine to me.
