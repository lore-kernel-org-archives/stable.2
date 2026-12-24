Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079495;
	b=QmvsWLdO4WsQWPc01pZAOXe+ZshkUPaxg7HsI/0mHciLLF+tdKz269tyu+S+MrxEJOlW
	 7PEkN6l6puscyv6THAiOAhHXb4i9f+cJEoAD41UJ/0T67AtwFOdDz85DsVAeESP4odWIj
	 Yx2Pniw+ZYpJWq+L5K5rXaOZdQA0LcUddtFLdDX35FEuMND9ed0VtBQuFI5WzPrYXhT+Q
	 0rcUSv1aMayYLXwUuX7U2SceOr6Jn1zKOcEtvthJWZ93CH3qaW2mbdj4UpVMJSuYQFgme
	 sgT2sNwZ2bCpKFzHPcIBiImXU52UTa5Yo0Qga3yAMCMnx157Mjm3f+3EJPO/I+Y0Lgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079495;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=nYyG5tYjJOQM7bjfMg0a3B7ropSmuXW+mN+iqcAWSUk=;
	b=zBvyI2CgGIkKe+K+mI2nnSEW72px2x2SvXKA2aZIMarx2XFNyYyP1vYV8LEXIkHsj4fu
	 X3TxKoR6lggRW6hS7mPMZZmyTHm08+1Ge1eSJwfHLgdjQE43mc2/J1i/yIkmrOwD8UP6z
	 qLIvgJkcBDamsuezQoAXkhoas8z7b6IjlPTO4fAiN7N5BkFD4nXEgIWaoedecVbUT24/F
	 oyU99vLQhuAP3BkS9PmYOZ3/RdicekFpgmNOwMCzD8u8o/U3SIpkuELwE08pkVasvIQ+n
	 qWFN9r//rGDRd+VRw5bgpDgg8F9WLQRn80/Ewubc9egeO49BEFwVd/z6mT4wQtAQnXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+4CBAJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12488606A31A;
	Thu, 24 Dec 2026 02:31:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z+4CBAJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07371F000D9;
	Thu, 24 Dec 2026 02:31:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079494;
	bh=nYyG5tYjJOQM7bjfMg0a3B7ropSmuXW+mN+iqcAWSUk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z+4CBAJIhUE6ucrv/wENSdIRwBhoaWKaQr7v6b53oDm6epIINfL8QVsF5fgj1Kp3V
	 zSL7KgPerR20lMCpUfEWkZ0tC9piLlAqFXc5hPHWcFujourIQXBItDQik1tOsyooZU
	 72JvBszO+LUfkMxGGNXKfgodUsCVZXGI1sX8vPsGL1vSeftMraIDg8S6jqr4hZ/6r9
	 ha2FOvvlS9NutaFKjU/C7ybIs45i7Yaib4LOcya+sf2sxp8Pmf6gJID/gGG1D2AIuZ
	 DBQ+zIzSIgWy5cpyjdb+fb35526CGr6yxTjuGrzEp9Pzn4pPStMbiIb1YrrxylwqjL
	 InRmGGs6+CzTA==
Date: Thu, 24 Dec 2026 10:31:30 +0800
From: Tzung-Bi Shih <tzungbi@kernel.org>
To: Andrei Kuchynski <akuchynski@chromium.org>
Cc: Myeonghun Pak <mhun512@gmail.com>, Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Guenter Roeck <groeck@chromium.org>,
	chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Ijae Kim <ae878000@gmail.com>
Subject: Re: [PATCH v3] platform/chrome: cros_ec_typec: Stop altmode work
 during partner removal
Message-ID: <ayyEAvAOlQayxibw@tzungbi-laptop>
References: <20261018023438.3902617-1-mhun512@gmail.com>
 <CAMMMRMcBT1TgmOYyYO8dJsLsdzqBiyUU4=S7XzE2zhYh_hpP_A@mail.gmail.com>
 <CAMMMRMeA76TfQnCJN66K6+VtNGE5YG1cNi-TcVhrEJpdT9EdnA@mail.gmail.com>
 <CAMMMRMfHBcXfgaZUsJTtjgqwiLch7C=W8RqV0QgA6MpvtoKUAg@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAMMMRMfHBcXfgaZUsJTtjgqwiLch7C=W8RqV0QgA6MpvtoKUAg@mail.gmail.com>

On Wed, Dec 23, 2026 at 03:25:43PM +0100, Andrei Kuchynski wrote:
> On Mon, Nov 23, 2026 at 10:33 AM Andrei Kuchynski
> <akuchynski@chromium.org> wrote:
> >
> > On Tue, Oct 20, 2026 at 10:21 AM Andrei Kuchynski
> > <akuchynski@chromium.org> wrote:
> > >
> > > On Sun, Oct 18, 2026 at 4:34 AM Myeonghun Pak <mhun512@gmail.com> wrote:
> > > >
> > > > DisplayPort and Thunderbolt port altmodes queue work to deliver VDM
> > > > responses to partner drivers. Partner altmode unregistration does not
> > > > drain this work, so it can run while the partner driver is being removed
> > > > and access released driver data.
> > > >
> > > > Look up the corresponding port altmode with typec_altmode_get_partner()
> > > > and disable its work before unregistering the partner altmode. Keep the
> > > > work disabled while the partner driver is removed, then clear pending
> > > > response and DP status state before re-enabling it for a new connection.
> > > > Use the same cleanup when list-node allocation fails after registering
> > > > an altmode.
> > > >
> > > > This issue was identified as part of our ongoing research while
> > > > reviewing kernel code.
> > > >
> > > > Fixes: dbb3fc0ffa95 ("platform/chrome: cros_ec_typec: Displayport support")
> > > > Cc: stable@vger.kernel.org
> > > > Assisted-by: LLM
> > > > Co-developed-by: Ijae Kim <ae878000@gmail.com>
> > > > Signed-off-by: Ijae Kim <ae878000@gmail.com>
> > > > Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
> > >
> > > Tested-by: Andrei Kuchynski <akuchynski@chromium.org>
> > > ---
> > > > +void cros_typec_enable_altmode(const struct typec_altmode *alt, bool enable)
> > > > +{
> > > > +       struct cros_typec_altmode_data *adata = dev_get_drvdata(&alt->dev);
> > > > +       struct cros_typec_dp_data *dp_data;
> > > > +
> > > > +       /* An altmode without its optional implementation has no work. */
> > > > +       if (!adata)
> > > > +               return;
> > > > +
> > > > +       if (!enable) {
> > > > +               disable_work_sync(&adata->work);
> > > > +               return;
> > > > +       }
> > > > +
> > > > +       mutex_lock(&adata->lock);
> > >
> > > That won't be necessary, as there is no activity at the moment.
> >
> > Hi Myeonghun,
> >
> > Could you please send V4 without `mutex_lock`?
> 
> Hi Tzung-Bi,
> 
> What if we apply this patch and remove `mutex_lock` as part of
> a subsequent fix?

That works, though it's suboptimal and I'd prefer not to split it into
two steps.  I'd suggest taking over the patch and sending either your
own version or v4.

Or even simpler: if the patch looks good to you, please provide your
Reviewed-by tag as well, and I can apply v3 while dropping the lock
acquisition in cros_typec_enable_altmode().

Note: since the v7.5 merge window is currently open, we aren't applying
new patches until v7.5-rc1 is out.
