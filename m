Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797421846;
	b=R6KKHTIEIlnPp5BTs5w9RkcfCIcABa+1obb1Mj5e2E8EG+hqp3P0J89KkNRxBuc1VYYc
	 F+N0t57lL5NY8eUTuM38FcuFr+8nGklzCVc/bdqY06ni6un8Grx1ipa9D5Sk7WQXAL9Lc
	 p50bcPB8FQh2M8dUGZb4qeZVrg/THQlyOwK6mq7pJUTtb0oZr2jcVwv4dQFzouli2JNG6
	 2vXwm5r+sdToxAPAdBeCVKTV7h7/yP8POhCc2HKhlMF8vObu74H2cSzZ05eoersCjJivo
	 vsrlDtPacjGc4R86x+O/Da8Va+uSjRA/MNIcqv4wZavIyJ2+8jn6Bo9gRxpTc6lnhaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
	b=BDqK+XGeoRRvJ4XmBjNTldavN0gQ9ClM7tolMV9dcwxXZQuko0RmLblIY076kZzC6wSq
	 mmQK9mZ8ZD2jbP10hUIvpilIPkKO8SN1tOtE22PNpCIyFbZ9n7sINFNpagO8COX0AeBS8
	 Ba2pWHXVbeKz4QMi6mLQk4W2dmAjflPP9I8Sfh7tdB1BeAFB36pPgDdlwT0y9qx+BVwxJ
	 Qt/P8GpAo84YO/bpW/VaJPG6R7AFAaDaaTevDNVF0mpYQ2Naa/wGyBzSvNYdmyNaZeCMy
	 tj+gqIRbW7TkacyH9TVolJHz5C8Z8H+KQCWNdtZlOjeSf5wQNMujYf5qU7EqgvcmJgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=WSi0u+CU;
	arc=fail smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65096606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:50:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65096606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=WSi0u+CU
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so933050b3a.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:50:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797421842; cv=none;
        d=google.com; s=arc-20260327;
        b=pbBMCwPOng/LWS0Z73wBwjtBfhI9cUoTKy5LUZzXOLHq9XFfPHpuQgIfv5eWC9Wyum
         AQZI2uFlTO/hw6296heTcBL5lb3rIR2NXPm5tR28OhHGi1lZIlBgVn5J35w5qcIgG/Dh
         gkhcCmycBOYeccptgo98fTdqLWnhEkQwUtxLjRzXwiCQpHTAoBXEXSYfhJvF4QswyaIM
         SuzFFdzOZ+eHarNWtmw8fjOWmtPjCGtHBU/490+I5T3iYMW0Gt2dPi4vUSjMwBugYF6k
         sdEPOF8uQj8My+A83+/UM2Mjg5bKF8GympeDnhmz+teVuwWwOuBS8zQqXkye4By9IIFw
         j7xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
        fh=VyxPi1PsSZhfaBPYAO19wf4bty6Ljy0Mlk8BZpLGth0=;
        b=m7zyGA64MLKaFe2oxkqCumjSXacI7miN2FnwvPtizeXSSH+JBlVYNbPJznZpaytrLp
         dVND01W0BA5nJJcHectuhZau8/gcZ/AvO/5NgXtRFl92Bm9sZCKc/tr9rkfEjZ/ApRMc
         w0wHQttqQHcjl0eE5lKqlqgpgLfE1L5j5U/Iy2IOu1Q422Bx1kpGpzTuhy7kMNc+Lxkv
         uUjCaoT8dMeLfC8/PboXrDg7KQe0C/v0cxlvVex/BeGyD8AduuHj51VlPlN5Tyhka21v
         1wa+NRHa2LMzNf2AoxXNxkH0/mop9rkjCwHFPSkqJ/1Qos2wi0zl3cpur71oWd/CZ8Wt
         C0kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797421842; x=1798026642; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
        b=WSi0u+CUuv1aoAP4rpof1jSjoRyPzrQbe1JQzYQq1eoocO+zOD/IIRVEAl+jWHsYTp
         CO/4FhH8wQ1PbYvZMe9pbML/hoJcrXKOEAgudIBUSB5L5zdhFkmpTQGXfk3tqNhq8zA3
         RYAplpUCazG3T3/5K1yptRxHUKU9cR4kyi95Y=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421842; x=1798026642;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+qok24TJgN52heYoXURDacFPwWl8arnt1xCc433stjo=;
        b=fvfDZQgGABQWEgCFXSARya+jiqKfT+qh+oTKBs3GjKJI3qCODuJoaCoNtO1ZAq7X81
         i2/S7gNeeGl3tc82Yd2LVgA7PDCbuGWt4TkuPoIkWSLuFhkbYeVXJDbt6NSacfM+5YQN
         pA8wvuRwI1TZhXCWzm+aGwFCYI3d8yHYPUasuaUNl7X2khsNRgP37U+j3/l2/yBz60Id
         7S7TyAmVTjG4DGAQJ35n0SqFlIx6WDKCZuDM4L70YOrx04ozchbLSNqVXuRrZk2TBkso
         DO+7MZt+y52PK6Xa4ihJjyL8HUtqzJGOWR0BZaG4Iggw9f0BqRrMIxrT6b9ECKJK0d2P
         AeaQ==
X-Forwarded-Encrypted: i=1; AL+hErHQ8jr/8OOHA9Hgs8JGEGMNCpE2dKGwoxnDQApv+Csof8jVh2ey39Tay38Xd95qzHSSZbF0ByM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGg5Ms1xVJy4eqt8VRfiNgRV8L+riswgWNJwuxDWsqJVFG0IOJz
	kjMUumENsqKiS/Q18glyeVuwa5cBqxg6vVQ8AsB5KGFTZb2SK/OjRblg7mm5F+VTyK4bEWNLD0y
	rcZy+gFEMq+t42KeIdPWlyvyX13lRCYcteGEX4uQi
X-Gm-Gg: AZFdTZda3br6pf8p8FmLq/XkqtOsgu+wInesNlN9pFnHdE8i3WzB5cRKlHABOxQ92RR
	b1g4t7Bp5Zd/pTtgzyWfyZYOP9b4sOregZk1f0HuohLdYAFKVPn+BD/od88pC1cD9PJGG/yXYKY
	XAJd97efsAiyyIsC9bqTznd8xp3XfpMXjVEI+YUdgC2A2H0Kk4X5yT6L6kpEOiBuhgmyCFA637M
	b3m5eI5L7yuYCpEVtxNlg8vMTbUGys1fjdicsTE6hUeIr5x6vKFD+gF66cnfrxkQ2eBQcJUCRJj
	Mc5l94yasSQBLQ+RpPfePivXFncQUd49ARPB8O+TJUSsUmBu6Tz7qL0IXRmdd14yM/yUCVgre2W
	pNc+hSyIz+kH931Xwf/7YpXl9vWQ2VWppvN/hnITGw4huW5QRh9LeJ3wNOZnjPIrptp7kcMyNI2
	SbRgter+8Ai7bMIQdBi1BLbFc6HLv0mN5EqBYuG8w2+/uActn5BvNt7ntIvaVTVKvdg3XZThkOf
	Xb+IoUMKOV4YuNaiYGVcrAr4ygccqRQURkznG2x9e7/Gvsh6Q==
X-Received: by 2002:a05:6a00:23c5:b0:874:705d:f659 with SMTP id
 d2e1a72fcca58-8f08d3de904mr2115052b3a.39.1797421841571; Wed, 16 Dec 2026
 03:50:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CORE-YCVG.v3.r0.20261207115554-1@mojatatu.com>
 <axlJ8smRlaihn7Wt@chamomile> <CAM0EoMnWynN8pjgOnmOrhJ--D=KepfwcEWT0ct2ZQ=2Tiby-NA@mail.gmail.com>
 <axmTb_-0LB2rWk7M@chamomile>
In-Reply-To: <axmTb_-0LB2rWk7M@chamomile>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Wed, 16 Dec 2026 06:50:29 -0500
X-Gm-Features: Aa3M54oSTyU12M6TXp0pGFgmAuxg8wwyhQc0AtqQxfKutkgiTAoK4zkYi3SZCT8
Message-ID: <CAM0EoM=T+7uRV6Mz466VbbXFvwZxJcdueEVrSDjHYi77GPz7WA@mail.gmail.com>
Subject: Re: [PATCH net] net/sched: cls_api: unwind a failed indirect bind
To: Pablo Neira Ayuso <pablo@netfilter.org>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Eli Cohen <elic@nvidia.com>, 
	Jiri Pirko <jiri@resnulli.us>, Victor Nogueira <victor@mojatatu.com>, 
	Qihang <q.h.hack.winter@gmail.com>, sashiko-bot@kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 12:44=E2=80=AFPM Pablo Neira Ayuso <pablo@netfilter.=
org> wrote:
>
> Hi Jamal,
>
> On Wed, Dec 09, 2026 at 09:33:45AM -0500, Jamal Hadi Salim wrote:
> > Hi Pablo,
> >
> > On Wed, Dec 9, 2026 at 7:30=E2=80=AFAM Pablo Neira Ayuso <pablo@netfilt=
er.org> wrote:
> > >
> > > Hi Jamal,
> > >
> > > On Wed, Dec 09, 2026 at 02:33:36AM -0500, Jamal Hadi Salim wrote:
> > > > This is a followup of commit 1fac52da5942c ("net: flow_offload:
> > > > consolidate indirect flow_block infrastructure") as reported by Sas=
hiko.
> > > >
> > > > The issue:
> > > > When an indirect bind fails, tcf_block_bind()'s err_unroll frees th=
e
> > > > callbacks that the indirect provider created. flow_indr_block_cb_al=
loc()
> > > > had linked each callback on flow_block_indr_list, but err_unroll le=
aves
> > > > that link in place, so the next flow_indr_dev_unregister() walks th=
e list
> > > > and reads freed memory; the cleanup it then runs touches the same f=
reed
> > > > node.
> > >
> > > It looks like a notifier to drivers is missing, so they can clean up
> > > what they have internally allocated and registered on this error path=
.
> > >
> > > Would it be possible to follow that path instead?
> > >
> >
> > The driver is already asked to clean up on that path: the failed bind
> > frees each callback, dropping its per-bind state. The only thing left
> > over is the core's own entry on the indirect list i.e following the
> > unbind notifier wouldn't reach those callbacks. On a failed bind they
> > never made it into the block's callback list, so the providers would
> > just report they can't find them, and the unbind would then ask for
> > filters that were never added. That's why I kept the unlink in the
> > core for this fix. I can implement the provider-notified side as a
> > separate net-next cleanup.
>
> Please, let me take a look and see if I can provide anything else,
> give me a few days, otherwise we can proceed with your patch.
>

Pablo, Sashiko pointed out some issues. Can I post a v4 while you
continue to think about it?

cheers,
jamal
> Thanks jamal
