Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802396;
	b=iTtAhEVQtGHcsfGqJzgNB7muX6x+NyD7oV3JAd1EcEeo68+nAhWD20A6m+bGx3+1L015
	 0Gv2b+M1K40bdqMrjlfZ/bMbK2r+knRsK4QTcZpA3wgTz4rVUZjPUN45RXvlCowhoQLRL
	 rQkTb7IfJv1YEWnTt9SuyK9DXyDy1brX3nkcbSKEM3KWUS4q3I4DA6q2wmHM2YYtIkWHQ
	 Ze3XM0vofCQrjdbOF10yTTOO4LRwLPFZgErH8h8FzbcEGNvLXBj2Dv5KpTA4N4WRG5H0J
	 biHWrkskEpV6waJLt32XInoQffVzmcvA2wN/gZOMUy2Js5ramLK2PGkWpF7jNTfs5bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
	b=T57mYopIbMlqmj/CT8XOPYbEAzcyVosysgLyfzb7zu0JtTHjrGnskwO26oKy0wQqWivc
	 kqRyIZLfV/PaPw0N84y9ohiXLPZjWr/LQp7UdBVx72Ffpkvg3R68PWqgBDql7aUkD96Gc
	 BC1thily70XL0d+bA8gaLv5GgF2oIgIfl4cpnhwmvM8gIjdgHKVxoln1BFiInbJ5zvwKE
	 omYtz42BgwG3BT0UOzhRRyRcLKkD4IGLq7r1LSuZvhmZ132WIuR2vHCf7LFku2D6DsRl5
	 KmlnXIz1gYyok8j2MCFyH4af8O/JRHLeLej6FXqMKL4KGtB1MyU5ZhLVUH0zDrruE0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HyEGN6D;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD4F3606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 11:19:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD4F3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0HyEGN6D
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so14482955e9.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 03:19:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798802394; x=1799407194; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
        b=0HyEGN6DsgM9nOW9/wwBWsDDrVg689w5yTUq+JKTybVY7Dz2WgN/GFtAnjDJIcCq0I
         BvZjWClMEVwUJ59QNufL3krm9EpNuRmYznKl/lXLo8g3gLJDthtaYvIcWYtmAwDkvdlb
         OxtXWeOImNi9pjz3OI1D+LeEowkernbbq/xooXhmtIsb13Xv5Dmdc/3LBDta4oHcejg+
         1iIvbDv9Mkus+PKwx1i+PZpMP2CWZLi7cD6YlncDHTpW78G+zqaSGTS0x0Jqyak9QtW6
         Y2yKy8Va4sZwciItRBvQwFpF0etWfynzLdhyx+36KMgjBUdDzzHt0JpO2ZRC7+VqYbHi
         Vigw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798802394; x=1799407194;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhwWT9LMKSY2kB+bivkalP/vEVl16vnKIikvc48FNLc=;
        b=jarvrg9Rv2TnmTWKB+NNLUJ3WFzD5y72ehcuA4gMdVOSjzcbSHbrhs+mp2DI3gCcH2
         RMFE8vEFH/e8due70JQlZgpOlIoiLe1AmkdNDCsNChe+13RCniAUefHu6PAoBURerw/8
         fyfSVCZp72kT55/WN03iUWV8BFdT4FO73WELv99z7RCgkO3XD+PsFojcQjavmNtH0hUm
         mwXyoJj/qEFUB8Xyyl/Uily5w5Y+vYAOIH0mH2+gDKBX9sNgVOSC9mBSiIKnaf8Xrv4O
         OuAgTZCRR575tQJryi159p2eIvshRAjqudR5l0c8L3hLpMmOmRO5zSTdO9sUZE17yIOH
         YGbQ==
X-Forwarded-Encrypted: i=1; AL+hErFTMXC47Tsg9zltdrROXssN4uu89vKyGrJDjS0xpPwCRTtjPRYxFOI2heKzov6NbwfntYJfG1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGx/W6WhA0nBrQz2bgEpg8676+sWiJCt11LWcuaiYUEJtMB6gXX
	eQwNg01Hw9+UEoPrk3tml+oU4+Fq7Vs8uWdUgEXCfi4CPyl8Hgv8+rc=
X-Gm-Gg: AZFdTZc/hYreUqoEAHucfgNytFz/Ue2mE31vEgfmGCkgEf6hEhxnPvwpbbSphkyNSn6
	QhyD/+uQniVMnJqLYGZUSRi8FqsvUZrSz4ZraRuvcDQNnt+N9aPSZIevG+8wDBJbTnC9tHLM97O
	8sl46b8W9cSBfeTJEhh5sWOxsR4iTQq+aSq1J7k7qJcZnpIj+U2wkmiCeDZ7/lE+TpSg5SfF4FW
	hhUDlg5+ayDv703wREEo/4ckq7eYS5TtakcTHi0UfqM3/R7dBO+x3BoVMCZ37KMqQX2tTnU7gca
	MFjy0arO3T2b8Y6S6hjFd7klSayhCqi4hlcgKm69v0X+OfULsznby00+3aUxPuAuzACBsRpATW+
	BrSmx7QKodFKUMpbjclpTisz09Lo0awCZgg7XvTpcm+DqZ+pSWt0vFbZ2uPOIBq38oLtQpnQvKN
	9OKVmTf9lHdQSsrLEjMZyxobNNaP+kqgX0jBeqjvsKCAZ9mEET0NQBm2BpZdz21FMDIHTQqWLYo
	oVtM0DPBsFcQkojScHUL5EIP5s4kDmg/YxTHgcyqu+/BlQze821nGblZFdXudTbM2g93MOXk+vg
	7+4dqu1uUrPykX4d
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr389301035e9.9.1798802394283;
        Fri, 01 Jan 2027 03:19:54 -0800 (PST)
Received: from debian ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm986831075e9.11.2027.01.01.03.19.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:19:54 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: andrew@lunn.ch
Cc: haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com,
 andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, pabeni@redhat.com, stephen@networkplumber.org,
 linux-hyperv@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Subject:
 Re: [PATCH net] net: mana: prevent integer overflow in DMA buffer allocation
Date: Fri, 01 Jan 2027 11:19:53 -0000
Message-ID: <179880239363.2013558.4570246737821182969@gmail.com>
In-Reply-To: <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
References: <20261231195222.4076988-1-tristmd@gmail.com>
 <7b283114-fc47-4dc5-ba2c-62526da53067@lunn.ch>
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

On Thu, Dec 31, 2026 at 10:45:37PM +0100, Andrew Lunn wrote:
> > +	if (check_mul_overflow((u32)q_depth, max_msg_size, &buf_size))
>
> Why cast to u32?

q_depth is a u16, while max_msg_size and buf_size are u32. The cast
makes both operands the same type as the result.

Mainline does not need it any more, but before v6.1 (d219d2a9a92e,
"overflow: Allow mixed type arguments") check_mul_overflow() rejected
operands of different types at build time. The driver goes back to
5.13, so the cast keeps the patch applicable to 5.15.y as is.

Thanks,
Tristan
