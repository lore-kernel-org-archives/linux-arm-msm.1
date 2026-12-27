Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383304;
	b=akhRgdjauv45DcYOLpEYNlYZuAyvXFcd0Jn+7omvu2z/PTTzO9g/kiYr/L1/zBAE61s3
	 dNXBQN+xrDdxKAl+Q7k+JOsLaGrFgQ/qmF7Ont8Qv8cAlJFNmOXisoSVAQhf6lZZRFzqg
	 rtRc6yoO6lBWUY153ishal/Cw4KvSaa5uxn31/gpO8Z9YGnircT6NMT84E/ukAZaTDhyI
	 UskbagUDSgABbf01tuzXhBu/oAWdlGVx+OvLnBlHEVFLqAarFmGy7wbI6s1+gnzS4Br/5
	 3qEj1xGW4FVAgtyJHBFquZOPAM/Tyni03T+BmSZCd3wMvqWlpfaaFT/HE/0Gjxk1HRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383304;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2+bGStztY/YtesgXSdKjWS7KsOCxNmpv3+6bR97sA40=;
	b=kiA8RgiDo6q5ROfUlpgSI4xJjB0cnymYnCSJrcwe7c8X7M5N+z/QPHzVsuN0oLZffGxZ
	 CJTtoM+FhdIEAap7fjlx9aXQ3O0X0VubtQRM3n7/UlkB+8k7cAeM5V4/fzBnF734ZBHg6
	 19HOp0XK6JQxOcU89TZdhF/iQrHhLZdwECHB/RoZipI3qU7jQbgkhqx070ga6huJS2EBq
	 LJziQb65/FqCRUVotiY0TjrClk+JFk+6e8/gq1Uamm9VJ/rEpAA4fMioe9BujAX6zay44
	 0OhMTi4Dn1UyszqOVP6IlxeqJ/O2iS/BKi8VIeyHSkKP2ZtVH1xxv7fH1WSfudGd8cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtNig3yp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2843F606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 14:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtNig3yp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4ED01F000D9;
	Sun, 27 Dec 2026 14:55:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798383303;
	bh=2+bGStztY/YtesgXSdKjWS7KsOCxNmpv3+6bR97sA40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JtNig3ypnAF9yZPmG/A0CNzOwPr3UpWaWTE25VxDiK5FPWSYmfwRxaKAz7BOu/tku
	 61Oxonup1rLwJ28erzvTsqImYTVGxIHSJBLBrmBfzwMMKzrthCybLrKhZUk3Iubz/z
	 NTzAhKRm9vC248mKgJBONuw4aMvzW0km1hFb2H+Alv5ZDYKsJztJtQuQEASdTkslif
	 wTIdn+TAqsOjLp+P1tL+RB4GoUlvCfoNdj7vTXiPoSuf+mSdNZrIZN4su9Rx4Wn9GS
	 K3pH+hx+88SYQIE+SaJTJPaT/YwbQYKtLlR3eLEC6C17BlWM9nY/YCuueorXwr+JOq
	 jLIvmNgFgXpSw==
Message-ID: <sashiko-outbox-289609@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] iommu/qcom: Group devices that share context banks
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nickolay Goppen" <setotau@mainlining.org>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261227-qcom-iommu-dma-for-ipa2-v1-3-43b3a124f7bd@mainlining.org>
References: <20261227-qcom-iommu-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org>
 <20261227-qcom-iommu-dma-for-ipa2-v1-3-43b3a124f7bd@mainlining.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 27 Dec 2026 14:55:03 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] iommu/qcom: dangling ctx->group pointer in
  qcom_iommu_device_group()
- [High] iommu/qcom: unconditional group overwrite in
  qcom_iommu_device_group()
- [High] iommu/qcom: UAF on qcom_domain->fwspec in shared IOMMU groups
- [Medium] iommu/qcom: unlocked iommu_group_ref_get() in
  qcom_iommu_device_group()
- [Medium] iommu/qcom: early return skips ctx->group update in
  qcom_iommu_device_group()
- [Medium] iommu/qcom: skipped context bank setup for peer ASIDs in
  shared groups
- [Medium] iommu/qcom: unchecked ctx dereference and ctx_remove race in
  device_group
--

commit 33594596c1fa4d51bf9f6118ec753cab0b4b74d6
Author: Nickolay Goppen <setotau@mainlining.org>

iommu/qcom: Group devices that share context banks

This commit adds qcom_iommu_device_group() and wires it up as
qcom_iommu_ops.device_group so that devices sharing a context bank are
placed in the same IOMMU group instead of getting separate groups from
generic_device_group().

> diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/=
arm-smmu/qcom_iommu.c
> index 7ecbf659c6260..ed4bdcb65c016 100644
> --- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
> +++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c

[ ... ]

> @@ -613,13 +620,61 @@ static int qcom_iommu_of_xlate(struct device *dev,

[ ... ]

> +	mutex_lock(&qcom_iommu->group_mutex);
> +
> +	for (i =3D 0; i < fwspec->num_ids; i++) {
> +		ctx =3D qcom_iommu->ctxs[fwspec->ids[i]];
> +
> +		if (group && ctx->group && group !=3D ctx->group) {

[Severity: Medium]
Can ctx be NULL or freed concurrently here?

qcom_iommu_ctx_driver does not set suppress_bind_attrs, so a child context
bank device can be unbound via sysfs while the parent IOMMU remains
registered.  qcom_iommu_ctx_remove() clears qcom_iommu->ctxs[ctx->asid]
without taking qcom_iommu->group_mutex, right before devres frees ctx:

CPU0                              CPU1
qcom_iommu_device_group()
  mutex_lock(&group_mutex)
  ctx =3D ctxs[id]
                                  qcom_iommu_ctx_remove()
                                    ctxs[asid] =3D NULL
                                    devres_release_all() -> kfree(ctx)
  if (group && ctx->group ...)    <-- use-after-free

If qcom_iommu_ctx_remove() finishes before qcom_iommu_device_group() runs,
the same dereference (and the later ctxs[fwspec->ids[i]]->group write)
hits a NULL pointer dereference.  Taking group_mutex in
qcom_iommu_ctx_remove() and checking for a NULL ctx would close this.

> +			/* The device spans multiple existing groups */
> +			mutex_unlock(&qcom_iommu->group_mutex);
> +			return ERR_PTR(-EINVAL);
> +		}
> +
> +		group =3D ctx->group;
> +	}

[Severity: High]
Should this assignment be guarded with "if (ctx->group)"?

For a device claiming multiple ASIDs where an ungrouped context bank
follows a grouped one, unconditionally assigning group =3D ctx->group resets
group to NULL.  qcom_iommu_device_group() then allocates a new group and
overwrites the earlier context bank's ctx->group, splitting devices that
share a context bank into separate groups.

It also defeats the multi-group check above if an ungrouped ASID sits
between two ASIDs belonging to different existing groups.

> +
> +	if (group) {
> +		mutex_unlock(&qcom_iommu->group_mutex);
> +		return iommu_group_ref_get(group);
> +	}

[Severity: Medium]
Should iommu_group_ref_get(group) be called before releasing group_mutex?

iommu_bus_notifier() calls iommu_release_device() on
BUS_NOTIFY_REMOVED_DEVICE without holding iommu_probe_device_lock.  Even
once a release_device callback clears ctx->group under group_mutex,
dropping group_mutex first leaves group unpinned:

CPU0                              CPU1
qcom_iommu_device_group()
  group =3D ctx->group
  mutex_unlock(&group_mutex)
                                  iommu_release_device(dev1)
                                    __iommu_group_remove_device()
                                      release_device()
                                      iommu_group_put(group) -> kfree()
  iommu_group_ref_get(group)      <-- use-after-free

[Severity: Medium]
Does returning early here leave ctx->group unset for the joining device's
other context banks?

If device 1 claims ASID A (creating group G1) and device 2 later claims
ASIDs B and A, this early return skips the loop below that populates
ctx->group for all of fwspec->ids[].  ctxs[B]->group stays NULL, so a
third device claiming ASID B will get a separate group instead of G1.

> +
> +	group =3D generic_device_group(dev);
> +
> +	/* Remember the group for devices claiming these context banks */
> +	if (!IS_ERR(group)) {
> +		for (i =3D 0; i < fwspec->num_ids; i++)
> +			qcom_iommu->ctxs[fwspec->ids[i]]->group =3D group;
> +	}

[Severity: High]
What clears ctx->group when the iommu_group is freed?

ctx->group holds an uncounted pointer, and qcom_iommu_ops defines no
release_device callback or per-context user count to clear it.  If
__iommu_probe_device() fails after ops->device_group() succeeds, or when
the last device in the group is removed via __iommu_group_remove_device(),
iommu_group_put() frees the struct iommu_group while ctx->group remains
set.

The next device probe claiming that ASID then reads the dangling pointer
and hits a use-after-free in iommu_group_ref_get().

[ ... ]

>  static const struct iommu_ops qcom_iommu_ops =3D {
>  	.identity_domain =3D &qcom_iommu_identity_domain,
>  	.capable	=3D qcom_iommu_capable,
>  	.domain_alloc_paging =3D qcom_iommu_domain_alloc_paging,
>  	.probe_device	=3D qcom_iommu_probe_device,
>  	.def_domain_type =3D qcom_iommu_def_domain_type,
> -	.device_group	=3D generic_device_group,
> +	.device_group	=3D qcom_iommu_device_group,
>  	.of_xlate	=3D qcom_iommu_of_xlate,

[Severity: High]
With multiple devices now sharing one default domain, can
qcom_domain->fwspec become a dangling pointer?

qcom_iommu_init_domain() saves a raw pointer to the first attached
device's fwspec in qcom_domain->fwspec.  Previously each device had its
own group and default domain, so iommu_deinit_device() always freed the
domain before freeing fwspec.

Now, if the first device in a shared group is released while a peer device
remains, iommu_deinit_device() keeps group->default_domain alive but frees
the departing device's fwspec via dev_iommu_free().  Later TLB maintenance
(such as qcom_iommu_tlb_sync()) or domain teardown then dereferences the
freed fwspec and indexes qcom_iommu->ctxs[] with freed data.

[Severity: Medium]
What configures context banks that belong only to a second device in a
shared group?

When device 1 (ASID A) attaches first, qcom_iommu_init_domain() sets
qcom_domain->iommu and records only device 1's fwspec.  When device 2
(ASIDs B and A) attaches to the same shared domain,
qcom_iommu_init_domain() returns early because qcom_domain->iommu is
already non-NULL.

As a result, context bank B is never programmed, its ctx->domain remains
NULL, and TLB invalidations only iterate device 1's fwspec and skip
context bank B.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227-qcom-iommu=
-dma-for-ipa2-v1-0-43b3a124f7bd@mainlining.org?part=3D3
