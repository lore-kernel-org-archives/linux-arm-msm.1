Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796859979;
	b=PkhlXj05TuE+xfLNJABwHhiWp7eOvt1ymEhgV6/pJ/ST8vUubBb4cv+yXmp4dd3nHhap
	 xA84XCc+lq7t5SWoxbF23F/0kzoYHnfIn12viP07S3xX+epexXUydyxmQCQGhTzOCGyTl
	 ROk4wQe5WfldEJQYPe2Ut+d1tmaAFIoDZWHtRLNkQQbQnUGNerzefObXFaHlb6Oy5niFN
	 8HReeo9MVHQ5pyRmIrUyCUr/cR5GzUeDwBrE2IVsWBC9g1rwoXISqDYJnlO0C0RLCkJZY
	 83vrFkfheZ1xINZeexaXVyIUgLeR9qAKa3RLeMlqnqnCLGFj2NVoP7HETq47ZZ8JuKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=L1K4nEY6LF/74cizSYsurDaco4iyIlTvZtD8jVDLtP8=;
	b=1MOIm3O9vmC+jqOwvN/b/KJokUbuJBKj8PIQKnO2zrWi+GG2Q+X3UAQ05hAWenJbYUOC
	 ya0Q5j6C6+gcYMjSrBld1L5PujAhMdVLHuPZDWocsF1v8WW4nqRNHnMXcgeySl2ag9Mlp
	 fYjJnGcdHIadKsJv6ROQEKRDue+0NK9a0RbLxBuhYm+MG66reGO9dJBcIHQy+ZGS9fulj
	 cZHC/DjZlzRuHIRf8o15DGSp61bzbgjhMYm+F/bh8GK4DlxNaKCI5V+L+znEpAOFm355t
	 qon+D0R6Dot7uKOCrLizqrSfgR3TNV6iw9k1oPcuu4W4Icx66VtgzfORdXwE8ic7uig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGMWoAS8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.172
Received: from mail-lj1-f172.google.com (mail-lj1-f172.google.com [209.85.208.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 529AD606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 23:46:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 529AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IGMWoAS8
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3aff2ab0808so14431841fa.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:46:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796859976; cv=none;
        d=google.com; s=arc-20260327;
        b=ROMNDDW+P7D0ptLCvh65SnjVtIior+J2yzoG21Aq1SZC+yyN4z3oB7q31UyptUd/Yf
         bB8zpKHNtenU0J/j4soKaNa5/oYf6XT04c+u6NamuGjboZ7LKRi4cpThG0eAC9/eemkk
         2rZi9x6CnTWZIL89JWhqjO3uBQqtXbIMv5d3NGZL0BFbi7dA+ZirQSCd6uEf0+zNbVun
         ipgmebWMbto7JKo3f0z9VUSEP1FDrKi48Z2D2L3gLkLkBkuoUAGun9Oql+0kRxcRSbK3
         V51UYa/UGkAnyV96uwLBbu7qljEfkAmeKsoxKmTZqD7UWHci66a2l6aDDxDAl/hL6YO/
         JqQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=L1K4nEY6LF/74cizSYsurDaco4iyIlTvZtD8jVDLtP8=;
        fh=BEgnBCRGFIYPejbVLblxNj3CXwPw58lN94DErpXROWI=;
        b=KieROuJCt3QMvTZ/qthy4uVuZT8kvjf93gUlAaLwtXnUUjJAhXzNGrXJEwiuRUauzX
         zk8I0g/JO33PfrFzRV5jItxY+3mWzoY5oJ7F75R3CJnR0ym4oOiLxnFNESNrFbQ18onV
         ignVGqPce9OopwGM9M9QWJ+Tphru6rxb3kYEqNV9CjWYPZdi1YMVnaAuA3RfRy1lYZ42
         DhLIw5igHmON71heIRM83grBVdUmuLscEr3Lzd1UTLkqH1Sh1EF9HIj57Lnnr8P18jK5
         saChaA3cdMwmb3ultivm891VlVD3Wb99a1z+gNX7RRuCEpNrLliC/PA653Gdr7gcRvLc
         vDZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796859976; x=1797464776; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L1K4nEY6LF/74cizSYsurDaco4iyIlTvZtD8jVDLtP8=;
        b=IGMWoAS8fYnmo+IO2anTG5zoZ3Bwser/4zNtpzhShiAHTHAFgcMVQ0gyxFtEoWUT6A
         S+SiHBBS+IkRs+kcIrXUImFRQajoS8F/ehI6cb6WHynjbh146Ko5DVbCZd+aFuP/9DD8
         C6SElBwUzpNsaU3n4ahMzyBz/vyPqPujC4jJV1WYsmfCXLQcbFNtGlfyVuyscXbuxyRM
         iSrlfbB8NXBo4IgNnENXm4qZpepK0vxqGz1Uf8KO0LzpYo5oPxkcjElp6M3pwJ+O6mOs
         SKJ7aY5tMbC+Xb516lg2R/vJf7SrKO5mMvpHvsyPqCHHbozQMiA1UQEI5DDg1zkKD40N
         tvMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796859976; x=1797464776;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L1K4nEY6LF/74cizSYsurDaco4iyIlTvZtD8jVDLtP8=;
        b=IDPf7ZWxjUVeWzRMlBq8ldX/7X65yoFCJERrEcPGFC/XLZdbglYCPm3vqQh2FOMuYN
         E3cNbCg7N8I3mALEZQ6n7yi9fiAOXaPPLBIC8phIwq1TYTVignUpStDywYhBorzAnAlb
         8/tBsyvGTg1YMVGC6/mpU1MxV/YhYOAeIDHf8ncWn4wk2VKDuJK2QvoMAKH4aWGLp94y
         mLBGLN5PiQJsB48r1jnuO5rJG+jP1wtRo2GvWp6tbkicH9/IBvSeCUXUF/jaGavrmBqb
         64xH1S/1xK/UAqaYyZPEattkMg6e0k4A7Fq4Sr34NHAw5cj9LXdKZJchHfXMdYOIZaH1
         4s5Q==
X-Forwarded-Encrypted: i=1; AL+hErF38hhvSZsUBcaEkH6Q0QqwOY+/iQnIaOjNxN/Un0LKeo04ZQhiB+5E/kNCl1eetRJdbl8zRAOH16nZQWSk@vger.kernel.org
X-Gm-Message-State: AB4q+uF4H9lXr+QWr/CGkynCs2C4J5ztRlSKUuqjVs9SW4ax5lnKU1eD
	V1SiFJtjDhKSM8hy+6sXLk/RqugZs9QQnLRogmruVutnP1n44/dEEHlA/oVgAlhiiKk2IrB2xRz
	cUTboalf9Ea++2hxjEUPbAClTDdCy6P0=
X-Gm-Gg: AZFdTZdC1qhNY7tmht+dD5rsfwu33Fy4c/v+kcltlHxE1Xjbew9U5aDe2qsnsMrRGlp
	1B+aAT9JYMY+6xalxasdILr5SA5ciT1dtsDyr+MtPSghyrABL0C14Do7GGQBBMMXvNPI+heIK6h
	RhRWYcemqEgGw5EtCnWWQLNsvwWiWl6TKH0t13dld9R5xb+Glyc+XfHe1k+M7pJxp2K0OOluYwU
	p7As2EJFqgFN0UYNL9VzFZUMt/5s49dewlvI0TBY/7cuYfrCRMnDbyMvqqY6jC805SvjjjhCw1N
	mI9Zi02y9yNq3q/4XXHJ9J3Uf79D89sCm0KX6KqyL5n7DR4lmUOFs8TtVolzbE+jwt5e/XSQdpU
	yHig567peFxOYx9bnVABeEg6nJf8qGyoMeja0X1C+6t/9gDZxip1UKh8KowThrq/erMsAmhoAOS
	34A95avVS5YftBD6K0OqJOTvb9iEFbUFgz/5bHO4T3PQM=
X-Received: by 2002:a2e:b8c1:0:b0:3b0:205e:f438 with SMTP id
 38308e7fff4ca-3b0446a6a1cmr10351031fa.8.1796859976236; Wed, 09 Dec 2026
 15:46:16 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-sm8750-ddr-bw-scaling-v2-1-809197124146@gmail.com>
In-Reply-To: <20261209-sm8750-ddr-bw-scaling-v2-1-809197124146@gmail.com>
From: Aaron Kling <webgeek1234@gmail.com>
Date: Wed, 9 Dec 2026 17:46:04 -0600
X-Gm-Features: Aa3M54rkXdAgkSGgEmJXDQ5aqWoxNoyj0bCWjBR6FIOaPMh99zmtlzmdWEWMScE
Message-ID: <CALHNRZ8wvUQ+4_q4gSYSHfRQezfzVg7=dL3PWY=uM4QBYA4OTg@mail.gmail.com>
Subject: Re: [PATCH v2] arm64: dts: qcom: sm8750: add cpu OPP table with DDR
 and LLCC bandwidths
To: webgeek1234@gmail.com
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:43=E2=80=AFPM Aaron Kling via B4 Relay
<devnull+webgeek1234.gmail.com@kernel.org> wrote:
>
> From: Aaron Kling <webgeek1234@gmail.com>
>
> Add the OPP tables for each CPU cluster (cpu0-1-2-3-4-5 & cpu6-7) to
> permit scaling the Last Level Cache Controller (LLCC) and DDR frequency
> by aggregating bandwidth requests of all CPU core with reference to the
> current OPP they are configured in by the hardware.
>
> The effect is proper caches & DDR frequency scaling when CPU cores
> change frequency.
>
> The OPP tables were built using the downstream memlat ddr & llcc tables
> for each cluster types with the actual cpufreq LUT tables from running a
> CQ8725S device.
>
> Also add the interconnect entry for each cpu, with 2 different paths:
> - CPU to Last Level Cache Controller (LLCC)
> - Last Level Cache Controller (LLCC) to DDR
>
> Signed-off-by: Aaron Kling <webgeek1234@gmail.com>
> ---
> Changes in v2:
> - Rebase on current linux-next
> - Link to v1: https://lore.kernel.org/r/20260605-sm8750-ddr-bw-scaling-v1=
-1-f39f918c95a7@gmail.com
> ---
>  arch/arm64/boot/dts/qcom/sm8750.dtsi | 200 +++++++++++++++++++++++++++++=
++++++
>  1 file changed, 200 insertions(+)
>
> diff --git a/arch/arm64/boot/dts/qcom/sm8750.dtsi b/arch/arm64/boot/dts/q=
com/sm8750.dtsi
> index ee2f4659be2f4..4da52b055594c 100644
> --- a/arch/arm64/boot/dts/qcom/sm8750.dtsi
> +++ b/arch/arm64/boot/dts/qcom/sm8750.dtsi
> @@ -45,6 +45,11 @@ cpu0: cpu@0 {
>                         next-level-cache =3D <&l2_0>;
>                         power-domains =3D <&cpu_pd0>, <&scmi_dvfs 0>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu0_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>
>                         l2_0: l2-cache {
> @@ -62,6 +67,11 @@ cpu1: cpu@100 {
>                         next-level-cache =3D <&l2_0>;
>                         power-domains =3D <&cpu_pd1>, <&scmi_dvfs 0>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu0_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>                 };
>
> @@ -73,6 +83,11 @@ cpu2: cpu@200 {
>                         next-level-cache =3D <&l2_0>;
>                         power-domains =3D <&cpu_pd2>, <&scmi_dvfs 0>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu0_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>                 };
>
> @@ -84,6 +99,11 @@ cpu3: cpu@300 {
>                         next-level-cache =3D <&l2_0>;
>                         power-domains =3D <&cpu_pd3>, <&scmi_dvfs 0>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu0_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>                 };
>
> @@ -95,6 +115,11 @@ cpu4: cpu@400 {
>                         next-level-cache =3D <&l2_0>;
>                         power-domains =3D <&cpu_pd4>, <&scmi_dvfs 0>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu0_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>                 };
>
> @@ -106,6 +131,11 @@ cpu5: cpu@500 {
>                         next-level-cache =3D <&l2_0>;
>                         power-domains =3D <&cpu_pd5>, <&scmi_dvfs 0>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu0_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>                 };
>
> @@ -117,6 +147,11 @@ cpu6: cpu@10000 {
>                         next-level-cache =3D <&l2_1>;
>                         power-domains =3D <&cpu_pd6>, <&scmi_dvfs 1>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu6_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>
>                         l2_1: l2-cache {
> @@ -134,6 +169,11 @@ cpu7: cpu@10100 {
>                         next-level-cache =3D <&l2_1>;
>                         power-domains =3D <&cpu_pd7>, <&scmi_dvfs 1>;
>                         power-domain-names =3D "psci", "perf";
> +                       operating-points-v2 =3D <&cpu6_opp_table>;
> +                       interconnects =3D <&gem_noc MASTER_APPSS_PROC QCO=
M_ICC_TAG_ACTIVE_ONLY
> +                                        &gem_noc SLAVE_LLCC QCOM_ICC_TAG=
_ACTIVE_ONLY>,
> +                                       <&mc_virt MASTER_LLCC QCOM_ICC_TA=
G_ACTIVE_ONLY
> +                                        &mc_virt SLAVE_EBI1 QCOM_ICC_TAG=
_ACTIVE_ONLY>;
>                         #cooling-cells =3D <2>;
>                 };
>
> @@ -257,6 +297,166 @@ memory@a0000000 {
>                 reg =3D <0x0 0xa0000000 0x0 0x0>;
>         };
>
> +       cpu0_opp_table: opp-table-cpu0 {
> +               compatible =3D "operating-points-v2";
> +               opp-shared;
> +
> +               opp-384000000 {
> +                       opp-hz =3D /bits/ 64 <384000000>;
> +                       opp-peak-kBps =3D <(547000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-556800000 {
> +                       opp-hz =3D /bits/ 64 <556800000>;
> +                       opp-peak-kBps =3D <(547000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-748800000 {
> +                       opp-hz =3D /bits/ 64 <748800000>;
> +                       opp-peak-kBps =3D <(547000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-960000000 {
> +                       opp-hz =3D /bits/ 64 <960000000>;
> +                       opp-peak-kBps =3D <(1353000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1152000000 {
> +                       opp-hz =3D /bits/ 64 <1152000000>;
> +                       opp-peak-kBps =3D <(1353000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1363200000 {
> +                       opp-hz =3D /bits/ 64 <1363200000>;
> +                       opp-peak-kBps =3D <(1555000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1555200000 {
> +                       opp-hz =3D /bits/ 64 <1555200000>;
> +                       opp-peak-kBps =3D <(1555000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1785600000 {
> +                       opp-hz =3D /bits/ 64 <1785600000>;
> +                       opp-peak-kBps =3D <(2092000 * 16) (533000 * 4)>;
> +               };
> +
> +               opp-1996800000 {
> +                       opp-hz =3D /bits/ 64 <1996800000>;
> +                       opp-peak-kBps =3D <(2092000 * 16) (533000 * 4)>;
> +               };
> +
> +               opp-2227200000 {
> +                       opp-hz =3D /bits/ 64 <2227200000>;
> +                       opp-peak-kBps =3D <(2092000 * 16) (533000 * 4)>;
> +               };
> +
> +               opp-2400000000 {
> +                       opp-hz =3D /bits/ 64 <2400000000>;
> +                       opp-peak-kBps =3D <(2092000 * 16) (533000 * 4)>;
> +               };
> +
> +               opp-2745600000 {
> +                       opp-hz =3D /bits/ 64 <2745600000>;
> +                       opp-peak-kBps =3D <(3187000 * 16) (806000 * 4)>;
> +               };
> +
> +               opp-2918400000 {
> +                       opp-hz =3D /bits/ 64 <2918400000>;
> +                       opp-peak-kBps =3D <(3187000 * 16) (806000 * 4)>;
> +               };
> +
> +               opp-3072000000 {
> +                       opp-hz =3D /bits/ 64 <3072000000>;
> +                       opp-peak-kBps =3D <(3686000 * 16) (933000 * 4)>;
> +               };
> +
> +               opp-3321600000 {
> +                       opp-hz =3D /bits/ 64 <3321600000>;
> +                       opp-peak-kBps =3D <(3686000 * 16) (933000 * 4)>;
> +               };
> +
> +               opp-3532800000 {
> +                       opp-hz =3D /bits/ 64 <3532800000>;
> +                       opp-peak-kBps =3D <(3686000 * 16) (933000 * 4)>;
> +               };
> +       };
> +
> +       cpu6_opp_table: opp-table-cpu6 {
> +               compatible =3D "operating-points-v2";
> +               opp-shared;
> +
> +               opp-1017600000 {
> +                       opp-hz =3D /bits/ 64 <1017600000>;
> +                       opp-peak-kBps =3D <(1353000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1209600000 {
> +                       opp-hz =3D /bits/ 64 <1209600000>;
> +                       opp-peak-kBps =3D <(1353000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1401600000 {
> +                       opp-hz =3D /bits/ 64 <1401600000>;
> +                       opp-peak-kBps =3D <(1353000 * 16) (350000 * 4)>;
> +               };
> +
> +               opp-1689600000 {
> +                       opp-hz =3D /bits/ 64 <1689600000>;
> +                       opp-peak-kBps =3D <(2092000 * 16) (533000 * 4)>;
> +               };
> +
> +               opp-1958400000 {
> +                       opp-hz =3D /bits/ 64 <1958400000>;
> +                       opp-peak-kBps =3D <(2092000 * 16) (533000 * 4)>;
> +               };
> +
> +               opp-2246400000 {
> +                       opp-hz =3D /bits/ 64 <2246400000>;
> +                       opp-peak-kBps =3D <(3187000 * 16) (806000 * 4)>;
> +               };
> +
> +               opp-2438400000 {
> +                       opp-hz =3D /bits/ 64 <2438400000>;
> +                       opp-peak-kBps =3D <(3187000 * 16) (806000 * 4)>;
> +               };
> +
> +               opp-2649600000 {
> +                       opp-hz =3D /bits/ 64 <2649600000>;
> +                       opp-peak-kBps =3D <(3187000 * 16) (806000 * 4)>;
> +               };
> +
> +               opp-2841600000 {
> +                       opp-hz =3D /bits/ 64 <2841600000>;
> +                       opp-peak-kBps =3D <(3686000 * 16) (933000 * 4)>;
> +               };
> +
> +               opp-3072000000 {
> +                       opp-hz =3D /bits/ 64 <3072000000>;
> +                       opp-peak-kBps =3D <(3686000 * 16) (933000 * 4)>;
> +               };
> +
> +               opp-3283200000 {
> +                       opp-hz =3D /bits/ 64 <3283200000>;
> +                       opp-peak-kBps =3D <(3686000 * 16) (933000 * 4)>;
> +               };
> +
> +               opp-3513600000 {
> +                       opp-hz =3D /bits/ 64 <3513600000>;
> +                       opp-peak-kBps =3D <(4224000 * 16) (1066000 * 4)>;
> +               };
> +
> +               opp-3801600000 {
> +                       opp-hz =3D /bits/ 64 <3801600000>;
> +                       opp-peak-kBps =3D <(4224000 * 16) (1066000 * 4)>;
> +               };
> +
> +               opp-4089600000 {
> +                       opp-hz =3D /bits/ 64 <4089600000>;
> +                       opp-peak-kBps =3D <(4224000 * 16) (1066000 * 4)>;
> +               };
> +       };
> +
>         pmu {
>                 compatible =3D "arm,armv8-pmuv3";
>                 interrupts =3D <GIC_PPI 7 IRQ_TYPE_LEVEL_LOW>;
>
> ---
> base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
> change-id: 20260605-sm8750-ddr-bw-scaling-9c32b8360ab8
>
> Best regards,
> --
> Aaron Kling <webgeek1234@gmail.com>

The previous revision of this change has sat for almost 6 months with
no responses to multiple pings. Sending this new revision with no
changes except the rebase in hopes that it will get reviews or picked
up.

Aaron
