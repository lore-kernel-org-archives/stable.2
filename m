Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795906814;
	b=X5jyb93crl0EvJ3tpyrq/JmJDhWXCRjKl6rYMfakj5O84WRWuMg0vZDVtKNnvp4Fhipp
	 L/OK1/9hBhc8o+LuRW8wI0IGxvTXV6sSUyi9bsbIXsvwLfASqcg29ZD0RAGC4Kpx7qH9+
	 USQNBrS5GkWqaM56UngQxsNrxntyTFIJmnx693aHe+D4fmw4a4/fwLvbWR8zvHyOCZLBN
	 aShIMRY9/rIQpf/up7t4mifznetoMBIZDJa9ubF15iUGq7Pea1upg3EnhdeD2MSWTL5XN
	 wUe3vS7t/FAkJGELweghPyK1QjigtvfWpYeXB99D4XHqg8RzdGtzrBQy/tWkbyW3SjA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795906814;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=EXNFSDZg1mpZIMbcCbkW51XA4k+HqRD4YVGfcUOenA0=;
	b=KZoqEnFTP/0gnHb3XGh9xSDCN0F06B+zeGRO1Y9fvp6F+JCCRl4Opv6KFeoge6NJF3n1
	 5LcYH6KJSrP72Y5hLjRguI9De4WbPSJ3aF6kJI0reY8+ffa8HrH2L2AJT0wuSLiz0licf
	 ml0Q13FOcFLdr2oz3ifkhSZMk/yq4eqAv6Cg611QlUNcTSuJWE2Cm02zv6E0nH/w8IxmC
	 XwqZo+KZ4AHsRzQeRZ8hrQ9r6a/Fr0xNsPmFsP4QimNxqWH+tyFA6ysP65nhtSTg+7cht
	 96McqxT2wdPhlrBgwGU5Xmyb4hkxVPT1KQmScu4PGCALVK1+M34upImKPZuVIDlqdcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mscV4iry;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2B7606A31C
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 23:00:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2B7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mscV4iry
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c51a02ad3acso698872266b.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 15:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795906812; cv=none;
        d=google.com; s=arc-20260327;
        b=BD0tS7fwykLnE20BmvQgernDKTkBhTef+ftjZydAGZIqV23v/L1EID5lnOwPSNyO6X
         4YO0Iq37w2/QoWfEj2Md2YKNEHYCrl4G4NSML8TCfyf/4cDJnVDdfiCXu5tXusCjrU/J
         hUmsUSEV6SGB0nLBI1uAxVNQnFsNLFfHBecm6sQ5/DNG9z/aWL0t+DcKULoRbwmY46qA
         nyx5pu89OIogcQh6T73p+BJc4RlSbBPJd5NllBTs65H3Eo3RKHWplCgh1zP+I5NsQLDa
         PjKWlgs3AxfrHMfQgPu9vUQ/KP+zXwbFiLwwA1Gdb/PHOfnHOsndsiGw10DPgiFNpUys
         GnPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EXNFSDZg1mpZIMbcCbkW51XA4k+HqRD4YVGfcUOenA0=;
        fh=otP9NS7hEdCAC7hILhlkpDmjOrnYU+ODGgrYBIYzrUc=;
        b=DGgMDAIaDFKZYV+v/gq54xQjoH6+XekWpatfbBZeLIoXVX0kIF3ge3LhfqM5yU90nO
         o49FMbbMS0THzUrKzxuuyy6JXLcjpa10xejrB0YNHCHz96/bHpGnCkcyM7Ju5KmLe+HF
         4tc5Wut/PGoFkEIiJE+wEhpBlFe6n9k8i51YO5k0AawcdaqgM9IOAg9tUMJ40n5w7GLV
         GW4eGLfHI29fl/Tgzs6oKwYSIL1tGHCbf47ivzw2Kmk8aCP3nilChZoqwUKt8EewdL3y
         iHJP34BkL7os8df1hDkuFdx9AMq+Nsrq1u0hDgS7YkyezrwqBVqVxFNuxyFvIWPECTbP
         OReg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795906812; x=1796511612; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EXNFSDZg1mpZIMbcCbkW51XA4k+HqRD4YVGfcUOenA0=;
        b=mscV4irywEiQUSRzE7wD0wXHQLm1ETH63vGWGHqm+OkvINSGRXMHdQPmV+ir0E1Fmr
         H1xuS4WdK5mMzPYd15+HZm9xhj2x1hem2xcgsHXTps+xpASShe0PDXx6VU6uDxYrUGYu
         O+EW/iXMnA6qZJQmVXpgocKeUXsWNS6wd7slqc/ineCsuLTTS8PAB9/g2zAykKNfHtz+
         XniiSiBbjm1uv0W5QAMjLo0xUBs80mbj3jrtWAqhkpFpD2cUgvppT9N69Gqquw49R54j
         fX4+rlSidzZUKDDwyzn1EPDugwhNTGBi7PwVlrkGtJl4DhixyNZHMgdWL/0uwjBA/xBx
         HMJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795906812; x=1796511612;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EXNFSDZg1mpZIMbcCbkW51XA4k+HqRD4YVGfcUOenA0=;
        b=Ot7co7Yj4GX/Xqr3KcfjoVzsXEsi7o/lRl1rVZlRPg1XMS7Yw8xBa8izXHTiVSDNOf
         iU6QzBQGKxXtf6VpbMrXLxRnk0/Hu8xig8mb+k1UFakScTvGqDovinK9eeTL4l2hiIU0
         +nSdpbmX9tdeKoXoAeZlboq4PMyCFCgk0W6lb74uTy5wkKlNjNEAI2jKGg93E64InMMH
         nnoBP7hIU7YI30tK8r/rCBtQeTsdMHn2qAr8eHpfZzoHet0ptXJQ6OjVF7kRJ/eDzMug
         yCR1jGvFk5BMqSlkYE1p+X6bKjEYpqXPSg+UuiFf9TjFowYRu3c3FNIYNFZtvRRUScaH
         3uRg==
X-Gm-Message-State: APuU4Z9ZovDc40JV+gDCytAp1/8iT1gOuPHCdjtYlUvIGpNLIa587eOD
	se355McXiUp6blDFeCITQyS72s6lEs4k7An03sjavsyfi90mKOGtWA7RuAXPbefMMtjJhJqNWpN
	X3wt9+/kcFwFqjpS3LF+0eIPvA1cg5/ay2a+d
X-Gm-Gg: AZFdTZcWGTh3EKU1Ourjn5We9PWjkAeInFIzjyF7xOQF5133ThfEuTFNhBY8X/zReeM
	TTbaUIJf2AHcTnE62gmjrBYptWobWX5FIfDFpUd17rd/MaXqL7kPIWI8aDXWjLimA39EkSE48o3
	px2v5OmPZ8wvQXAAhJemRsklKSZxMlaLM2nyyoL2jwlT2sENdLboDSpSPuw43gqi2RcWR+rFpyT
	tzDjysEubXaq/SWPzaxfwvz4Q1f/XzKWrF0e1ocXpTD43SWH+ec5KXddWNXgq+q/P0D/qokLisc
	9iSawKtQD2hKAS/bH4fbn5SneFXioEMVoAwTotB/W3ulSzzFR8wIk6nhUx8u3GEHhUB43iUyV1d
	p6NzmBxfw/IF+to5Ci4HM9ge4RVis/SimhBMpyrBFi7nuEjvvKiL7Riu8JlO2MrLxXWO2uQ==
X-Received: by 2002:a05:6402:42c2:b0:6ba:9142:da2a with SMTP id
 4fb4d7f45d1cf-6ba9142db1emr16512412a12.21.1795906811723; Sat, 28 Nov 2026
 15:00:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026112548-vowed-carded-1ef2@gregkh> <20261126020308.1696715-1-sashal@kernel.org>
 <20261126020308.1696715-5-sashal@kernel.org>
In-Reply-To: <20261126020308.1696715-5-sashal@kernel.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sun, 29 Nov 2026 00:00:00 +0100
X-Gm-Features: Aa3M54rR1DpXYEOURvoU9V0rL5FeZFRI02fOgM68E7WkFO1mgzuidjtNT8ZfzAY
Message-ID: <CAOQ4uxg2AHZaL0dDpMnUB0nb6=MVwSEW9R884EibCxKds=9WAA@mail.gmail.com>
Subject: Re: [PATCH 6.18.y 5/6] ovl: port ovl_create_or_link() to new
 ovl_override_creator_creds cleanup guard
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, Christian Brauner <brauner@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:03=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
> From: Christian Brauner <brauner@kernel.org>
>
> [ Upstream commit e566bff963220ba0f740da42d46dd55c34ef745e ]
>
> This clearly indicates the double-credential override and makes the code
> a lot easier to grasp with one glance.
>
> Link: https://patch.msgid.link/20251117-work-ovl-cred-guard-prepare-v2-5-=
bd1c97a36d7b@kernel.org
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Christian Brauner <brauner@kernel.org>
> Stable-dep-of: 86e2facd8630 ("ovl: bump the impure dir version when linki=
ng a file with origin")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---

Sasha,

Please drop this patch. it introduces a regression which is fixes by
87c9e88ac4a16 ovl: pass original credentials, not mounter credentials
during create
which won't apply without more dependencies

Your bot really went loose cannon with the Stable-dep-of dragging in
those Stable-dep patches just for applying
 86e2facd8630 "bump the impure dir version when linking a file with origin"
which looks like a pretty trivial patch to backport.

Thanks,
Amir.
