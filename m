Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858391;
	b=uLV9txtd+K1N82lpmcXD2TQiv6Qd8N9g+tT4/a0Vf700BKB7nH6VFe1QUg5mS4B+iKaC
	 udDaFXlD92lc4z2wcWRdMbC7wRJT5mEO1kJcbEHFGXd7tA486CGvkKHEoSCXGK2ISbCFs
	 aftaJfm93dduU1Zt92MGM104O85ep7VasWAkQ1krsynVK/MfK8u9EwBaGLsKXSTzoxhCQ
	 PsVbc2v4MTfodaphDvx4lOchNT+8fw7LkhYuXl8ktI3xLdXdGYtz4Z7+Vl7wZt6kaztDb
	 aasVJuKFf3TMRswyO6UtRog+X/EAndjCVr2TpFmqegbDfU/k3GtEmjxMMt/CPOVAISQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858391;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=5FoNSxEKdo79TpdU4kyy/D9AhjQ0KdU+n+cBIAEZWs8=;
	b=Ma2lZH392u+15nKm1HbmSOrXTE8oooCGpTmCe2tmA9O36K/zH13f17Fiu8sMZVqlJ9Z9
	 tP8srlFNHXJvdk3DIV7Cau04tlHPRjmMYjUCXFGDxNiGHWnItiJUNW32wN1b/9gFyDaev
	 nlc7VAtaM/i8KIHoQg3BWpk2wQ1PkXaMGhMEBeNS32zGTH3HkAkrkbJ2kPy57S0HsLxvE
	 Eev3t46l5/YnSYCS3kTVovGMPWRvtlyrua4FgyisoqgqfrrCwh9OCMUX8xNwUCpGZ9FKW
	 WtV/tLB07qYq/VNkXcVaD1vMZjt3lAF68MbpBO5gpveOeREmcGZfdKD+oq5n++BezqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fzcsZuzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BE71606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 13:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fzcsZuzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 908151F000D9;
	Mon, 21 Dec 2026 13:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797858391;
	bh=5FoNSxEKdo79TpdU4kyy/D9AhjQ0KdU+n+cBIAEZWs8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=fzcsZuzKYETXvQrjO06epYS10AQD3mqnK9uopZSwva+dZBfK0ahJtCxpSIsMLZPZf
	 1mMSr+UMZ/wA9D0yJm1Oe5hFk+HayDeR9YWPaG//z1TElxaDIDsiP7AvJpacc12MNs
	 ecZfWiBKG6F+uRSLoG88J3551TinKzNYb++e9oRE=
Date: Mon, 21 Dec 2026 14:07:07 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	Thomas =?iso-8859-1?Q?Wei=DFschuh?= <linux@weissschuh.net>
Subject: Re: [PATCH 6.18.y 1/8] sysfs: attribute_group: allow registration of
 const attribute
Message-ID: <2026122141-backdrop-discard-d2f5@gregkh>
References: <2026121944-freedom-enjoyably-0210@gregkh>
 <20261219203609.1965468-1-sashal@kernel.org>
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
In-Reply-To: <20261219203609.1965468-1-sashal@kernel.org>

On Sat, Dec 19, 2026 at 03:36:10PM -0500, Sasha Levin wrote:
> From: Thomas Weiﬂschuh <linux@weissschuh.net>
> 
> [ Upstream commit f85d90dd8d0efbc75e79698e147c6e682df22e1a ]
> 
> To be able to constify instances of struct attribute it has to be
> possible to add them to struct attribute_group. The current type of the
> attrs member however is not compatible with that. Introduce a union that
> allows registration of both const and non-const attributes to enable a
> piecewise transition. As both union member types are compatible no
> logic needs to be adapted.
> 
> Technically it is now possible register a const struct attribute and
> receive it as mutable pointer in the callbacks. This is a soundness
> issue.  But this same soundness issue already exists today in
> sysfs_create_file(). Also the struct definition and callback
> implementation are always closely linked and are meant to be moved to
> const in lockstep.
> 
> Similar to commit 906c508afdca ("sysfs: attribute_group: allow
> registration of const bin_attribute")
> 
> Signed-off-by: Thomas Weiﬂschuh <linux@weissschuh.net>
> Link: https://patch.msgid.link/20251029-sysfs-const-attr-prep-v5-1-ea7d745acff4@weissschuh.net
> Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
> Stable-dep-of: b52d535e548a ("hwmon: (core) Only set show/store callbacks when permissions allow")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

No, let's not pull this in please, it's only going to be a mess.
Anything needed for this can be adjusted by hand.

thanks,

greg k-h
