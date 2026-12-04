Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403209;
	b=XmjfPc7tM6i1P8g68klL5MBBNX3gQWJbxJrSuVr2D7xja3ctFMpq6UVlwhP+SvpO1M+U
	 0zQ/ytqc1C99b4TlK8+p8iom0x3w2qC3dwN78zkPE/hMYZd8+xR07bxJjrc3UJDRblQU/
	 Peu2UR/lDYl0C+ScRBhZLEGRjanzs4sanYOKJ5T9PwXI9dSKAyMF1ygmcnKdzdIRCbW+0
	 8ppM8gyB8rHFZA6/53iCtCed8RhyJ2/uea2AideULUg3D+Oxj5Y35439rKN4CejISefKb
	 r0yIZs+iWKu5FbrxCNKkFHJ9RzuLI9rgOlxysW8qdFEMgISXpMmqeCi9xOX4XZuHosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
	b=5ZkOFLGP56GcbspAO2uD6yUIlTqNlyFfOG2C0KEF/e0gM+pXy0tFXJhHoSmzi+ETC14w
	 kjpxz5eE//sNehr68WU4PtJdDgH8Ls8tNJoc70/M/1SA5P/BsB/Nc9s+dBtbOgpR7L38g
	 xgWQJwIH3qN+Wk5/fM9G9SOW3SdX6bGzeI1O/hlmzetXbMj74+u41g/rWTPTgEBbWnq3s
	 tH55IJCgVnfVfOJM+7YYY3DDj3gvwQdGnTw2Qidc0ns36U3y/byYk6WNUwzfBucqLgmqJ
	 gjGoZP6BVbxfGLi6oGoHAqidq1tAGg2j4/DzpUL2RGxf81yH2SBqYpiz0F3fOvlrMOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=furiosa.ai;
	spf=none smtp.mailfrom=furiosa.ai;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA966606A32C
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 16:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA966606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=furiosa.ai
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=furiosa.ai
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38692f62b22so2314998eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 08:53:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=furiosa.ai; s=google; t=1796403199; x=1797007999; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
        b=bLJiVHkjDhRuLoHkVZ0Y/KqIUgZBx3dVjTay2GIs4sbl7mCp7xKoPUdfCCYE/Xkk8e
         p7o3qqrxAVWGx5DYj0P/I/CgbvCHjrcVxd0DG7xxUkvEdAoYTz7sCrm4nGZmw0ayEu1g
         IzTxS0f2gXrSIoIQ/lQi96TRzhpjpQWg+agr4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403199; x=1797007999;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AuRQJbM9uEtCmqqmtlrQi3VlXqtlB6CeADDM05aNV9A=;
        b=wBUshcJC5MyykBvNld2Aj2px9sCA98lIZxNorreP+EME5H64TpURsDCLYQbbyeyRVo
         NDqh+/MpR6OPmtB9aHoJKqt9RhJtZb8q65FqhIz3uDV7ojWoqRYaCLX3QWQRC0PnAWbx
         0Eb38WGvh0RquZE3yKL5HTdc7xu+dIDZwFZ1r5Fn4rLWGTttAonGbIflgMItKPDvn7ws
         9ol74n3++xXbr9Cgubc6+eJH8un8iJ0o49jl1n6LsabNb7w3liO9zq3j9yEkR900KJtS
         OZS2R2bXoiNpnJ5sq7TL4DFz7lyNVPRxkAIPUGjNmkpeppjhzzSylUA47Bd/i3CewVPp
         JdhA==
X-Forwarded-Encrypted: i=1; AL+hErHzZAdm6J0mKMSDiB+oBMLXJYn0BsSREmViC8QetdeFB8CK163lgJwBXLfInZopqoleGuofnGc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvMOTUZuTkFJzns0ZqRUmeSg8Wm5lLKYDMVz04ddW838ZHBsFM
	VUdeafXb8H9vszK2ZAvFprvRXkZFS1oLiMoKDBKiAzU5oashqr15ZT1Lm9tDVQhTWlI=
X-Gm-Gg: AZFdTZeCoL0vYt0y3jMBz7D4hZT7bXOVmCJfVmkLLkNbKgYnGdcnTzS4JfWhRg0UD4x
	b72r6JIHCpBTDbJr1r0e+wFhR2rIyYgb80vWO5gPRFf93XlKvJQFHtw4iEreKCBd1hVpMujOYC2
	EX99Rlkz+K45MIHCb0+mexujCIs2rwN3S53SNmdkzz6XndWBZbG88dGkdIX+QsfYDgT8Z083udt
	FFT1Hgaf4A4M5w6BnzC0wqnhYs2i7UlS4dKhH6Y43rPUJJqWj0zehowNEUxjUgrI/ByCpBZAkkO
	xdgadz3y+FNLKZHlRNKwQPfzBqjHpSgEbs2rQ+2HX1FtIKJ+49aKqzY3uemvkWgnj9c8BhD+F3r
	cMBkui/sucMAOSCLpv6UhPTK+BlW+Q+8RnHUuMm3cGDiY6YtHEd+N9KRav3XbaOsXdumODJ2M6/
	M1yN969JmiVa/0N+9ulxCP7VEM9JnemRmwge6F8HyQ97szkFTbU9VktAiza30WjL26kgtDESQCZ
	WfVD3pYRhWSPKlJn68djIAZ/DfAbUlY+b7v4+SEk6JYdbTOwpWFt3zcL255x0WEq4v5VLYnD936
	35V1NOFK7xSW26UwOAAAoRuyEysvim5/NEvhqzVEeLsQR1XJQ6dWazzycm5ScPMzfcscnXRak6K
	7KYkG98F19rNW
X-Received: by 2002:a05:7301:2b5:b0:387:46bf:8df4 with SMTP id 5a478bee46e88-387521d41b5mr2153514eec.28.1796403198887;
        Fri, 04 Dec 2026 08:53:18 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207a50fsm9116848eec.1.2026.12.04.08.53.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:53:18 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Hu Xinyao <huxinyao@kylinsec.com.cn>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/4] accel/rocket: Reject zero-sized BO creation
Date: Sat,  5 Dec 2026 01:53:03 +0900
Message-ID: <20261204165303.262993-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261128063844.1537615-2-sidong.yang@furiosa.ai>
References: <20261128063844.1537615-1-sidong.yang@furiosa.ai> <20261128063844.1537615-2-sidong.yang@furiosa.ai>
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

On Sat, Nov 28, 2026 at 03:38:41PM +0900, Sidong Yang wrote:
> When args->size is 0, drm_gem_shmem_create() succeeds with obj->size == 0.
> drm_gem_shmem_get_pages_sgt() then calls drm_gem_get_pages(), which
> returns ZERO_SIZE_PTR from kvmalloc_objs(..., 0), and passes it with
> n_pages = 0 to sg_alloc_append_table_from_pages(). That function
> unconditionally sets chunks = 1 and dereferences pages[0], crashing the
> kernel with a page fault on ZERO_SIZE_PTR.

Sorry, this is wrong. drm_gem_shmem_create() fails with -ENOSPC for a
zero size in drm_gem_create_mmap_offset(), so
drm_gem_shmem_get_pages_sgt() is not reached and nothing crashes. An
unpatched kernel returns ENOSPC here.

Hu Xinyao's patch makes the same change with the right description:

https://lore.kernel.org/r/2287DB0FF71AB8B8+1796018957.205946-1-huxinyao@kylinsec.com.cn

Please drop this one. I'll send v2 of the series without it.

Thanks,
Sidong
