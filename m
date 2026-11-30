Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059280;
	b=xO5XOWSllSECbh5qBJ8GVSETZy9cUHIIYNcgC+TNhpyS/UsxqQ7o8YBbHAHEiSJ1+Ih3
	 za50ALjplAaXI9LqNDH6dPGh/KxTQgSo/XuxhJUSjqgA2kVUPK8P6swMrh2bGFgkbMvy4
	 I/Yu+ScBKY3PTpHEsYEUWIFuqwx30FgHCKSnG9SwoH1NHDyFUv2F9ez0Nnezo0ixw9zAH
	 vqnuA6p59DOJVxwyTFT5lb2FZbjMHhHO6xz/6tzJuCwlGvNKNb5tLNTzNiPNV/zMJraFD
	 ysC+fDFU2p4wDamEVBCM0F23FozAHiCKayrPnqOAqy/Gnz1lBfsTPUxuX0QN5V8YK5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059280;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8h13TQbSTMwmpso3YxaI+211i96fKJdtNRS5IMg4k+k=;
	b=qYg/JbzokvtzIOZnG/LI7HkTMOIloGfpWlO9mOcWJDl5dcsezpc9PWovwjWhzi/Gb2Xq
	 v7U9k/z+iD7PsgC1+DHJ1bfg70iCJ9RINP5ZmmPeKOvkUOMQ3TdykHqVqGY7zgapHT3Mc
	 j+pluzoolE3/h0bNvtPSPyxzw3mEHUFPN3D8pMTu8ovPgjquqez/DkIh3FJbnyyq5uin5
	 JCo9ciuQfrCIETr3rNFOI0McxC7VaWg+6AGtCntJa5rrw8rsryHYJ7IafhkSyweXGiqWt
	 vKuODxB1zB8EM2iWwdIzAR2UbgG6cJ7r+26C5cUuUzDnfKOtJI6eTOUTAUzEPI4b4qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCYelAUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6317F606A327;
	Mon, 30 Nov 2026 17:21:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NCYelAUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D8F1F000C1;
	Mon, 30 Nov 2026 17:21:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796059280;
	bh=8h13TQbSTMwmpso3YxaI+211i96fKJdtNRS5IMg4k+k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NCYelAUxFWnvFJPMHieXarKorEXeoFhik3c8aruBmn4OVdXUsF6UW036P9EYsKgAT
	 UuL0GegeQTJyD/ZMtYXouHbu3NDaPcJ/gl1+fUyoPykTbGZm/F6XTQ/C4vtT2PR3oL
	 t8hwDBvAYRpzT7NeYDs/YdL7KYAixdnecgCuAVVQHcVhetAhr6igRbhJ3nTg8D6Tfq
	 bFT/uOdnsorrYz+QdtM+BbG7w6oDoda4wu4Uk+H9eOpHN3q9s3vPFA7rrLHBknjPoq
	 8yha0pkMW4xPRr1y7KaKotZ7quNXbQYsAmZNmYIkLJcdVsVjnrxR+cCq0pYmSbsKzh
	 tNgkHRuVAw52A==
Subject: Re: [PATCH wireless v3] wifi: mac80211: mesh: avoid duplicating RSN
 IE after vendor IEs
From: netdev-bot+sashiko@kernel.org
To: piyus@iiitd.ac.in
Cc: johannes@sipsolutions.net, linux-wireless@vger.kernel.org,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org, kapil@presceralabs.ai,
 stable@vger.kernel.org, kuba@kernel.org
Date: Mon, 30 Nov 2026 17:21:19 +0000
Message-ID: <179605927904.3146.1761227326662245564@kernel.org>
In-Reply-To: <20261129171732.1877563-1-piyus@iiitd.ac.in>
References: <20261129171732.1877563-1-piyus@iiitd.ac.in>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The fix is incomplete.
- [Low] The Signed-off-by chain does not show what role Kapil Vaswani
  played.

Pre-existing issues:
- [Medium] The uAPI policy and the internal field width disagree.

--

wifi: mac80211: mesh: avoid duplicating RSN IE after vendor IEs

This patch limits the RSN element search in mesh_add_rsn_ie() to the part
of the mesh IE blob before the first vendor IE. The goal is that
mesh_add_vendor_ies() and mesh_add_rsn_ie() no longer both emit the same
RSN IE. The split offset is also clamped to ifmsh->ie_len, because a
truncated u8 ie_len can end in the middle of an element.

Link: https://lore.kernel.org/all/20261125043805.883952-1-piyus@iiitd.ac.in/

> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>

[Severity: Low]
This isn't a bug, but the From: author is Piyus Kedia, the first
Signed-off-by is Kapil Vaswani's, and there is no Co-developed-by: tag.

Documentation/process/submitting-patches.rst says co-authors get a
Co-developed-by: tag, followed right away by their Signed-off-by:. It also
says the SOB order should follow the patch's history.

Is a Co-developed-by: tag missing here, or should the SOB order change?

> diff --git a/net/mac80211/mesh.c b/net/mac80211/mesh.c
> index 8f88141253758..3e1a3273801be 100644
> --- a/net/mac80211/mesh.c
> +++ b/net/mac80211/mesh.c
> @@ -377,14 +377,27 @@ int mesh_add_vendor_ies(struct ieee80211_sub_if_data *sdata,
>  int mesh_add_rsn_ie(struct ieee80211_sub_if_data *sdata, struct sk_buff *skb)
>  {
>  	struct ieee80211_if_mesh *ifmsh = &sdata->u.mesh;
> +	size_t prefix;
>  	u8 len = 0;
>  	const u8 *data;
>  
>  	if (!ifmsh->ie || !ifmsh->ie_len)
>  		return 0;
>  
> +	/*
> +	 * Only search before the first vendor IE: mesh_add_vendor_ies()
> +	 * copies everything from that point onward verbatim, so an RSN IE
> +	 * after a vendor IE would otherwise be emitted twice and overrun
> +	 * the beacon allocation.
> +	 *
> +	 * Clamp to ifmsh->ie_len because ieee80211_ie_split_vendor() can
> +	 * overshoot if a truncated ifmsh->ie_len ends mid-element.
> +	 */

[Severity: Medium]
This is a pre-existing issue, but the truncation this comment mentions
seems to come from a mismatch between the uAPI policy and the field width.

mesh_setup_params_policy in net/wireless/nl80211.c accepts up to
IEEE80211_MAX_DATA_LEN (2304) bytes:

	[NL80211_MESH_SETUP_IE] =
		NLA_POLICY_VALIDATE_FN(NLA_BINARY, validate_ie_attr,
				       IEEE80211_MAX_DATA_LEN),

copy_mesh_setup() in net/mac80211/cfg.c kmemdup()s the whole buffer. It
then stores the size_t length in the u8 ifmsh->ie_len without a range
check:

	ifmsh->ie_len = setup->ie_len;
	ifmsh->ie = new_ie;

So any IE blob of 256 bytes or more is cut down modulo 256 without any
error, and the cut can land inside an element.

Would beacons and peering frames then carry a partial or malformed
element? When the length is an exact multiple of 256, would they carry no
IEs at all?

> +	prefix = ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0);
> +	prefix = min_t(size_t, prefix, ifmsh->ie_len);
> +
>  	/* find RSN IE */
> -	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, ifmsh->ie_len);
> +	data = cfg80211_find_ie(WLAN_EID_RSN, ifmsh->ie, prefix);

[Severity: High]
Is the clamp enough to keep the two helpers' ranges disjoint? The clamp
exists only here. mesh_add_vendor_ies() still stores the same split result
in a u8:

net/mac80211/mesh.c:mesh_add_vendor_ies() {
	u8 offset, len;
	...
	/* fast-forward to vendor IEs */
	offset = ieee80211_ie_split_vendor(ifmsh->ie, ifmsh->ie_len, 0);

	if (offset < ifmsh->ie_len) {
		len = ifmsh->ie_len - offset;
		data = ifmsh->ie + offset;
	...
}

Suppose ieee80211_ie_split_vendor() overshoots to 256 or more. Here,
prefix becomes ifmsh->ie_len. In mesh_add_vendor_ies(), offset wraps
modulo 256 instead, so it can pass the offset < ifmsh->ie_len check.

As an example, take a well-formed 511-byte NL80211_MESH_SETUP_IE with
three elements:

- an RSN element with 252 bytes of data at offset 0
- an element with 0 bytes of data at offset 254
- an element with 253 bytes of data at offset 256

The call chain then goes like this:

copy_mesh_setup()
    ifmsh->ie_len = 511 & 0xff = 255 (full 511-byte buffer kept)

ieee80211_ie_split_vendor(ie, 255, 0)
    walks 0 -> 254 -> 256, returns 256

mesh_add_rsn_ie()
    prefix = min(256, 255) = 255
    finds the 254-byte RSN at offset 0 and emits it

mesh_add_vendor_ies()
    offset = (u8)256 = 0
    0 < 255, so all 255 bytes are copied again, RSN included

That is 509 bytes of IEs. ieee80211_mesh_build_beacon() reserves only one
ifmsh->ie_len in tail_len to cover both helpers.

The skb_tailroom() checks look at the scratch skb, not at the beacon_data
allocation. If unused optional IEs (HT/VHT/HE/EHT) leave slack there,
those checks pass, and the final copy writes past beacon_data:

ieee80211_mesh_build_beacon()
	bcn->tail_len = skb->len;
	memcpy(bcn->tail, skb->data, bcn->tail_len);

Can this still overflow beacon_data the same way as the KASAN report in
the commit message? mesh_plink_frame_tx() uses the same two helpers. Would
it also still emit a duplicate RSN IE in peering frames?

The commit message and the new comment both say the two helpers cover
disjoint ranges:

  Restrict mesh_add_rsn_ie() to the prefix before the first vendor IE so
  the two helpers cover disjoint ranges

That doesn't seem to hold for this input. Any of these might close the
gap:

- compute the offset in mesh_add_vendor_ies() the same way (size_t with
  the same clamp, or a shared helper)
- reject setup->ie_len above 255 in copy_mesh_setup()
- widen ifmsh->ie_len

Would one of them make sense?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261129171732.1877563-1-piyus%40iiitd.ac.in
