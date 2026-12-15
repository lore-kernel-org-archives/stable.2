Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379024;
	b=vnBvaKUf5Hi3zvNHMRpBEOkujjQq+K34+0jkg9T65gM24wjiP71E4J6q444zmI/WtmA6
	 TFXHmmVehAnRQUiFV0eXZvfHOl8XBEs5INsCof+e1VcpHbC23vUL49zqUPmfhkcHhbulM
	 JNclCcKTFFlFZ+38KQvpOybxT582dui1VigNOqkA+wmgiDwHfqD8zL8Jzf4qtb2qsiJLh
	 DR1NL81NNGr9yljQQypXzAD9W+OzrlYOx+rfGY2DgWPqbWNu6HY9HJEb65ky7p+j2En7y
	 8HZ5teaB3hWHL5u6fw5ylnAMkXOS2RcrLNo3OjF/RwT0vxvu5EtQRT1A+/d3LD0TCIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379024;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=JQ+Zf1BBfTv9UlufdgvDVdDr36eVttoUoV6M9rNhIiw=;
	b=K95sqUV3zAo/RKjhX253hPPz3Jo7A23qos7RXaBUTFDWnVRLj2uz/xPTy9GHP4Z0JZiO
	 Eh+Jz0HtwO2aikmfH9BKvHEc5X+85Kjtt9j4Y/ynuR4mkoloqngdEiT+SRN1W8MkBXMW0
	 H00rO/XJuLRwKjLexKJSmWe2EndwdG9GwJQbAYW/kHBG+ihrfVmbMJYz8H6vWH3l/XI+q
	 jP0Ot1nVSZzHPjxJOdATzVqHbKE46gRkB6qF6k3t5lrfJoopNNxRaLM+FYnIDTQUKuqmD
	 tMjs52xAopQ3sL7wQpm26p9r88lTgVTHmcNy6zf/NIqjNXPugSdj/Ix0O7QFdRayz9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfaMZuvy;
	arc=none smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE081606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:57:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE081606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yfaMZuvy
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-9906034086cso379219241.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:57:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379022; x=1797983822; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JQ+Zf1BBfTv9UlufdgvDVdDr36eVttoUoV6M9rNhIiw=;
        b=yfaMZuvyQpVw1WjX9UDMZ7yULMgyFLINtjZyQ/9fyBVvBxuQtwPKx6Lu+uxo0lLAUU
         FtWLHWtowY21dEU7FP4cz7OsK0wAz/5D1ZmMn/btItPMfMf+ZXm2xzQZsTTYsf/CwdGc
         ZEdpquJKnbG2PJJdCPMuCcvspcKAwTKuYLmM1pheBWkJUjGmwAwQCoo6dQcs9iBiuhHE
         S66Z3/NusmfJ+oa+Em5xuVqV0QoJuhLVCcY7z4SnfCph2BRB9zt8ySB3g1rwAtAEbtvv
         QdtQtHpsHxUqi+KFEwWoNsyGflHuUGR3QKVsyH/CqmMxkoxDE8h/m+8gGHA2Q2TfusXB
         2vLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379022; x=1797983822;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JQ+Zf1BBfTv9UlufdgvDVdDr36eVttoUoV6M9rNhIiw=;
        b=oo362MAn1Z8kyUJ8dd6jU4TAUcncm6NuADluGHM14XSvjPzBHgsZWndLBLxXS4e7i9
         Uy+tdYLj5A50moJyHE9JLBv/OFy3tyR+FKleft7yTqIbCT3dke8uKqOIQayVIrtT+6Q0
         DYOwol+pnlo/uLhVxaGO8KLcy+/1BBTLH9LKA4QtdcBJVoJPlP46iUKNZa9WnuCNgazs
         2ACE0C2I5t560Q1kySNyC4uErn48DvbZ03e2x3oRQsIC8RXoxR4apvn4lv8Y8vjSfcBQ
         X8fzN7ho6WndmCWAfX6oGpj66gG0jaYazNMuaUtbP7EBKcdlYtDuVLQhoJ9TEVKYf7DE
         frIw==
X-Gm-Message-State: AB4q+uFTrBqF5WVv99CYjhS1I6ReTaSyAoFt+xBwUkwlwnwLYuFc4gH5
	+7K91C1dc2Y6OjLJDFGx4UuXH4Ew+GbQAZZBg0Qudu/LrVgD801TtxWo9v1whq5WQiY=
X-Gm-Gg: AZFdTZd0kotpWGNa0TAe1LESpzzLyjrIjmSaCTRy5mtn+nVkQOvGIqjwhTj9RWjCSDl
	fGjK2c0j5ZLlIWfXjRBHhbkI9DruuwdGYu2vbuVc7B9/sr+/5z8HR8gFPuG9X9az9nZycJNEhQK
	nusSFsqZ/z7b3uf9cBXpBDmFUSsjoaAWBC/fIt7WgH/sxYUk2P2EVs4MVYezd3t7uuEHGjntHM2
	YpqqWtWo1mij8++m3/K7CY5uMmTsfoZxTFYFMrO5Tzk8Ony8uZ4KerKS9tRAvxdr67Zp765fQ9G
	0d+yyqLRlK9+XqlHKTQxMdG+13hPqI6yOf1Tps9Pw2ywp2YBT2sm92fzNNwKZ91sKrDv/qPvM/t
	flO/1JfvR1an8dv3h6ZFbKoY18KjiMostncqu9GC/GbLcNzDHYfdGlU9Tp+HEoYX0gk9g5MJxCb
	XN6ZkFqGIj8dVNQ3DwKqVSaDFiCYVJwxnQucxV6m42y2o0ObWMUCk1AyDOGzc0146uH4/6WzWBb
	lkUOZb454iASy/CNe0bflLdB3c1o3YFKA8z71tuGgJelMsn94Ks9C9cRahLhe9rgygieyV6sfus
	iSZJ6kbO5aPk9MPCOzlOqpxf793OJ64KBuhO3BWwXPLFc6UGPLgPUr3HI6O34DAeLdAqpKWVaz5
	6Oj05keFG6bWEPYiomvG8mt3e/Kz7oJp/Rsvc578=
X-Received: by 2002:a05:6102:374a:b0:7db:867a:ef6d with SMTP id ada2fe7eead31-7dbd2569cabmr220410137.15.1797379022557;
        Tue, 15 Dec 2026 15:57:02 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dbc052e37dsm1133913137.1.2026.12.15.15.57.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:57:02 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
In-Reply-To: <46d70063-f82f-41c7-8e65-957c2c80f5c7@gmail.com>
References: <2026121501-tannery-paragraph-d7e3@gregkh> <46d70063-f82f-41c7-8e65-957c2c80f5c7@gmail.com>
Subject: Re: [PATCH 6.1.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:56:40 -0300
Message-ID: <6c28c125-2e41-4af4-bb75-19fa4d8ace82@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please drop this one in favour of Sasha's backport, sent earlier:
https://lore.kernel.org/stable/20261215213335.2389589-1-sashal@kernel.org/

Sasha includes <linux/kernel.h> where I dropped the include; the rest is
identical.

Thanks,
Ciro
