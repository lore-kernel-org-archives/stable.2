Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797475426;
	b=Dn+7il8Cfw6XbmDHmrWfukUIjS4jOG3BxfcKOpdU399b9fUmsQUe8101qRZXN8cG+QeC
	 Zq1ghoxUH+Id0nGOip7CDcaVHrmWvVQLNcTOB74Y1SkR23Pb+Ie4to2IyM/gZB0QMYIe1
	 zn71U6yJCKYX8vlFAJfT8Rea3SvHO4brppS/co+LTx1S5d8T5s6kqgoxoaQyDt8os/Jbp
	 G9bMDSKleUCSWu26EbWQInO4/+tsOIReBpJYd9cEeh2dIzgGRvJMZt5axeKGeyhAIbnir
	 V2r24k5ZHCPzrBtOsnJz1ToAUYZr67cCCOWHcuZ/vrn+vrmsxkQdVmHhMw8YzOJ7P/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475426;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
	b=fPhyoJ3kzcAoZaOgIHMc/mANSTfoYDtN7aEDcJ3FJfdO3hcJ+ePLII+Kkiqy04si3XGD
	 mXxIV2wfaI9wHyRaKSfZZQA3oW18CRmoMxy+aTY+A2O3V470e7X1ARrpoGn8ANdKMlKzp
	 UB/1BcRktjz65Zdo4LkeqDpNHvzQJEI5beu8OmeF9r5/cFqTPjUnMHyJ/tgAJ75f5t0YZ
	 wf4LgObvndjQTdA2xjgBjd8lBDZk/6ImRYFqnB9IMC6yP9nD2KE3pfsIp2hq/FHMksPRp
	 7KTQ5G82A01UKI/izJlC/gn4qNkNJmz167WZxsGx522drn/4F0qx2JyX0wIjTImgZDQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiKOxx92;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A785606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 02:43:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A785606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NiKOxx92
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-498f5fa5103so96796f8f.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:43:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797475424; cv=none;
        d=google.com; s=arc-20260327;
        b=IFGE+7IABM6tGoX+m/9CYckwTLbs9MVK97Tj1Qrja7N36Xn7SDEI3fRQyZfoW5nQMW
         lDgf2xsTydtGh2sy3aVEL2OgMemq5dGRukl1/gx55iI4Hlx+qsaxu8joBQpahrGMC7f0
         orwjh5/UVf6fc+kWUYUCfmee8tM2rfJH32skpBwXKEuIGUo24upvbNg2imbAEjz5AR9L
         E7HsG4TOfDVo0FvYgTj6RbJdXlpV64BJHSL+l2VdY9sSqKGmDuwprcBeIwt7rWHVXe6y
         XP5tE44kIdcnJvv0bWB15NYcJlEwLY2mB41fksjviU3PrOS5UjIsJCem4chHAIkExgZZ
         Kfsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        fh=TpsRsIRXpsXgb7ua01lOCjPW/e0hJOBk/IKUPs9HH3E=;
        b=kx9kWxaNqXwYPELhR2bJMyiPnEKKi8bbPh/i09Ha+4s3tJF90B8Xu+9RwibODFwbH2
         KG7TXjwZy4Mges3KCufUJjAYY7S9o0aHbgjMvejA408yiUncGEgeIaWivqugHWQtuAHm
         r9NUqzwVw+C4PXneAwQBBCKXzD6iuigvBcyNYD4DTytGdFVfkOAqI1QfRfzlFX2R8Onz
         h9CV3DODb4dgE6eVZq7USwviq1ozYIXXfPJoQw2cok0rNAHR3gq115L0Tiv7l/08x1Hc
         cd6UEZuGirizQNxmfeFxKqdv++C7eylsi0hfSAm+x+H6NzGnEBwf5eRJ5sCvBx6kZ45/
         195g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797475424; x=1798080224; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=NiKOxx92eYiPDS18IYkRD9+GQ7KN/UTg7IK/dXg1ZeM5wxHsy5H8wN6djD0C5C59VA
         K1AmiX1c9Z1iywBLkfs0TwMuUHkfqKX39o7DckkHRjX5KZLzbclmNMgHzxmV8/62S8ll
         nZr2aaqcZv835i6L/iUz/Tj/Uxgm3j9hseAaICatJlE0wPGrCiOBw2PasuRRQE7wlu66
         lz0gN8oGHAxZn6qG8WL1TK3p2HPFGr8VT85dTZXUMV+lSWDKrjOmdJpL4EC3mNJN9FUe
         Ve2X/wZ8sANgH8c6ExOJf0D/2WnRODCUTAmlSxJClIz0FzOPkuSo6WTeNarWvjT2/lDL
         sBEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797475424; x=1798080224;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DrZye8i1AQFv6QyXiuqpL1FXcGfF06+3J4UenRqWhak=;
        b=fDEpGfMcPECivDaNSEbR2EsDoES8E3QWcw5FBc/63dInJ0zARunI30hkcVAUavNQVl
         bSARJEGeiX3qxzXLMN1+R9sAbWZ7bPGjT6FyNpGsAd9dVnuBUv1C6I44iu6ulyvtylGM
         taw0bOVFgPMbZ0tKwpm4f6Yq1DBxveXPl76X+H+ZbjMZ/XkaagFps/3sBXal0oJaRCi7
         OITMgIT367+CSWeKwhLLl5FropAyGZd9wmgnJqvGdB3vKJGpFrxH7K/hjc2MJ0b30mjT
         4dVfsuH4cQxQchQ1B+8LfwtSEGzm6Hw8M3hRHagM43jirBHaXS1rDFAZ2yMZwj/m4KMA
         ertQ==
X-Forwarded-Encrypted: i=1; AL+hErGizaRjz6j3A6M5uo4wtmuhmaqZ9ZGxXzMrkQak1sOVk1soq8ULim7F9vETqtK9qPlZMzW3r3s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGnrfPUNd/qckJybDzd+6q+FuvHfTSOgfWKBVp1IeXRzsVC+oOO
	M4dFvYXwh/ydcUQ6aUNA+tocgumGlSQ9YrQVlVee3Si+b/7aCaBi/252z5wlaPi0YS8/TKE5PWm
	IshFI8yI4ou3eG5B6EV+KFLeVduUSr10JEmnS62g=
X-Gm-Gg: AZFdTZcAe4EF9jJFt4dFPFK7IBFutyc8rkciSjXyHfK3G4+GVXCR7wtwnuan0+s8hXj
	xIBaa9c4gzsfR93h7IfNoptkcqqv7SRZT7T1bbKHbdVSS20Xf1sCcXdBTUj8/PGaZiqkEf2wI7H
	S8pWPMnrUSVhCxIeyIKENYPH+GxSpmIUDjfQkhqCQUPB+yoo5g/7FaVQtaTIQ3GljNToa+JOghG
	0ftsvlLuWKGxKoTXlL1pOzdUn2maVpuwU2rSsecWmfoHNdVibrO/YaLJ+wSqXvldlS+lLwFvNdg
	FNZxCH0mArbT+FTreN1w/MsSq9AiyE909do4nNPO6iSICnkEyf5gO83FN2D2KAjaLSfZgmk21Bu
	KLRz5P12coBt7Kj2JQdcC3/T/TlL+yXIcli5abHReCDd5eTZK68ujSbyZoKLY912t+ulY2iLKbK
	XGJrgT9WDEfaPRosOvb8aWHk8KY7DZFOll5p6yHAn/hexxW0qDjf9ogTcCgD0b0gPoE0ARXkhZK
	RA=
X-Received: by 2002:a05:6000:4284:b0:4a7:8406:1e91 with SMTP id
 ffacd0b85a97d-4ec1cfe6046mr759086f8f.30.1797475424379; Wed, 16 Dec 2026
 18:43:44 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216154455.2928575-1-shakeel.butt@linux.dev>
In-Reply-To: <20261216154455.2928575-1-shakeel.butt@linux.dev>
From: Nhat Pham <nphamcs@gmail.com>
Date: Thu, 17 Dec 2026 09:43:32 +0700
X-Gm-Features: Aa3M54p0qnfXwNOrOeWpXY-f5XHfNhq9DIi47jsnL6AnthBMJC1q6Zzoj2_vFLc
Message-ID: <CAKEwX=M9N5kUBDkA+Egm-GovSvXUJr=Zv+q53N836p9K_OrDEQ@mail.gmail.com>
Subject: Re: [PATCH] mm: don't disable IRQs for swap cache removal in __remove_mapping()
To: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Muchun Song <muchun.song@linux.dev>, 
	Vlastimil Babka <vbabka@kernel.org>, Kairui Song <kasong@tencent.com>, cgroups@vger.kernel.org, 
	linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Meta kernel team <kernel-team@meta.com>, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, 
	Yosry Ahmed <yosry@kernel.org>, Masaharu Noguchi <nogunix@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:45=E2=80=AFPM Shakeel Butt <shakeel.butt@linux.d=
ev> wrote:
>
> syzbot reported a lockdep warning in __zswap_pool_empty(). With IRQs
> disabled, __remove_mapping() can free swap entries through
> __swap_cache_do_del_folio() -> __swap_cluster_free_entries() ->
> zswap_invalidate(). When that drops the last reference to an old zswap
> pool, __zswap_pool_empty() calls xa_erase_bh(), and spin_unlock_bh()
> warns because IRQs are disabled.
>
> __remove_mapping() takes the swap cluster lock with IRQs disabled when
> it removes a swap cache folio. The lock itself doesn't need this, as it
> is never taken from IRQ context. The only reason is __memcg1_swapout(),
> which requires its caller to disable IRQs.
>
> Only one part of __memcg1_swapout() needs IRQs disabled: the update of
> the cgroup v1 per-CPU event counters in memcg1_charge_statistics() and
> memcg1_check_events(). They use non-atomic __this_cpu_*() operations,
> and the uncharge path can update the same counters from IRQ context.
> The rest of the function is safe with IRQs enabled.
>
> So disable IRQs around these updates inside __memcg1_swapout(), as
> memcg1_commit_charge() and memcg1_uncharge_batch() already do. This
> replaces preempt_disable_nested(), which was needed only on PREEMPT_RT
> where spin_lock_irq() does not disable IRQs, and
> VM_WARN_ON_IRQS_ENABLED(), which checked the caller.
>
> Then take the swap cluster lock in __remove_mapping() without disabling
> IRQs, and drop the IRQ requirement from the comments of
> __memcg1_swapout() and __swap_cache_del_folio(). Nothing else under the
> lock needs IRQs disabled. workingset_eviction() only does atomic
> updates, the swap cache stats use the IRQ-safe helpers, and
> swap_cache_del_folio() already calls __swap_cache_del_folio() with IRQs
> enabled. Reclaim now removes a swap cache folio with IRQs enabled,
> apart from the cgroup v1 event counter update.
>
> VM_WARN_ON_IRQS_ENABLED() has no users left. Remove it, together with
> CONFIG_DEBUG_VM_IRQSOFF, which only existed to enable it.
>
> Fixes: 2732acda82c9 ("mm, swap: use swap cache as the swap in synchronize=
 layer")
> Reported-by: syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3D8c0d16449ca24f4c9d82
> Suggested-by: Yosry Ahmed <yosry@kernel.org>
> Tested-by: Masaharu Noguchi <nogunix@gmail.com>
> Cc: stable@vger.kernel.org

Reviewed-by: Nhat Pham <nphamcs@gmail.com>
