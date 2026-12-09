Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825849;
	b=ARprKwsOMx8ErJ6Szgx/cw/BKoznGox2KTfd0pmf41050E2nSJHmve8zivgtnkjtcnq6
	 oqs1JdRKw86kPyPUuuLsP/13Su1yDStwYAHxIoajH3rNXUdymGQnerFGE7W3JLKCkIL2M
	 +cM8DzMCjf+tK4AHJAXFX2wiWjvyCjfgZqw81x41hfPhVgh8J5sD+rb8hsACII+AZvobl
	 m/RExvDCQ/8MXk9lyjLA+SvoVobZDROth42b7mNI3VqWc3VMJbRoN3JkPoUTiVCLGSNKm
	 2N0evtOxnj7BfjBqSLqmyYbiKbSZIgLhlG3lI5TbMaYHDrnklZzCcvIo0J295NMcA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
	b=O5L5pdAqhGDPJBaXzb8GSuNUk9YlBYeSx4dHc9v6t+8m/VpnfSfoHPA8hSx034Cfqp3k
	 RrBygd8WNXDlPdaQzHYJhtn7+zQwQtBiLfBlViTBOnN2de1ECzEsWz7EVB5aBMV4L5vSX
	 6aJjMnt2kuJZRoPc5Ty2VdCvWc+u6AmdEWk/916f6glfQz2zff+G/5l3P62jTomvlMzA6
	 uwFCNzvUPxz/CMsGsIu1sYt3cRSlNLaZ7nLBj2AlVRscITCPBo+OkBHy04+32S3W6cPkG
	 NYauoREc2DT1uzWEIZWdHcdK0KkZYSHFU9mhBOhZMywI4xhyfMbfFLGsJ06jBJENuqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cogentembedded.com;
	spf=pass smtp.mailfrom=cogentembedded.com;
	dkim=pass header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B09E9606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 14:17:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B09E9606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cogentembedded.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cogentembedded-com.20260707.gappssmtp.com header.i=@cogentembedded-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=OThJnsv+
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4b467581b98so5796135e9.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 06:17:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cogentembedded-com.20260707.gappssmtp.com; s=20260707; t=1796825847; x=1797430647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=OThJnsv+XpQajp7GsIBhXOjbG4aAflERUScezbtQ7Shi8kA5tiTbbZZoknOrmcl56P
         btrVdrkg2aH5JGEtAV7r8vMBn8anyUelkCWNgc42AT63+c345XvhHM61vGA/5isg/9wM
         WVajGU0S+0ilbpRuTuFP+4lnuKRD5RQuulVA9DRbV2xmIC76m4+W3ucp7zvGyckyv4jh
         jHP5H67skBk1IGD4uHrwjcM6RRtzEerP2/cFYM+X3DciDRBnx3nMLopmhXXHM8EWkz+f
         MY5pPYdJxfVdENKJJKggk6jrgg0JcnzRFvgBWhhpgD2LjK+sETyiPNvNNG//8dqJDTUO
         Hn9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825847; x=1797430647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBR6b//1NxEIhlK3hgvHCRunLKGvGxCNle/262su4xA=;
        b=kWzJLUIrp54z29e814QKsW2QFQAb5uXup2LbB1HCxWc571scM27hEECDjV8sXStJBV
         slmiljm2A05X0hOa2Bh+u8br4o8Gs+b5RvOT3izr5wl5US+oJ6d2E1hR+9fpkEIll6Fh
         L1WtsNQdcFCGWXb3Dx6GKVs2ANtZtQPWrZnhxqgS2j2q7Vd3L4ktP4s/phUM8pFMVp96
         4fzOmJCguWxesD7USTZWQ7ZLR3+VGLU0x3wzRN6bDG+phh/79DIwr2db99b2/EHWPevE
         CCz+hlTjGrSHz6/k+SCFGrWZA8wL+rB9AJ3JBXP+zzedZKaptG9cprpEIhBL5yJRAiZ9
         1B9w==
X-Forwarded-Encrypted: i=1; AL+hErE788BdKYuSffqFCC7Yx+4D3YkktA5uGPlDkKz5Bl+Rwx+64Nmcw19Ye2QRpZfahORIxCrKp8I=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gRZFNn7dl7BsUXJrytxfnpXKxnr6nhrFooQmXcS6m1A2DEx4E
	JNN6W1HOoLR2hsS7KOApqVa5SoQ+oloAT3LnMCgyBgg1XEuUSeftxgq7aN1aiCCoZJ8=
X-Gm-Gg: AZFdTZdx24arwx+iXInJNrH9Su32G9It5mcWLoIBkxT06X1t71IUK/xYeEcY7zEOVKW
	m8IiuaLi3LTNK12XwJjV4A774Wt97dAJ0zRhayEOHD+CUloX0oIgkthZhG8JpYOYgjQETUWjhiS
	qcqV8EGHOmPw/rsUh6vlc02djwW+ev9QgwxupiJueAZy2HY73LBvLtVjkg6fsPuxd2iwvx20Ots
	qHfHmyxKtrt26zIuH+Pkt5zX1w/BuAtRvU4FdzqC1ovVrBCOvvtk2cZlV6pXQeVtCW7QSH+B6Ma
	SRV61pmqO5lMQu9e5lQbvRp9IrbDagPiEBpMNNmYTfkEU4fUfNMI24v72/op0+XqnBrmCGCDRv0
	QYhrVuJvUY1iWVSafWOwyE0WpGNcz4Ib7Q7RG6uHHvJ31VAR+7f+HqyLD5S7WYlrSQAnCxVMfG4
	0CC4VLKo7IeU7pdnLMu/H1y388AAxSfU8ecVPbZDXsR9GQW3Ugb0xyFr9byAu29PTynmYy5zcG4
	cV8J+oXr4bTfuhKw+iretaQ7rgouxIjbANcgXEs49UrzW6AIY2e8y5nAYmB8SCtn7SrlvEx+rd5
	VumWa/sf0+rTQGTlnWTsCqq8b7fhjnLpwEezhtX0Q8i7o33eiCryaSnc
X-Received: by 2002:a05:600c:c4a7:b0:4bb:b0d8:333c with SMTP id 5b1f17b1804b1-4bc0ed3913bmr54760485e9.31.1796825847019;
        Wed, 09 Dec 2026 06:17:27 -0800 (PST)
Received: from ?IPV6:2a02:810a:130c:3600::608c? ([2a02:810a:130c:3600::608c])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be63ddsm5333199f8f.19.2026.12.09.06.17.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:26 -0800 (PST)
Message-ID: <ed22c460-1c1d-4857-bd97-56074d41548c@cogentembedded.com>
Date: Wed, 9 Dec 2026 15:17:26 +0100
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
Subject: Re: [PATCH] media: rcar_jpu: set drvdata before
 video_register_device()
To: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-renesas-soc@vger.kernel.org
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Language: en-US, ru-RU
From: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
In-Reply-To: <12C0CD25-A3FF-4640-B928-81B633EB607E@stu.pku.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

> Store the driver data on each video device right before it is
> registered, so that an open() always finds a set up jpu.  The rollback
> paths already unregister the devices in the right order; they need no
> other change.

Acked-By: Nikita Yushchenko <nikita.yoush@cogentembedded.com>
