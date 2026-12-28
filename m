Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798467181;
	b=dFDMPma8hwRDxGCWOY76D3tEE7cTbJ1m+bTAPBU0SKIHZKImHj+fa1xyDgglI80GOd4x
	 0oK+670PkXcldxjnehFYLRscHoOosbp/hw7CPDAmjRgH8FAO/V96vdhyjN2kXSjXhDk5t
	 pnoxfD/FK8SJ0dWHlQ3K4XJg62EQzP01u1JRyfjRVPH8+w9OS92CdHGRqCLcWlTQjzy16
	 ZrLVbbPtUUpM0AuOOisKq+F8RT941vRW5HQaStcNdF8yW6VE5rmpNRaTE4UhBMtKt2nQv
	 5Wdev1Z3I/C5B5xluLl/qnJutZLqL7cwFPYV7NdF9p+BRvGHJ8j6aGrf+uVf9SDJI8Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
	b=JNId+1nmFFcaA7CkpLyzgvwNyvnRJGylQH3FO3UwHtvzDe6aXXWoKQ1ox6TfTWNctI/K
	 iS2GqVJ+Yab/cTvqgU2qWBuXzE6QtCAvL2hT7FbGiWe49GRC6l1KQ96TFThUU0CWfYcu4
	 x5ao7WpxXxD4o/yddJfmckLQRAE/GaRbnBbcluoCKisnbSOoV/y4FyA1f6sY7z2GmYSeM
	 kxRyoQSIJPXclMqrYAotAjCir2srANVDhHA59fHrGSFbS3AhTGY9RvCHWCqMLYXvJX8Ih
	 iRdUps19ZGkyIPh4b6RL4nFKWsopNtZQTza1/FWKr77/wMibQ2LhkPtH2bXO0ake/IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbWaDZhM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.180
Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E66D9606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 14:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E66D9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zbWaDZhM
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b4f4095a7aso43611717b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 06:13:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798467180; cv=none;
        d=google.com; s=arc-20260327;
        b=IQqCWMyHcsKPpKEoHgYaYB80aIrTdT/mtrkmfEnal/KIpCsaUTp4U7l/UrNRNegWbK
         QWZXGBFdO2V9j/4KJ1/hsWmq7pIGqB28gvI1tqVsdyyHUgP1//6FpOFNQo54umeap012
         mHIgcJ+QNmmeFAcT+/GnZ1j44XPmlEOayItGHFtxHSG/bWz8lnWuSzo6fsMD3K4wRVDq
         /jWqnMKBBDuYXmHMLh3Rc3E0uksfI24efTl737XatuZFfKiWuBMee4fOgzwAI6Rg7DdL
         +gRFyv96FyuzRIs7gT/GrTW/NnH1VNEO9kIQ5P6cSZCOQqknVRqfTsd7Tr/7L+6Ky8LV
         GbwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        fh=xXxwFZw/5GqmyieqqJq2viCXeHgnJUPwEKLL3rdkwnU=;
        b=mFgW5nCq68RNNA6b9R/F1DlEIw7GhmCGdmie8p9qs2HRF3Q/DhD7K1eRfRtfAdqvpL
         1IkkD4pb7eHRimPlJFhGfTv6NWznnnc3NCchD1m9OhPDafp7QzXGEhNWDpZpy3DZ0xO3
         TowI+Q6aIpyd5Xwl1AGN3XCuMhJEqQaczBGQaatvBfDmizu0J8JiHmU/E2HIhdiaioql
         kBg3+4fD2F2wyet79LgjB4YzXa5BP21dspdW2eTZ25+mZEC8lyztwze7my4Z+inU1ZsY
         lgpg4i/WT3tvcjdMRxMGn5eRSN8s7vpNxOY4LrNV80IOJzrEsJ2qZe8vgiGqyLRl3jE+
         eZ3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798467180; x=1799071980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        b=zbWaDZhMDDxaNRygrSWoQ636a3T/BGVnip11L3DPhguQ666wUheKnGevUbY1mpqDz6
         OPkzAsjfz0xNzFcucnOL2dDIqY3TxZtmKilt6Vvh8LivTSjZaqB78HgHIAfBlo0/lWwD
         eDsGEFSTUAZU3cS8OQxY89otjdNOZ1cK2MJXa7d92qUFlUb3aqFnx8ABJFpdX+Kxe4e6
         yERulorrFvdHOqODuc2s+kycZ31ZRaDw9IIvHSRpspQYLbbgd/58Q8OoWpQobKkcia06
         0IeLBbaMYCToQlPph4UDVK9NapvdSa0GIHaMAR2RcjKMr7iIZajP4F3yj+OXlUbKG9Tm
         PNjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467180; x=1799071980;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o9y0xVtv7bAFQUnqRj89wL0iZzQQ75yFoUZgdkvnHCw=;
        b=mPlppck4Ku6Ff/Kqx3Ve0VMhsFSb6gqB6p9i1bONIfxtr1hVfDjlpK3MPLNDmNRhU6
         UbikwemWzRMyPKoj772aS8vsJe5dm3+09P+yVepLCS2oLcPVYLgHw9KaSbkAYfG4JfHA
         fl9sLm0HQKC7RCrkr1m9wuHnKVTVxgF+axDOVl3tFpkVaG4IjbzOeCkgB8dijZuuvk5n
         ZcM97TYIa7qQQj3LQs1fFhaKFcI1vNDvxQQn20m0yx3hYMtqldMt+oQy6zrkdhXEhuON
         vF/xmtPBbiCpuOEZU8IpvrahI9cC1XaDSjZlMRZ5YC5Q73r6N/oI4aUeSwQNwLo1m3MA
         8ddw==
X-Forwarded-Encrypted: i=1; AL+hErEdSRVlkwib1k7ALTjAri3lqv+rwf8aaAJXj/Y0xxxYEAwd86OWoQDecwIrh4XZPMBQ15IWL0u7HgbTwIX4@vger.kernel.org
X-Gm-Message-State: AB4q+uG2SbF+BrjeYhcZYFXO08TvYaT3emkyEaf5CLUJauidnf1PPDEe
	/5p4FkI+9001Kv3xrq7OyL1W5QfrDBfn92rkPHVAWsE2BPX0+/ziUClNxkBFyuxeZMq7lTbM81+
	+/9WJfRQliycf30D+p9INotY+eXYSEho=
X-Gm-Gg: AZFdTZc1OcUdM2A+LzY5nAoaJG7uaN3BsZS9SHsg8Tr07WIMc5eHkR0Zut3B0M34wHU
	gCY1LxC4zWy3Lg1dOUrDHT7q2fR5uR5QvMNyO9PnAMgG6FK1fQR+Ja9QVkBrQVIpMyntEPpETcH
	mcBSLtYBpbqJZ/3uFXW5lddGjNfTnUtRMJ9B/yNpLK748fA7+zfZDYPWC1L72fR0TjiBUOuQKGL
	GqQO/SfWoqwej/gbK7jttJBeFBemRUUSNB93fyCaVgF/OYAWEeNQ6JA33eZnMeAHPx+ib98kJLV
	5z0G9bIFdWmjthCsFJ+nLuPVCHd5Y6BqvuX6q/aa0KbSWD4FRzLv+N6qPypqmmaJRaC4UzriljK
	3s8/p4AkW0YOJ4s26KbuNktLCBtflbWNIbNb8s2QVtTsgH17ad4HDYakrwIdxekQ+iHvtyK2WA0
	RNRYE8Q3WkosDIhlHlxffnVrpm2V8bZeyfoWFxqJi3rp5oYqx24Jbr0QpxAocVl7aqRQmGCmCtx
	qUL6C61W5ZN0sE+ofsxrFY=
X-Received: by 2002:a05:690c:3502:b0:8b5:bc99:860b with SMTP id
 00721157ae682-8b9192978a4mr66381897b3.30.1798467179787; Mon, 28 Dec 2026
 06:12:59 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228125528.482525-1-robimarko@gmail.com> <20261228125528.482525-7-robimarko@gmail.com>
 <sashiko-outbox-290423@kernel.org>
In-Reply-To: <sashiko-outbox-290423@kernel.org>
From: Robert Marko <robimarko@gmail.com>
Date: Mon, 28 Dec 2026 15:12:49 +0100
X-Gm-Features: Aa3M54rOls78emrW8aEZTQC53chqM6CmL23EzWrobR_gq93aX6Z6G7te44EFHuU
Message-ID: <CAOX2RU7-W39WJ=55RKWxodW5ziG_O3gy+cd80z5KUPNCQw4tkg@mail.gmail.com>
Subject: Re: [PATCH v5 6/7] arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, 28 Dec 2026 at 14:07, <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: ipq8074: cpu_opp_table breaks cpufreq on
>   pre-CPRv4 kernels
> --
>
> commit 89d155dc51b63dff5454361297fa5b3a4375843f
> Author: Robert Marko <robimarko@gmail.com>
>
> arm64: dts: qcom: ipq8074: add APSS CPRv4 and OPPs
>
> This commit adds the APSS CPRv4 power-controller node and CPU/CPR OPP
> tables to ipq8074.dtsi, and wires the four Cortex-A53 CPUs to the APSS
> clock, CPR power domain, and cpu_opp_table.
>
> > diff --git a/arch/arm64/boot/dts/qcom/ipq8074.dtsi b/arch/arm64/boot/dt=
s/qcom/ipq8074.dtsi
> > index 1771130f9d5ec..83c3b33d4337a 100644
> > --- a/arch/arm64/boot/dts/qcom/ipq8074.dtsi
> > +++ b/arch/arm64/boot/dts/qcom/ipq8074.dtsi
>
> [ ... ]
>
> > @@ -45,6 +46,11 @@ cpu0: cpu@0 {
> >                       reg =3D <0x0>;
> >                       next-level-cache =3D <&l2_0>;
> >                       enable-method =3D "psci";
> > +                     clocks =3D <&apcs_glb APCS_ALIAS0_CORE_CLK>;
> > +                     clock-names =3D "cpu";
> > +                     operating-points-v2 =3D <&cpu_opp_table>;
> > +                     power-domains =3D <&apc_cpr>;
> > +                     power-domain-names =3D "cpr";
> >               };
>
> [ ... ]
>
> > +     /* HK and AC speed grades share corners; the SoC ID selects OPPs.=
 */
> > +     cpu_opp_table: opp-table-cpu {
> > +             compatible =3D "operating-points-v2-kryo-cpu";
> > +             nvmem-cells =3D <&cpr_efuse_speedbin>;
> > +             opp-shared;
> > +
> > +             opp-1017600000 {
> > +                     opp-hz =3D /bits/ 64 <1017600000>;
> > +                     required-opps =3D <&cpr_opp1>;
> > +                     opp-supported-hw =3D <0xf>;
> > +                     clock-latency-ns =3D <200000>;
> > +             };
>
> [Severity: Medium]
> Does attaching cpu_opp_table to cpu0..cpu3 in ipq8074.dtsi break cpufreq
> when this DTB is booted on pre-CPRv4 kernels?

Currently upstream IPQ8074 DTs do not describe CPU OPPs, so CPUFreq
is never registered and the CPUs remain at the bootloader frequency.

However, booting a kernel predating this series with the new DTB
would allow qcom-cpufreq-nvmem to register cpufreq-dt without the
CPRv4 driver being present.

>
> Since commit 0b9cd949136f ("cpufreq: qcom-nvmem: add support for IPQ8074"=
),
> match_data_ipq8074 in drivers/cpufreq/qcom-cpufreq-nvmem.c has no pd_name=
s
> or CPR guard, so qcom_cpufreq_probe() registers cpufreq-dt as soon as
> cpu_opp_table is present, even without a CPRv4 driver or enabled apc_cpr.
>
> Because cpr_opp_table is never registered on those kernels,
> _opp_table_alloc_required_tables() leaves lazy linking pending on
> cpu_opp_table, causing _set_required_opps() to fail every transition with
> -EBUSY and spam OPP and cpufreq errors.

I was able to reproduce this using a QEMU test setup with the
pre-CPRv4 kernel, the new IPQ8074 CPU OPP table and a mock CPU clock.

There is also a potentially worse outcome when the bootloader leaves
the CPUs running at a frequency which is not listed in the OPP table.
For example, at 800 MHz the initial frequency adjustment fails with
-EBUSY and triggers the BUG_ON() in cpufreq_policy_online().

One possible solution would be to introduce a separate OPP table
compatible for IPQ platforms using CPRv4, allowing older kernels to
ignore the table and continue running at the bootloader frequency.

However, I am somewhat reluctant to introduce a new DT compatible
solely to handle booting an older kernel with a newer DTB, especially
since the existing binding already describes everything we need.

I would appreciate some feedback on whether this warrants a separate
compatible or if there is a better way to handle this.

Regards,
Robert
>
> On scale-down transitions, _set_opp() lowers the CPU clock via
> config_clks() before _set_required_opps() fails, while scaling back up to
> or above the boot OPP fails before changing the clock.  That traps AC
> variants at 1.0176 GHz and keeps HK variants from returning to their boot
> or maximum frequency.
>
> --
> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228125528.48=
2525-1-robimarko@gmail.com?part=3D6
