Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796416326;
	b=VxCLVCDwCLNHWiLowsoDsC3zUXlcl5w+KMMtyuSi9irvSWQQ+6gEA23lY0pOjWF2Vv2N
	 XSLXZmRIWO+Plr3Pvzp7W4Db2xj50xW9jY6YrVsgWdilNki+2FwzSCd4Q+Mcu5PfQjGYy
	 G4LOiesTwGz3sz1YsfND8rzci+6pmlhOrGMjREvgVGd41kf9AkyN/OL9IXSwWhlBEI8LN
	 SRYhgyytahU5qNOBz/KZifo1h8/2qPaiB67014vOjf+99QkpM8Np9KUPCbF/MlD+vcdlf
	 1GB03sWXO9MQN9wJxZ1HB9L2tVvAwR7t9PgjTFgl8nNvw3EyiPq44wCcFfhurRbH6LQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796416326;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer:X-ZohoMailClient;
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=;
	b=QFeK2pzIyfiLJj8gKWnZk79OYpLZFpBxbYOgPdJQtrxIQEJa3MhI4asrRLMnvS7vTTbR
	 BmiSo+O59aGl9irhzqHjUWRuYzRhz6OjAzTIhiOsxmgFaFvvuv/3Mwp475pGhEHxopUCH
	 sacDUb7sqdbi88ez05zr9ao8ua0QkgRZYd8JjQpy5nzr25QavAqkGRa46avjbyvd9YZ3h
	 EBGE92QTPeMzIP+1i9zrDrYxBONQMM5qg6Ytx0SDudk/4zNE1clhA+TOg/aIQ31jyq7oM
	 NkA7qwOJy/jCq/kgeFQU0FBNdmDDqstVbkj+PKHFe8GVtSEkD08cQb1k8DD/YE75sww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=IsSnjsqH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD58606A322;
	Fri,  4 Dec 2026 20:32:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDD58606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=IsSnjsqH
ARC-Seal: i=1; a=rsa-sha256; t=1796416282; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=Klk963mcmsrP5ejmCrYIQuZwLiKJCqZARiiky8Zo/vLmKVcuyVQ3wINOArKS6Hs9vCKQ7raqMIvpzDMMO3mP6erOhbYOMUBCkBjvjLFUYBOZZDQHM0mBLlwGnlPfeMNj4dpcYefdE+o607zGgebcB9pNbimHkO58/R7Sxd+pQzg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796416282; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; 
	b=VngVwNTC4K79puK7YvR43HDg7YHwDB3OXMJ82kPJjcyCPbTfASagUQV5SPBeTcCKXLM3/lvOMjfHup0NDeK1vUHCQnBepKLDelj0nFxxBCaBdSsc0hFeMtRlLgF/kUyzEDB0lO/oZuCwh9Tj0eF3tOBB+CIRJ+4tbCDctVi+kqU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=daniel.almeida@collabora.com;
	dmarc=pass header.from=<daniel.almeida@collabora.com>
DKIM-Signature: a=rsa-sha256; b=IsSnjsqHO0z0Il/crEqkJ/6dgqDsMuaqk8szMOvVcDpenBDEyI4ZiRv/2DgSbNq6a7nsv3EGV4jaXLk/SdowPem1jQQ9kbadEg+YVbXXYkvhTKeflDP0mORDbsjPBai/kaflnc9TC2L26q9atM1wK8ncCFCcqHbfQjU6tALbvCY=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=aTrG2U3nnsahZNHEmxNMi33V9p9IP53O5HAC6ElbmRA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796416279434691.1063522669851;
	Fri, 4 Dec 2026 12:31:19 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v3 1/5] rust: drm: gem: shmem: Do not use
 drm_gem_shmem_dumb_create()
From: Daniel Almeida <daniel.almeida@collabora.com>
In-Reply-To: <20261203-rust-drm-gem-shmem-imported-sgt-v3-1-8ca393e83e20@jannau.net>
Date: Fri, 4 Dec 2026 17:30:59 -0300
Cc: Miguel Ojeda <ojeda@kernel.org>,
 Boqun Feng <boqun@kernel.org>,
 Gary Guo <gary@garyguo.net>,
 =?utf-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>,
 Andreas Hindborg <a.hindborg@kernel.org>,
 Alice Ryhl <aliceryhl@google.com>,
 Trevor Gross <tmgross@umich.edu>,
 Danilo Krummrich <dakr@kernel.org>,
 Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>,
 =?utf-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Sami Tolvanen <samitolvanen@google.com>,
 Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 rust-for-linux@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 nova-gpu@lists.linux.dev,
 stable@vger.kernel.org,
 Deborah Brouwer <deborah.brouwer@collabora.com>
Content-Transfer-Encoding: 7bit
Message-Id: <47BD4EF7-8156-41F8-B86F-AE932C09630E@collabora.com>
References: <20261203-rust-drm-gem-shmem-imported-sgt-v3-0-8ca393e83e20@jannau.net>
 <20261203-rust-drm-gem-shmem-imported-sgt-v3-1-8ca393e83e20@jannau.net>
To: Janne Grunau <j@jannau.net>
X-Mailer: Apple Mail (2.3901.200.71.1.16)
X-ZohoMailClient: External

Reviewed-by: Daniel Almeida <daniel.almeida@collabora.com>
