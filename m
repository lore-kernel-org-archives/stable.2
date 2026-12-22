Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954321;
	b=P8ekGmhZ7D874hg07C7I+T1xOkTVXaHDCXpXZoEjUmrR4e36rxJQ+DPhEyxMu4MtXAsB
	 vxfjQrC6GMN50r4eLb8NL/JpLX/frOaEiwk0d9y4KhabGDZ4b6ixFnOpPQ4z9j0/d0qvJ
	 E29792JsKM23UC1vEEhElSANcHZDGTATUJ//ZszB0SaWD9DswzOLrRYSXwYKJofbqwO4c
	 csNypoDYTJsaGORn4n92aplsa1Gi/EWvDRCAs42bKCP56kx9Hz6Sh+f/O2vXMzvR9Qf3I
	 poVVJmtH4wyYetmtJYrVVOpOVsSkMaLyWt8ChCIqBWC71+aTgXWQQg89t9fOGQBDuqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954321;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GnljRK5bZNE/H0afH69my0TYQeek6Tf1tYZc5vQVmjk=;
	b=x+CVMsBlJzbeAPltd4UUxrsLv9iWMqU+xO9jhiOOmgffig9r2OJwKR3kjNXKCso9eQJ0
	 mYGIaaWDo4PkwCRTWS8wdh/469hIZqt6FvrGbdclVUoT3c/iudF1aU9E3L64E4zmuf3W3
	 arbtNpSEsm9tl1vDlmHG0k/wlpdCUAoUQFAesZY4KC+/1WLzLSqVzfBOo93Srn6+Nn8h+
	 SMgGOv4ox3B7AEXQkVQm0totAa21hN1QtOItC8lm4jkACY4vEuXHrHXQ8/zActTVWPp/q
	 O+OdMXyrHDaTyJhTgCMaixnAJpA/q7SGph4mIN0JZNN7T+jriyeGZeRc6sJlwG7XKjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cpn5OEIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2170D606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:45:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cpn5OEIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756381F000D9;
	Tue, 22 Dec 2026 15:45:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797954320;
	bh=GnljRK5bZNE/H0afH69my0TYQeek6Tf1tYZc5vQVmjk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cpn5OEIaIpOQFEkzNz/dJOAu4JFBZxSBSEQ32CT2TQFq8+awObvBf0C83iXgAqSTL
	 eubxwsjvq7wlzoiOLlFcyoEbJhhOgCjFhB6dRbQ2qjrd+HM5feby/3xgII1fQlkTXK
	 3H2ajsTrsTh50sCDYDJQ9zXRMCVS+4hqtXh+dQzI=
Date: Tue, 22 Dec 2026 16:45:57 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Allen Pais <allen.lkml@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: [PATCH] quilt-mail: Update Allen Pais's email address
Message-ID: <2026122252-criteria-launder-3202@gregkh>
References: <20261222152941.1645221-1-allen.lkml@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222152941.1645221-1-allen.lkml@gmail.com>

On Tue, Dec 22, 2026 at 07:29:41AM -0800, Allen Pais wrote:
> Replace hargar@microsoft.com with allen.lkml@gmail.com in the
> stable review announcement CC list.
> 
> Signed-off-by: Allen Pais <allen.lkml@gmail.com>
> 
> ---
>  scripts/quilt-mail | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/scripts/quilt-mail b/scripts/quilt-mail
> --- a/scripts/quilt-mail
> +++ b/scripts/quilt-mail
> @@ -179,7 +179,7 @@
>  	  "sudipm\.mukherjee@gmail\.com"
>  	  "rwarsow@gmx\.de"
>  	  "conor@kernel\.org"
> -	  "hargar@microsoft\.com"
> +	  "allen\.lkml@gmail\.com"
>  	  "broonie@kernel\.org"
>  	  "achill@achill\.org"
>  	  "sr@sladewatkins\.com")
> 

Now applied, thanks.

greg k-h
