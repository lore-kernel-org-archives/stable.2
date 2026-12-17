Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797481518;
	b=JzzFlip9aKq1qBdGZ4APmcb0SmBSg1xTmsqxLLDcOaTeu4lzZLqbC6V7C6xzhrXbyvEo
	 42F0vTgVtGzP+HImqSGttIqk4up5xEoeZ0k47kKIiqfc4XZUcMcduxe4sRPoexVctnN/P
	 5ZYt8giXUZpNv/LMlzURowfhxgwUAJLbLbqBrsfC/ZMCGQ0VbsvkdAtkbKVffYAOs0EAo
	 WPAKmnfX84kqUWjiEkZDNDoa3GYMzR6dfWkFRbabDXfdPfoJnw9VFotBTfS15EKj5Wiv4
	 z+83ONSrXF2O2uJrP5oXCiPtr8BvGs0Ur9H2mEjJZTYV6qtV69KjN4AZ7vL/pwfb2Rw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797481518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
	b=dwwJoknlVViXjwEPIC6YOOwi9rJfUZ+k7fG0ga8WZFW0418eq/rQq07MjCefXsHaDN3n
	 8JDFObykQ7G1gUFC7v//bqz9aBgFbeUzJjtOf2G2BfYs5C62MoBmXzWGD9Cgcqp3O1UMK
	 yjxHfrNGZRQBfUQS568Irgcb8yJPhu7K+fQeXz4wGQPAw/ixRZem6LEwESJIb/BdmMCli
	 TXM0Vxx6rHbKrZ/QxHDdIpwG3JFOG5KLqA5HHsmncIhlzIRmagxfbueNv53RLP0oKiEzi
	 wHs4RA7eZfdgGpVfScKbaLQoSMLNY/srct5PoHzZwuGd8v2SlTVsXLW6X5UBDg9tgBg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="kHnza7/x";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF787606A322
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 04:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF787606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kHnza7/x
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-560369c1dbbso165671cf.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:25:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797481516; cv=none;
        d=google.com; s=arc-20260327;
        b=BaWrS359y3djVxY4B7sjuHDuhrOBy+DVpLDyGtgTAKFn9zAHxphhQEybLDqFk+bPTF
         0usphVpxCm6ahqFIcI/G5MC/YdPMr1/bbyc2ulo8PsmHWb1dlvy/mQpu3K6KyLOwtnSC
         ivjUe8gt2jZ53fAtKROofQZJFRzwqFGp03Jsp8dx84NY0o7qvtPYiLmQsW55HWLXA92r
         ulpPHku0TcH/ifDfACLlu9U3TA/qiyBn/vY0fq4ibvJkOuVmic09h7ggTj8bHN5UBcdH
         e1+2nHBdWn4gEfj7Ohn9y5XvU6QFQGPAxMszKBKBJltIBZdA1NZjgpR4xae/k+jOePYv
         hSvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        fh=DL9ub3Q6tR7VTde9BKHuy1qA5MaxmTPRinGs/B0+OY4=;
        b=TFcf3elm0KCALAQz3jJjJzebgdoMpsnSLLc7b2kRvTVE5qo8DBtB4RpvRvO2uOUKJc
         ue5kDbTnuhM1w41sR0OwpFksRNXnzHoQwy2pzIAOvBcoigwSm7fZwOR6STSm+XRzoB0D
         fvkG0WPV/iI7GivEt64V+JzI3uYAqDeWRGj1TeaT7/8xscLskPItYlrPf1DMAQGiRQZE
         nHwZ8b8iLx2tjCxZxpc1g57dhi4joijzqOdoDULZV/hSYYxo0sHHDlLKGmShP44epIm1
         7R7gdAep8Vp9AB+JOUke0c4t640zmQwfDCrw/MAQyzAnOynj0ziMJrZ/CKWYuITxKWoz
         nPXQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797481516; x=1798086316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        b=kHnza7/xNImh6CNssQ2U01Tr8wPXTvqkjCgPmeE3Bh9xJMQ7tbv+pW8ikv3JwpIhh9
         HFsq0XYAujhaSZVkTZTYytf9a98kY1Plh/Jw0YM6sQssqyFAYf7TwDEKk8+hds0+Ea8T
         f2ZrdHpeUZ7MLtgKRGudPnGa4dhqDcK5sYWYJXyCDc0pBqjGjfoPSPNP5/KgkIiSm2u1
         gnSbwlZ/3mIj66lwWGX8ET4GDzNsn7p5KUrp/bFtPrHjkdBGKhomVLXBdrw91v7PdyyA
         BlKjvFH85faOVuSHsY6yMJTKGHC0gJYO98uQ4cGQIOozoJoBuAFqfRS7q/ECxhGmPG/w
         YEVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797481516; x=1798086316;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DTmiLxdARpENYTq0FkltZ1p61v/IhHdKzBe1mtDDchQ=;
        b=KJrXYB+Mw/62TAY+XjPL7t2zKOgNKC/ytZFnuB1PXpCo5K2MSeSwXOKydECLp1RuoM
         w/t9fMDbHsSPmvChLvKbZ6JKC2Fhclzd1i8CwoiO9fmi5YxSqR+3qban9YDsZo2bwMhE
         FHP9SZ34AoUWxpnft+Tn1s1WlPph33Cx0kcTmghc22V2GwXQWtR1VilWiCENGPSUPuvZ
         r+hESx94Ls2XiV6rCvxOTQTWWjUs4irHjZ1ChFm+jn5a+cM0rLH/VlzNYMrOm3+qvK+b
         fi0eBwcp/hZeUXV4w0q/V4lxCBl8M9sxLu0I9dcrmpgAhLtqIzH1uJjFasDLJckOVEr8
         qHJA==
X-Forwarded-Encrypted: i=1; AL+hErHzy9VTq0QePbmuPYCGsyyIvVVlqMBxsS/0AzRusTDrRIFo19eFxigro2D9qPwrhOfAK6a9Zi0=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3xDeiVQSrTAiwm9uSo9Xjz8RVKuM1zz1YY2cDTivPtC3nSZDR
	OuWfV5KNbqYGTeBvnCfRAtBlOcCFoz6g1OPIMA1WZYwE7ekl1Z5qqDlOm6DEOz95VwQos4eLzof
	Up1a6BC3q8e7aWArlawlCgKZsPbvxfDkVyr+MUzEsCUDbMkT4nKr+zopR0N0=
X-Gm-Gg: AZFdTZd142QSyq96epnHn2nkNa8bHOCjedqV8mrDlQnlwvGMcoSI9JmVckG2k8s/ZHQ
	PyOTRTjB++LKyI4PzHNHIFQCxA8nxhHySO51nUSKkNPgUnyhLM7SJGv1KPjUZiHKYSdlnb4sXpG
	AsM3qZ5bF6FwHXEG7kJLjqSVZ2fLrQNWVPz5pvJkcrBm9/zNj1vtOE0SsKIpkA3p2SSvKaoM4WN
	M45j5MYmIm0gm93FXfRrCY2nHg/f3XPplQBz3buAwzg2tA9AgrchfV9Cu1S7FcOcjECitRpP9pt
	4K/wiAvWrJi9W22682GnN4EfMvs6khFeJcPDXzHXRe3vKBC4TEDQJEhNxF61iZz/Wng8Bf4H6aR
	Zn6ktAyMmmRqkg/RuUXIH/EsT11YyYC+jFC53NajqzWniEChe6g0+ujax+D9RULrTKVfVjjiThH
	TLzwBvPTMkn2VgYqApcIVN7RmDjfgvTcD5oY+dslBd/9y5BQ+cr/gDAuI/Enfx5DTCZwODew==
X-Received: by 2002:a05:622a:260d:b0:55b:ab4a:6fad with SMTP id
 d75a77b69052e-5604a1c898dmr7260941cf.9.1797481515948; Wed, 16 Dec 2026
 20:25:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com>
In-Reply-To: <20261217034734.253531-1-jmaxwell37@gmail.com>
From: Neal Cardwell <ncardwell@google.com>
Date: Wed, 16 Dec 2026 23:24:58 -0500
X-Gm-Features: Aa3M54pz7gY59A23AD9eMut4Kvinnbg5E6oyjUKhsokseMoAChP2rAEihTk9IXg
Message-ID: <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Jon Maxwell <jmaxwell37@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.com>=
 wrote:
>
> tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> TCPCB_LOST on every skb in the retransmit queue
> (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> TCPCB_SACKED_RETRANS set and the skb still accounted in
> tp->retrans_out.

Thanks for the report and patch!

It seems bad to do an undo operation while there are retransmits out
in the network. That's because, if some of those retransmits repair
actual sequence holes, then that means there could be real packet loss
that the connection never reacts to with congestion control. That's
why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
bails out if that's the case, rather than actually performing an undo.

Do you have a sense of how the connections are performing an undo
operation while there are retransmits out in the network? Do you
happen to have traces or packetdrill tests for this case?

I am busy with other stuff right now, but will ask an LLM to try to
figure out what might be going on in your scenarios, and write a
packetdrill repro test case.

Thanks,
neal
