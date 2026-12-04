Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409258;
	b=5HVtXMVSxA9h/rf4lg4q+LxbOpI5Wn0akDtp7Zjkopfq996qZd00KBNAVBlYTju6BrRk
	 mCCQsbrO562TEO3FRP8h5D7ukaZtLsVS/xbvm5wVQOfVxDSyN7es/x+x/h5FjrbJIcfYp
	 AcyeE/nKoImAYxobdkKFEydwTHtqd7wzTG2/VWoU3lvclrCZdVTmmRkvMPUugqKc2Smfh
	 qioeWoNsM7VGk51hlM3WvHtWMRak3ACcyOhmyZUsuY30b244YPb7t4ir3tMVkFmfdTqe4
	 m+nQugJJjS7XGnL0l/PrbhvmFe2R86btjnG6QgIGvWXofVgfhWNsvK/e0NezY5IXkbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
	b=jX0FQZnVCF0xT4Yn/a7sxNT0ibKjMbSmwHjKUTXRcfyDisGj60+3KA4NHLXOAPpFa04u
	 O2BDWblhauFak1PbnVu9yzl6GzhdhVJoYCeBWtR3BmlJOGSfLBByfIC8XQGK9Q8awdC2Z
	 1vXutRbZbYLdjHwIBb0+TkoC7siP/9dQ5pOsmdOrlzTMtQz9GPnzXb+to2kjGrYwnwJTW
	 m+RNfJejO0O5L29a6HyNr652u6IqOjQYeCCtcAXhS0QBhkax24iDX66Y8KDNRE4Hl6CJT
	 cpbS/b65epXIfbAruV962MA2ATzhXHxzVOa/xBu3Rigq47lnpLl2viDrVGkjmNG/tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KteFHUsD;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33254606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33254606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KteFHUsD
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04ad2c46dso7542295ad.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796409256; x=1797014056; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
        b=KteFHUsD92IerfgJlDToFoUTnYqgOrVBjLqO0HiZJhpRFPVLIny8PdAyJB3PV0ZTK+
         lRCqdP0zY2bK+bbuhuTxOHIZDkCDQgEsAv1uamEl+8T2hygbg33F8hEFk90uhGOiILki
         db26vWUlMeXw+sQKOi1lYJNG4mLTztsXvxQUTj0RJfJkaNoNdyme7zhrkIHA9I33+Arr
         caSueVk2MW9ngix06AQWs6lsSFZg3TFkNainQkBavsLcgmbW4hLlXpp5YvwFRd/gbF/y
         qRTbg4KuOhQkgeMG+wcFKnKtxYccT0vAkN96mNx71gv2aWwdA5TLYNtdGXhQ4XCDpAGe
         awCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796409256; x=1797014056;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQsYoqjx5lXi4aY8Z4tMEK888jpypY4KyZ6CgDMGFH8=;
        b=Y0njFMoyFQ5VQYQrzCpYtNrZb00C+3pPZl8rv14a1UdjoFWCU+ihpUid1pb9I3CWNt
         PvSlsapnFf4+judhe8RBGkvCXRt6X/6hgDThYcrNcQcGeGf5oTKZHEHb39dQmyJyMd8M
         HtYJoJ85TVF7eg8/l4gIDbfpKnK2LoLFQ9YW9fMp+T7IYAs/RAiB6/fjrjA/2utub5DQ
         R8kk5jRv2z3q4G6FFaHWWOmyRrg7mCvSorH2RrP0mcPzbSfz/91oJFDpJ8OTFAkb7rEM
         0lLMrfoZlMkapp1FrHtX/zZ4OZFUHkA5tB4gjdW/cQk6vTcCRnCkmsvFn+rrBz+8IAOP
         91+w==
X-Forwarded-Encrypted: i=1; AL+hErHfmDpRgJqxCp/pRlQ15ZTsFz6onmjB/WZyiAkYBAhleBkjxWdm/Zao/w9+MABLgBnPxUWFKLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXeyiHJ5uYEa+iMIERsNpSJRalwz8FM6Y8EYRq1mpY4U9O18Ju
	KIC0+8QUdKEi1/xs7gLFlzjS7hKBYxkALDdvd6Ueq2ZirYWNu84AQT8f
X-Gm-Gg: AZFdTZdwzAtWW7uzgwB9iwywFHpRw7Z6J6T1U3XFJRVUozKUHRXIZp1tC/vHMWWojjY
	dWZoCPG8JX4SLfjetOhtaHRiYP1JFx/UfAYRc8WD6kmO9GlYD9+uP5PNLGKONkxxC/uPf1Ovhnn
	UsFxWxojkzrY06FApgyW2GB9ahfWpzsNYeuanxwfRVHrNuijFW7GtIaqiolu4tSV6N6YNHTntXO
	VPhi4ULq0u/+2T2lE/ufncrq1B+QiGf2Sqdt43dRO+dVVd/ZRt0oKGmgwBtSgbxIL+++ri8Y11n
	OOKttogLMziCSzheJbeHnh+XCUmXP6jYwTC6HVwX9CUphyXdJPQOLNyl/rPuBpRxKKac7CTdWIA
	+5QZIDQfztOvjhwpOureqfaxJC/Uxp1ySrdmTurnN43qCSebx2Ri6Q0tb9XFI4pmCG7BBA8YWdC
	udemYxlElH/n944AAP5WoD01+QNiv+X7Xl4kyswO4WTZmFA6VvAEPJp8dL//3WvvvqPM3NYuxIT
	JYxS5eBCA2/nOH4NaVoqWren8eY0nyLsMyTqIbuq2SLgxQYCazoGXkfBKyyNYkFn06YC2fCdkqI
	BXP5tqj9XK4Jrm43LPMu61Xgu2vGwP7UkIA1tm0/aMqWIZ/ktx/A/+NZ6NwnMM9mia9tUlqjtFo
	k/AmuAAWt9YmRYZOjseIl8SqPXEMhrpWFirenQYyxhG3qz5cVtXH1ttg=
X-Received: by 2002:a17:902:da91:b0:2ed:cb6b:8b96 with SMTP id d9443c01a7336-2f1ba15a35cmr29946085ad.23.1796409255945;
        Fri, 04 Dec 2026 10:34:15 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784e830sm17070685ad.3.2026.12.04.10.34.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 10:34:15 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:34:15 +0000
Message-Id: <DNC5XMYPEPS1.19MK9QZPQWKF5@gmail.com>
Cc: <bpf@vger.kernel.org>, <edumazet@kernel.org>, <ncardwell@google.com>,
 <kuniyu@google.com>, <davem@davemloft.net>, <kuba@kernel.org>,
 <pabeni@redhat.com>, <willemb@google.com>, <horms@kernel.org>,
 <martin.lau@kernel.org>, <kuifeng@meta.com>, <stable@vger.kernel.org>
Subject: Re: [PATCH net v2] tcp: Skip congestion control updates for the
 same instance
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>, <netdev@vger.kernel.org>
In-Reply-To: <20261204064347.1236840-1-p@1g4.org>
References: <20261204064347.1236840-1-p@1g4.org>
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

On Thu, Dec 03, 2026 at 10:44 PM Paul Moses <p@1g4.org> wrote:
> +	if (ca == old_ca)
> +		return 0;

thanks. lgtm.

Acked-by: Alexei Starovoitov <ast@kernel.org>
