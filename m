Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321635;
	b=dvw57c2ZugK/wLtwUfH5NHTNfj74hElPH3tcJSGwQpgRWcyA4Eb324/rdEq3mqzX06f4
	 BOsrid98gq8oRNcvZHoOZmo7+cuNTrCuOhSmod94bMDyvLwpDbTqvzXad9W5rzvP/3xh8
	 kzW1kxOHqkrUkpYL9LMAnuSOO2lJzxC7vVCUvcBcTsKn7n5Z1bIar8ee+votenHt970CG
	 W14f057glnBSOrrEH9CfFdIKCrwEIkTu7K071bLVQM+SEZaoATO1b+n9Su/txoP9EQBAW
	 QE3j9GJZ+CguUPle19nJKsZUGpeOSg7ytdmBg/G2PlMVoWlr0JrbdFcO76D/nd0/Kfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321635;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=hw8oA/zfDRFEm5PRiLU6NcpdTqnp2pinBNs5/JmqLOQ=;
	b=w/ac5kgoXeu3ooJSe+YIoQv7wdS4Y0AZG5vPsMxjLC5g0KDBW04xo54UXn4ZDPM7Rjv4
	 eEG4mCEOZuodYvzYotPmUgYf+0zAwwQQmM0awhdbzL643f8tqkgsVRY+08qJ0Q98TJhO4
	 tLoiow9Aivhn9TIICMf8ACqKE23rMl3yfBKdiOGOzfqm7ElQIlI8vSyx7OL70mkVNdXS6
	 fNCp/tdVOD9ix5q56pVu2mUlE7DtFoTfG+QNKPJRNASx7Ab5G47H0dfM/p+IJQwDG8dG1
	 iAOEdDygalNKL4kdOjLGkfaEwhGbM38XUhJVVO0vs3igNWXHpB41+TREOT/awdT1V/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1CwZHpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165B8606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:00:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1CwZHpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEF811F00936;
	Tue, 15 Dec 2026 08:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797321634;
	bh=hw8oA/zfDRFEm5PRiLU6NcpdTqnp2pinBNs5/JmqLOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=M1CwZHpLmZSa9KE9GoLtEdH+Xebwd55RK8yPGE9SksB95DQEHMo8BUOwOOT3HeB8E
	 RWm/O6A+1zSuNt4mCG5Rg3hSxQmj5FWVimBqGQSkGnG3Jn9UOWtK1IypTYch2B+6Sl
	 /h7I7QFKOrL+mAV26vpGEbHs6RndkcqbvberyL2s=
Date: Tue, 15 Dec 2026 08:54:00 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Viktor =?iso-8859-1?Q?J=E4gersk=FCpper?= <viktor_jaegerskuepper@freenet.de>
Cc: Sasha Levin <sashal@kernel.org>, stable@vger.kernel.org,
	Dan Wheeler <daniel.wheeler@amd.com>, Wayne Lin <Wayne.Lin@amd.com>,
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
	Harry Wentland <harry.wentland@amd.com>,
	James Lin <pinglei.lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	amd-gfx@lists.freedesktop.org
Subject: Re: Backport request for two AMD display commits
Message-ID: <2026121550-handled-denim-805c@gregkh>
References: <1ab91277-e7cd-4493-b533-92bbce76e0a4@freenet.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1ab91277-e7cd-4493-b533-92bbce76e0a4@freenet.de>

On Mon, Dec 14, 2026 at 10:00:55PM +0100, Viktor Jägersküpper wrote:
> Hi Greg and Sasha,
> 
> please backport the following two commits from mainline to the 7.3 stable kernel:
> 
> 7e3c6322940e drm/amd/display: Add RGBA8888 surface pixel format support
> 3024a6cb596a drm/amd/display: Fix DCE crossbar for RGBA8888 surface format
> 
> Both have "Cc: stable@vger.kernel.org". They fix an issue which can lead to
> freezes of the KDE GUI under certain conditions and which affects all
> generations supported by the amdgpu driver, see [1].

They are in my queue to get to "soon", thanks.

greg k-h
