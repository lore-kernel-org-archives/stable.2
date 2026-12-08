Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736476;
	b=snbG4MqFA+8MXTby9Yj9Onrg9Lz+osk+3f9uFk1veInGTp/LZVmiybeDyoKmdIW9eamj
	 qm4OfSbWVLFnxLeuUGc3imJbU0hByviAWQ2oJQ2rubPTgxaTIvQ6cgrXQSHoA/XjLrkzV
	 Yniu3ZXhskT36Cd2sxIW4nII+uO1ZExZTt1JAETnL3fEzu/54hDLS/EQsXMfwFpAx59NM
	 6WLxw89mURdEqCuRxzcV6dXvhcNoNoUtYS9UwaElIJhOls8BZj2yifg/YUDR8HD5oXtxG
	 5FqnqIMmTk/3Q/9i4FT8jk52pLaRZKr87NmfK/xdK9auT/SuZp3pfzxtK6Tg30K+m5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	b=pe0BoxNU1vCYRp0Lx3edD57hIrrLRmvayBcHBt8xDvwQxcNHQCVcS/kjEKQ3ixGKyM0D
	 ZyIKbPx2rjbJzhK9V3z42DI3mTz5gi04KKwjklzBZ7CIT46M+K6oapfztkOebzKKO6Hmp
	 kWgx8npfjP2kZpgzQRsUwLCPikKqWpAMmqwkiuCbsUs9rHbCc3c+9a9FCSjXAsmVt2wKi
	 KnY0pFagG3n1D5+AxegGme06kJaub4iYNKGpzIqnaFsB88ZJqX2a0rpkA36Ay/Ra3y5ep
	 iCtAe1cp/D7WTaGKP89tqna/i640TU74DFYz5kHb5vNu3OpsdV5rsmHvr+3b1uqOUeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mApV0AMc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EDAF606A32D;
	Tue,  8 Dec 2026 13:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mApV0AMc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 547181F0092B;
	Tue,  8 Dec 2026 13:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796736476;
	bh=95k2Iy13yoDS+kywNlvIjNWyQBsXVtjAHDEMSkqvDoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mApV0AMcfLFGhQBjBuceOK19Ms6tvFgBUu/RaqiUpFLKYBfI8V/8bd+Rxdv2YT/gP
	 vDaDtUuC4uxDZr+SxAnunzZFl3aZ6i4A8VR7mkZxbuM+SXjJLLLaUY1fg6SinS0Efn
	 RbJAQrM88f1Xs27yA2Pldlfxuu8zf9Xt4Hc9HBi1zjjR6Oyp9ULgCgP8rhcBj0QC5q
	 5HvZFLvlK22QC5k66v3vOVVjvViVA6CHyXkuGL0SV031npso0IefPqwVq/F1PBZSia
	 ecgbN0nM7hDdyvus+QCstsz/ITqqdgfZH0VouL2q+gvggQV6DlcSAC2AEGF77IX7p9
	 p33gdenRRDVJw==
From: netdev-bot+sinfo@kernel.org
To: Zhi-Jun You <hujy652@gmail.com>
Cc: Felix Fietkau <nbd@nbd.name>, Lorenzo Bianconi <lorenzo@kernel.org>,
 Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Matthias Brugger <matthias.bgg@gmail.com>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Sujuan Chen <sujuan.chen@mediatek.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Subject: Re: [PATCH net v3] net: ethernet: mtk_wed: fix double free with
 mtk_wed_free_rx_buffer
Date: Tue, 08 Dec 2026 13:27:54 +0000
Message-ID: <179673647489.3307.14211419385270325265@kernel.org>
In-Reply-To: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
References: <20261208-doublefree-v3-1-fff4c061f74f@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

 - What hardware the change was tested on. For driver fixes please
   mention the device (and if relevant firmware version) used for
   testing, or say that the change was not tested on real hardware.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
