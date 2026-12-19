Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797714338;
	b=sAYEaYrVw+x+WEAzo5agkFIfTmlB9avb04UiPY7OAsG+iz+PysaBMvhjDnuqQ5i7jjYP
	 nY48BmXwdDzKpAe/0FIZhiIDcy6yX4agdtBqhZGpSPAQXrJf3XWXIP4O0bK79YoNJxLvh
	 oFxEE8fRyQqtgBUgPlWcfyrnOHQ8XLOWc2+ccfjj/whOpEehTHI1d+KegOrZLKWiMgBVh
	 Y5Cj+gZO/c20OZPZka/kPNI5E0y0I6S5SFrXh13eDqnmh4T/ReQWvrZMsuadfFunOAmoQ
	 4Bte4yvwZ5yt4seaY95DU/1IiZZYnCQtLnUUV4eL6oe84cwKXLOYg1gpDROuA547xUg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797714338;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
	b=3ozxdDJjXN/TkYYpgoSR8RaNx3DUrD7zO6WfWIZEfun/h2LwIoUMTdIzh5YWXbC5MjTN
	 UadJbE1i9gkFNQ/8ILuhBW4PRSvqblkICDTdhw4RHMe8vC/8YnuhE5srjpKP9hxq0SC9a
	 1ifPDIrL+PxFESHtuHfxEnVXmFVECR/KSXIHvvbYWqlhlAGfKtJVZcWvhqeUfBIdvFbx2
	 Wev4QNJCZ9A7RUfPCoj7m8zQNcIB0JZLBKcdwd1UpxRZa2y7b+7tgXgzCFbvpqX9aQCCT
	 Nba09kmUudxzFCXkHNURHXxv4ODIWF/j2sLLadwl1b+Gjvoz+4TM3j9H4hdZAkrBUuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv;
	arc=fail smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77CB606A332
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D77CB606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NjT39vjv
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6ceed5105cbso479441a12.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 13:05:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797714336; cv=none;
        d=google.com; s=arc-20260327;
        b=LJotjV8nUFJwc6sl5ycPqt9LjB0pWc/Li3g9D/aYy11b7Uln4fSmAHBSu/oDvWYPf4
         cI+vlPce+az008/aTY0P4J6kDnKOVuAB3S0D2Fx9kk/z3i0q8Znd34qtMK2F0q1iReIZ
         jMZagRFABtXtQbf+X2PdA28ZbfgDCEvEY9XQPQnafn+RLs2GJjX79ZyNs/2CcB5tUnNL
         YpAsTlOS5Cg7XlBjnUPyVShXIL85EuoViEBYhFuX8YlgksQ3Ps5FmRbG7Q+HdysfUSlW
         DHJ7o2bazy8gSrtnj/nRGqMzVi2S5v7d2INbZsP+4aWa0ZYTg35PUKMDhQAfIg9AiRTL
         pPGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        fh=Q52XICXytjWla4RxO2GJzqNJEqbaAf+L4stn0zHzbJM=;
        b=gcoZDx3If4khbrwYXV/umpqGHgQ8qrw2jp9edKO3tlW81gpIDM8PCGlrSrKbRlxdTK
         pdbOnYb+VQfb/lI5UluaxicKLLNhOMy1eJ5B0cNzeOxMhU8wr96pb1585yFwQRq5v1WV
         UgyNonJzNZC9rBadOoV3VrkilRb1rGtjtgp1RTeNaSNDerEWfzH5HU4vVHgX+cDOqZ+f
         BdrBkE71rPR4n/oYxOqe7MsXd7JEp9izhC6Hkik/hGFgkinyd7u3hoStccTnyLC8sI6y
         bFSUUoxthl+zrTO66ECKow4yOLUSxfW99JOEeCJFVrzStjLtGRhePUZoA7349daqs4FA
         J58w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797714336; x=1798319136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=NjT39vjvNX1xzuPEiWIsz5cQu44y7/g0zn2zwABMEgo4J2cOEOvHrGz22o2l4Epnm0
         J0XtVwY1aMW8LoyIhszwv2pJCRKWbWELzOrzl8F+Eykiy75BH+AxRo+UnsDdfVS4pDse
         ct1KpC2n0ly2MF99h4A9TUZrcpXgJ6MlaGP8AMjKZ6A2dw7wtHG7Ix3MoLlvYGiL6+Zo
         0HKe9Pi9rJZMmBJSHhcH2yPjsh6b4tgtm0wQbFBXr9EP+TOMDFLbPVODgk/1ULYwdoF3
         sGPPx3kczKRDxl/2ekAtqKNbwYm7RpHwkfVERCrHHKQO/ZERjq4vtsHvXs4tOOId9wUR
         hUTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797714336; x=1798319136;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+wVRSEbY3EL+ddVL46uOMH+mwo75bokHEeRcizeeOYE=;
        b=avVSyXtX8Yh30zq75cpe7ywhBEtslrVEW6uNW1N//QyA8I+JBbP8n4VZX7gpk5F565
         qabBhEeXpLQIsOvnzUuj5c6fjzVCN4objUl4Ux0MTrgqbdkicNya7DoJlghnh3XACMFM
         BNiilE8/ZUlvwCjzJ6jkzLhuiqJyN4RKDNd8N+LkNer5pWN1nrmTJRKDI8Vl899/gE3l
         W7uws9p3XUrPj5KuI2GXrqieaKqyzBsVe0scFJOvJIHTJrPHHB3uor2NyOgMQ3h/Xi04
         SEQm4vbC6/yDmvB8ZGsgxLaYACNAnjTzqs1k7AvO+186x9YR9VPWdmuk1QP70akOqqik
         rxdg==
X-Forwarded-Encrypted: i=1; AL+hErHicP/AovP/a+3py3P1POqiv4LAoj4jQvdfgZuIooNc7fMOxhjtYwNsjZxSQ8IN0sbl4l24h5A=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDy1lCqazYK3KedlKiTdf4zqr6XBxC4XbnE2qOm68UYERTDYZo
	mF77Q09QdoWHK4z65du+qPOhY2SwlkHziCw3Z2USjpnQshBzT2JbA7g0XDj9vy5hNe7AOsK5RP+
	MjTMuNAxqhdqQ/4GFRy+lrNJrSgTn9Rg=
X-Gm-Gg: AZFdTZfXn/ZO3XBuEKCIWWHsNRy2HbU+o3tBfQitAy9uxNOS50tiEO+OomQQYDtGTV9
	O/XdigkRA80UOTrmSFtRRDGo5+oG7VY7ULXdzMzBT0165WNRq+Qbi+C6R1hmim98jfWTEHLooe/
	8CSP7jUKZzYrEU124xwsDNXL8SzDYY2bDIHnBKJDd1zGtnuwkFJTwDj3R+CJGor9M0M1QkkiWPT
	O7y0qG7mo5Wzy729iNwm/7LVgIEjTlkqALx9crJxA1+61GI1fTZ/v4W5NxK9InMPCc2aQbdzwkx
	YJ++q1JeSinepb13Mbb+J+ExQiPyfvsVF011DkrSW4BaIti4ND9++EAbyO9FLoF0SxbGZg8lsEc
	bsQUgdB5od6XGaAe0N2FYJhp0p94Bi0XzV9aBpQRb3SM9aAu0EzCX1xBQxDNulob01YQOoU0D9X
	7l35RdTIV0LkG2pL4=
X-Received: by 2002:a05:6402:364c:b0:6bc:ab23:9484 with SMTP id
 4fb4d7f45d1cf-6ce64494834mr1065865a12.23.1797714335874; Sat, 19 Dec 2026
 13:05:35 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-b4-ovl-disconnected-revalidate-v1-1-f9bf277d1a43@gmail.com>
 <CAOQ4uxj=9YRXBSHnRMre8F-RE7y4DzZBRHCNGtwwwo9JwN8Vjg@mail.gmail.com> <20261219042742.GB989762@ZenIV>
In-Reply-To: <20261219042742.GB989762@ZenIV>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 22:05:23 +0100
X-Gm-Features: Aa3M54pw8Ez0R9vWkx_d0hHBrjrZEfN6wXZgWuqT3kZYxxr8EfwUWrPG9YDHzwM
Message-ID: <CAOQ4uxg7jLZf2N5x3vmDXMnRZZ_V9Oe9F4GsnN5xyrvGW1ZFZw@mail.gmail.com>
Subject: Re: [PATCH] ovl: do not revalidate disconnected real dentries
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: imeoer@gmail.com, Miklos Szeredi <miklos@szeredi.hu>, linux-unionfs@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 5:27=E2=80=AFAM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
>
> On Fri, Dec 04, 2026 at 12:53:14PM +0100, Amir Goldstein wrote:
> > > +               if (parent =3D=3D d) {
> > > +                       if (!(flags & LOOKUP_RCU))
> > > +                               dput(parent);
> > > +                       return 1;
> > > +               }
> >
> > simpler, before dget_parent()
> >
> >         /* Like the VFS, do not revalidate a root or disconnected dentr=
y */
> >         if (IS_ROOT(d))
> >             return 1;
>
> Careful - the use of IS_ROOT() is safe here, but it's not immediately obv=
ious.
> It *can* go from true to false right under you; what it can't do is the
> opposite (i.e. if it had been false, it's bloody well going to remain fal=
se
> ever after).
>
> I'd suggest adding a comment re apparent racy use, to avoid getting reade=
rs
> confused and KCSAN folks overexcited...
>
> PS: proof is based upon the following -
>         * all stores to ->d_parent are done either in __d_move() or to a =
freshly
> allocated dentry with no pointers to it existing outside of our stack fra=
me.
>         * all callers of __d_move() are under rename_lock (exclusive); an=
cestry
> of all dentries involved is stabilized by that.
>         * stores in __d_move() are downstream of the checks that would fl=
at-out
> oops if they _ever_ ran a risk of setting ->d_parent to dentry itself.  T=
he
> proof that these oopsen really can't occur involves quite a bit more than=
 that -
> call graph of d_move() is not small; said that, for "if IS_ROOT(dentry) i=
s false,
> it will never become true" that's not needed - these BUG_ON() are enough.

Already merged.
I will queue this fix:

-               /* Like the VFS, do not revalidate a root or
disconnected dentry */
+               /*
+                * Do not revalidate a disconnected dentry.  This lockless =
check
+                * is safe because a false IS_ROOT() will never become true=
.
+                */
                if (IS_ROOT(d))
                        return 1;

Thanks,
Amir.
