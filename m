Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059698;
	b=qUItMR8rdY1cpK0+2V8KsdMrmAIrJ6zBdPXnzEWaOVQ2lfODR05OvUIc2K7qDHDMY9x2
	 3lV9R6ZrosvP9v2gNYmgGL87tdoVj8f9QO5ryJUXjgtiJq0LAcmgNWkBBEnZHYn7gN+KQ
	 g9kKQp5VWU9ukwNrDPemFpE/x0fb/5oCIs2v4MB3DXKTWVz1DCtlDksCfCUU2w3eCbEKM
	 4QJpH00gS95wxBE7nFXhgEVK4k2FMOfYWDdhAYs0ndlisk1MDOtNjEaHaOcvzGIl2eUbz
	 9abFFDDcInCvlj20WCQ4rSnGuOgXYX9XcGZ9pqSvkMEw7KJnUtcVCo9DPYDlzTrhu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059698;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=S7wNytQBrEwIH4S8LnYG1olHnUorqxLO3PtDG6BHheu6MSb1pi8279Fjs6HTJqlm4GKm
	 TCFEMF7OZz6eeRiLWe5ICTYgit2PqTPyZS5C4RKyxvJww30w2d73Xx9ffreUHhfumfGoK
	 Cgl0IzSivlmsAwD73dbOqJe7pc68YeEo46E5bzGCullOiDv7KDM8sJVpESkjZQ41rVOKB
	 NzXhlPEb7afquTStijv/mtDIl2SuqMGzy7mgrkKbUx1Plzo6CkXCmdTQonUy48D8+lWXI
	 F9VwEYvsdjQMWbnyZlcf+1rQxJgzscfz+HW+iIbzWXId5bTfOrZwr+wyt7KDfWUu+pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFC0F606A32E
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 17:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFC0F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NjOGgWsy;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=mtdotyf3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796059696;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
	b=NjOGgWsy3FDLgVpxnu4mwB64yqXpQQi5GXZb8G66/KCndvPYC40W+FFcthcNZU9tF7J6rd
	EDoFJCXjxm/3b1FsXL+wSQ+GLq/CQpk3Gk8/B6F8uGI+Fw2IOj3DdhV6bbMb927mOMKClg
	gnivjPk2goT3FrseKfgSu+0HxvnBj5k=
Received: from mail-wm1-f70.google.com (mail-wm1-f70.google.com
 [209.85.128.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-80-9EKWkwFmOv2fp2d3cwqo-w-1; Mon, 30 Nov 2026 17:28:14 +0000
X-MC-Unique: 9EKWkwFmOv2fp2d3cwqo-w-1
X-Mimecast-MFC-AGG-ID: 9EKWkwFmOv2fp2d3cwqo-w_1796059693
Received: by mail-wm1-f70.google.com with SMTP id 5b1f17b1804b1-4bb69d84053so83491875e9.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:28:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796059693; x=1796664493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=mtdotyf3Kyf/y3U3M+dBrSXozoMsyT2CjdS4iWz/jNMHTULvG096IvfxFjipYMckn2
         9gtUtDd1JlTRVkIyegampkTc5mHYIofk9vYigA/ikkkdJEbzGBmgvPiiaqPcJ4yD/aTO
         1zvTXoJjrcYRA08Xtggtx1nGn0MGxs8Nox1LKPuSnhzIKSQsQzbPFUl019nVoNhoXPt3
         SfJjD9H4MXoVTp1Zgwcw8tOe7hfXQHLB8/9KDB7vFT79kovZ20WnkUm2fXYUPjyUbEHK
         bCyqy634KMrxYrm4a0dSPp0p7redsFysSUPJHBCWHBhOsupyai22g6qbIHwyr/qUo/PL
         VSKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796059693; x=1796664493;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sI8qAXE4BWJZx1o8RLDWEVK3LDW/FYI4D4Xrse3Cz2g=;
        b=0ijv5rmhIDJpvrvMSGOWIfxgmHbBZ3gagQ9dQCRgHUiLObp8qd7e/uQfbhK8iPFFtb
         pXpKFKuSFrZ/IUqZDxKwBI6apf2QPPHLQUB6wHMpiQo4XrKnJqSIiwrrKmPyRB+wiO41
         AgethndtCXE85TKnOXaGGkIXAkbg7zWfimAi8q78idgcKO3Tb7x1mhRBQUgusfFPgd6e
         8beXtOffyRMwY1m/O3Sdtw8MNtrbOs0AkXXfSwdYU5yeegLD3s4vZUkJ/K8oYUpKIqpj
         8YvYAQDgC74+tJU9wC9jV10SUWQJkCMIQPoG0s2xItqtBg6JZ6hIQ9TEMrdwdiPDNCWT
         w8AQ==
X-Forwarded-Encrypted: i=1; AL+hErGOdDi6nmAvIWuc34uAAm/8eN8NzDnSl3DeIgoXACu8DBgXtvTZWVc28VGaNO/bvlbukHAKTjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+LVj+PkkMnAW337nuxuuTZeSwTA+755vzBctbIZIGGzW84Atgc
	6yXizOyXsCp9JWCTdlwciUu/FNLdujL6sjaZSm7cqIWaizVYuhofp8PPdH9TqL5P296pcwEWju4
	O/ywTSLu+Cu24AdKr+2vZjage6D2mdHilxpgmbyJVOUEFPO4POIGMOQ2lSg==
X-Gm-Gg: AZFdTZc7U58zQNIC+FZlwMgOLrmQ23ERXFmnDclKk0lxz5JPZv+OU6APqt8y8GGRsKo
	0j+O+Ury2rt48QIeQYtl5ARH/elsjhqkyr3U0eG179BQLsAMmxxPaPmay5mBnZkx3TmI8jL2Cgg
	8IqoWEzWfW8EtOn3uZBGbrBPUN9bZrLxJ5drvZcBG0ItOm7pyBg6UIvN+9WC34/N0d74GMSoZAa
	uAcaXgiJzIQD+AWa6iMHmHKJg065X2CLQaX/auc0Ivr7iZKVLhUb6jZnZgCkE1L+guuu0LutMvl
	rpSMnm4m1FQd23FbJr1PzRth1jz8jQpGlRWlqjmhTgs0ORYVzq6d86ZRLn9m3dKrRQHhh6ff6op
	nqUFMMpP1bu0GV2WGcTeqFVaMxHmAbPVahoHCAwUMhPLUd4oxPzQH9W1xEWL4YwMoragwcbLtOj
	rmRtsLwgF6x03JcqB+pntbPiqiEogFpIkKLq6uFKyGyRaA
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720575475e9.29.1796059693454;
        Mon, 30 Nov 2026 09:28:13 -0800 (PST)
X-Received: by 2002:a05:600c:1d09:b0:4bb:6b59:aac3 with SMTP id 5b1f17b1804b1-4bb88816050mr720574685e9.29.1796059692963;
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm66447421f8f.41.2026.11.30.09.28.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 09:28:12 -0800 (PST)
Message-ID: <73a9742e-1f4f-4ede-a389-eb1601525927@redhat.com>
Date: Mon, 30 Nov 2026 18:28:11 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] net/smc: fix sock reference leak on abort_work cancel
To: netdev-bot+sinfo@kernel.org, Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@google.com,
 kuba@kernel.org, alibuda@linux.alibaba.com, dust.li@linux.alibaba.com,
 sidraya@linux.ibm.com, hidayath@linux.ibm.com, pasic@linux.ibm.com,
 horms@kernel.org, tonylu@linux.alibaba.com, guwen@linux.alibaba.com,
 netdev@vger.kernel.org, linux-s390@vger.kernel.org,
 linux-rdma@vger.kernel.org, stable@vger.kernel.org
References: <20261124073602.2341904-1-mjambigi@linux.ibm.com>
 <179550622759.3294.11500155506194750683@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179550622759.3294.11500155506194750683@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/24/26 08:43, netdev-bot+sinfo@kernel.org wrote:
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>   - How the issue was discovered, e.g. hit in production, hit during
>     development, syzbot report, manual code inspection, LLM or static
>     analysis tool scan.
> 
>   - Whether the issue was actually triggered, or is only theoretical
>     (e.g. found by LLM and not proven at runtime). If it was triggered
>     please include the symptoms, like the stack trace or kernel messages.
You need to answer here: this patch could be net-next material depending
on your answer. Lacking that we will opt for the most conservative
assumption (net-next).

/P
