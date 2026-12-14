Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238532;
	b=t21SplKqr1tREJU4aKFx0qqFRbK0M0kw8rZ0PrE79xWqTTu0sBccY5bW0zgwMHHAb7TS
	 XGB/wAAIG4mg4mm/cT1psbnS5lklTme20/7U/yg/YF4nF9MVkpkGG7s4Agkz81/BHypZK
	 SX6Cb9/HDlFIgAKOkG2e8kM+KL/6pDZLHEX7KvHhdgFx6+9Nk65CyMoowZ6l/JnhtdJ+j
	 RlYvUG9NNojNDRwoCJWbPzceTm7IUaB8SOzWPVnGfDLUvgXTHSPCkR8cL6uMNmHWGgRkY
	 Kyn1AJsbWwsYLnn9HWFy1q3Rk59e5dvqNYac2oP63z712Dcw7YVDC42RpCJ4HF2IIeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238532;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
	b=LlrWO96QbK5G8Ws87bv2bOKiywQmQgjAg42LqVSaU0ePM1443RjpmiazTX2D4dc3YN+d
	 YXjsn/SEC8mr5OVC4qrERntQwlc5s7OLER+uqYY6A6w1e1vAng8BiT7cA7J9x+p6DuqQb
	 xnKXv9Rwp61e1ypAiAej1EIUg5yZY6DZVeZAKw4QdXhxRP4xOdfkbjHKCxljopXD/dybc
	 HjvrSmULLuhcoz2lXd+Bu1SMz9WiFWeqsXmbSnMHVnJI4h+D0EnCAAFysnI3ZDAmoUPMY
	 zmMynA11tOJgc4iwyHu65wtMW04Sd5UGqGB7t5uPpjhLSgipjaVPyHjH4aUXR4tI1yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWrTlH1Q;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94590606A327
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 08:55:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94590606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UWrTlH1Q
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so1901932a91.3
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 00:55:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797238532; x=1797843332; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
        b=UWrTlH1QNuPvM1knWiPRM67eOUsc3T8tmh3j+ep+3O4IOthLW4BBlGnAirkfcuGrLK
         P2gQYJ49JsfLuAPswUgUcLZqBRhAFesABWHq/yyYjsQcRGFzAa8CdOt8isVhzgdGkQes
         JOZYcKH0lk4S6rDLgDuOsbPU7q3PY1FL6xKaQSbNcNbTBoiIa8qVvZOJST07QeoYI3fv
         NbNo4PGc95TAQWn+0ILloSUXymYYYNRhJncVJuzGgkVjNnWDz6u/Nda1irj4c/bBLiEQ
         dH6gYwlk0wuS7oGUgcNnfe18waX+syx29DJjoSLKWYMbAdiZWsl1YfnUsPcb3aOhu+VO
         ddVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238532; x=1797843332;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gRbn3JoM7enrC+h8+TqVmfVGS4pBiPRxkjFiGKsYwAQ=;
        b=wBEGsbIUMZClJrIinArLQQOt9fyN0ZL4gmDHk9Twbdyh/Zo9AUrqNw6MoHISEb2JYa
         eJI53ZZEHVA4tHQhNgyzFvKN1qK33xizyJeF+fwFEW5qeN62djzc3OYXjCEz6glKtWOK
         r3GRwENOer+rTYKuSDfClXx3k/eqo06N7JhbwVcuwTyZeoqsacd4ghpj9bdVF3ZpmUIy
         q1GHdqKwOwLxtol8UGz/Ja2dnKrlS9+vSPmCXSWKUYR6hXrKeuCNowzmRPZp0tc/FqNY
         DT96DJQ1o5EaXrSwdFckjf4M5CKLNibROyKRFkw5ky3VOXXVI/CCLDRBaNbWZvG8zCD5
         icxA==
X-Forwarded-Encrypted: i=1; AL+hErExlfk/tgf3cZ0Yt+vIJ6I9hAH0c9AXg7LYi2HqdmtsFzOnTO0Vi+f27Xnpr4qkV1zWwW+gTfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZqQzuyIl8MxxD92dmHzSMJGlN+SJsjSS0nd4tdxG0EZGvTRRo
	ZlN0kU4kb81+xceZwI7Jfz2fRe3Zz8dXGWrT5wUjmmZEFBxS4T4iiD3Z
X-Gm-Gg: AZFdTZcWLhi/bvP4eqBIQV0BMoaxu9hhnIvb8/30OpdIx++4wUu02V8PDVXg/kDGhlg
	YQ7kvZxbaSg63Wj+7HIWQ1SdNHYa+RCOuCgS78gTdVH7rgfXYIIBYHzo8Y4rQRpiFDihZIVlE73
	NRVIwLLVP8z4FpBWlDgSXMYFxPWwCBioNszqYoilZPhyQCgr2zYxI+/EqdZULRgol9GD67Du+l3
	Wic8BGbe6Ko6GCNILdbjHWXt7Tp7fsmfNkJNwrvdClvuusev/nQggIJCmnI8XpadB5pITieolFE
	6Cmtz3S3eGnqr/jr8piUz1PJkxTPZmNnv1Cs/lB10jIqvRzE8T3aOLp7MuOlnqwazt/wTM85Tb4
	HBSUaJUJ4rYip+1NfhGj97mAPPH3+u0sc4fHnex9YG5hD58DT7egd6DKsOQKwcZn+NIGnbi8Y8l
	Tpa/k/cf9WuEUWhsDXiCmkkrioClvTT/oWkvyJb4X46QC/EC/swxV5hEgDzA+wIX/yNNFCyeDlO
	YYiWNMNaWGNB0rt7FMzHe+XH0hZ0KFdi0kNsOTrnEMOt+cvel80D8YI8seUJ/HvSVWokoZ0+8Vu
	84Tbx5s6GLu/xzux79dGEuAL28MNM+xF0DzDH9lH8U2LQpXr8A/+Q2gsJqFc9nHccuzjrpJByr2
	J9w+Tjh5kT5dk8Q==
X-Received: by 2002:a17:90b:3f8f:b0:3ad:6090:a190 with SMTP id 98e67ed59e1d1-3b8ea0198a7mr4898592a91.41.1797238531826;
        Mon, 14 Dec 2026 00:55:31 -0800 (PST)
Received: from ping1137.eml (n058152022233.netvigator.com. [58.152.22.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf08f1f9sm16321385a91.14.2026.12.14.00.55.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:55:31 -0800 (PST)
From: Yuqi Xu <xuyuqiabc@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: netdev@vger.kernel.org, oe-linux-nfc@lists.linux.dev,
 Simon Horman <horms@kernel.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, stable@vger.kernel.org,
 Vega <vega@nebusec.ai>, Ren Wei <weir@nebusec.ai>, xuyq21@lenovo.com
Subject:
 Re: [PATCH net 1/1] nfc: llcp: fix use-after-free when purging local tx_queue
Date: Mon, 14 Dec 2026 16:54:52 +0800
Message-ID: <20261214165452.342750-ping-xuyuqiabc@gmail.com>
In-Reply-To: <1792999447.107874-1-xuyuqiabc@gmail.com>
References: <cover.1791171477.git.xuyuqiabc@gmail.com>
 <1792999447.107874-1-xuyuqiabc@gmail.com>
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

Hi David,

A gentle ping on this one.

  [PATCH net 1/1] nfc: llcp: fix use-after-free when purging local tx_queue
  https://lore.kernel.org/all/1792999447.107874-1-xuyuqiabc@gmail.com/

It holds Reviewed-by from Simon, and the two AI reviews (Sashiko and
Clashiko) came back without findings. Patchwork still shows it as
"awaiting upstream", and it has not appeared in net.git or in the NFC
tree, so I wanted to check whether it is in your queue or whether
something is missing from my side.

If it needs a rebase or a different subject prefix for the NFC tree, say
so and I will repost it.

Thanks,
Yuqi Xu

