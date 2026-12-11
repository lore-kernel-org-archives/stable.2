Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015424;
	b=YsXofTyIUXAKLypVTytyYncuqfJ2e3Y53jqDxIriIKamBypybBs1KYurCmsuPbFJUj+j
	 HY63AZ3nU2xFBZWE7ZOmjRzZwHbhJOWXyIYpmjHX68o2Wk1+/Vx+iuzm7jCEQJXJNWrHB
	 FlHsRv19N/YNCeH/DmG1y0iHp9WDcdu+UhWqc+nrKMTiGjvwjI/k9jcSBJpZqtBtECXHf
	 3GJypEKzLO5KtaAlw/9mwO8z8h2+FbfbuR8I3CRCeKj7RW6dU6XfB9d0Rxr1Vh77NaQbr
	 0YUEP2OEN/4HyLTFlXb7fndkbtTH1YjnHgfLeWq/FYWDDud0dXMcfpoxmamnL2/+8Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jLLPuF1hOSGt0owbanLICs0kJqo6SmbBsotR53S2dvg=;
	b=kKp+NPPOc0VmX3sT+moJIlF8Q6azhjfayh9OaE6XIo4/TNn1N6XnU3Vpuhi43JkwgxbC
	 ye5qrPWTyFc+iFpjt0+tky1P1MVfqa+xmhnb5w27TEZZtKHC8vifQRUk3hOeMrA6Tck9l
	 vz0vtIqvbzT9+/h+mCR1yUI5souHKsEItLZocsE/mA3rOSaJ9xBYzYF6NV4iVO6Mz7XLu
	 o8MJ2ZnQ7yZyD4fAKXFt9fFoKWgRlp2TyWvc7s0vjyiTM4oCDgxf6a12E2Qngt2fCEUkF
	 ZecBru8JON5HXSkCipjPvXG7rIpMVjm5ikIn2lEP9unDEIv/onfxQqgQYN3UUbkFbdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZmbG/+Ar";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D93FE606A334;
	Fri, 11 Dec 2026 18:57:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZmbG/+Ar
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6E261F01564;
	Fri, 11 Dec 2026 18:57:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797015424;
	bh=jLLPuF1hOSGt0owbanLICs0kJqo6SmbBsotR53S2dvg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZmbG/+ArfmqGSM7VkP4lBt1muhP4mvvlHslT9qgyJrs11myONQ/kCJsssd0RWWiLH
	 4VoTJUI38g9jCtH7PRtWqrkhT4kWtx3s0IRLXf+xGSF6795SDFdvejHwcGC7YZbSO3
	 rsik6ds2XIF21WY34urWjtQNr1yX8iwN/Yv0O2jS/uz7ayxzHRnybaSZyAp+1yB7iz
	 BCD4eLWk8Tj9M/KfT57+4Q1gf/mlbxME8LtGyB6NV9l3NFs9xYX3KDLWThzh5X6VQy
	 dUICJOcrRzS3OIg9tSn/IfF2uEOtGE1ls573SE7+a5MwDTpjmTyxavQjQ7zxEeKEI5
	 htXDVE1sX3/PQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	cassiogabrielcontato@gmail.com,
	Takashi Iwai <tiwai@suse.de>,
	linux-sound@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.1.y v2] ALSA: pcm: oss: Fix setup list UAF on proc write error
Date: Fri, 11 Dec 2026 13:56:34 -0500
Message-ID: <2026-12-11-1-daily-reply-0020@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211-alsa-oss-61-v2-v2-1-3e39e622aa95@certik.com>
References: <20261211-alsa-oss-61-v2-v2-1-3e39e622aa95@certik.com>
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

> [PATCH 6.1.y v2] ALSA: pcm: oss: Fix setup list UAF on proc write error
>
> commit 4cc54bdd54b337e77115be5b55577d1c58608eae upstream.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
