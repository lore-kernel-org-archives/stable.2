Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019204;
	b=YcrlqavMEK94AfNY8Bql/1ImiFcSuiJxlqxzPjAdda7DPF6ktlKUz45itg23lipgRQh3
	 KgU2kw5rtflF/CJgKGgaNn/Aby4Br9kvwmSr9FKWdacX4OH12P8s1zJiChloNosJtTuwQ
	 qW9+Z3NgXhWgapHjQFI/ymG1rJ1o40asfiymOz+RmpE2pIAtW6y9plC3ppOQ7FbZ59+v4
	 PvmhqC/wcmmiCEuhW7maLOgKn5xvFI6j0ByDAsq9hUmkV03uZWneM6xqyW2fZfNvjh/uy
	 KhccB/+VAfKRlZjDPcHuzyOGlf1hDGw7eNMeKdfGde9LpcarUJSrum3VKGsPurqHcKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019204;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=5X6uMuXjIxifPueisrcpQGsF8KU+bfHWbkncc1qgrn4=;
	b=m8ZqZ7pdc+kLhGXPPK+swsPi9hET+nNbzU47eH3g2c4mDqH2NXnLlIQN0O9ObDFQtbTs
	 yFtDD+KwxCyUtj/KCsAaxZdz8yc6fvMmpcvQ+gttDze1PZFjHYTOa5Pjr590wxeRGclvR
	 +mRcuxdiHS1tEf/XZ8wwdarWSOD6CL9cfiQiv4tHDlVLbSBSWqp3PJqkPWs5ImQKoR8Dg
	 Ww6n1CgTnWR2sNVil2noCDQeLnqHFISSVQnZKjjfFfReoij/bP9GeRGodVXydPjPWUImK
	 PgqAiHel8yCqea4/YrcSrdwCBLKkqrwCunq4Do9TZP4QdkQnAO+e0W0S2ct1r/idI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWgOeEXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D2E606A31A;
	Wed, 23 Dec 2026 09:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gWgOeEXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C261F000D9;
	Wed, 23 Dec 2026 09:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798019204;
	bh=5X6uMuXjIxifPueisrcpQGsF8KU+bfHWbkncc1qgrn4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gWgOeEXMeYnUjBUDZehHi8KVggiHukZON63Ra5ERwb6VksV8ynhVlEkXO3KnCMFOP
	 k0e70s1kpzM816JcoJCtkna5s0fZIov2Foa8MJXwd1XdHrPURdF5dH8317XqFIMz1A
	 YGyZ0xq3MYTUp6L1sjDh5nqZBQlK+HUzLRCyOn4apELRMrrau5zyg3g8pCzUIB+Mqr
	 +XWFzeo5MD6udJDpIM5e5jFzmwq4vmrY0B0hqeTqlAb/O4HdHaSJLxaaUwVfpl94ok
	 rL2BcRzrSppExnyi4wGip3P7Nv+u8gZLr24Jog96t5ezD+lP8RKDT5FZfCG0QWFCjr
	 AwUmOutfMc/5Q==
Message-ID: <7e196197-252e-41ac-a793-bc716d18e3a5@kernel.org>
Date: Wed, 23 Dec 2026 09:46:40 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: iris: don't restart Gen1 decoding when the
 sequence is unchanged
To: alexandre@rapaille.org, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>,
 Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <yY8yHndl9ce3farLR__foRnCwK3cSxf7von4H1PYgjP5YpHMS5AZAnILIRhLiJINlh1Ajctz0Bfsz6UmVCNEFw==@protonmail.internalid>
 <20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261223-iris-gen1-seq-unchanged-v1-1-3daa31ff751e@rapaille.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 23/12/2026 09:17, Alexandre Rapaille via B4 Relay wrote:
> +	return ip->width == old_ip->width && ip->height == old_ip->height &&
> +		op->width == old_op->width && op->height == old_op->height &&
> +		op->plane_fmt[0].bytesperline == old_op->plane_fmt[0].bytesperline &&
> +		op->plane_fmt[0].sizeimage == old_op->plane_fmt[0].sizeimage &&
> +		op->colorspace == old_op->colorspace &&
> +		op->xfer_func == old_op->xfer_func &&
> +		op->ycbcr_enc == old_op->ycbcr_enc &&
> +		op->quantization == old_op->quantization &&
> +		inst->crop.left == old_crop->left && inst->crop.top == old_crop->top &&
> +		inst->crop.width == old_crop->width && inst->crop.height == old_crop->height &&
> +		inst->fw_min_count == old_fw_min_count &&
> +		vb2_get_num_buffers(dst_q) >= inst->buffers[BUF_OUTPUT].min_count;
> +}

This hallucinatory compound clause isn't upstreamble.

Functional decomposition, control flow, if/else whatever but that is a 
complete unreadable splat.

---
bod
