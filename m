Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185383;
	b=MblutQMZk81aWBqSpIP92ebjU8eHy4b7XAHbMEHRS8Y96pHvjgpRxffl1UgTFCPI1s9Q
	 BYx7E4jEsGC5lUVvbA878UHl4u9Ll4ms303UeWiaOA32rf+iRALz3KjsXNJ54BK8GVuDY
	 B8cYrwk0Wjd5N1GP9i31W2yZbmuTX2o4OI0GIpjZS/iWq1D0xLk9urBqdrRLVc4NSRpep
	 imwtPVibQa5uKFsqSczz9SnGkjgR3tH1VpVmihaoc8bM1GGC4S8/RV7XM8Z/rO0HmdWQO
	 rCOFbu8YCWQx3hLwbShNOpm0nNxeZNchugJXMyrYb+2gFsRReVh0w6vOyCpClmf6BVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
	b=EB8G9+eL/OY8su3DwBcm+tpvy4gYjzrPVotmBA4myVaRKhgLxMmOD8kMPqbgvjSKx1VK
	 SBGTvBOhtOGZwXNQHGwNtnBGg/dWCDMUiQGAU2vmdO/YmVjwbV7uD7ROtjqoMtyMMKITb
	 1SuxG3lkAl3I5MGyf0glKaC3wAVIIRSr6A6nfwwm7WZ6MJgDGrCur081Ph8DkVnKOCxjH
	 zyFTIEAAml+ZpZLs8vdTK78ww3aqs/VwyKd91e8hHspZkrGLBhUmLvLM9tArbfsMXWUFR
	 kJaZQD1JuurOsPbdUSBmxINlxUWS8mAnmFAjiwxk6OR1XYlOpz3MGSH/sM43IQEnJQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eEZdiAGs;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 833F2606A31A
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:23:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833F2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=eEZdiAGs
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ab5e64742so7611516eaf.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:23:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796185382; x=1796790182; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=eEZdiAGsaIl2L+VKBHI7LN2pdYJJNkxM9iTcWS13dRpl6Lvczd+wFCKvFRvizCXRuv
         uD1atbUYDC0aldKMiTkHLm8uDvq+rqvy0WhsLCz9+B5dc1v/Al3KOliVPUfPw+ZABzNr
         MnS1Q4XMjXv70BocuN+SHwVrXvskWa0tsLTA4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185382; x=1796790182;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVIuH0j+U5MruzWUsyT4Ku3W/P377XKHbICOU1JvJls=;
        b=QG7HAHJLO8fa4etlOo+XHVoCyQW5JGnxsCsLRixqUVD9nm9tRZ3PEcTeeRgFebpQTL
         pvwJDesnhVAcFo44lI33XTfl3Tr8Sg7VxzPt8ruIcYr4jm36em49a7c5VnAMmThYFZcL
         B5J1+k6k3MIOt+IS0iFEGxH57x18bYG06oB2l/aO6eRZl7u/wVYeUbo8wsOw8FZt6n7K
         WP1gFnWC9U11Q9vhJRKiRrbOxj/piwAL5gcl9eFMSNvyZIU6noCVh0dS1+vDyhseKGTo
         8Y+Oap/j6gxnfyrb9OmjkWcPRDNitAL4zBjVkZWFdon3qg/HwzcNaGSEOkvqt4M983M0
         2x+Q==
X-Forwarded-Encrypted: i=1; AL+hErGXsDMiJn209aOxvirn/8JIWIykIzWQWUJmAgDpF0tce0vbHGb7GrQxhQHQCvnWkT+vQDxPqUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z/q99LFrE7KUmlE98HrAlgr8OkRW8FuqXOhBGnZilcjBpgf1Z0U
	dB7Rj99IsoPpLuvlf/S0qZ6BOFr0XMd5WYxGS1lNsuTKdbvon0bNHtCzvgRhjbDMfbgHhEyRmU3
	Le5A=
X-Gm-Gg: AZFdTZc2t1FBVggLWADmZHl+OyFZYBUmYzjs0NkITUBlJIx7zAt3Wukjvl3REUBcJlm
	htOQyVr783mZf90o8CQ0skSSo6WCPG8lkJs1IsAoFtJZP0O94UEvD/mmvReSdHCJhqFGPvwxCwY
	kwzP/HgvE5nmZmBT90HIKkgVDY1rbBGbj51ylnN2J9ejWUO5oWx8sIhjwM6+cR9N7AN6Qjf2kcK
	zRJobbhjbfPNf5fCFXgIIHk5wAGsjRlwyaeZxFcMt+hBZwdd3E0YA4hDmBXMM3kgqBBkiMuAeMk
	aYHukLSyayyvkCN2n7gTn0OhnuwbK5H7GOxyiiVLdwXt4uZwQ8B2Qk6PbRhh+UxXWrxRwIbLTTq
	lSwhL8KgDYt/l74nrFR+RS4tUZAE53FAehBHCX3YhDVaiADBSrhsC8ZmmEvoj1U8PjWLKCKIBHR
	jrj480Lwx0ph93kXVe1RJtxXFHDdWzA6Orl1i95IRJkVvSIJkaEFbEoYb8FXXMoFIWEblMpr+RF
	cfzVhwTruLEZpbyI6haIxIFLeRRAuVveWJxx8d6VVcCAq6m23XaC35uQMMOAuzF6CITdFH1XlGb
	xXgHvZWiEQfm2nCVFjkJURm2bPkpQAGdkNiRshBskAAAGM2xsueKG8C+UmLYveALnFuqGyB9neF
	NpuTK16+q
X-Received: by 2002:a05:6820:2204:b0:715:453:c6e2 with SMTP id 006d021491bc7-71b3956c219mr35479303eaf.33.1796185382459;
        Tue, 01 Dec 2026 20:23:02 -0800 (PST)
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com. [209.85.161.52])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5edc52aasm36389242fac.4.2026.12.01.20.23.01
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:23:01 -0800 (PST)
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71ac798b8bbso7484943eaf.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:23:01 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEFbelJ/f+JeHganmhFxm9yR6KEJ9c3TSC6RIF58SfC5xiPpHgjHQqD89AuGeSusw1IucrI2TM=@vger.kernel.org
X-Received: by 2002:a05:7301:923:b0:36a:1709:458 with SMTP id
 5a478bee46e88-3856f859121mr41729196eec.27.1796184956334; Tue, 01 Dec 2026
 20:15:56 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112523.643035-1-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:15:18 +0800
X-Gmail-Original-Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
X-Gm-Features: Aa3M54oB3SNvRWXVxMB1wJWw_QSZJdD9KZvUHLWHP-KyCJv0ZbljXelYq5XMSQs
Message-ID: <CAC=S1njmYg27DqJ3VkhSHUN8gGG+jz0USqqYLfM=X=JKTw0dGA@mail.gmail.com>
Subject: Re: [PATCH 1/1] soc: mediatek: mtk-cmdq: Fold the PA low half in
 write_pa helpers
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Paul-PL Chen <paul-pl.chen@mediatek.com>, Zi-Hao Huang <zi-hao.huang@mediatek.com>, 
	Olivia Wen <olivia.wen@mediatek.com>, Chen-yu Tsai <wenst@chromium.org>, 
	Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:25=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> cmdq_pkt_write_pa() and cmdq_pkt_write_mask_pa() build the WRITE_S
> target address as SPR << 16 | (arg & ~BIT(1)), but only load the SPR
> with CMDQ_ADDR_HIGH(pa_base) and pass only the register offset as the
> WRITE_S argument. When pa_base is not 64K aligned, its low 16 bits are
> lost and the write lands at (pa_base & ~0xffff) + offset, while the
> packet still runs to EOC without error.
>
> Fold pa_base + offset into both halves, so the SPR gets
> CMDQ_ADDR_HIGH(pa_base + offset) and the WRITE_S argument gets
> CMDQ_ADDR_LOW(pa_base + offset).
>
> Fixes: 40dc5bbad63b ("soc: mediatek: mtk-cmdq: Extend cmdq_pkt_write API =
for SoCs without subsys ID")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/soc/mediatek/mtk-cmdq-helper.c | 9 +++++----
>  1 file changed, 5 insertions(+), 4 deletions(-)

Reviewed-by: Fei Shao <fshao@chromium.org>
