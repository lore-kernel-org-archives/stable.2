Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798036834;
	b=eCyCFujHpV9sdaW2qiPRANhMLP0vVGtJZPOwP2LbxfPfmDQP7bzr+Lwiy/C52lcJZmeK
	 t7c1sDYFvh81gf62ZAoX6Wq/HrS0EDJstELMaWiKeqarPrhP+NAC85JiI+TLAHOE9kqg9
	 Sa3HNZqnZfSc0AlA3LDMmU6wbinFxaXGwXvr3jeD8jzYv+0Prn219Q5LejUFP5oDLd3i5
	 0fyaMlkC+hcqsoCKzW87lFt7PrkjriWfcITwJnksYGqz9j3wWbTe8Se0r+ZIIXzMBzAIl
	 c22xEsXSPfYRKydUgJD0ndyZ32EKzLy9zKIiWIC4gY+yuLGNzubGfChPiSoNeVX/fug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
	b=vxAGRzyUx4S9ID2TO4cEQgGQpQT4zlxHu5kx6B0vORP+uKNseBsKbZJet9KBEJmLV2VW
	 XYDAedHvN8rqWr46DxqRcU35RyHTMgadGFk4GNS+n6FdIlytf3KEvwP8I+54am4yskAJj
	 CUg13GOgB0VAsgrOCKS8bAg4OeHcmmVYhyXmfBhElexccNthr4OxlN8fHw/KfipFvUZxL
	 3BmoJntCjlv1xpDeBv+2qZgeCHk+bzzwdDJaE5cPCdgaEhIHaCGxcMav7JQ2s7Ok7QkES
	 9eb3uucETPDdfXyJdhj9pygrj/sLF9T4p8SNxNh+4au0tY2GbrAJkEpJDq/1z9f9GdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/LOxk3k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DD80606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:40:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DD80606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/LOxk3k
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8e0bcaeed37so1641197b3a.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 06:40:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798036834; cv=none;
        d=google.com; s=arc-20260327;
        b=CClKmF4rxpigI4PYlSALC+cXn5pdIImd87acKwbEDg9ZhS4V1AcjigiMaJNg055WSN
         LpJyyD6tEKqMufrsZcfAj80u0pMvOTwtsVuc36NyVNU8z0SDvkMX3qMRYb2G2gVyQbI4
         lfMoooZxuj+/BkzbcFwyYhUv5LeGjHOJwU4a3TwxW1p1EGV/0RPkIeWfJEy+fOSpYcnB
         mgToEycLJKSKjfA7jzNg93MY4LorTEFcA1gY7RYDsfIY/hYn2lbkzZIdXAbrPGLZq14N
         q/sggx2Mu/GjcfiZUag3UVO5amDd1lZ1V07nlul5g/r3acqKJMsQsF3G6ErsvLrlPTr4
         xzRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        fh=DyOUiGx35d0OW1ZtaCjRCkglfRGSZNflbau9ECDH3iA=;
        b=Ooho2haXU0Vbk313g26bKHGmFYTMNdusgY0h8jU+Y1yx4So5cyQT+XdwZresM2Ex5X
         WXDTyE4xxaRpyIQHvkBLdVuPYZQVjMIsMOc5QNxN77bprTBBsWhkhSbTGSUL0ApyF6mj
         V2fy4KPINKAtuREprYYWo5reAJ1rCVtsLcePH8g1ug5Bk+TuOv/UduHrSuV8d5yNZeJk
         dcz7NZkujoOBAR0JQF1WBeUIDok+Izfjsi5fSmgVhU99tKd9cx+SPaPwmyDDKQtOuPGC
         tvNSMCIS6laozd/U639IUCHjFztskq5giWavcpNg6C2N4FbOF4MISOyPbb/HhznQxv4z
         E30A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798036834; x=1798641634; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        b=A/LOxk3kqRudEcw9jqQHPTSVvpgYjSoWC7UBUWXYaT6zq+APbq5+nRIZ2ZYgyMT71S
         YjYHZ1o/XyAaKoinpmOBAZv8KXWnS2/dGhrtqYbpzeRBngUeJvAnsiUQBRiS00tYwaJE
         Adu2I1NxN2hR/qtGj6PDP3xMZguBGq62lBPvAknHWO1uFNnYbw+fkcqgDwp+RYuo33pA
         aRLRwhDgCG4cn7ta+jMJBfCwk8AYbGMOZFtFnajQMQAyOjZ8o7kObTy+qZI3pWbiNO0g
         vDJsQfrf73GeG/UcGzk/Ghl4neWCqwjHSJ9hXkUoagiIE1uNVZfLUlPuPjg3HV0AWUYC
         JG+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798036834; x=1798641634;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ngk4ggXIS1WTb2+6YoG+y8QGsmEvFJ6W9RcyizIIJi8=;
        b=droeBGE4oCAIzL4dV0AnIk7yYOwd0P2FwuAX/sWkt27+47Ap+cUco7SuIxIcdeOsk/
         zfGNbzrj3Pmwf9mgsXAtrPH9m9ZTMeuWVTe3EtHbfMg953NCwZQJCcde5RCbY+zutb0G
         RrigRSos2QJlfgcuUAPCwe1fvW6xrbs3uSe+llIxtkH0q678HVu6MthxzR/jEowPeCAt
         gYeFoSQYSEXIsnTTUJRi3dCdGZog2B1JBbfeIDKR3KSBjLj/QKe5ygO230PDRe5edB9i
         OqC+I2dc/9mPA5jXYRV9pdVBFQ1GPRs3hlASL+0cFJ8kpkJsyym3zxmvfe2TNtEewVix
         5OAQ==
X-Forwarded-Encrypted: i=1; AL+hErFYbXCcH7JbK46N8Kw0k2x/t9pIfqwnI2+wKxCdR0qtdFFr9i8c/qrUOJacdEY9cIJdqQUETsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH139uDuDYWizifXMDMpM0lN1LNA9/muIdO++xyyOxys1GATAhk
	D89ecRK4NXGvOsvR/OMIem5XAFFOZLNex+1PK0Vx75dT2STFMB5ThvxzpvpDuvpkvTrAGBLcGXQ
	DtKWkQfkpC3yJIM0JMV/8hIbfVwa3pGZ1enS9
X-Gm-Gg: AZFdTZdeUVt1YNrEXUv59ppTLpvWfwfxwJ2FJK5cT9eUG/LFVtUGvixJ2IeFYjfp9Zw
	ZqbkxVvgdHNtI4taR0SUjWHLGdlDg16q6M8/okofkO4lw2hQyyqJooPJjejt1uDAFfVriW7o+JQ
	wnEzRG49zyTe1Ne34LOn0rmlYv73ZC0JdKqf4eGyw9QYkSel8PXbkDxZjdTtWStVi1Knzk0GCJr
	GReJbTA5D0dxvk/pZGVbNpKZj++xWbY+GIWkGKXBUYD1WFzYIClCF0mDxIvUHJTsq+S+zUvz5Ld
	XFd8ba5yoxpXUI3PUhXyxw0ysnOX29mdudnUF6h7uweMxMrLUneNs1jEM4xIbkPF11rjmcQ7b3c
	112bdG91SIiNydzMsiAdPjtg9IEkwmSBaEpCWuxfyh5jyW6vN4ZOx/yD8izhqfYexxT9WUqsWhn
	gn1f4MqLGk+y+CZLaYcn0pYLy/dsLX1wyL0VpJTgI=
X-Received: by 2002:a17:902:db04:b0:2f7:2ec8:a778 with SMTP id
 d9443c01a7336-2f7722e78cemr52383285ad.17.1798036833590; Wed, 23 Dec 2026
 06:40:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
In-Reply-To: <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
From: soovwv <soovwv@gmail.com>
Date: Wed, 23 Dec 2026 23:40:20 +0900
X-Gm-Features: Aa3M54pO8RBbdXj_1q76hrl398bTVmbCYeQ0Fxx1kdoJHdqCdVLZzmR7nznY-f8
Message-ID: <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: Alexander Mikhalitsyn <alex@amutable.com>
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thank you for looking at the patch and for explaining the problem with
it. You are right about the capabilities: the owner of a user namespace
has them there, and that is how it is meant to work.

> Imagine somebody privileged but sitting in non-initial pid namespace and
> holding nsfd fd. With your change it is now blocked.

I see your concern, and I should have mentioned it in the changelog. As
far as I can tell, an nsfs fd would still work, because it does not go
through validate_nsset(). But a privileged caller holding a pidfd for a
target that is not visible in its pid namespace would be blocked, as you
say. I do not know of a program that relies on that, but I have not
surveyed userspace.

May I ask one thing, to understand the design better? ee8323fdc827 and
0a5864ad213c return -EREMOTE to such a caller for the namespace ioctls
and pidfd_getfd(). The pidfd_getfd() submission left setns() alone
because it requires CAP_SYS_ADMIN over the namespaces being joined. Are
the existing checks considered enough for setns(), or should the same
rule apply there in some form? I would be glad to hear any views on
this.

Best regards,
GeunSoo Son
