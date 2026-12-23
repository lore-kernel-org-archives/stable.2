Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019507;
	b=CEYWrVhas/Vdz9w1k0q8yg2ODwTTOJo+AVeUtb7rYGbOWxy7MzeQP58JB5xKfv4ZlsDi
	 vTJH7+XcKNxbBfvxfqEK+3cyU34YI2JoVcn/U/QewB38R+jCX5i8dKEP4Sobx6YI4PVfD
	 m17rJ3EeholFziEO3r4CrDTHvdPHRrh5IiC9P077KP+6geDvqx8YhHQYq46SnyRKAcReO
	 D/ygQVDEjck4IE2mkmYSMMYDvlzhbIcEDzKz7djUdfQ9Kx5shv3Jl98I/1OgTAx4E+yyI
	 cfbXWpgRAcbritaXgZjIAM1f3sx5LD1pAn1Y2TXipIfapzuhugVOQ7WoaXw42w0elYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019507;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=FR28JheqoBW+cSdAvq+VpGOM9j9f+MnTOWXZIHU+9no=;
	b=yR12YJcAXQ65UryfWkFcvgEeVKmw6/Jv8qvGq6tbFDnqz5EBit8WRapKT1VkQFkZf+UW
	 JqcDuTrsCHceJPWxOQr1gXZjCv9qMR+F3TCeAPKq3tyF3SGbhxMEOXaF+8T+txpETr1TP
	 bpgbpuups8F8Vz9cE6VVmQCrE1KJMbpxzeqTAKpL20QvfGSZ/QfAZeV3/1rYWV1s72YAs
	 aqu3rBkM+ZQzh7Avc2Ch0w9eUd0LpxHkVKVxiABtJr9LgHtEU/nviNLKUeZHOlHOysqAf
	 immr4xLoM2iDxgw4cUO2+V/Oi2Aekha0m/p8t7T7YUMWdChKZpBVlAi1jSRhE7J4jZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=l4sErU6Q;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91181606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 09:51:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91181606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=l4sErU6Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=FR28JheqoBW+cSdAvq+VpGOM9j9f+MnTOWXZIHU+9no=; t=1798019506; x=2113379506; 
	b=l4sErU6Q6D+sKc6gizMhATU8DHg0qWLF2UHyJk95mI25DHloOep4f/5LEiUGTRkXyXp7KaIFDyr
	CeXOcNaITILmjsfYHedZfKxjA3a5Xd8e2kRDGb0Vfz7VxjZlmhaxLBdhRPWIjSL0ppPIhgBmPD3xI
	Wj/gUXy4oP0lO5y2pZKput7EJvWegI5ODwHsjNFc6P+f4D7TEgoDhmwyhwknqir9feb2d8dqdZ0Bu
	yKj7yND52FEFLmokp1eA7lowzuad4ODFCUc/VPnfAqWXBMo7WK9Cc4FYHR2wSeflvlm3W+W8KdALn
	JxtucXirKICZNHCMgV+JCaserPfj0IwLwU4w==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgJ0Z-00000009Qpr-3cYC;
	Wed, 23 Dec 2026 10:51:43 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgJ0Y-00000004hwe-3qgc;
	Wed, 23 Dec 2026 10:51:43 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgJ0Y-000000065Vt-3H0O;
	Wed, 23 Dec 2026 10:51:42 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 08:51:42 -0100
From: Melissa Wen <mwen@igalia.com>
To: Rodrigo Siqueira <siqueira@igalia.com>
Cc: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>, Alex Hung <alex.hung@amd.com>,
 amd-gfx@lists.freedesktop.org, kernel-dev@igalia.com, Daniel Wheeler
 <daniel.wheeler@amd.com>, stable@vger.kernel.org
Subject: Re: [PATCH] drm/amd/display: Only apply a new CRTC regamma in a
 stream update
In-Reply-To: <20261222223422.1295414-1-siqueira@igalia.com>
References: <20261222223422.1295414-1-siqueira@igalia.com>
Message-ID: <80a1161fd9671f845a61968c13fc94d7@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Report: NO, Score=-4.9, Tests=ALL_TRUSTED=-3,BAYES_00=-1.9,KAM_DMARC_STATUS=0.007
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -3.0
X-Rspamd-Action: no action
X-Rspamd-Bar: ---

On 22-12-2026 21:32, Rodrigo Siqueira wrote:
> With Gamescope on DCN321/DCN401 driving a 4K DP display at 120Hz or
> 240Hz, a white flash appears for a few frames when the cursor is hidden.
> While the cursor is visible, Gamescope composes on the GPU and outputs
> content already encoded in PQ. When the cursor is hidden, it switches to
> direct scanout, so the display must now apply the PQ regamma itself.
> This transition changes the CRTC regamma without a modeset.
> 
> Without a modeset, the old and new CRTC states share the same
> dc_stream_state. However, amdgpu_dm_atomic_setup_commit() writes the new
> output TF directly into that shared stream before commit_tail runs, so
> the stream carries the new regamma while the old planes are still in
> use.
> 
> To address the issue where the stream is shared with the old state,
> build the output TF in a buffer owned by the new dm_crtc_state and pass
> it to DC through a new dc_stream_update field, out_tf_update, so DC
> applies it with the new CRTC state. This modification avoids the double
> PQ regamma and addresses the white flash issue.
> 

Good catch, with this fix we can restore the use of SubVP.

Thanks!

Reviewed-by: Melissa Wen <mwen@igalia.com>

> Cc: stable@vger.kernel.org
> Closes: https://gitlab.freedesktop.org/drm/amd/-/work_items/4877
> Signed-off-by: Rodrigo Siqueira <siqueira@igalia.com>
> ---
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c  | 18 ++++++++++++++++++
>  .../gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h  |  8 ++++++++
>  .../amd/display/amdgpu_dm/amdgpu_dm_color.c    |  2 ++
>  .../drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c |  2 ++
>  4 files changed, 30 insertions(+)
> 
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> index 83eb5a7a15c6..9055e6317213 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
> @@ -4379,6 +4379,7 @@ static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
>  			bundle->stream_update.output_csc_transform =
>  				&acrtc_state->stream->csc_color_matrix;
>  			bundle->stream_update.out_transfer_func =
> +				acrtc_state->out_tf_update ? acrtc_state->out_tf_update :
>  				&acrtc_state->stream->out_transfer_func;
>  			bundle->stream_update.lut3d_func =
>  				(struct dc_3dlut *) acrtc_state->stream->lut3d_func;
> @@ -5371,6 +5372,23 @@ STATIC_IFN_KUNIT int amdgpu_dm_atomic_setup_commit(struct drm_atomic_commit *sta
>  		    (dm_new_crtc_state->base.color_mgmt_changed ||
>  		     dm_old_crtc_state->regamma_tf != dm_new_crtc_state->regamma_tf ||
>  		     drm_atomic_crtc_needs_modeset(new_crtc_state))) {
> +			/*
> +			 * The old and new CRTC streams share the same DC
> +			 * stream; therefore, we should preserve the TF in this
> +			 * scenario; otherwise, we risk having the wrong TF for
> +			 * a couple of frames.
> +			 */
> +			if (dm_new_crtc_state->stream == dm_old_crtc_state->stream) {
> +				struct dc_transfer_func *out_tf;
> +
> +				out_tf = kvzalloc_obj(*out_tf);
> +				if (!out_tf)
> +					return -ENOMEM;
> +
> +				*out_tf = dm_new_crtc_state->stream->out_transfer_func;
> +				dm_new_crtc_state->out_tf_update = out_tf;
> +			}
> +
>  			ret = amdgpu_dm_update_crtc_color_mgmt(dm_new_crtc_state);
>  			if (ret) {
>  				drm_dbg_atomic(state->dev, "Failed to update color state\n");
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> index b17bc1bfc45a..fede4eae54b0 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.h
> @@ -1146,6 +1146,14 @@ struct dm_crtc_state {
>  	 */
>  	enum amdgpu_transfer_function regamma_tf;
>  
> +	/**
> +	 * @out_tf_update:
> +	 *
> +	 * Keep track of the TF that is used in the commit setup when the new
> +	 * and old states share the same DC stream.
> +	 */
> +	struct dc_transfer_func *out_tf_update;
> +
>  	enum amdgpu_dm_cursor_mode cursor_mode;
>  };
>  
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
> index e09a8a686ec9..d5f35ddad325 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_color.c
> @@ -1308,6 +1308,8 @@ int amdgpu_dm_check_crtc_color_mgmt(struct dm_crtc_state *crtc,
>  		out_tf = kvzalloc_obj(*out_tf);
>  		if (!out_tf)
>  			return -ENOMEM;
> +	} else if (crtc->out_tf_update) {
> +		out_tf = crtc->out_tf_update;
>  	} else {
>  		out_tf = &stream->out_transfer_func;
>  	}
> diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
> index 8d25b034111f..5835463466f6 100644
> --- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
> +++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_crtc.c
> @@ -502,6 +502,7 @@ STATIC_IFN_KUNIT void amdgpu_dm_crtc_destroy_state(struct drm_crtc *crtc,
>  	if (cur->stream)
>  		dc_stream_release(cur->stream);
>  
> +	kvfree(cur->out_tf_update);
>  
>  	__drm_atomic_helper_crtc_destroy_state(state);
>  
> @@ -541,6 +542,7 @@ STATIC_IFN_KUNIT struct drm_crtc_state *amdgpu_dm_crtc_duplicate_state(struct dr
>  	state->crc_skip_count = cur->crc_skip_count;
>  	state->mpo_requested = cur->mpo_requested;
>  	state->cursor_mode = cur->cursor_mode;
> +	state->out_tf_update = NULL;
>  	/* TODO Duplicate dc_stream after objects are stream object is flattened */
>  
>  	return &state->base;
