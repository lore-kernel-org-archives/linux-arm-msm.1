Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055758;
	b=1R3c1SK0+t6zypoMacD9y1unmn7itGCSTFmSm+zJ9rmua7IB9q1/AsuDVy08ZklYOtiU
	 4/vBFTBnl+IaQ4UL0LGJR9afqjRDzapKINtaL9gQzi55djzfzmZR6yUzpPKO4RfFQ8Nfa
	 zwr5cGqsGZ4ulFP8dOTJjtxhqxuc1xc82fi0NpMcEEeAbAldKRYgot1IOGHJm7dDXJqQ2
	 NFnZZ3ta7HoplvYlMbNGSWaxKauX07ViMsWH5kN1Ul1+mAqlUhqJUayLkusdCw5/umkn2
	 NtY3U5makpxio5y/etzXnEp2e+Yi6l3aff7CJy1EcpxenMNdkZvyHB7hUbeuDMKSI2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055758;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:MIME-Version:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:X-Sender:
	 Content-Type:Content-Transfer-Encoding:X-Spam-Report:X-Spam-Score:
	 X-Spam-Bar:X-Rspamd-Score:X-Rspamd-Action:X-Rspamd-Bar;
	bh=XXXI4aNeywZOlBwWrxZSucVhOB9fOExGufMSkZ1b3rY=;
	b=WxmQWTVWrCZxxqDGA0xyABVv3bzR7x/ATEUBm2LnfvW474eL9wJCryHDBswy66UqqtFu
	 YVKGcrkMSHVeg6hOz+pQCEcMvAt5iQNL75JgeAx+Jso5Jk4oVi+bOLfqMpUvsCEDJfDO8
	 9Zo/HK3Y74ICeCdqK+s1kb4vKZ1rf210SaE2R03fjP8O4KiJvL9hPiTf5ZiXAvDlY5ghP
	 Gypz55ybvtBuY0wI6YKmVAHDqg+F8aO+owT2uROEVop8J2I2cERr8WvANzasifycGeA7T
	 PpAfper+NKlx310tzm9MCyJoHzi4Fy6ZjYx7gr+unwJGnX2Gr99jHOTtQmDGIqTQ9cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gYkcdP7y;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC49D606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:55:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC49D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gYkcdP7y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:Message-ID:Subject:Cc:To
	:From:Date:MIME-Version:From:Reply-To;
	bh=XXXI4aNeywZOlBwWrxZSucVhOB9fOExGufMSkZ1b3rY=; t=1798055757; x=2113415757; 
	b=gYkcdP7yOlAsuWcpKziW2KfzQHZetHmv0Hg9DfYqX/QbKEAAb4ra0ZQuxKTednfbwHPHNe1eCDy
	UeEbcxNyn29hGQvIAmVam97FkG8R7CIP4XJQsgsSkoBGR6MrDkHxUJqoCCd3E05EZJDwuHT4WLE/i
	4+rpFTqeA+jXsA+We23m4PPIifwOXkQcqN1hXOzRsAYpajj6AXee/vHzlvYaG5/SN+1qosho7I5Eh
	oWW+SNHPyJ1ABZji3RmJONL9KX4rgvinh0hWGuFQwNoclefNCNJCUotS4qfM412tm/SOIvc6cR5ai
	zS5VhHT5PHBU16Jf+iSlTQdM/lrWlSunkC3g==;
Received: from maestria.local.igalia.com ([192.168.10.14] helo=mail.igalia.com)
	by fanzine2.igalia.com with esmtps 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <mwen@igalia.com>)
	id 1xgSR7-00000009abq-3aNT;
	Wed, 23 Dec 2026 20:55:45 +0100
Received: from webmail.service.igalia.com ([192.168.21.45])
	by mail.igalia.com with esmtp (Exim)
	id 1xgSR7-00000005Nyh-0cfD;
	Wed, 23 Dec 2026 20:55:45 +0100
Received: from [127.0.0.1] (helo=webmail.igalia.com)
	by webmail.service.igalia.com with esmtp (Exim 4.98.2)
	(envelope-from <mwen@igalia.com>)
	id 1xgSR7-00000006CXC-01Ik;
	Wed, 23 Dec 2026 20:55:45 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 18:55:44 -0100
From: Melissa Wen <mwen@igalia.com>
To: Gil Dekel <gildekel@google.com>
Cc: dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org, amd-gfx@lists.freedesktop.org, Uma Shankar
 <uma.shankar@intel.com>, Chaitanya Kumar Borah
 <chaitanya.kumar.borah@intel.com>, Sean Paul <sean@poorly.run>,
 airlied@gmail.com, simona@ffwll.ch, mripard@kernel.org, tzimmermann@suse.de,
 maarten.lankhorst@linux.intel.com, alexander.deucher@amd.com,
 alex.hung@amd.com, aurabindo.pillai@amd.com, christian.koenig@amd.com,
 harry.wentland@amd.com, sunpeng.li@amd.com, contact@emersion.fr,
 daniels@collabora.com, sebastian.wick@redhat.com, siqueira@igalia.com, Xaver
 Hugl <xaver.hugl@gmail.com>, Pekka Paalanen <pekka.paalanen@collabora.com>,
 Matthew Schwartz <matthew.schwartz@linux.dev>, kernel-dev@igalia.com, Rob
 Clark <robin.clark@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, freedreno@lists.freedesktop.org,
 louis.chauvet@bootlin.com, John Harrison <John.Harrison@igalia.com>
Subject: Re: [PATCH v5 14/15] drm/atomic: make
 drm_atomic_add_affected_colorops() static
In-Reply-To: <20261204234237.2132669-1-gildekel@google.com>
References: <20261111160814.21326-1-mwen@igalia.com>
 <20261111160814.21326-15-mwen@igalia.com>
 <20261204234237.2132669-1-gildekel@google.com>
Message-ID: <026b103127735d631dcac6300dc97e67@igalia.com>
X-Sender: mwen@igalia.com
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Spam-Report: NO, Score=-4.9, Tests=ALL_TRUSTED=-3,BAYES_00=-1.9,KAM_DMARC_STATUS=0.007
X-Spam-Score: -48
X-Spam-Bar: ----
X-Rspamd-Score: -3.0
X-Rspamd-Action: no action
X-Rspamd-Bar: --

On 04-12-2026 22:42, Gil Dekel wrote:
> Hi Melissa,
> 
> Verified there are no remaining callers in i915, xe, vkms, or KUnit
> after 13/15. One tiny commit-message typo inline.
> 
>> After refactoring the AMD colorop state lifetime,
>> drm_atomic_add_affected_colorops() is no longer used anywhere but
>> drm_atomic_duplicate_state. Move this helper to drm_atomic_helper.c,
> 
> Nit: drm_atomic_duplicate_state -> drm_atomic_helper_duplicate_state().
> 
> With that fixed:
> 
> Assisted-by: Gemini
> Assisted-by: Claude:claude-fable-5.2
> Reviewed-by: Gil Dekel <gildekel@google.com>

I'll fix it in the next version. Thanks!

Melissa

> 
> Thanks,
> Gil
