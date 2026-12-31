Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798751198;
	b=OjURxu0RUDhw4wadHl/yMDxNBbUHRj9BM2cZ27i7bHA1l/HaJ2kI42cpMEqdoozj9VJT
	 V8HZvXq9IUqat9FUcOsRdLUb6yG2GKAOoMr4W+/u/5mKS24hTSHgBrMEMfwUrlCSAFqxR
	 lfeIyXEtXdnmgzNltplLFDbf4deJq5YZEJGkGTfHPhj8IjrVKvGvqAKAmMCFUOjKy7ugu
	 jn2R9DC2wAkcKP5Eb2Is1wIyy3o8JR9qYY77B/dDAYHNHP2m3hUJwhpGIvUbGp4++FWgi
	 PJ5A+YS1isYpdRv+q4r3ikBVrysGlzvbdju8HhxMFlDzFlLfwCdiXOKoefIiSQ2lBGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
	b=3OMJ8vwHgKYpanq0JYGukAjIsBJ8XXioMWNk9xW2NWOME7PKkgSjukzprWCBSKufukRT
	 bd/O7EQBzxrFTIEQ1PETIiWdskw1cQlm0uM2J76d/MCgzD1UTV15+SV4SwMW/WEfzC4P+
	 nAIxXhnhiMBJlj72QkCFWssZa2H1U1aslCD+zxsLD8Y2P+BdIdPg1DooX8FUt2IWcy9mt
	 /gMnYq5+a8i26xgUZV7yJWmznz4xlBrTuk8/gCEPbx9cbA5fCxUb8gQGt7mFyxwl5fK9v
	 VJ+GY3c60x2mz/P6mmz9vsw1UPvXuRKYEEWZMWQlSb1/zbDjCFAj3D+M7NsHdNxeoQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-ernberg.se;
	spf=none smtp.mailfrom=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RbKCge44;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC570606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 21:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC570606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RbKCge44
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1d6231bbce7so5521884c88.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 13:06:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798751196; cv=none;
        d=google.com; s=arc-20260327;
        b=gbOf36XBEbkGMF4o+QudbdSLXcPc6uHjo+N13LD17YOWD6O9JmfujgeSA9Iklv7i68
         Yb4skdDvIjX3p0JE8qnb/m44pgVK07PFkrk7PqeODuBbnimmpUAF/Z5DAV5J6ZZd4n6h
         xXmFEVf6Rchfn6XZeYBn2z/25fSgJ943dgGQdTpBG6/ZbN5vOzMBrNlks8i/MDwuxOcN
         xbjCD967WEsIMzW3U+/jDqPEpH5RwJaU0fd0+GWKJS+8P+3Kyjyncnr7VPyUWubO9R7x
         lT76e2YcneeOGBIV6MuJ7fuyYLJY3BXXB9l7wHBj/TI6PyMLVYQsbuEEgsaR2yH+Yel3
         rlhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
        fh=2HgUWpfnJTxZnZceDCMN82WbnHS2OZAZbsA+If0A9tY=;
        b=BMyVIGqLC7EeKx8Xo7nDPc/jFgUqkmI1iGaSG+ExQJNH7T+n0IKcJzwIGMyGTALraq
         NIIM08KI8cpulJXwCB9n2q1IFSPslIzvBnIs6qVntQoRBNoO15QxZs8zm2HuktQiw1qm
         bCbWZHg7TFaMp2Fas99DCpD12stZc8mqTUMsPyvoiiR41U17qM/7zzKoJ3WdehGblvG6
         OfPSrQXUNXpjX6ERabCvkRlVyHukvdah2wh0izSVn2X7kqmSbmDS6LAAxY3z1QqPbZ7l
         EuGk/8on+emOgEz3fut2LNBGY12z3SLsDOhXHl7XZ1CIkswE+BZ4U3atvaS173wY1rOE
         Acvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1798751196; x=1799355996; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
        b=RbKCge44VPCEqNP8KqrNGAUaZ0NnmUy7xqZrjeacT+sQL7LNcGSPytocRazrL2rHEb
         vLP2vPuvLg/we7OdcYa1s+6dhjYh8+fakjrd4pGzsM8xo2Uq6wSjJnRPdGR/gqvDwmqg
         KB7SxaAsdOG/HEeYrW/IuIlzpjcXSkOBoSU0wqDtkJ0syFRFXFoOc70HjbgJfLxqbBGl
         DncsxkIanz4nwUTXrcdZ5qTye5aXBGCV8d+SmPw5JoaSgG3CivPxRBxCiypNfMr0bC1n
         xAYjmKdDkeghJgzG/94ZP/W4+KHchdivFdzyMk1Z6uzGUzo0UYgy4BbhX+PQ6yfHUvpF
         WslQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751196; x=1799355996;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak2kpSnxX/zGHmTVAdbWXhB6Ht13jzcdktR2lEXST7k=;
        b=ueVlcCjcFtJSGnotSO9HsuK+Mr51hU2AFDihcSwZlaKcOJ/e7EAlu1bTKh3Qq+EEuZ
         rXItsG9ZAGdfrhhoYLCSi+K0C7X0v9IZn7XEeSrxOxk9ZEoTdDgGoKG747BXRwEcdNuS
         YUcHr6njiasFZQ9fIZeYAKhG2wLl673vuMDCd+GCBasnZBy3r7yWakrurumQK2crIRmK
         CzvsyCFDB5AtsdU5n9QvPok2AX+gpZhW5p2gbxHzUXLznz88DH4P2shY3ifLUVAuYufK
         FfBzI/Z4HSSME49gCglxlzYrTdL9no7ncMuzph2PIjhwI6lnKeAcntXF0ts4CJ5XJN1g
         lrKA==
X-Forwarded-Encrypted: i=1; AL+hErF5nkMZelM7FBP/d51TeTbheg8Z1Z6nu2Uft2sj0D5f4jmnyFPmM0htGZzH/GEgqq4Sg/R//hQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHHFJJ9hE4XtZKjdJARvA0acec0o3zOHYjuc80nWtAhJl/V1cQ
	2W8/WKVdoddS1T7mpbUB8Fx1Uj4w+pMOeBbYOkDQC3KOlL9mkrbUVawMHBjBMzzUFthh7j12k8E
	y7PHrEEMjZ7ejRDD8DbEifntQm6j2bKBtJSD883VMFw==
X-Gm-Gg: AZFdTZe3w/wx3h7DyMLO0WdR2NRgD3Cm+rssmUt0DeNS+PvcLE2PhlwViJqwx9ExUGG
	DB0Egvbfq/ps9UKhTQR/omhTROwiFVF5v1Y3EIMAoh8ivGDQFjep4SMmqqmymb5y8JpnXug9JOr
	aJAsfyGFCunMHK9VO2rtZtqmxM1nzR7nexApMF9YZ1803TZnbSWhKSi+qrgRKYHezYKSk0am02G
	r0j94vZcgkZxgZJvfYJHlUgDcfqIj4Wu5NNxcvbR/6IhOjnEdNu2nbgtHf5Z0L8EF04DehIJQEc
	Dmk2YkNeqs78SAAA2uilrEVq3YqTynPPq4i6vAQUqxNbe8NrFdIA2Lmg7emFOuXzwClvXYqd5zB
	sC90SJlg0jmtCyntPsHcq71VHW+CtZsPRk9HgbqShULIxLLHpvBGJUkKgM3hfvI91BUGit4Ujrd
	hSYEy3eBBHpwASM+ReRdbB9XyzNUk4lRy0afou2AuO4AAu+xMJR1vdFxWaxegku5fUEtLpqvtR4
	xEMZAlM9Q==
X-Received: by 2002:a05:701a:cc81:20b0:1b6:1ed4:a11 with SMTP id
 a92af1059eb24-1c9b94db820mr28465278c88.28.1798751196235; Thu, 31 Dec 2026
 13:06:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212209.3537871-1-j@j-ernberg.se> <563da14e-6409-4d8c-8b54-4eacbe762b65@linuxfoundation.org>
 <e0f70952-596b-4317-b31e-94f0055eb441@actia.se>
In-Reply-To: <e0f70952-596b-4317-b31e-94f0055eb441@actia.se>
From: John Ernberg <j@j-ernberg.se>
Date: Thu, 31 Dec 2026 22:06:25 +0100
X-Gm-Features: Aa3M54pGoyKOFpzxhkrnQ5TiPUFTgL4kH-jBDfUrsGPsldCzD_1-tKaTd1EHirU
Message-ID: <CAAHg4Zi+TNLa-YZE3tna2sUhu59HYgW6v9sNfTWZk_WLcFbCDg@mail.gmail.com>
Subject: Re: [PATCH v3] usbip: Stop tracking work context in event_handler()
To: Shuah Khan <skhan@linuxfoundation.org>
Cc: Valentina Manea <valentina.manea.m@gmail.com>, Shuah Khan <shuah@kernel.org>, 
	Hongren Zheng <i@zenithal.me>, John Ernberg <john.ernberg@actia.se>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Nobuo Iwata <nobuo.iwata@fujixerox.co.jp>, 
	linux-usb@vger.kernel.org, stable@vger.kernel.org, 
	Wiliam Puranen <wiliam.puranen@actia.se>, Michael Grzeschik <grzeschik@puzzle.ch>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shuah,

On Wed, Dec 9, 2026 at 10:57=E2=80=AFAM John Ernberg <john.ernberg@actia.se=
> wrote:
>
> Hi Shuah,
>
> On 08/12/2026 22:38, Shuah Khan wrote:
> > On 12/8/26 14:22, John Ernberg wrote:
> >> From: John Ernberg <john.ernberg@actia.se>
> >>
> >> From: Wiliam Puranen <wiliam.puranen@actia.se>
> >>
> >> The work queue used by usbip is not pinned to a specific context.
> >>
> >> When usbip_in_eh() evaluates if the call comes from the event handler
> >> it doesn't actually check if the call comes from the event handler but
> >> if the call comes from the same context as the event handler was first
> >> called from.
> >>
> >> This can result in "sticky" devices on the client side, due to the
> >> teardown path in stub_disconnect() being lied to, and thus skipping
> >> the teardown when it shouldn't, or vice versa.
> >>
> >> Fixes: bb7871ad99ea ("usbip: event handler as one thread")
> >> Cc: stable@vger.kernel.org # v4.6+
> >> Signed-off-by: Wiliam Puranen <wiliam.puranen@actia.se>
> >> Signed-off-by: John Ernberg <john.ernberg@actia.se>
> >> Signed-off-by: John Ernberg <j@j-ernberg.se>
> >> Reviewed-by: Michael Grzeschik <grzeschik@puzzle.ch>
> >>
> >> ---
> >>
> >> Fixes an issue we've seen in our CI where USB devices remain in the
> >> client
> >> after the server side has been suspended, even after the USB device
> >> having
> >> been removed from the server.
> >>
> >> AI was used to help us track down the issue and fix drafting. All
> >> testing,
> >> verification, and final patch was done by humans.
> >
> > Did you test for regressions if any in a normal use-cases or was the
> > testing
> > specific to the issue when the server side was suspended?
> >
>
> I asked Wiliam who did most of the work on this patch (he can't send
> plain-text e-mail yet).
>
> We've extensively tested the device removal path before and after fix
> and have not noticed any negative side-effects from this patch.
>
> We've also not seen any negative side-effects in normal runtime in our
> systems since we introduced this patch internally in June/July.
>
> Best regards // John Ernberg
>

Just checking that my earlier reply made it to your inbox.

Best regards // John Ernberg
