Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796565689;
	b=zSKJiEWuO+ZbcKtUAVg0UjeEnbLzSiatSQzz5QbAJZHDaq+ymEpb2cUHJiVj7m09ltVB
	 /DNLIQbNGkB7kLuJy+KrzTibVDdXrl+fnb7hZsUA9CRwsznjbFA6c6+WMKReCIgK6auK5
	 9Jd1AMTco5yZvNdVfqG1sM3q/s2lfgjqtTbq9QsrJ57/caECyNa6iyOjOb4GH3xp1BMyJ
	 za5oKKWGqgTZ5LpSOAYBkHEKMuQjC/HVDHyI/QXzB40ZtIjx59uG2NsJWh9tPJRnbOZmt
	 P84J+QUf3O9CTbA5BkqgwX6jWb8kbvGQuRzAYQ9B+7jqzXW2uacszcwgZL8DrZNwxIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
	b=IeCdjWK4bGALR3e0rio6NJiH5ZS5xBFf1NQaK//ic58W67+Jw4G8zbzTF1VYD6pVN9P7
	 uSHD4dWNDYF1mmDZ0YL3XCdiMh3iyDlvbdIKrwWQMX3u77kelK/HCXzZ7C2xyfI6Dqrdr
	 x3mvaOpxfPN6UOzJeMnijC3tCTgiHPnHdDSR5odPp0lqOQnmBJvZKb67TfOJD1RCci9J+
	 dzIz4Q2au4OsYL3WvFZiyYrB3/rFbLqjnOiuEUyCpNI9D354VTrTgFFPenyJJ2qnrjgP3
	 bTMWjUw/4iMTHHuibJmJ3ZBnrpvLut49/sSeQs+kXoPM7HF4ebo5vr96ffcDDWJ6LFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBTjoMW9;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.176
Received: from mail-lj1-f176.google.com (mail-lj1-f176.google.com [209.85.208.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13E2606A332
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 14:01:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13E2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LBTjoMW9
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3adfe7a31dfso1543991fa.3
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 06:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796565687; cv=none;
        d=google.com; s=arc-20260327;
        b=fDKWpQiro8G8cwdDdM/7tYinBirYp7BGVnSrDS4kPGea/dBiZh2Pvj3Q3dSWng3iWr
         q9auPYFJmu9Ava0ZcxK39UdkQpiB0CIsIf+oTDVSK7dpnVR3CpyANr8WNyWMYKc0Edud
         YeHfo1ikRVXtNdQUJc0GqDPX/a/KzCha5qryhOMInKGXUbf/dX/Hzx68y8/s79c0OfBG
         nqjY9RFUyRSL2IAEfdxz0ZUZzL8k+FSh8s54TECFrjgexN5y+Z5NDhTOMchJT+rmVWDZ
         oAw5xB1kfaZIq3vNB7VZUxRBPSgy7pVO0Ptq8NgyskMsMNuCQWsa/Nte5TT9Q9ULKA3D
         azMw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        fh=dDKv3fV9Zqk5DgAqR2dgaYE55Q7WhsnvFaEttqM1fg4=;
        b=YX4pDyweiWHn+ifHmky7BXkqNpE3QhGQAorXp2euT6or2WLThB5L1g3Ll2mLnAtotX
         fAUPwQHjQLSHUI0l6Zs5s5FHaHNZhRW8JjBZS/uuO1uJziCM3eboEYE1FJy0zB+zICGG
         SbCaLcAweunGmOhh961mavg28J1MlST6sZ40uvLA2EIMlX3jC0j20dkq30ojYL0OW5bK
         mPZfgs6HnJP3FhwhOr2pUQgRjchLL3kqKKuGOL7vhvfORWtLpQkd1GtL9y/+9FOZ1IEK
         xzmWBEIwYf/p7Bgi6W3S/NRaGQN4AkqZjC87f+Zipqcldn6OA2UfixXrTNoH0zKkMh8z
         2sFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796565687; x=1797170487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        b=LBTjoMW95KoRfX6eJ4Vd3KgcN3klDFW0Gtg54r0hkS3JpYegn2Zzpn8XYmK4p+CF3S
         lv5xKrpQ9o/8FV1W62t/5g0Qk2u3b7dHEVpa10yAWwXnFsbiGgeucwiuh0mbelH33T0g
         P7i1GqxVqZXAtPSzVRRgZ9I0/rYILKx2sdndmBNfuSAKUvjmngaS+fTPNhA6Kzpcj3Q8
         8vdpJ9f0jNGVvIGipydmUazsdN7dIupqtmEynKTkJaZ5UwqiDtql9YsPL2gRkVPUoR6g
         HtXRUSLykqTyPRP71irbdMygTx2YSsl7k7PKk5/jUyA2p3JguCyjme8Mk0ssV1HKy8cT
         ZhsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796565687; x=1797170487;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U0eUu/pOeeKsSAwd564t1rN9z+InWizBVBimbLCNihs=;
        b=1qlR3vGswDA+t8MHYrdS8zC/46rMdD3yfnZpTmr+B9Ml22+Wan5fyGLw9+VBhhgdX3
         OiYxY2FmsYiDBD4FT3DhHn8Aaj9xv3PqDECMAWph8haSoCxe+tzgffWGD3eVHDzufZKC
         2WmIrCTqJtizC6KwtyEnO13VPz/uY1E/Y9jaEx/e1pNd3o4PhxSDCfM/DdxhenAjTePR
         1ByBPZSYysd38OVi5d08xZr+RY1rCH3ElkWUSyPbf0N7bfwHCVsJI7R+jRxYBotaPeMu
         POjnAGUlnAEkWVFtBnZrD8KypKtJXa5/X810N+5qtYSbrcWBIhK2hYZcPA1XJSfzpb2k
         IZKQ==
X-Forwarded-Encrypted: i=1; AL+hErEFVOiNBGBV5HGkt97QFYqASfktUGdyD9ps5JUmtng3zNd4Scv3gUkXZRzlP99gPw1fXcMmOME=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhFJJhl9uRplO6xLlFAjQrsB1jhoqSFrcPC/l0dMJrSkY0E2pA
	eaUHq8Owx1AixqYEz1KfbaQJPojcC4KePMD8gTAji9WR+P6/KuwB1Glq1xJ1zoKucWrhRC3i47E
	EINese1Lkp9nAzHQCOIAoOxxbt7Szl0E=
X-Gm-Gg: AZFdTZcQhcRb/PpNBUttIWZLt6smGi+zqdk7jDVQ2rKsN6f4fUUfkU3fKHDQUbZMI52
	EwEJOcWn5m+ePCFAn7LcN6Hhr4qChleZdpEF6nTsTuGJUjcbDYb7xGMwMtQFH7g27QH30H0ElAD
	4djfoWrktf5lAKpceGP24UiwPVwl1QUSGZZ0FNQ4fE/HTlgwl8EGptjXsYr+0AWQ78Q1fpHDvVm
	j4WDzgj3/0ssEU4Up0LAZ7wkMMX88vMdSqDNp+OwAy932RC8Y5E07JhtUkrVVjJdvbgvnD8+Owo
	QcGL7NUdi0PwK2lpYXvbTy9FazIpk+IwY876N6+iLmMovwFpYj3OQ6avuFgtci7sTok6B5oIpkh
	5CeX38efFnEQ+ETuaI6l6PEnk2Ov4RKtTGhs95QeASK70LQNVx/eFsdR8A1zFzxHmECN98AGdn/
	YWpiCOFkdQjPrVfPn+j3iWS+tCfoJmbNspPC8h5juf8SGB3rH77Wf9lRTNipqKArr/JJByIcZNH
	EDCyWF7gbkMzgAh822iM06++JFbS0F/ojoqyg6uO6ocg6fZwXcKNNdmeL1hamhY+1S6+ZnJ
X-Received: by 2002:a05:6512:3619:b0:5c3:9015:7726 with SMTP id
 2adb3069b0e04-5c390157815mr722075e87.1.1796565686627; Sun, 06 Dec 2026
 06:01:26 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261203104315eucas1p11120dbb54f34d4c9685d7ab8c7482a9d@eucas1p1.samsung.com>
 <20261203104241.101453-1-yusq77@gmail.com> <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
In-Reply-To: <16b23dbc-f929-4e29-b7c9-0418aa0d8915@samsung.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sun, 6 Dec 2026 15:01:14 +0100
X-Gm-Features: Aa3M54qoZCwov9zVE2OFi9dGcuBq2oP38_Bbb-cirFT4bxK3SdSQnpSiCuDkjz8
Message-ID: <CANiq72kvA9MMAo-Bt43Q75OKMXQQpMKHc4Uozh=SSc1hkxJypQ@mail.gmail.com>
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Franklin-Qi <yusq77@gmail.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:19=E2=80=AFAM Michal Wilczynski
<m.wilczynski@samsung.com> wrote:
>
> I don't think this needs Cc: stable, as there are no in-tree users.

Yeah, it is not a big worry, but in general, we do our best to
backport soundness issues where possible/reasonable:

  https://lore.kernel.org/rust-for-linux/20261020163358.176088-1-ojeda@kern=
el.org/

Cheers,
Miguel
