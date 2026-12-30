Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593445;
	b=GHuayDW+7ZfYd8y7uyY/mHDvOiAZDww8z7JyOKc34Eg8S7t4EjoEUu6zn5nzfZFMD2re
	 KVwB90Y6cbFa5W2QQ6Y8vKZWDZ4IsCb3UD23P1mJBK3L25A25yjsAhplHBppYB3Lup2k+
	 aW8DxYD2CCMWVzVTSN3T9HrF92FfgccDGl5JwZwjCMENB1qiyZPX0M8Fxwxq0H48jyq1W
	 Zwgv/au7cR9HkBmn7pqKsHgW8ezPWeD46YrAWGNLvPqpZcldpf8t6x7HvknZEpR5TfNh1
	 kN0Qtz9Ted3HQQ89t/TqtyS/n09szmeAIoxZE17lQFV6SDpKLKRM1z7ZDyFASxtBZyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593445;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mn4DXVRCNgpEvWdxi9YwXEANMRS5qh67ci+UohewuSo=;
	b=3Be+0nr50x7ipAa97atsys6yp+7EsFUx4vp27PX3vFcSQyoEcGgMNAEIqUMQ2HRjF6qw
	 k3IGvR6/FnqJCTyD0Q7TZZkxA4OyGet/zNWauap3mVFNAdulyKhWBi+5L6UcO1XZmPpWI
	 7IvDbquM/LtRTzNt46uStZms3s7x3H2mb6vb3GBmFk5s8ijE3r6Sc+kGfb7dNvK/H9Zqd
	 tmiC2PPFHWLHwysvCrG7Ur+sREL4P/ljcRJYL0lhat9i2G8jWwqHJw3m3lp2XnjoBPizO
	 nZx07U4pqysW69cXOMxkW1dNyktKM7fVB1JRDgG2wT/EB/h0ljHAhEXQ+GMSorY9NbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKVASHVB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0B2606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 01:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nKVASHVB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6E151F000DA;
	Wed, 30 Dec 2026 01:17:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593444;
	bh=mn4DXVRCNgpEvWdxi9YwXEANMRS5qh67ci+UohewuSo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nKVASHVB/2HQ0z3ubak+kA3pk1TGxdvIN9hIb/mbYg9Ok2qDZ9PonMjv6xlmG0dUf
	 G5J1/zL0bVfj8X8WFr6QL9zz1QJkrSG5v7nmTDDxw45VK3/LUVd2dlWi1H8g+mCjvo
	 uyYjIvkTexQouiQZhN32ja4nxAk8B6PZybAoSVpbzPP6J8WLhkvwqp9DjLLHDctR+1
	 dPJJ4oURmlidHCDnJkdc38qBDxUKRJ5SANnBC+poprdHPJkoLUjfZN+Akp82VLlcG5
	 U2rH9yjxf6qip3H8r5dMA27O5Xrnsv3dmEzL9ZBpctQL1NmXRRoMTPldTb1x9XUQ5z
	 RAImmvhQ/M7eA==
Message-ID: <sashiko-outbox-292224@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/2] init: initrd: add initrd_phys_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qianhui Xu" <xiaqinghuan@mail.ustc.edu.cn>
Cc: linux-arm-msm@vger.kernel.org
In-Reply-To: <20261230010704.522760-2-xiaqinghuan@mail.ustc.edu.cn>
References: <20261230010704.522760-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261230010704.522760-2-xiaqinghuan@mail.ustc.edu.cn>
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
Date: Wed, 30 Dec 2026 01:17:24 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] init: initrd: initrd_phys_range() returns false when initrd
  is retained
- [Medium] init: initrd: unsynchronized reads in initrd_phys_range()
  race with teardown
- [Medium] init: initrd: initrd_phys_range() omits reserved bootconfig
  tail
- [Medium] init: initrd: initrd_phys_range() calls __pa() on exclusive
  initrd_end
- [Medium] init: initrd: initrd_phys_range() returns unaligned byte
  bounds
--

commit 232704d53d5ac843d260c0aa5fb588f6f6e006b3
Author: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>

init: initrd: add initrd_phys_range()

This commit adds and exports initrd_phys_range() to report the physical
address range currently occupied by the initrd, returning false once it
has been freed.

> diff --git a/init/initramfs.c b/init/initramfs.c
> index 11030cc1f35df..668602279ec87 100644
> --- a/init/initramfs.c
> +++ b/init/initramfs.c
> @@ -778,6 +778,18 @@ static void __init do_populate_rootfs(void *unused, =
async_cookie_t cookie)
>  	init_flush_fput();
>  }
> =20
> +/* Report the initrd physical range; false once it is freed. */
> +bool initrd_phys_range(struct range *range)
> +{
> +	if (!initrd_start || initrd_end <=3D initrd_start)
> +		return false;

[Severity: Medium]
Will initrd_phys_range() falsely return false when the initrd is retained?

When retain_initrd or keepinitrd sets do_retain_initrd, do_populate_rootfs()
skips free_initrd_mem() and keeps the buffer allocated for
/sys/firmware/initrd via bin_attr_initrd, but still unconditionally zeroes
initrd_start and initrd_end.  Any driver probing afterward or loaded as a
module will see false and overwrite the live retained initrd memory.

[Severity: Medium]
Does this omit the bootconfig tail when bootconfig is appended to the initr=
d?

Early in boot, get_boot_config_from_initrd() saves the original end in
initrd_mem_end and trims initrd_end down (possibly to initrd_start if the
initrd contains only bootconfig).  Until do_populate_rootfs() restores
initrd_end =3D initrd_mem_end and frees the full region, initrd_phys_range()
omits the bootconfig tail, so a probing driver can claim that memory right
before free_initrd_mem() poisons and releases those pages to the buddy
allocator.

Note that initrd_mem_end is currently marked __initdata, so non-__init
initrd_phys_range() would need the full end tracked outside __initdata.

> +
> +	range->start =3D __pa(initrd_start);
> +	range->end =3D __pa(initrd_end) - 1;
> +	return true;
> +}

[Severity: Medium]
Can initrd_phys_range() race with asynchronous initrd teardown in
do_populate_rootfs()?

Since initramfs_async defaults to true, do_populate_rootfs() runs
concurrently with device_initcall and late_initcall probes before
wait_for_initramfs().  Because initrd_start and initrd_end are read twice
without locks or READ_ONCE() snapshots, an out-of-line __pa() under
CONFIG_DEBUG_VIRTUAL forces the compiler to reload initrd_end after
__pa(initrd_start) returns:

CPU0 (driver probe)               CPU1 (do_populate_rootfs)
initrd_phys_range()
  if (!initrd_start || ...)
  range->start =3D __pa(initrd_start)
                                  free_initrd_mem(...)
                                  initrd_start =3D 0
                                  initrd_end =3D 0
  range->end =3D __pa(initrd_end) - 1  <-- reloads 0, __pa(0) BUG_ON

On x86 with CONFIG_DEBUG_VIRTUAL, __pa(0) triggers a VIRTUAL_BUG_ON() panic;
without it, the caller can get true with a wrapped bogus range.

There is also no release-acquire ordering when do_populate_rootfs() clears
initrd_start and initrd_end after unpack_initramfs(), kexec_free_initrd(),
or free_initrd_mem().  On weakly ordered architectures, a caller can observe
false and write to the physical memory while unpack reads or cleanup
memset() stores are still in flight.

[Severity: Medium]
Is it safe to pass the exclusive end address initrd_end directly to __pa()?

When a page-aligned initrd ends at the top of the linear map (PAGE_END) or
lowmem, initrd_end lies outside the valid domain of __pa().  On arm64,
__is_lm_address(PAGE_END) is false so __virt_to_phys_nodebug() falls through
to __kimg_to_phys() and computes a corrupt range->end; on x86-32 with
CONFIG_DEBUG_VIRTUAL, __phys_addr() hits BUG_ON().

Since initrd_end > initrd_start is already checked, using
__pa(initrd_end - 1) translates an address inside the initrd and yields the
exact inclusive end, matching free_reserved_area().

[Severity: Medium]
Should the reported physical range be rounded outward to PAGE_SIZE
boundaries?

reserve_initrd_mem() reserves the enclosing PAGE_SIZE frames, and
architecture free_initrd_mem() implementations (such as x86 and 32-bit ARM)
round up to PAGE_ALIGN(end) (and down to PAGE_SIZE for start on ARM) before
poisoning and freeing those pages.  With byte-exact bounds, a driver
claiming a sub-page region inside a partial head or tail page sees no
overlap and maps it, after which free_initrd_mem() poisons and frees that
page underneath the driver.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230010704.5227=
60-1-xiaqinghuan@mail.ustc.edu.cn?part=3D1
