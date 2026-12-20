Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733131;
	b=DWGXc5hYA2E64IlRdDm0mlD60wv354ZCk/lll9GAYJjmfVZjYFU6qGndkv71z/0R8iEa
	 DDaqNgVEZNm9WzeMSEGmFE1A9kdX0RBA/A3LQpb9QBozYYYzqKf9vS47sX2b7N1xNqF6d
	 U3byd7x4RRcWCVH20occG6TttD0s7DgVPSAE1AIDWnuofmNV6q+AXqfYNe63AYE2Mdm13
	 0Qy8ngQtm9nAbaQ0iyQ5LW6QtM3Gf8YypPIMe5Zl2bCnAcEoTW26HOolJ4BXZg5kKYQ1a
	 OW1VgJ54BNbiISqF4/iYpESZYaLEAGQ26g4EGO9ayjUStzjYK49gMkCCWxugosrO+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6zT9c6JQIEQCECXnT5qb50son9KTbaRh/Xj9JUNZUiI=;
	b=lpoyukxyw3WQsFPAPAqw1SUQ3xRVj/optDs5VlleEZAV9MYQDKq47yrn421vTSx4sb//
	 2AQoywTRD1S+JthR4Db0L70eHWf5WEZtZBeqCUZBhNKN2jR8T9PrOkzAr9HQt0wZWfGWL
	 d9LQ362XdEW6G/OjXo7NYKbqBjqMR1ZcbxbIdPQsdAx56gU7GMQKkll9nC0Wff/lOvr/z
	 +vxaDMxW6W+vlUWSnH03Te8z9cEBbfBa8DpjTNI1SWMVwRWPmeZndZkGNnvOouN15dDM2
	 xJaOLca5rEISQMw71lI3UR42qNo8kpnfEL7vOsZ2T/M+VCDCqZ39U6WgLFa3ruG2pEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3oD5lSl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 757D6606A32F
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:18:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y3oD5lSl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1851F000D9;
	Sun, 20 Dec 2026 02:18:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733131;
	bh=6zT9c6JQIEQCECXnT5qb50son9KTbaRh/Xj9JUNZUiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y3oD5lSlACFHBA41YXxhf4dApCj1JtWtdNDAACcayiRbJReo4Yh79mb2Szy/DS5nY
	 3HxsF5imamJGHw+pDFUFCQ2UcOMPdB/41D2ia4UZQ0WQfvemXb2XY1YpGO6TZw2mNT
	 juONTfTtdSmEyP9BlLahiH1g8uOjclbT1MT9ToE5c+va4RG0bIUpx0BhiIYEf02FEl
	 WhVuuQbcy0zu3qEK1SNhRvQ1JcNfZDdTbBVypUOFStIXEsmp/JN/6bPgxJ2Tq0KkOq
	 lUm9yzNBVfd+bPU+PgB0oG32Xy4euqR509HDoBfpxNH58dP2IRyVfAOOzcJ3lhQz3T
	 QNSVZfPwgDgSw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Ratnaker Gautam <ratnaker.gautam@kuleuven.be>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Mark Bundschuh <mkbund@amazon.com>
Subject: Re: [PATCH 6.1.y] smb: client: validate NT transaction response layout and offsets
Date: Sat, 19 Dec 2026 21:18:18 -0500
Message-ID: <2026-12-19-1-daily-reply-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217222705.359087-1-mkbund@amazon.com>
References: <20261217222705.359087-1-mkbund@amazon.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 10:27:13PM +0000, Mark Bundschuh wrote:
> [ Upstream commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 ]
>
> validate_ntransact() assumes that the response uses the fixed 18-word NT
> transaction layout.

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
