Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797606764;
	b=HmGj97+FXKkjR9YrgGgqZTRE6mfgRgfgs43WfGonyy8RRrINQ5lWZy1uNxmW9zWlNGuM
	 7+rdcAqeEu5uk8MfYVEnP0WJErClSt8Jl9RQkdH6X5Uut8TRy9FKhfCL42hRm7zHYr0Si
	 urRI81XT/zBdKZ5EHk5ZFGbD8VSkUPsc1grP6GDZFKMs000A1gu3Da9kBq2LoPChznPsL
	 tzDqulTe8CcTMpeanmr8+k7d8PE3193DdxLrz+o4vvwBwOWg4b8zDTYlqH2zIuvuIh3k5
	 Qof80CUo74tFPp1QTjhUn1maHA7R4mCxCrCeNl/6OMEKNDcXtL/Y4hwHVpL8I7vybDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797606764;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
	b=VwKRqRqpLNDmtbLw5PcdCuOTnvHrybQQCk3bd1OYScQwRMNDCUYU2X5zprKQ4Y641SDE
	 KuDGZTkx7LbuM3XA492tVDYSRZgkJgeT6md65rFvd2Fi3vGf+OfxWG4Cw4uq6pH91pPnF
	 U6GNpFO+f2iTMZrrl/QnrigzTqz9cybyz0vcLhVv0PcT9jboVUOAKOOCSm+3l4nInMQuP
	 oCxgRlObIBMqvpyKTrpwuA5Iuh6ilGLiU7zSv3DC95RqD/yNyYUoE84qJqGp0Zdupc+sf
	 QQPLupUewY4LT/Cf8q+8zoLcl2byudeD/kGdGd7Wi0efjhCpt0FBeAxkXRwKPco3uTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3v6M39O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnOA3PAy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6F0E60A2629
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:12:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6F0E60A2629
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o3v6M39O;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnOA3PAy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEc8ef000459
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=; b=o3v6M39OD/9iH9+2
	Xf5NyTdT9YHibl36hcPtH/urPam+sC0PE1quCbt9Pp4H3GgErho9WPsJvgMxq0aa
	024eUwITTl3rwVE1lMWlIlLnioL8KnRrTw8wk/2V/abKk6gRmW5x30YhAimFOdwW
	utIX/RuensQntuBTKxvo/bdBOjmzsyqk9hQwT2ghAZaYMa0Qrn7pSy1IxXildl0v
	YYpfdpHOkAahAKVLJqj2/TLGOVn1RUNczRIf4tZYjX+HxRgNWKuJw+sxJMzb0QEg
	6MsP2cbHsvlFh67TU2UX1w05/HhWamLs6WHv/kQaz02CrIz7WJy5nEiGEjVIKNz0
	yZZbhg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5anggm3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 15:12:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-947a607ec40so216356785a.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 07:12:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797606752; cv=none;
        d=google.com; s=arc-20260327;
        b=fyjT32vUWbhQPh2Ey60wychIgKC74dtga1CUgIYhaDhgCsYd/fFDktfLWm+y31WQCX
         yclvvg5we1gKyoOCOTuPKyIlYb+xYlaUfp5QmYYUMIaT18osZJwZNANk47Ad+CCmye5d
         VMEduhOGzCcuY5MGlnBjmyuZoMipdERb2SCjI79czxm0twX2hmrL/QCiM1Xp0/3JApl+
         BJtaAfF9/p14eBkpRPPmlCkZAgSj3AixJoIqLkZIM4evLQG9Kn8VSMeNyL3GbAoefB3g
         6enjrDQw4x1Kkx1Vg/iliEyRyYUwzbdSSvUVT1YnJZ4m56JRrBpFmKGT5r05VJt+4vqv
         TuAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
        fh=HXgg/fhaKUVEV6aO36H3kw+Q6cq2pTOU0ktQqIVB3C4=;
        b=hB+7N8nSszQ+I6D9hyhdj10bwcjfajPxM7FeqnbWCBr5sEB7B5olVVoL7xh8n1h/a4
         eRpANbPJR3tEdIxJj9NmacsZO1UVSLNm+CfCkMM/FxG0sTet9O4gbk7INA4L+7TxNllb
         oUJaHyPWppGSw8ozSv6TiunA4fFiRoY9Ry/jiMqGNt7lNaq/FH41KgTcWg710yR1/0IB
         SuqmNhKR7mHe1QR5jC8+EFFgTTUGkOvMY28o+/72J92JrTQE4YMGs7f5PHvJLYDeaI7Q
         PvxiSU0i8M5rYFCMbsh3XdHkVyE5NzP4d+yBBEC7vez+YekwDAPaPhY9SsHlpQuVesli
         vEBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797606752; x=1798211552; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
        b=FnOA3PAyM7zbDQhhPCYhs6g3okmG3HhKnbLUhFCv1qxnztGosUawG3P6ZVWtL99Wyc
         RX7KKlQWluylLJ8ybnbDVpr4OO1Omn8dm49EIjtBguE693HfNlZ6Wo+wa0z0AhffCyU5
         hTD3g9uV7+Yxc/mj1V8yvMI4hLVfsDqw1hnxAwzE7yy/yigxEun9sff+zZa2+itydTQU
         RYoFkTKJM7+Q2Gp35YxrvtWCpHieV/j+Q2UnAGX5d8OuL1GeJR3f9ZrqHh3JnOOJkj4s
         HUtMS1xYUBkJmIXiGCJhC8xxHfUwLXhp4qYeMpR8loSRqFwIDbNl6pHgPek9CYTnVgYg
         +nyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797606752; x=1798211552;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ne2ukl1w2Vjha9EJxv2wIuKk7z5IvMh2+T2L3wpR51E=;
        b=kpZZYONFFx3+DwhajgTaByK0GDJeWgWKfBIH/sxDRHjCQ0ZoJLM2mZaHVoWosGwR85
         FOGpFkMQMr7P6nHhiY5V05G6oXzjUSHRNSaKrZbjKVB2+CvmzHPf80vVYfxl5tmQ2bUB
         tSKriwF/0igHkaI2BFgcgc6869ULT5fa7MQXVxCDM9WCrGyjnVgsWirlKhhd0H501RQi
         i39NgaJvX5bhcZI0zlSh9CH/aJLHp5C8b/fUPWgiDMZAbZZBXBloqst75Pjr0rOr0epw
         UfitAjoKdK0oxcAoQd0DcfflZmFtJW+vfnvnNkBNVgnI8JzVLfeEZGWTxqpR9JTE8GIv
         pZfw==
X-Forwarded-Encrypted: i=1; AL+hErGILHY2TbfvjcvM2MQIRt+kqAyG0KhNzGggJ/asBFZuW4CFQXs9wndrOd+WZuQyx9Yv0j3YrAZcMguuJbLT@vger.kernel.org
X-Gm-Message-State: AB4q+uHFc/s6ByGu66FA32ntp65H8ljChGSNy895zYFa3+Nf1v57XdVC
	RnrQAOZ4XxFxZ2OirdEOEqZny3G+TId2Q8Jk32Qg4tRCPeTIFUFIsDWhHZnLo0la2GfRTHFahhY
	E+er3LmM8p0cD1oKgd8J60eWzc2r07Odnaidyoeo5lSP1BY689z9GfLY67RDESnlkFGBeNfQ3YZ
	y1Uh37RKSGTgmF1HqQDxbIDWLwD7wFZdvFuXbAXjuuPo0=
X-Gm-Gg: AZFdTZcIUM/99nCCCEHwO4wYEHTaGzst0Yu/9xIJtczoWYDqIXM+L3xAoGq0uWkHylZ
	kwT7PlImD8Q4o7lgdaaL11blXH+sGex9//c/Rf1OK2pMT4mlGyBwAZctikn7qNVn6nVWgYEu5Mq
	qE422tAnkiakowVgnk528t2vQ3TYoVS2winmOeskxznNaGEX6AesYHcjA3nYoR/uIP8dLuqL4Rw
	ig6FlW7SbNIzfAECNQ4aLSTHaBXcdnwtXoZW0KocblP52S8wOcQy9CSO0hedTJcsX1exI6d9OFF
	nsF1XANKt9te6Y6a6Rc0NuNVgBE0HP7/pe3dsto=
X-Received: by 2002:a05:620a:400c:b0:94b:96d:fff2 with SMTP id af79cd13be357-94f12c9fb3amr1062544585a.74.1797606751547;
        Fri, 18 Dec 2026 07:12:31 -0800 (PST)
X-Received: by 2002:a05:620a:400c:b0:94b:96d:fff2 with SMTP id
 af79cd13be357-94f12c9fb3amr1062534385a.74.1797606750895; Fri, 18 Dec 2026
 07:12:30 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-10nm-phy-fixes-v1-0-d1cf48dbd918@fairphone.com> <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
In-Reply-To: <20261218-10nm-phy-fixes-v1-1-d1cf48dbd918@fairphone.com>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:12:19 +0100
X-Gm-Features: Aa3M54rUUt1_88iUaXGzmdun8aGPP2hKNbuqjMKXrGG7MoxKn5jr6sc824G5fHY
Message-ID: <CAFEp6-0C01KqZaBwF0=8Ofs02ddNyX7QgNz-Hy3+NdKigCnj=A@mail.gmail.com>
Subject: Re: [PATCH 1/8] drm/msm/dsi/phy: Hold runtime PM reference during pll_init()
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b254d60 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8
 a=xChc-hj05yBom4ZhNxUA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX/7m37QIHbwTq
 aYw1tY9ci9jhltm47VqJG8DI8Ih52EBY59l4gVvO7iJc/a7FnAST8C0Rdx+hdZTjGSYGqXGGPO8
 ifoEcYJJ20wnMEtVp6dn6llUqTIsXEwbkP0w7UTp8jQd6k2aa0OaUaXmaQLEDr3XZxfxc4zi/ZK
 U1pWzXh9/33Ccv1Xddg1fw3PhVdHLJKruQi9rnbrCM0TZyK1+HKfN+MYwPI+etUvsrSDOZKqBnm
 1qcBid2fbZboYG2Wkmn7beMdlL13j8QCSMAO1IM5NSBUAOds20J751tbo8/3oHWadmeZk/TL6KU
 NjtCijIJ9sXAGOcaZ4pxnPrLsZBUPwDz+EDKELDjAzgd3L6wZh1lP5K2Jrh/vMexoASilHBIrqe
 TDozG18TjGXge8r8eVd+xAT/uIX6akES7PaiY08anRPuoGbo3AOvYK3BLlJR7CXVk68ywPSjScE
 YVOFYlgDaPxtpIxciCg==
X-Proofpoint-ORIG-GUID: bsyhw8zWVhK1XlMKplCQyN9_7Kf-mqfW
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MCBTYWx0ZWRfX+obhvYnkw1k1
 Ku/W9T8Dfd/ovIlKChwHXwNf05QYErffxQD+3WrnQovoHguKtmWwcUBSgjcf4eHZFu4HRMDmkN9
 fhNxGBvV1fQx1YTmcIlBJgCJf+yTjHs=
X-Proofpoint-GUID: bsyhw8zWVhK1XlMKplCQyN9_7Kf-mqfW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180060

On Fri, Dec 18, 2026 at 3:51=E2=80=AFPM Luca Weiss <luca.weiss@fairphone.co=
m> wrote:
>
> Commit 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
> moved the DSI PHY AHB ("iface") clock to pm_clk runtime PM and dropped
> the dsi_phy_enable_resource() / dsi_phy_disable_resource() calls around
> phy->cfg->ops.pll_init().
>
> Although the Common Clock Framework holds a runtime PM reference while
> registering the PLL clocks, ops.pll_init() implementations (such as
> dsi_pll_10nm_init()) also perform direct MMIO register accesses after
> clock registration returns, including msm_dsi_phy_pll_save_state() and
> dsi_pll_10nm_vco_recalc_rate(). Once CCF finishes registering the clocks
> and drops its runtime PM reference, those accesses run while the PHY is
> runtime-suspended with the iface clock gated and read back all zeroes.
>
> On 10nm DSI PHY (observed on Fairphone 4), dsi_10nm_pll_save_state()
> then caches zero divisors for bit_clk_div and pix_clk_div. When
> msm_dsi_phy_enable() later calls dsi_10nm_pll_restore_state(), it
> overwrites REG_DSI_10nm_PHY_CMN_CLK_CFG0 with 0x00, triggering warnings
> when clk_set_rate() walks the clock subtree:
>
>   dsi0_pll_bit_clk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not set
>   WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
>   dsi0_phy_pll_out_dsiclk: Zero divisor and CLK_DIVIDER_ALLOW_ZERO not se=
t
>   WARNING: drivers/clk/clk-divider.c:146 at divider_recalc_rate+0xb8/0xd8
>
> Hold a runtime PM reference across phy->cfg->ops.pll_init() using
> pm_runtime_resume_and_get() and pm_runtime_put() so the AHB clock stays
> enabled for all register accesses during PLL initialization.
>
> Fixes: 0b3ccb76b95b ("drm/msm/dsi: Fix 14nm DSI PHY PLL Lock issue")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>

Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>

> ---
> Debugged and commit drafted with LLM assistance.
> ---
>  drivers/gpu/drm/msm/dsi/phy/dsi_phy.c | 5 +++++
>  1 file changed, 5 insertions(+)
>
> diff --git a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c b/drivers/gpu/drm/msm/=
dsi/phy/dsi_phy.c
> index 300b4a37e598..f46a44ea0eff 100644
> --- a/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> +++ b/drivers/gpu/drm/msm/dsi/phy/dsi_phy.c
> @@ -808,7 +808,12 @@ static int dsi_phy_driver_probe(struct platform_devi=
ce *pdev)
>                 return ret;
>
>         if (phy->cfg->ops.pll_init) {
> +               ret =3D pm_runtime_resume_and_get(dev);
> +               if (ret)
> +                       return dev_err_probe(dev, ret, "resume failed\n")=
;
> +
>                 ret =3D phy->cfg->ops.pll_init(phy);
> +               pm_runtime_put(dev);
>                 if (ret)
>                         return dev_err_probe(dev, ret,
>                                              "PLL init failed; need separ=
ate clk driver\n");
>
> --
> 2.56.1
>
