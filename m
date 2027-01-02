Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798892044;
	b=NLTlqzMVrp82jo7vGQtidRWCs2EzJNjK86cHuxA1+VeNlFuebQfMmYelrSwfhlHVNWCf
	 xpdeSNeP497BigPOt3S0iE8Ua9EehnlFNsnmtcdjimfpVriRELizbdXQ+oEjHvtJoUrfc
	 1zPQotOxzjPXDBR1ikwylT5F+MD4OyyZiC0HrNF+e9piS5qVShktWPG7WlJb0e1Xzwv8y
	 xpGplKmyb/2G3lf7XJLPsbytNtcSHHR5CXd99yNdwYCzFSYBHSmc1NIUajP+L+tuZHuKl
	 QEq90aCL65fAMu8ElIElewnjFL3/IprfRQnr4Wk6WPb5PoTemxBT1i0dWswR7AlaNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892044;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
	b=Ld4TePQ5G3XGm6XGgGacd4qqDpDyLIlvg1oEc1QRUn+eju7tKih0MLZpIjIpAX30Nx6Q
	 LRRg8I87TJ5JdSRHhCUdTkvye3WivfbcjEhnEY5zy7VKhJIXNkgfXhCPm7LlGdI316dA+
	 VO3TAwZeYODJu/f13qvhcEpv6xJKHt9MNDFNPYTPpFa722gASrHn83RkC55+2u4ZmV+3o
	 OfDzMsAYzbZ6FZ/LWRARljAVcW7xhK6PWTxL/KOOJg4pFnTK+CpQNLVIaVUGVU+yN+19G
	 wwaCKpyaKG/YwYtwgzhK/E/R6r1ytz4p34eid3HaUml5o2eCgYyfINZIPx/QQPr7EcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUSxzyq7;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7326E606A31F
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 12:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7326E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CUSxzyq7
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so3794829a91.1
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 04:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892044; x=1799496844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
        b=CUSxzyq7xFsS3DKoh5XFqNJh1t+Bu0VntKjA6P7IuGbXphQ1Wz6qwtYNbVluCdIbNR
         pYTsHs25n5MOWTt5hJqUYFemPWnmRa8J8N7H14w8ElDcoo3VSfTS5zmPLdb+5jb7rBTV
         26y4ljwqw4LeeZ8IWrbr6EgBRvh93Qolfg0jqn3l6Lzfr0M5X7jml9NTnP7w00fTTNfs
         Q8ftZK3mM2LYsWH/VcpoTdGq+UfzvQ8p1V90QJLUYdyEGHOsH15A9D4LuUwxdpwmWYjN
         bkBhK28RStBf+qlc+c95cEcx9SYPspP6IqWHSmr+WVlLopGil+6iTIhp7ymri8A4ul+z
         eyTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892044; x=1799496844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=d/MM4i8kVZWMk5xbC73Clzrxjv+8+g/b2RSjXfRxSRI=;
        b=NVGQ9hf4eqtQspFCk97rHVKq7tAivT7NHQXkaRMAZ9FVLUBz3lmngQ84LI7YFevsIQ
         hg6lW+f2bM5nVlX3dPYMnV4/LPXcpNGBsKa8+nFTVPF/NEYKpRJBHv0STTiPFm9ZQIij
         EgOf6jNNN57XUwE1gTa/5NQCtKexDLmhWr1lYo+7i+0kYe9wkb4d1T9XkjYBOMZurRD3
         CuvGGy3FTnTtKNuoeEqSjjRqOANFd7KZSSw9cf6kSFryLumCXajDs2MYnBzwYDiZIU4K
         Sr0m8kBJcvb+N6HlTYJjOcp6Yg1aWkq48ZXth2CmYkMNn4XUEMNYXJ2tfSmxRTEL1/lJ
         VxTg==
X-Forwarded-Encrypted: i=1; AL+hErGW11NnT9w/0UDxSZWQ6KfdmDz+pdHn6CemYm8MqOKTLoDYiLviysGliRBrxV8QshAqYXlkMHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHY4FF0rolWuZ46lsKTZaqxDQpP+OrFvB8qIMeJ639gxynO8Qsq
	8ajaRJpYhp5naMSCTToFLCG9Inavck54irPqR1Ws1z75JyPBWy3yPbc0
X-Gm-Gg: AZFdTZfHnYVuU5RcyMUDi3MsOQuO6DViOu7Tf4sE8iBaBLSchzXMLkg8ibdLyqIdL62
	M+sBie9+LFoK7+rfwPuxAMjw1r7u84lYQKPtXEVEnZGrMWwY6gZnJ53/S8DTS3QpTlOkWtvJ/QQ
	wXfqPRbXeB+Z+5BQD5GxXowZJ7P0BH/iPWP0WpeJ1ol0WrF3TLd29jDs1lKJ6T0dUdISWlCPNEB
	dO6qruXzlYwcDFmGWV666m0n0s6doxuBeT0g42DbHqwLhFU+iuWbBFy1zbf19wzAP1gY2JkYo/p
	cA5BCz1nUoHKsLMHnslPNjP1DtI1rBXeocQPSIr2SL1fwQOLr5Y6vuIQzTlbReTX4Us9dz51gtT
	Q7R2xNA5WjiHoVmBZsxYr+XtJTRoyaFhAVS6x86DBXqCbBo2iAgOHtd0CNDGk8E3/WJEcI3VwRo
	e6PPs94Y98xR5rRCz45KA9x6mUn5ArHDvlT/xHYW6MDMlqIGghdjfigQniQnhFjKlo46ZxwR4bk
	9R9+yukoL/t2qj09P5JkgFs07LmQgzXMthMi3RYLomvoU6Pb2Ct2rbJFeekqj279ClbiZflQZmg
	3Et9J2xyL2+T8yNXq5cs50PtHAZTgklV2d8DSEh36h/3MA00qZDi0/psfIPMfJbtAy0OTA==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr18109816a91.17.1798892043802;
        Sat, 02 Jan 2027 04:14:03 -0800 (PST)
Received: from hj.. ([163.239.22.29])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc95d30c93sm30252603a91.12.2027.01.02.04.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 04:14:03 -0800 (PST)
From: Hyunjung Ko <hj351016@gmail.com>
To: linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] NFS: fix use-after-free of group_info in the access cache
Date: Sat,  2 Jan 2027 21:13:52 +0900
Message-ID: <20270102121352.90721-1-hj351016@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270102120647.76459-1-hj351016@gmail.com>
References: <20270102120647.76459-1-hj351016@gmail.com>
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

Hi,

Please disregard this patch. It duplicates Cheng Yongkang's earlier fix for the same bug, which I missed before sending:

[PATCH v3] NFS: defer access-cache entry and group_info free past RCU (Nov 30, 2026)

Sorry for the noise.

Hyunjung
