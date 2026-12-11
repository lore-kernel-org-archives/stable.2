Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000558;
	b=VH19ps5oIotTGsTEfTD2+YGe0///DJztczfEFByVxeC9ofJRQw2NNP5tIlfbrFPHh4oW
	 +e+MeT1PByqokxxmaRhDoG2eL4u2o+GEZoEztqsUbmvghHLbpz5xFfCtPJyY3B/xYKi6k
	 gCsidX9ToHSxScL2DkG9ikL3xjYF68w43vRJl6cRDeCQ8rIdHyCUlROvD04pW5IBwR+Br
	 N1K9ADNGa5ZLJscXN9vLG8Xm7FiRh+UlDTd6z6LusU0NRVfKLcMvAoY1ZEvrK+PLMyKe/
	 PjDTxFSxNNtB2D6YN2iRUoDXa40rsezVyr0irmj04C3n5Fyx5RnAeL1KTqU9b0vW2ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000558;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hRVBbwMTjzDA3TYPb+9DtzDUyDXt9zSv+vUfTp3rcjQ=;
	b=E164Cj+WE/69SfI/4XIuNCmoFrsPR4Z0h09EQS3jUSPRNgZUxarsvHJRoe4i+N1/i2A+
	 JXBtUiv4HJR10wUu3O6k9ER98faILlHTILeydOoiX5HryG+rydtg6/cQgNq3AcAfZbmMn
	 DBcTX00rY8AH8RGM0sYFH3V+Slicuppsac0IRYGGkC5VvjMX0cXoomU+zlFvgGNLUUVep
	 EGBeKLvXVbyQcRcv+sfLnv749rXW2VKs7pIAEl8SnOVUpdgoCTOJ5EpdN4QiMyb/TpVK3
	 g3cVVWeTcYNWxrPhAIDWQeSXL4pVcdRcPRq89QXesvsKOTyOpfPH1nNeoL6DjSpIZ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuIKar+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id F343B606A325;
	Fri, 11 Dec 2026 14:49:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UuIKar+7
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 2B4011F01565;
	Fri, 11 Dec 2026 14:49:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797000557;
	bh=hRVBbwMTjzDA3TYPb+9DtzDUyDXt9zSv+vUfTp3rcjQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UuIKar+7H/dJb02HWyMa8N/HDx73DWd835KzedqE+XlOPxjjGm9lxpmg/sEseKFik
	 60YJiSoSMh4Xw/VS2C0ZPA7MdKuXPbWqvIPtTt6qRejN60lADu+keUYtS0IVFYGLIV
	 0u8nT81KWdRqSVk4tVkixmwww3lBKlPSp+gX0la72zF+4+tqjKSACQ45U30aNM7gEs
	 rpGLN+d5jeC75liZRV8+WcyK5Wb2e1SMITokpbDeb7j6THfmRKcbSubkiklNU0jKcd
	 1Gg/Btrhz/1ZrZDZBsFZ4Gow3hfOHzc2m48lTEAjR8l+ocHjxnr+4GG1LHza+T+9IJ
	 hLnFjUiGzmrRg==
Date: Fri, 11 Dec 2026 15:49:14 +0100
From: Bartosz Golaszewski <brgl@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Linus Walleij <linusw@kernel.org>, 
	Janusz Krzysztofik <jmkrzyszt@gmail.com>, linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v2 5/9] gpiolib: Avoid undersized array bitmap in set
 fastpath
Message-ID: <u5j2pgysvltfkzvo3yhiuogd2zpsuuqtymfhnrgvnt4osveo62@ebnahvdrhh2r>
References: <20261208143729.732005-1-lee@kernel.org>
 <20261208143729.732005-6-lee@kernel.org>
 <CAD++jLndicBW0MWF+=pun8xTW09bUX2re2C+E87BnO48gZOLeg@mail.gmail.com>
 <20261211084748.GD49569@kernel.org>
 <20261211084934.GE49569@kernel.org>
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
In-Reply-To: <20261211084934.GE49569@kernel.org>

On Fri, Dec 11, 2026 at 08:49:34AM +0000, Lee Jones wrote:
> [...]
> 
> > > You get the picture.
> > > 
> > > Something tells me this is easier to read and maintain.
> > > 
> > > Could you fix it like this?
> > 
> > Sure thing, brother!  Leave it with me.
> 
> Now the question is; would whoever is going to apply this like a
> full-set respin, or just this one?
>

If you don't mind, please resend the full thing, it's less likely I'll
get confused when queueing it.

Bart
