Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023687;
	b=Ug0N6SD3LYI9ODlkBjVsuJ55Q2QslkL6hOhdX+x3zIA1idSTza4KHVI0k5tCncayKExF
	 veZJO3zdbNKlKiq3SvQsGKHttULpJUJCwS50xvr3DZJH6anbQ0NT5LQSoRGmVGkvA4v8h
	 AxECwMLo/fnItKuviw3osuN3qmSRsoVEpEn2LuEHMafUcdXqYr9UwAvaavUU5r6JVqDyP
	 UhUGCTKyYtTOH0W1GG3X9TUU2NyYt9sldsb8294diZxtYdWeNFxFh8GFNliXOj1E/VHY6
	 rciM3ABRg8Y90sDD3gvN5zzDZBwca2PNxROXatlFNJwtWzhEx8nK8VVrUoR1nJQ3hMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023687;
	h=DMARC-Filter:DKIM-Signature:From:Message-Id:References:
	 X-Original-From:Content-Type:User-Agent:Subject:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Date:In-Reply-To:To:Cc:
	 Mime-Version;
	bh=/PC5vcjDQsYy7xLC31suIE9qg6S62UFHpy3qDfCBios=;
	b=QS2dFaRdpXlVuv3uhida8ur+Krt5UrBc3CmnGRAnP0rKyrdIr0i8juf/JJq0hJj3Mt+f
	 8sXaVd15y+V9hUhF80U9FrpStmKSOWr0vkzAGT+etUeMlulUG1GwXsirzNm6B6NaFhRdU
	 3gZ/WH2bN2UNSvE/zsakbXKXynDbGrnQCWggsJ3+7LaUtTylntm5g+SqRZYFvn60aZlT8
	 7gqlSC2S1JdaWTJZTybEiTC5AzG6AoDPXJJAJdM4NxTDWTtOKQXXhTAvCmGfmQIu829QY
	 xv793wjCFsodU/903f/0n5n/gRkjrtet0c0nXmmSl5S3MiMOdpAF9Vupck4PI9NBpHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=grO6nGMk;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74C9B606A320
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 07:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74C9B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=grO6nGMk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1796023680; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=/PC5vcjDQsYy7xLC31suIE9qg6S62UFHpy3qDfCBios=;
 b=grO6nGMkfz2vezjN/Pjgv1qgNRXvrWHRb9hF95Iuq+FHg87J1jPG0ivUPZIJ+ohLnU0R7X
 waggfe2Dpsqa5XTF/nxYEfV859000CQvfNY1BO8Exvb8o3ILZayrI2YaERaJywOe/ftLlR
 9McxQyjjCDIHFGbmddF70608YTsyTpUf9daFuyGEnTh7GyNrysdW6BaHbHgODWw/JVMscy
 eQ48R5J6PuPHdWjmT5ySV9utyGYDAJdvpLqXtROcSKBK4Fou4d8KgajB4v0Tgd6bmDiNV0
 6UgcDPAT0U3RWjuXQ8F0EDpoQFeeb7tFPM4u6eqqtjypB/HjD9/IwlYWgoZw8A==
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Message-Id: <a014bd36-73ce-4f03-a87e-28cff4c7a893@bytedance.com>
References: <20261129020508.70428-1-zhaogongyi@bytedance.com> <179591810699.3294.15462851973224225151@kernel.org>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] tun: reject oversized skb head allocations
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b0d257e+c65950+vger.kernel.org+zhaogongyi@bytedance.com>
Date: Mon, 30 Nov 2026 15:27:39 +0800
In-Reply-To: <179591810699.3294.15462851973224225151@kernel.org>
To: <netdev-bot+sinfo@kernel.org>
Cc: <netdev@vger.kernel.org>, 
	"Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0

Hi,

On 11/29/26 10:08 AM, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.

The issue was found during syzkaller fuzzing and confirmed by source
inspection. We reproduced the warning on x86-64 QEMU/KVM with a
user-space test, without a kernel delay patch or fault injection.

With the fix applied, oversized writes returned EMSGSIZE and the
target warning was no longer observed under the same test conditions.

Thanks,
Gongyi
