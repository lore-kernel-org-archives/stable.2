Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435789;
	b=VKyDZnoSSrSdrGRFLoe5w8kzNMPv3rFjSlXiz90AcT+H+Jc0tDW4QzQUHg64jSn5QB1w
	 MpoIKtWqsO61tzmEEYPXHuGdXxChNpqmzxq6ALD2jIWOO/C3r3ynLGijWbGiQdLXkT5Of
	 fabe4kf9TNev6OG0l0OZIEtcBEyP1jkDqfpWW9I7F5UnWSlljWD5KjPsRYBOMgzpI//bh
	 +wUxFz2J8pFKmPeQMZY5ubOfOHB7ZAsyw6KAWNNHo2DkpNpGVWSYolRdZ3aqG6OG4z4Ri
	 wnXwIH1unkZ/LN1W8Dtd04vEJy8urWtFJX6x1maDoOa+/Btf2w8/wH1rZxcsd2QlGKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
	b=G19j23tLlTJywtyNOsN1rb2Dn749V8UEN0ngFvpOIBvScC7UrdsE2Gm/mZgWMS0BbJe7
	 kQscLs+W7cCcK+6eXhRjhV7OSBr3B2KnJd6ayW5zaFSfGesc7JWQXVuCROGTmAnAm3sfJ
	 JW3rbYJp4nxE5VxQP2yS8bsdEP7IZ3scgpUh/hnhi5busNgZcro1MXF7XMlsqX3W5yYiA
	 Fjn+MfNjKRJnjI/R58cQA87KhjoLzOi9VM0jnub7fHDpP4zsDYOGHaaXv2WmV1UpcAnFr
	 LXFc0PgfWk5qqOrG/08ROyErCNaIvPS4VcjjAiW7l1nlXiFVio/5Qm2qwo6Pck5ACAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82BCB606A684
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82BCB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7dd7d7a42dcso3092352137.3
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435788; x=1799040588; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=WmYhASwhZf30lqW83XZqB2P+XJqkESgfCG/611ZzwBhSxbX1eYxcYha+MMwA2fbOdK
         eFPFNs8gH7NQiG7JA+HzbObGc31hmpET++qVrhGKg86ZDhzIf63aAcsjgaLiOgW6cSdi
         h4L6xA5RwedW1wU9zj6AmKwA8FRd48722JwzVOmxXQ+IgFjs3kXJ/8n2LrJAFJoGPxOc
         s7zELCnxXn2nqz7BOTpCCy3H6dc43+VL9pUz5dzcZJ4v8h6AuPgnNHUVSZs43v5QEpZq
         KvV0jm8OYTqIF4GPigaru+ePVV7boKIQnswhw2uZmVxuOknwFT2DMiBcPPTsZlNpjy06
         kooA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435788; x=1799040588;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=yNc+0RyAQrCJUdbQ++KK6G94+MfChyAWRwPBFGT9ApijolOXg31Rd6+6ShZtnf5DI7
         6Blp8FGBnPc1mN+YiXFxt+PtMfPFgrFEi7ky3rBiAxwR2vMXj2thUuRaYT2Q2Nj/JXvf
         6QRN4nSc7x5NPqjtHHSfJ25QY9ZhxhrrKqSU1QkTq0zIzC6MOfZnP8ulrCB9G2auAWtc
         h0I0YpjAIgrFmEivT0ZtNPuJqa7/bcb8FCMQSUoP9NdRecZJ/PASHOcIYtFrQKVhiSXc
         4jwAoYWLl/DIGO2VwpReiCCdQh4bPbVbo0+apGRqehWlTNbLKb2jRe+ebIsctGdBASiz
         f4Wg==
X-Forwarded-Encrypted: i=1; AL+hErGQGxOWVxQAgo2nPsn8PWpkfXfa5uv+mZlnpUWfBYG1k6ao87qE/02awfBL/fvUImje0T9jxNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFu+BVmGERtEEDomwJzF2YXiGqb6LCln2L5UClWRUONQ5f6xBhi
	LeVXLppxnODEmMBuL++KV0ROPRDivqaJEAWmMBohAIEuBaTxKjeoPux2CAdFEg==
X-Gm-Gg: AZFdTZfrfm5/UozuYgStuQP6GKCBnvLIRsFms9+Sm0ZuBCU++0q3IsZk7QUyXuertOV
	wRF6ByZhdzbIhLM6JmQWyvmvQ6HhiS88ZUc7jXyVb5fRVtKBDgeDCBLNNBTcZX2Hn1Ppv+tWLK6
	9ePWKhperhTXGeZzsH3lpQPD5lt2DQdicBz+JUG6OkitngK1eGOlLl+ETGL9GzKNu4bEY2wJ8Bq
	PCEXAKYc9lANDupbm9ZUbAXBcDY1SuBLqc/ROpBSUnwpuwZUGSAv9P9Ebro6RlkmFQBRTnyfjZz
	nz/fU5C8xUF+4f46oVRKrv4XlfjSwoSTJcybz78UzCrbo+k2kO1CPgFJsmyN9SmRoGBu1Ky8S9/
	fh297BBnRIHNZyUzOfsGL2I+6EbJOehCB6lxWraz0Rs+UyeMQLHeo+EpVi8UrTQpqp71uJO7oqG
	7/+mMIF+R9QelQgNpM/06UNS/nlyWBS0gazFNM+28kf+172pHCi99oNKjVGWELPEllSfPuy9edO
	i0okD/hwf9snrZP9Caz8DIm6ploBr6BYmVgO6EKkwn8a3GHDi/5ldKUDT6KzJGYVbaqOtTmz8ez
	e5I3i4pPwPm6Zq8l2Dq6rfprMrlFvpOG4+38avlQuIB7i1RVZUmK91BMShxBiS7UkhAHSSFC0AI
	IipMqWt4ZGmiX0An7/wH00LxNRaJThyZYtR2BpITErAt8hS3nWre40V1iVUY+rLsjCZGMK8a8Ow
	==
X-Received: by 2002:a05:6102:2c02:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7ddbfcad5b7mr6143278137.0.1798435788203;
        Sun, 27 Dec 2026 21:29:48 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm8609908137.1.2026.12.27.21.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:29:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 21:29:45 -0800
Message-Id: <DNW4A29NJGZU.1X208OLIFJCS1@gmail.com>
To: <luob87709@gmail.com>, "Bin Luo via B4 Relay"
 <devnull+luob87709.gmail.com@kernel.org>, "John Fastabend"
 <john.fastabend@gmail.com>, "Jakub Sitnicki" <jakub@cloudflare.com>,
 "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>
Cc: <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
References: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 27, 2026 at 08:21 PM Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:
> unix_msg_wait_data() has several issues when waiting for data on an
> AF_UNIX socket in a sockmap:

Let's reject unix sockets in sockmap instead. See
https://lore.kernel.org/all/DJHKW8E1F6PI.P3WUIG9DZE1K@gmail.com/

pw-bot: cr
