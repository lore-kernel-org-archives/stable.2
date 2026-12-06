Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.237
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796570359;
	b=NmjNG3eZlsxDwIgturXUVdhCcibG59LapRDIKrEkx25Ugf6cTeKkP/LiX0GtC45xfM3l
	 krLTCq2zLZJEDOuuVFytQFLlGZr8eJbtjTPBvNDpuvmwZor7iNR3UvNCTtALuA9fxNSvy
	 bfKpS3nY5MifYDnJOLPr4Y/aoGFdEaMqUM3cIaTLae5or7LOFkKdW36tN7Yy8cf+PimhW
	 eb8Ro8KGnjUQhaD55y/Gyv5CcydHbvdxB0HhUXGZGTcLClejjxm9J15thqeUUoxJtarf6
	 9SYgGxfsHQEeazH/k75wu1LMrZ2x4hqkS4p49FJCQF3G7MF8VRt7EI1tDsHyjiY+pBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796570359;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=VjeF4szM/Li9JmeKPubrepgLQQ1LzW+z0zcbJ1YhCzQ=;
	b=mrGOoZdly2XUbApXcYb2Tht6ndOQ5dKulfbP0rZ8Hq2mtJr9TaSfH2K/6qsZBcIKGm55
	 Ov6ZwU5hNTDXDxsLRiV1/2Er2W2ngNxEsqQH2U6nQpME4kAyeZdLppRxvjSUoxWOtZTpb
	 eGnINC8lLd9NhElEwEGJYuCHDnuzVoqJhvbOB6DZ0vL7xpr8ENrKMKXxoviCUXQHBoDj2
	 KZqHEVBk9tXs1Ribb3Y+K0jrpDn4UxuWfMYNasirLUzRGwofNT0Ucm+Ze3J50x0koi1YR
	 mHer2xV1MVeIJo7flJCjpM7CmfQfveDyPfFo1LZ9s3DRTeZbk+JOFT12A8qgsdu8P8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OkEv27xg;
	arc=none smtp.remote-ip=95.215.58.237
Received: from mta1.migadu.com (out-237.mta1.migadu.com [95.215.58.237])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09570606A31F
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 15:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09570606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OkEv27xg
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=VjeF4szM/Li9JmeKPubrepgLQQ1LzW+z0zcbJ1YhCzQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796570355; v=1; x=1797175155;
 b=OkEv27xgC1Vg2hRb5tcc0IoizSVtppOPKPCBaJO1V5Nm/442oP/vRFQy1XKMQPY5odbacGq6
 l6ogjM4pnLW43duTb/p9ogyMcYDD7Ae3/s0SIsdQMOa6v+3hSp0BZrDQwd1EIR6noUA1Mu7mtR9
 WrGDjCbV7qa4hpRZWdnk/DAQ=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6f3d8160e019157e;
	Sun, 06 Dec 2026 15:19:15 +0000
X-Mizu-Trace-ID: 6f3d8160e019157e
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c35549daeaso6120e87.0
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 07:19:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHCs1XOXcJj/7aiDioqbx38OMn0nNvoHEF5JCMAl779uD8w4KJsEtgMydHp7bj/m0yKbGAu2bQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKSMsrQdzrVFz0MoTBcnKFIO+9mgs8Prjg9B7LPUhDgl4i0Sof
	VYfo9SeqhCdZxkrDxYpjBaVfVYuGbcryup4dg+x1P42iQBZyuTE/H2EW7LhRDcOboyK07yKr++H
	bFvIMWdMvcNZ0bPJvrrYgGdptYb8i3ZuuPLanx+P2
X-Received: by 2002:ac2:51d0:0:b0:5c3:a01c:2da6 with SMTP id
 2adb3069b0e04-5c3a01c2f35mr56e87.22.1796570354739; Sun, 06 Dec 2026 07:19:14
 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204091225.775137-1-sesame_h@qq.com> <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
In-Reply-To: <tencent_489D5738F7A00121BD68A81804E299C2C205@qq.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Sun, 6 Dec 2026 15:18:00 +0000
X-Gmail-Original-Message-ID: <CA+EHjTxr-8Pm=e5AC+kYWmbkNv==rFJMJJ6NhQeZ2FJQU9P+Xw@mail.gmail.com>
X-Gm-Features: Aa3M54qqyL5v2glmsUtrP512gOX88p7M2UK7dSrg1u9AeGQLHOH1EgGrpWoff9k
Message-ID: <CA+EHjTxr-8Pm=e5AC+kYWmbkNv==rFJMJJ6NhQeZ2FJQU9P+Xw@mail.gmail.com>
Subject: Re: [PATCH 2/2] KVM: arm64: Only clamp MTE_frac when the VM has MTE
To: Minhang Zhang <sesame_h@qq.com>
Cc: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Cornelia Huck <cohuck@redhat.com>, Christoffer Dall <christoffer.dall@linaro.org>, 
	Dongjiu Geng <gengdongjiu@huawei.com>, James Morse <james.morse@arm.com>, 
	Ben Horgan <ben.horgan@arm.com>, linux-arm-kernel@lists.infradead.org, 
	kvmarm@lists.linux.dev, Minhang Zhang <zhangminhang@kylinos.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Minhang,

On Fri, 04 Dec 2026 09:12:25 +0000, Minhang Zhang <sesame_h@qq.com> wrote:
[...]
> Use the MTE field from KVM's sanitised ID register, which includes both
> the VM's MTE capability and the nested virtualisation restrictions.
> Only apply the compatibility rewrite when that field reports MTE2,
> leaving MTE_frac at zero for VMs where KVM hides MTE.
>
> Fixes: fe21ff5d4b46 ("KVM: arm64: Make MTE_frac masking conditional on MTE capability")
> Signed-off-by: Minhang Zhang <zhangminhang@kylinos.cn>
> Cc: stable@vger.kernel.org

As you note in the cover, this doesn't depend on 1/2, so it doesn't
need to wait for a respin of that patch.

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
