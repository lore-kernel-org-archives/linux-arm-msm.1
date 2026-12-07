Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796634708;
	b=g18iLxr3VGdyisQApq1Pzl6GrP+HgUXDQMXtK1ZZqVK8ilMBCJcNm3gCo2dofIhlSFxt
	 SWiXOdypSMEdYci3/7VFulDY6GqZovMorf0eKPTLRqlAlth2xTO0SrHZ3nXyEE9//0wPG
	 +ywDSUp/nXOU99g7WaGGrGYkeRoAqr/O2Rymry4u7QIDp9rtoADVWlaFoRdGg+a0nJUpI
	 uOpLLHXS+KUYfVN8qGq6YI8u/2adJIMl+ojAF8zCtQ+IMStSM+0nrDJtekX6WfQcvDnYd
	 nl+kApDQU5YpbrznRsuxYlVC9Ji2InKnTUhAX9GI4x1wr70oFdeDm9i9nWOKwhUM4fQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796634708;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
	b=nIazuXDrqWsg1dfnYijqAL9FeUMR43obbO5tkxNH0JL//kBnpixJbN6Mzyt5nR8aJhrI
	 tElcyNh/lEdxjxLDYJLw9r6OW8vv9dfcFt9a6WnZOX8V9I/8GHMwgq5FFVdYFUyguOfX8
	 7ukDMSYZjSgzCIK/Qz+TQp4MeegKvDF0v4lVfHsWebjsw/6VRsPB5pHh5zj1XXb9izpv3
	 +0dyA1OHpnBwyCpLf+X9UnYvsyvUm7jss1N94OB153qEyCj2l9fzaI577uhBAhoAjaftR
	 bhg6Kc9KTrUa3z6/rjHaGbx23lqs6VvxV9V/baZdEeOuWQVuSc328ZoT/P+Ji7+UJNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9iAmS+e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjsNxE62;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDCD6606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 09:11:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDCD6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9iAmS+e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kjsNxE62
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k45v2839839
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 09:11:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=; b=d9iAmS+eR6zdyshL
	qiUpARpHzTmcMTXn+akiXsk+IVtj1BjulYr8UeR2o/drHc0e9CGm+tUIdeSWgSv/
	Bvfwi1qhYX6x7+nUuFIOPtAJYgwEd0Pm3iJeHGCui5F56+IGsswbpDVZpWaHyv65
	G1bsSHquG9y5EAa6FOJ3BfhWUWRahX/HbCqWIkq9+GCVOgMeFuztv9FW2wTVG6+N
	btmh0dfpBVFxA7ri9mgQBLADO6ayCjVRpraGW2r4pKin5vyMb+J2wmxO61FVYbBa
	/ok0WUBgoOfsSucZdMg0LnTVeUnTySdI1rYiEMBjU7wn7XruTyRPuBCClhGyCYEA
	EIqGQg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56kxp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 09:11:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so522513285a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 01:11:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796634706; cv=none;
        d=google.com; s=arc-20260327;
        b=phIb0KiluwNmABaIoM0kuJHgJ/rL4/0IeonLuLG5qheoe1jrcFoD4Tn9JwQm0Yitpe
         jI0W8MWerJVQU2n0Ww1yZ9RtfxQEGQr+G5IdcAMxHytq+VVVYud6j7tnv5ZHcHkDcfNN
         7lzMCwM1Q3yE8rS2UhqaGJbYRbChHngX1GJrR7sG4OY051w81PGu7qR2lUKvVKfZIMhb
         iFeBIdZpID9qpML31pX5/SMO6tz/qykXp+MvzE+aLkWE1VxzGf6GT/q6zEnSGtVR+/Ym
         67ffAd6KdENULj4UKfP0BqXHUj8D7wuIXWM01mLXkSUIkIozqE2IqabcXI8xsKdfKE+g
         lOmQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        fh=abBV5S+kgmvkbjei+5H1pOtJtPHuxDBgIFhnpA8rbJQ=;
        b=bU9oSlkB2KEjxFE2W4rUwZybhrAG7xPuyMddTZgHMGfChjoRaB1WnLYbuNSTKZqQu1
         rqr7Y4mheHdyO3c4X4QNx9poH9KCg0RGyJX2kArGD4bjvg2RnNI8JnnPKDCKT4vdjpLD
         0NPOs5KZ5/B8yz3ht0kRVKCcj6uoETp0Ub/xqMbIHYnKns5yqwv/5YPMJ0Wqai5xsaLE
         P3UyHKkykNhyAgKMEUgVJE2CcxvKrYrph4km/azwp9dbS2HB1J8fOxdwRxyPth82u6Qu
         QuffZkomapwEE/ie/meq1RoKGwccWTBTM+O3APgSN9K+jhkVAQZdG34MMCyDWTVR6nXv
         vvBQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796634706; x=1797239506; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        b=kjsNxE62P7Z4DspIrrYiEzC7Q5btUajmRqSnjYlMzGnESLoSJk7NkyuarUtaiVIQ+g
         AR4UqFmxlHsHMx00hPkqw+Nng+GlX4/lHFT/6dJ4zl6aeNAMZ+TSmirciefzIqHZQzpO
         R4mLgqwVK0Ahino4+UvY2LnBnQh3GjJ1CdSI/Q6D+XfOvTxr8pE/bacZkpZygR/zg9y/
         BTDkve1mw2RvsGE9FStp22iaJBhqBcsR6+8mKl1+SxR9X6bTGC6TaK3/zaeB7uKKK/EL
         l/HljT2GJdcnhXOywiES74ilrgLimFTYT1t9kXBlQm1zybs6hACqHRRuYPu7+agkmkmC
         U/XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796634706; x=1797239506;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72D1HJG/eoZWrnt3cRaw0/gV2jPdd7Gr8dUq7Zs9xyg=;
        b=FlwsvGPMKhej3+d8f+2GBxA0uysOoUmtRzL3K9kIB6BG8zJYGN5cAFbelxlKCk+vBh
         zbgvqx7ymawIfdas1pywU2l0z2NtXcpWc77mcOcXbonrEfdzwHLoQLUmCPwNh4g7oM7Q
         9fkYqhwgycLxqcFlOo+9lDsZLcO9zL+Y7qzq960CeCjGU3DIYTa6ovvg+nnTTQiRl6im
         7Jxf0TsYuyVrMxLl/sSzeWPOjbc+qvkF9Y+bhAaUYXiWR4hMGUjhHsDOYhC36dbnv3ZH
         /hhDbh5o4P8rPjeyFMGKgKJbn2gojVqhRFJH2UXYkCv6WBFIub+f1b/yhLncg3Ao30mg
         SbcA==
X-Forwarded-Encrypted: i=1; AL+hErFQxX83SP4vgp7X+YELO+bFHeuoUyXd6GzwMRh6A/LT/shWJ3Lxwe9aLTycUVZyHCeCtqh5VlrpfZxbJKrM@vger.kernel.org
X-Gm-Message-State: APuU4Z8oAWIyESmpvRRbXHGm0AmwUw+riLhVG/MjOBieN8Qfzy6Su9jB
	DrCku20wWZM1OifETc1vtq/rSxdG8y+UvZpcb1Rd+fLb2WBlwDm+HNSAohugt7IdmHQ3VgL0BNL
	amfjKnpeAesqYhivaG/j9i6r1m4FvTDXG0kuwsncF5ukIlLH6V6prOWISL1bYxFHGahH0u7w3MA
	+EvcV2i2asfg0FeCNIFWwTNWCD6oCekJFNmB3ZRx+YXFw=
X-Gm-Gg: AZFdTZfUNqyJR9OlhOfarIB/C4UG3aAAaPzazdcr5qoJvftlJemjueznH+5T5iwCi94
	OwND9aq8rssPgckKyW/xDh2s+F4QINwLWMDOHdATnSDk89TUMivHi/234FLkObHsZxfg4sjmAoa
	Z6WcsYwOy9nF2Dbfn4Zl4M5dN0DDc8+fJNd2SRTKA4uiPXNuhzpgUotgCM4EzJDfG5WQSKhqK7s
	6STylFRjseDoU+ukYm3UyX27/t6mXodzKJwdwIzjDdC4h+j6Z1y0Fj9smRhMbLdwKl0q/4w7qGu
X-Received: by 2002:a05:620a:600e:b0:94a:7754:5695 with SMTP id af79cd13be357-94a82692c4bmr1269812485a.8.1796634706085;
        Mon, 07 Dec 2026 01:11:46 -0800 (PST)
X-Received: by 2002:a05:620a:600e:b0:94a:7754:5695 with SMTP id
 af79cd13be357-94a82692c4bmr1269810385a.8.1796634705509; Mon, 07 Dec 2026
 01:11:45 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207002900.2387449-1-sashal@kernel.org>
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 10:11:33 +0100
X-Gm-Features: Aa3M54rLpBNp4I3vXTn_iR8dHvEV86XEua87dnCjaUJKqmJ4fuMZBPRxzihwFHs
Message-ID: <CAFEp6-1RnWyY_n-x2a+hwA4AByuGYthe0CGQCauYy7GjQZjZfw@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
To: Sasha Levin <sashal@kernel.org>
Cc: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfX3QtVjsXyQPvV
 J3IKi2Q2XS3yPEBpSA3eNnwZwzpgdmbBpjoo9EwY1SUYCm2u2yD8m3fdF/LH6Yf5amufC3ZXNER
 cnybN0rBeYKYWgGz49Eqp8MbaDueT14=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b167853 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=VwQbUJbxAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8
 a=qVRDvj91IXBe5As40DAA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-GUID: oFwkvKni_okmOWcpY0WW9MTdnN8bG8E3
X-Proofpoint-ORIG-GUID: oFwkvKni_okmOWcpY0WW9MTdnN8bG8E3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyNiBTYWx0ZWRfXzHdwycX884k/
 7rUdtFtZqeI+vBCe6ju6Kql4dyasJ4WbecmyZjl4fMc9Ico8+lXqRLR4fevJXihLmcFz/AmY7Fn
 6bAd7NXwyOh35tDaiNbpWLmKCenlc6dQGqGTMt6ZV+ps5BT4q+6AEpFg7jXwyj6rqUhdYnuy8BK
 Y/PXF1OuAChqM01wDeTRtsu95HeK51Qv3IFamP6h5WRYyMQ/fwk55gKMOGh0kRSkQyI1OUSxpuA
 QNb4X7pwFSbxDXdlKEoHR0550L1PT1wqr+jS5s5tFRxYQj6jWZfluVE8n7igff9rFEDf2EYO2iQ
 TVipuQBmyx1oSneSy/IZwfj0FTibcB/ucEUrIW+VoYDKjYRqFrZ8MaJdXfITK+U0Csc8kl8MjXW
 o3Al5kwv5ofieVLy9k38GR0gZfevpMJAF1JX7pTvl0bAEziTrZvUEB8TlFmpF6q8Og0zbHp6QXB
 5sPZpIjsbHqc34pId7A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070026

On Mon, Dec 7, 2026 at 1:29=E2=80=AFAM Sasha Levin <sashal@kernel.org> wrot=
e:
>
> Commit b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the
> highest rate") made the VFE code call clk_set_rate_range() and
> clk_drop_range(). Only the common clock framework implements
> clk_set_rate_range(), but with COMPILE_TEST the driver can also be
> enabled on platforms that have their own clk implementation, such as sh,
> m68k ColdFire and MIPS BCM63xx. There <linux/clk.h> declares the
> function and nothing defines it, so the kernel fails to link:
>
>   ld.lld: error: undefined symbol: clk_set_rate_range
>
> Depend on COMMON_CLK, as commit 8771b7f31b7f ("media: bcm2835-unicam:
> Depend on COMMON_CLK") did for clk_set_min_rate(). ARCH_QCOM always has
> COMMON_CLK, so this only limits compile testing.
>
> Fixes: b3c9799138d8 ("media: qcom: camss: share VFE clock sources by the =
highest rate")
> Reported-by: kernel test robot <lkp@intel.com>
> Closes: https://lore.kernel.org/oe-kbuild-all/20261129024745.kWnbfDxS-lkp=
@intel.com/
> Closes: https://lore.kernel.org/r/20261204094159.dLbRDDa4-lkp@intel.com/
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Reproduced with clang on MIPS bcm63xx_defconfig plus COMPILE_TEST and
> VIDEO_QCOM_CAMSS=3Dy. With the patch the option is no longer offered
> there; arm64 defconfig and x86_64 allmodconfig still enable the driver.
>
>  drivers/media/platform/qcom/camss/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/media/platform/qcom/camss/Kconfig b/drivers/media/pl=
atform/qcom/camss/Kconfig
> index 0ba39ec7fac76..c79a08f5db1c7 100644
> --- a/drivers/media/platform/qcom/camss/Kconfig
> +++ b/drivers/media/platform/qcom/camss/Kconfig
> @@ -3,6 +3,7 @@ config VIDEO_QCOM_CAMSS
>         depends on V4L_PLATFORM_DRIVERS
>         depends on VIDEO_DEV
>         depends on (ARCH_QCOM && IOMMU_DMA) || COMPILE_TEST
> +       depends on COMMON_CLK
>         select MEDIA_CONTROLLER
>         select VIDEO_V4L2_SUBDEV_API
>         select VIDEOBUF2_DMA_CONTIG
>
> base-commit: c0aa6ecff92a8ec912bcc57c13982f8339def315
> --
> 2.53.0
>
