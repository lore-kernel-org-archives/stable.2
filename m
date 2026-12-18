Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797626089;
	b=CUPVHYhOkmOITUIiiHctnJZuaUI+wntPVB3KmJRuXGbQLC2jDL+R7b39isLsnct9ilIb
	 TO9dv8XJ5I2xZdhwPjohEEUBzux9pkA8Libw7DRIj4VmFfbfgmH6anNCWdC9QLUDLb+mq
	 9UWLtW6wa/O9PH9//Pe63I2U0pgMK4zMW8wiwPusFmCZUc+5VmnuCy6VDtYiBL6NT5OCu
	 V9fBHbnCL0Nf0cFAlvgSdOnHpWPl+UjAxM5MeFJLFX4b65dEWf76sCOQic9iO67UecKiE
	 5Br8CW9+MVv7/e6YoM0mo1vNFDNsIZVg4ts591rWRPSOdznZn9fhvkXRLlhQTvImM0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797626089;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3h/UTPfMQjxw7s+8gZf70gy1dxrHrX5csyqhX/jQEMw=;
	b=rZWhVywe2ZGhjmH4XhP+1t6ug/kuzQLKglSwIDYAcKNNGdRuv0njagqIr9nkR3NF9Pxf
	 0Jg/Ig3Xst1A0Y5x9gux2CqZ0b302vmsPvINjyOs2IZ9w37/J7W6JecL793zYa7dg+qnp
	 OgZhXE8y+HfOG+4IsE1T3AfSlQSRbWo3aro7BncJglSVOarqPpzjyzyECy1oDl33w99I/
	 r6TwadFxCprfzjzYouHCthQsKZADfsC1uKxJ199i8S0jwZtEBRX6e+2zWc2dy2nGveZP9
	 fHFYLdmLBwIEqBTEKdhjEjgFLy0c3NIr1uu+fWu1ruZXwGiJrJi7mUoVrImNfe/w4yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6S2KsU7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5138606A32D;
	Fri, 18 Dec 2026 20:34:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a6S2KsU7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85A71F000D9;
	Fri, 18 Dec 2026 20:34:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797626089;
	bh=3h/UTPfMQjxw7s+8gZf70gy1dxrHrX5csyqhX/jQEMw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=a6S2KsU71D3LO5FOFrQtvSTc+MeGfQ8QSOMN57Jp8Im/j0x6vcR9OZuKFrRb6C8cG
	 p0V9o6DZxDTFRhEsPGuUnV6KlFV+59udJ3jWKnwMUo0n6aknD59dQrsq9MUov0q4W6
	 pTNMqEcVHoFKM7WUEyPyvlWL78BO+9rognlyWPYhyenX5Oj6wgqpLauqQFKjVlLald
	 4FMHoJJowsMEYFzmndk3IAFteU7W1Iis2ORcq8Tzhs2qTjEaAmSAaA9RQkTJXY/1cC
	 e5931ot3e4vVPAk0HUo5A0otQlTV0qXs7DG+UjG0ab5L/ocJie9OoagUb+gZ7VhPor
	 N/CUqOVmACqxw==
From: Nathan Chancellor <nathan@kernel.org>
To: Nicolas Schier <nsc@kernel.org>, Nathan Chancellor <nathan@kernel.org>
Cc: Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 linux-kbuild@vger.kernel.org, llvm@lists.linux.dev, stable@vger.kernel.org
In-Reply-To: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
References: <20261217-kbuild-unsequenced-volatile-v1-1-996659b09cf7@kernel.org>
Subject: Re: [PATCH] kbuild: Move clang's -Wunsequenced-volatile to W=2
Message-Id: <179762595488.3633935.6032560761932041359.b4-ty@b4>
Date: Fri, 18 Dec 2026 13:32:34 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=722; i=nathan@kernel.org;
 h=from:subject:message-id; bh=zAHFlB2LpgglJDJ5qTPtH49xQZ2KWmfrvQ9JptyUOHA=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNmqM5446Kqw5LV8KxVXe7AnZO71x+Uf/kzZ3dBn+vWzo
 EijcEBWRykLgxgXg6yYIkv1Y9XjhoZzzjLeODUJZg4rE8gQBi5OAZhI6H1Gho2Cfs9v3H/dUlR4
 Jrj9mFFoSP/DXaxKFSLPIvK/XzxYFcbwPyX9REIXi6qHWlX5wnTG7ffE+C//jDD5WupRtmf2nPo
 trAA=
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

On Thu, 17 Dec 2026 16:35:46 -0700, Nathan Chancellor wrote:
> kbuild: Move clang's -Wunsequenced-volatile to W=2

Applied to

  https://git.kernel.org/pub/scm/linux/kernel/git/kbuild/linux.git kbuild-fixes

Thanks!

[1/1] kbuild: Move clang's -Wunsequenced-volatile to W=2
      https://git.kernel.org/kbuild/c/78630b946bdd7

Please look out for regression or issue reports or other follow up
comments, as they may result in the patch/series getting dropped or
reverted. Patches applied to an "unstable" branch are accepted pending
wider testing in -next and any post-commit review; they will generally
be moved to the main branch in a week if no issues are found.

Best regards,
-- 
Cheers,
Nathan


