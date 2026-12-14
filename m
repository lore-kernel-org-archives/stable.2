Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214200;
	b=XM8snkNp73zi3oYXThZAo0x28wAqciyzw114X00nZvkr0VRBxXK8z6gMdj2XR0cpR4eZ
	 kX/sHmZM9udQYgf10ujFnfdFru0TwXzZzTsBPL7F3ptxo0ZFOqWgmXCichvuZZ5oVtf6F
	 HC13tJGg/lLQOTFv/W7OFPVgdulElp96uNAYwIJ3bLOjpFaoianz80WErXpkkVDIEoan1
	 qehw9HC3sQpm7IRPRJ4mQsWAqdgJlic5xW+LiKw8NA4oN4Go7kJxIT/0w3HnTtOHi1A1u
	 t1X0yKY4m8YvW7syH8LkeTsX849DH9fUIgnYfWl9ez4zLQP/lhwr747uEjA98bL1Zgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ypi9TCAfEOVSxwHnUyUrnt9q8V7OMnynvMYk876EJd4=;
	b=SnyvsGgWIsc50su8kpVHRGfyyMKhprw9KohFHy2Bg3D6GkR9KZC6/7TbRhDZdKjj8Nnl
	 u0w3mZAWXMJDtlED9d4cs0t+snOBgevjnf+3SeHRkOT97AVsN4W8ssEV/O7poEJw2WKmC
	 wAnuz86l07YlNyXnZAmYGtG+RTj0DVrfBReetk/Z1SXyNmo41M9I7/Rs36FX5s6jmW5n5
	 Zg1xBgtZFbGf6qXenUke7FawHzL7C294YPDTtyW2CV8+aMZUSs2sa/sRV1EztrBjIxQao
	 9v3AqrgDmarmP12URYHHUWQ+G6AQOJlvOet63/7209lTlqW2nkyrqpWCQTw96iJsqjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpkMGI5N;
	arc=none smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45209606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 02:10:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45209606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MpkMGI5N
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4b563403c7eso589812fac.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 18:10:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214199; x=1797818999; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ypi9TCAfEOVSxwHnUyUrnt9q8V7OMnynvMYk876EJd4=;
        b=MpkMGI5NONvuZsk1fcoUACX8PCBmO4YazdYled/AZr+Xddom7ZY0QmT/lcmU0uhS51
         GPNMUTXUPgyOcD3YfCEPK4lZ6Q6IJoEzaGXzWUSrmfxZ3qSITqzKtdhzZBagETrb0jYc
         onlpR069N6ZtplSmYuRxO9UHwApE/OFKPhQMOGllR3+2Yk7RWrw6eCpEXo2tXwpD+MDg
         JCLekvjJeLs3sVhhRgCZE9pftHECgBZblAoV3umboYsXyXW/OGTaIyEOp7rRVHeQIAQo
         oPOPUp6Vq9WZgix/VAQjDxnfzdWx9kjsvusUXv31cp/N8LcUSD/MxjRznT4jQCvTmw7h
         RH5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214199; x=1797818999;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypi9TCAfEOVSxwHnUyUrnt9q8V7OMnynvMYk876EJd4=;
        b=LS2VOadLVL9pUfcpjlea3eeN82IcLbz/0OuygX8/qR4KuQJTKZGSP/QTMxJJK1ZfbZ
         WG/Z6NpyAZZpmwP736Q9vZzsLyCwx1giUiKY1mCOehCkZJwxTbaeSOOI/eBXLq5GBJ0z
         kiyYLQILZscmwx8TAWxv0wWiQerPkU2Wp/1cbdqNU7WadiSeOE0zhBIxL345gsZSjPIu
         9l6/bmLs5EAk62bYvaB13ZTVJRXRJTQMVEd8RpNBBbOk/q7GLn98c0Ad/21jnVA4f9gN
         H7EhEQzCqWuGXt5zczUlyrhIuLowB47HZrnRdDHQHRzbAMcdITL0kkUiWPo4msZmPQKr
         oTPw==
X-Forwarded-Encrypted: i=1; AL+hErGSf/1ywFpRtmJDzyeXEkrb07RwuHv2z+MdhAhB7mkwAVXkM5dWA/0gQYUTnNm6/aNhDJnQLew=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFSf22T6vAQZvZEyb9tpqFFJ2HO0n/i0tsnuxnzhQD7ItikjfM
	G/QfweaBrRM9i+aA1yf6qxvHovt1lCjlsQt9zQf3CGq5QUQk5rGUyobL
X-Gm-Gg: AZFdTZdFBwr2grrM7Tj6tc++G6OQsPFygo1nMtRKe92vS7tEDkpYGo2IK8ylb4yXvO8
	b59xXbZCrmF0BPp+A4gFjRGb1RVzUKWlbQVHpbJOtD95QB+7WXb1FH9BnMVLAuBJ5GZcfCZ6ear
	1JB65CzxUWPz2O//p8D+tRcdWFXX8jf52cDaM3u5Owi2yoVzvvYcTNdPqkIjYHbKe8TsLiJDmQP
	Rm8e9jbys/9l1qAIOLyamNAQ4fB9RdK4V6nAYf1yDIqeNj9ViAoUJUtJgV0m4V7V1edjopJE+dI
	85pFwTRsw2M3mub6pOaj5oBAlPgFllaUHKTJ4yappZGR0qE2S/M9AfM6IjMTpjJ4TOQlx6VecQ3
	6uEutRGd6mQv1KUzT4Hh3nnXYpKfdCg0+HsTGO1UPXFGyLki9nRJIgoX/8jo91dFG6NCybDfKDn
	ro/ZW66dsTm5tPkElat7R/lBO6maKLGgizvFcjaEarIQXEFh0hx4zCxjzX9yBAFrH9Nd8yv3h2g
	8lGBxOKNLc3qHGiiJQZxG61dFwQ3XnJj5mDjPGyEkxKo3jUke/vDadxDN3nt6QHvo9KwKefv9or
	eRBxg721KnVfM7W7+ar46NDxGHFrXXPTIH0NOjqiRRq175ypvasXEQvjZmVKAKF8Mb//TnykzZD
	rcESpQZdBfanrOYBqF6jkxq5m7g6QAQ==
X-Received: by 2002:a05:6871:8914:b0:4ad:8707:dafa with SMTP id 586e51a60fabf-4fef2d74fa2mr5262784fac.28.1797214199318;
        Sun, 13 Dec 2026 18:09:59 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5afad116sm4148295fac.10.2026.12.13.18.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:09:58 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: Thierry Reding <treding@nvidia.com>,
	Scott Branden <scott.branden@broadcom.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 0/2] mailbox: bcm: Unregister controllers before destroying DMA pools
Date: Sun, 13 Dec 2026 21:09:56 -0500
Message-ID: <20261214020956.2367295-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261103-cmc-mailbox-bcm-0-a4f6f65a1e@mail.sdu.edu.cn>
References: <20261103-cmc-mailbox-bcm-0-a4f6f65a1e@mail.sdu.edu.cn>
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

Applied to for-next branch, thanks.

[1/2] mailbox: bcm-flexrm: Fix potential use-after-free during removal
      commit: fa27ff5ba4c1
[2/2] mailbox: bcm-pdc: Fix potential use-after-free during removal
      commit: 588c5c4957d8

Best regards,
Jassi
