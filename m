Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796185280;
	b=NPeoHlEtFMbQ1j5n4bQQzZ3EoP23gAZDRm3atMkVdIjYZ8Iv8bwUgY3AgcrnGSkgmG+X
	 xof2+HCVEE8q9hpXCmrDbc1m8YRn4GHlzeXiAOwZmSjlM7d9rtbLSg9Uin1q7LsuIJus8
	 bFJsnH+gMjmvnec0FwSRcO+UfO7dp65Dwi2dw65wuuChxU2NbTDsox9TetQHJWTjOhRpi
	 JeefbJtIyBf6/i1RDNLvIfGIrs2rYaOYbJMCnjroTuOVrusL0I68oOPxefaQwW5T8dsIO
	 6H6MwFAAttqM7POExHNy7qKcm6lprdCD3Mj2UwFalqdYds0VqEqMvccsQ8QFeTiWnGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796185280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
	b=yrT5e9Dm0K8m/RkkbDBMtBN7EZ0Ihj5BcMvr+VBzcylQt6+agVMTIb1U3D6KaxnW6Y2E
	 xNj9rrdF8xgFch3R10/tniSGtzy2Xo3EXFQa24awGFLDSrGUGpKfYea400N4m9/xdkzCc
	 JtCRkfzEGZ+mQJJoeRYBcOlIyKU/rCMqPZmpeyrgoiRS9VjFXpo9Xme9kH7AWtGcKtXNf
	 h536nXsEjFvmxhDMDiq0ar3bVtV68g332lzfI0GNnWhjS9j0VQ1ioc65/ykzXlNPeE0RQ
	 e3FAue8VpYDJGS8h7B4bEajC34t4s22HQvoJc0BJajNzCadJZXFHM53mrkk1xsm84DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LsZDlmKH;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08E85606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 04:21:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08E85606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=LsZDlmKH
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03920c4a0so76328375ad.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:21:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796185279; x=1796790079; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=LsZDlmKHFNn7BNAkNQk5CsNTuIZ0oDZ5O/0rN5OLAYPi+OR9vQfYBtTimbdzvOHVWQ
         AAGvgCoyaDJjuj89ayR/K7h2stS4ZRFgbj/hWsGw6Kt1mTYeTxKB3KlvAJcet5xgzeO5
         Juiti65Bc064v+Gv2+fkb972LLxNyk8obfZzA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796185279; x=1796790079;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nnPOPmHTqoQTionQki2HbOH8swHDZkwJ0AKF1ZZBd38=;
        b=ZKWmwH79NFtAz2S0NWjtH69vH5KoKDuCQfQQwgvd3i3Wi0BnznXyF32nGQ2Hqishre
         nrW57GbdDVshN2FBWuuBHZC7sB5ai8YUkihFamL5RuP52ksZtH7I7D3yuFdRlF7tuPoU
         jxUUSJbPyWEJg5LTUFa2Vr0BBcJOtEsK92XpLODkD/kwZA1qNQFyeDHSnGRX50ftVWmU
         RquIbY3kBNtgng2xU1INvL5DbWgL2HwBmjw86BUcdokOFhBnSUgyyDIVaBasG3/9peSN
         H3yAruB1wx9OveGVVb9k+DhLYGRsDV7B82KV/24mLjiqDIGgj3T6ArAWsoOv4mowVOuz
         vgPw==
X-Forwarded-Encrypted: i=1; AL+hErHY1miJ7hV+OoHJjfrg+iNOMqGw9PFX2E9gAJGuNl+Vyxby737K2xkHWd3mgAuKY3VGYUQFbzw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MHfWvWUIa7ueMxVsoZLDNIISetlQyH1MRBzuzc1wxqDw9ZKzN
	MKbPNmyuyqHSp5Xs7/Id7OnnLzTXVLuUQLPzSEuWvLAZZmVEUvq04G5E+ggzWU7rsLNa8rxZgy1
	SVlM=
X-Gm-Gg: AZFdTZe1/ycnq5KkEUyrtv0VRazAcXEXeYq8m+atL41ZUxWinAMI/myfPwAHznbVID4
	cTz5y+KfntrAbGNSCZgCJIKU5f8ZkqDC3yPrWFg8fNJ43bXm4DUSbjo+RU7gn4x+S0T4IaR3+0W
	kpMiU79OhwSzTN6dRmSFT6ciLLA5YujmpP5WjwpNkviXF/NPGoMZQEQ7ovo+BxlLht0rRZWo22S
	kmSuGRJfrbMu4p90hp5RtMKyQOqKFjyxBEB2YN3vTJsgEuy4FzJnNoTBAC+fJwXqXhIH5Qn7R0a
	LFxUnsbUonKrJxksQ1RhmTLXxbTW2k4KVf2uNRq+LrEosCrdL2/gxZiMINjFg/7niIpakTZMaUe
	U8UR2yJ10remr+sXsF3pIZvSxOkzdwWN4OFkQhsYcBO7+xxN/w++U8hxvDFwwPrxd+3LT7bcpgQ
	IvuOZCA5iYSpdwcGEH7gH9N0euJAGCs/PhFqRmiJHEl4e6+8PYtAgWYZJxc7mJc6jIUFtRGKMwQ
	qjNBbHclKuhrwxGNUbUyNkR/QICcFTwVJm5/Z87sQPMMJ5W2J6dhhTgyGVrgNvXaEo15GSWpKcy
	NUtwtKKU/qvgJsXkzBlcS5LTZfK7RixsaU3BlllF32SC4Sxlyc0RNbWcOH8RC9xcRw==
X-Received: by 2002:a17:903:1ce:b0:2ef:f37c:736 with SMTP id d9443c01a7336-2f03f172287mr396561055ad.13.1796185279247;
        Tue, 01 Dec 2026 20:21:19 -0800 (PST)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com. [74.125.82.176])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c1a69sm187562905ad.18.2026.12.01.20.21.18
        for <stable@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 20:21:18 -0800 (PST)
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386bd881d39so7146269eec.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 20:21:18 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERg+RwgMo74o9qIMF2fCnUI3MyfJ1W7Xt4ilRw98x+PIQaR68KIGhyZ3FuBhZKU/m6K25yQDQ=@vger.kernel.org
X-Received: by 2002:a05:693c:8083:b0:376:6530:248f with SMTP id
 5a478bee46e88-38570a3717dmr45238671eec.24.1796185277155; Tue, 01 Dec 2026
 20:21:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201112707.644513-1-jason-jh.lin@mediatek.com> <20261201112707.644513-2-jason-jh.lin@mediatek.com>
In-Reply-To: <20261201112707.644513-2-jason-jh.lin@mediatek.com>
From: Fei Shao <fshao@chromium.org>
Date: Wed, 2 Dec 2026 12:20:38 +0800
X-Gmail-Original-Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
X-Gm-Features: Aa3M54pyJorkQXbHYK8AAg-inN56YZWVjNlmKJ-osEY-hKYAcMm6T0MVjLCABKo
Message-ID: <CAC=S1niOQAzh7FDe5PFK8fpUJqDWkTzqf-03c3XLKyiNX9jWhg@mail.gmail.com>
Subject: Re: [PATCH 1/2] mailbox: mtk-cmdq: Add mminfra_offset to the error
 resume address
To: Jason-JH Lin <jason-jh.lin@mediatek.com>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Chun-Kuang Hu <chunkuang.hu@kernel.org>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, Paul-PL Chen <paul-pl.chen@mediatek.com>, 
	Zi-Hao Huang <zi-hao.huang@mediatek.com>, Olivia Wen <olivia.wen@mediatek.com>, 
	Chen-yu Tsai <wenst@chromium.org>, Project_Global_Chrome_Upstream_Group@mediatek.com, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:27=E2=80=AFPM Jason-JH Lin <jason-jh.lin@mediatek.=
com> wrote:
>
> From: Jason-jh Lin <jason-jh.lin@mediatek.com>
>
> After an error, cmdq_task_handle_error() moves the thread PC to the
> next task with next_task->pa_base >> shift. All other writes of a task
> address to CMDQ_THR_CURR_ADDR go through cmdq_convert_gce_addr(), which
> also adds mminfra_offset. On SoCs with a non-zero mminfra_offset (e.g.
> MT8196, SZ_2G), the thread resumes from the wrong PC after an error.
>
> Use cmdq_convert_gce_addr() here as well.
>
> Fixes: ddb5d0c941c6 ("mailbox: mtk-cmdq: Add mminfra_offset configuration=
 for DRAM transaction")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jason-jh Lin <jason-jh.lin@mediatek.com>
> ---
>  drivers/mailbox/mtk-cmdq-mailbox.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)

Reviewed-by: Fei Shao <fshao@chromium.org>
