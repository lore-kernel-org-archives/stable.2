Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983695;
	b=pDcHRZNuJpEL0G/XWGtXZhkk3qHdx0J0k4Y+/r6uqZyeG7YMHz7RN3HlkYK86MqhRxDV
	 2gc45WWAoYH1at6xzDrwGe6+Yp1zpiYV20ZPJB6CA6GOalsodyIILSW7i2eEk3uDZrQ3G
	 vxr65L15cGtFVS99YMsbnHjq36ex0XX8mg+Uf/aX/n4b+ko+qAZQZEE/2X3dmTdhdJwqv
	 bZKwYRfP8kWNv8Fc9v/NgpC8j1Ey4jH9HeFNMfjm4ejWyPEyX6DtTRrs6AdhHqp3j8VSA
	 3QtYdLAkPpwOfm1ebm+0+vhHPbDhCjNda2lkOFJfaYicWqNLzOc00pA/TZbaECehzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983695;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4C43DACcSRcB0y3IC/8Jg065PsXSpa81jsi9atVlS60=;
	b=5nEyHGGsAuLATSxg1l+yddd0Z5/YplCWp3FZn48gRyI6ecQ0KlXIyfM8dCuRq4wLvRyO
	 Tk4iASBSWPFh1ijuAWjJkoKoluJ28eDcU3gBgARkV7v4T5Z8z4WPBSp0A07dFeFY4+v7x
	 EhgqDguG4tMA4tn3i+mzuFBn5XXOMyumbwxqf1X2IyNrcqaOYGt0/LqsnzwihTyge5S18
	 Q1drzE7Xc1hZ+p1ljKQFif60hnYz5gqh3R0WIv3WnVpNtwXuvWyPb+GXSBmYGz7ODV/VM
	 sH7gu4QB7LiOrsLsR9jvSKtfSSUP8Awuuq5OQbrm+h7ifTQIom6tPkMgWC9ab+Jl8TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aygiaje3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C53D606A31A;
	Tue, 22 Dec 2026 23:54:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aygiaje3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFFF01F000D9;
	Tue, 22 Dec 2026 23:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797983694;
	bh=4C43DACcSRcB0y3IC/8Jg065PsXSpa81jsi9atVlS60=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Aygiaje3NO7rzs0sBOTAlaUhiT0LLYgLI5oHbUosXZoyyD6PTFwtqwl3lLucdlxIz
	 ucKJLy0/q0wP4Db7Us7EtyN6Y7SiFWI/trICbYaDiEYnRIq0/OOKdLrazrGj8Pk++6
	 mNSmkG8nNcIAnzdcQuaPKfmfaCe1E68fSnhchYwuwq6AY2qyQZRLkjy35vhGGy04k1
	 Gn06bKoLIg+a0QHKxSRxLQI7t7zcBkjO38FfYmO1VYGjYZ8Mwrwv+tzh7LczLx8Jhf
	 TukpkmDVK1dWxAmlC4Jt0WndZJ254V+46fz/2NrIGbMW3Pz72i89najgSRXs4KHWL3
	 Wpqj8xFBMhw0Q==
Date: Tue, 22 Dec 2026 15:54:53 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Hanyang Zhou <justiceupholdyqm@gmail.com>
Cc: netdev@vger.kernel.org, Potnuri Bharat Teja <bharat@chelsio.com>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH net v3] cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk
 and NULL deref
Message-ID: <20261222155453.4a022126@kernel.org>
In-Reply-To: <CA+TLk-6xLtn=O2+pTAEgXi4sgYFfnamd0YNdZ4sfHpjO_CgZ6w@mail.gmail.com>
References: <CA+TLk-6xLtn=O2+pTAEgXi4sgYFfnamd0YNdZ4sfHpjO_CgZ6w@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 18:08:13 -0800 Hanyang Zhou wrote:
> cxgb4: fix unbounded ETHTOOL_GRXCLSRLALL walk and NULL deref

Patch is damaged, please try sending with git send-email
or b4.
-- 
pw-bot: cr
