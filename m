Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328209;
	b=PIgFNgn/iNMTIM4hiiZHLSaqYCwqbFLRhsMejpAoCYxgYuBWKv/eZeW1vqma2MyJdtwk
	 4wkDZ5xMi/a5Px/Kk0IgK3XrqqWM17MNiVwPhXi+00d3N3LNhrIbzJyvk9zkUNo9rnJpK
	 dzRgX4U/RETHjIVr1or8yBgOvDN1EPABx5ukfnxivFoUirb3Rj7tSFcKPrlTzNJjmyNRF
	 7yNqUj/Zp0FaxZA7XSTnbrcE3UqhMdUDp48Qgxzd1ISvVy2L2/muf03ThBWnZ9wQuCusz
	 66lbDfztQFFvcSyeyBKdf7hEojzJE6rQiwX9ymkntfcxxaJ/0IOUgr5EYXmc8ng7Mug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=FFbYwNfowg9/PRamKNqzSO0jAw46d4je60DLnVVeNbY=;
	b=Q7TwXmAW5YjzlaASOwgSJfciC35phAaCGZgd8rOvfzbqyNdyloyB14ARCHIf1WmvsCOD
	 L5Js3Ag9K38zHkXFAUUw2fJd4O02zlvrvRG2iCvcEn6JsQ6S5nlIm0O3X/JZuKGaGoPZh
	 HtGjBMMQIqjShbHdcU+tzHJkGL7aRX72cNt0wozSjsMv33Xyfb6q0QhoASOmR3yoNXULk
	 UyXiZB0lWGMf5/qZg894JYSH6g+jzCOSJq/MsVy2zUvB5lAlZ4jFE4nibtIbkOH4zE5aF
	 7NqdLX+a6Ajtus+Lu6t4f4rqsKZGYtwRCtYc62bGCwpGAjKgAc7WU5XCoR/GaELldXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="rH6q29/n";
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338DA606A33A
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:50:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338DA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rH6q29/n
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bbe5374f4fso495085e9.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 01:50:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797328207; x=1797933007; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FFbYwNfowg9/PRamKNqzSO0jAw46d4je60DLnVVeNbY=;
        b=rH6q29/nTSLcQlsH+SNLzxm0/VlLR+QGo4qqH9LX7grw1YE2g2FdSeiplwgGQRKC7m
         dQXBN12VkkKpbno4AYW0c9hH7sp1EVKLh0lQVQ8jk4NK+f+c29nH9lxWFlmm11TitU0h
         d0gN1QQ/2P/gU0AZ4JJ6dwSC5l3tWrA0Mf0ZnHA/FMW6pWFhkl7/bPIMQpOPHt8zVhPM
         WAdyYxjKvuWxvsbiSRwzHLE/MhljO1Tij/cDWUVkRAdmq6NDJAzj22KwN1GVmpNQyYeh
         xnLkU4t7zh5GJjQ6PO/Nx9QxNCivHdtunFH6wk9616YTac/LxtcBqGemYUfwntRVqsFh
         uedg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328207; x=1797933007;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FFbYwNfowg9/PRamKNqzSO0jAw46d4je60DLnVVeNbY=;
        b=Y2eTo9GwXjoRCX4WOGtykDMDgynYn9dJFUOxVo5BfO8hSUtv/qpvTHbLndomai9Qcq
         6dLt5AWmaIyKhrlGeVGING5kPC5VNmkar98SDS/WgcdzwcnTC/e1knVZ95MTRE06bf8I
         SNEaL9taqj9ajKxrtoPOsmsmt2sNpXB7dPEwICFGK9mL+tk6l+vLOLTSnjvJKRMjj/0W
         1Pgc5myfMC6UYYha9gnLUiyVI6KAy1VwwcqZUzZunJ03Jy+4dEobWkLjNTOl34jw7JtN
         V7O8CAU4wlOUBG1RxFUDMP/jxQzYbD3DouT71hHCgDQA1DPDL3UOXU9YH6xw54NJjy7A
         6XZw==
X-Forwarded-Encrypted: i=1; AL+hErGRVxNzr7FrGGdtLCfcIteLkKz4pZgduNKTxEjyGGHb+vdxYDuTTMHXsT/P9rNsu5GytnWqz0M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8n99w9qMylsSHoRVfh7z4/wk7h/2Q3zv9rHPuBt/AtpQY2LW+t
	oHOupL6BVsgrAO4gMtS61rC1bf3mrIFQkmp74xUSE8knyKi9lSo2/L/1
X-Gm-Gg: AZFdTZeNwb/mG/wgpXZmlRuOjrFrKbbZ7hYrWJgTCCTU2OvrVcGt7CFWQbD98a1MAfJ
	9XK6IVvc9Yjm/IOw5lDyA7z/v31R+vP6Xgl7pmQtYMmkKYIzQNH+B2HwMzEuXqXxymfB7k7J0Af
	etdKkWadpKput0TqcO3x+VYdiG/Zy7X+ojIyTdkrCQkI3i/zUjOJil9qAi1zB+A27Bvb5j0kNTh
	87e4XoYaBWDoVzwgvZv+n2o3jIif9SsYemzAO1IwE7UYzV1eNKvhYbY2g/9YGfwjMHYX+8z5iSI
	GE2kJrbOEqkEV4X5hO7c711NxXxIgWVmU6YFXIFQSSsS+huw1ld3rvOSsqXAymTxn5px4IllPCw
	B9FuGvjlrbzCIobyVlZINqkjLaDO7RVMaBZKR+ZY+N+mjv/cOfOZSNsEgyl0bAhPhouIa5vUAuS
	N09bc+ILEwTc2TwT82NcxiLAlMNpFXyCraca54eNli32nedB104HzpBjOBI7Wmn2qzYAt2ebPWc
	hwP/EdcOMFb+de2ZNd10iv9Eq1KoCVYEytfGTco8R+h16Vxus0FSXtXlyV0PKVqH23L3hUHWSQQ
	nuDM9akXfmACJPvMpxpdNwm2RF/CiIOUbXW+5jE2xQau/uWvWlK/6uxtuISpqCGi3CDkRiDKW/n
	oWjQcJvglYom4ufRoXuUE2VDlS9xxwn1+uyYlV+JYI6/SC+6MrOGZOoPG4GhRcoEhFjwy
X-Received: by 2002:a05:600c:524e:b0:4bb:6c01:de9c with SMTP id 5b1f17b1804b1-4bd8c192008mr24052655e9.2.1797328207398;
        Tue, 15 Dec 2026 01:50:07 -0800 (PST)
Received: from [172.16.40.116] (host-212-114-211-252.customer.m-online.net. [212.114.211.252])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd31e9sm44301545e9.14.2026.12.15.01.50.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:50:06 -0800 (PST)
Message-ID: <c57e08aa-5b14-4ea4-8de3-076bad6f0310@gmail.com>
Date: Tue, 15 Dec 2026 10:50:05 +0100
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
Subject: Re: [PATCH net v11 3/3] selftests: net: hsr: verify segmentation and
 ordered forwarding
To: Willem de Bruijn <willemb@google.com>, netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, andrew+netdev@lunn.ch,
 shuah@kernel.org, kees@kernel.org, petr.wozniak@gmail.com,
 qingfang.deng@linux.dev, fmaurer@redhat.com, luka.gejak@linux.dev,
 bigeasy@linutronix.de, xiaoliang.yang_1@nxp.com, skhawaja@google.com,
 liuhangbin@gmail.com, stable@vger.kernel.org, sdf.kernel@gmail.com,
 lukma@denx.de, fmancera@suse.de, danishanwar@ti.com
References: <20261207213652.1989-4-xiexinet@gmail.com>
 <179693874679.3148.16785131524602559735@kernel.org>
 <f3b8a801-6ee2-42a4-8cf2-e06ceda6a3f4@gmail.com>
 <willemb.34976ac9d67fe@google.com>
Content-Language: en-GB
From: Xin Xie <xiexinet@gmail.com>
Autocrypt: addr=xiexinet@gmail.com; keydata=
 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
 sNySbH3veZ/55EtlXA==
In-Reply-To: <willemb.34976ac9d67fe@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 15/12/2026 03:21, Willem de Bruijn wrote:
> These are deterministic test synchronization bugs.
> 
> Please make both deterministic in v12 and add
Thanks, I will fix both and add CONFIG_NET_SCHED=y in v12.

-- 
Xin
