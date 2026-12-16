Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426901;
	b=SFX39ggi7zwjcaTA9PRI3oI0rwAPKl1S6rsyvazsytdRdFBWOGNLotmzbWTW3EWdmH1n
	 0AIuWJxM5NEubEG63IcMYwQdABdoSRx49HhPX1uoJudXZTRMN7jDeYcWj7sbPwJdhxtoD
	 IegqSacpbWnVAcOcuYMknP08IpzFUMDFWynk3sQ5KzTOlgokgmKM7WY876g9j6cR6rzaC
	 tWF5IQdjaqpot42gpf0gSItU+S7y9GBl3KxVZDU7NawRG8ZgDPkNMC8Po66xW5N2jAMdj
	 OhvnMVxFi2bLTKejxKRmPd9fgVDBWCkpoxb7/pka5qGw/HxWcxx42R82tHRPkRezFrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
	b=ucTjcLUmE381vuyAZ1tJXdqa1CsIObHcc7Oew7jffHPyG9rtpyodxhQC7zxPQSvZi+2i
	 QkfhbqCyB3ccSY3Tm2rvgRQPYmpIZPE+YpSSKu98VYn4g4gWIBVR8IGXNTtwAlC+C7JeA
	 F3KAjhY2Xj1lMJGAtK7uKjquEEOU+0ulkX3fC7Ozg3S1icECJ8X4+6MTDsNNQH4Qys8dT
	 SnDpz8JHI18fARQkSzZ+DOYCNu7nXk+GGEz1csJc4c22xSCx1eSSFp9i6FPk7E0K3E82J
	 yHrCOZL6MKygom20n3secorOOXQDH9e9uCSCPZDHQEy8J7SwJ4H80N/AG/f6VOCxnsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="o1/JF6LG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzDjPjhS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C718606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C718606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1/JF6LG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EzDjPjhS
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEcI3909879
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:15:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=; b=o1/JF6LGW+pYWWa8
	i35597uBWmiXzZvirFaO08YVilHINGDGp+6zuJrO95xzOYku5xpLYtVHrSTqMi5A
	Mv1CaE0S8+Ha9TwSS4DnocPtYVklAsmQERVesLHwCVNdeKRaEjnT63CANeaqyz9O
	KeWaSYPEqTVTSTqjU/S6DF4xKhr6kMT5DCFbkvJHeM2CPGsjJBLon4/nJHatOlC8
	qKjGoby0TQ8/gVxU6DEgnpKCOwyhEyM/TpMxpzoX658jE4brsuQFY9vmYYpP0XYi
	U4cXL+vA/alTe+7GRIYk+C7GbC2zVsDTk6DnhF+6MuNfI2uiapJ3aVvuwWJ01o8c
	ODrxvw==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh2v0h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 13:15:00 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7db02f5350aso35855137.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 05:15:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797426899; x=1798031699; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
        b=EzDjPjhSoHGiPycwWgWis9OFfJXvGE0ZupYDq6C0uTkfQoirczo+2ejqbk0BLwYJ4j
         Mbhdi45Yt6czL/3VJpoCE9g8UPvloF6AeEIDFyOIgepmDqC+a7JnwNY0oOW1bOsSiE2m
         TN1YTsRVw8MuxJ+ZxDEDp/zm5NKQY5evOUSnuwm7JNQ2vr1XlBNLwp5KkCPtcj1FurCx
         wLMZ0DeaOEdoCztTggbeLY0uPZCKBm8pyp03O8BxCux3In5wa2qxjxIt/fpJy8o3e/Xu
         u4l17RHlYbpb9O+GxF0sghhtWCtCKcSlJFe/+PvroLffCQy5eKukyGG+ItiuPYKphkOt
         M19g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797426899; x=1798031699;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o31TRvBheJA4nH8DqFxE6JR6dv/uPjufy3EfGxhep7o=;
        b=hpOLufA3S3D39pqBi2UA46wBfnvYERp/xovAU5CUM+g0ipjK2KgeDNnEuCavbEwtOB
         lTI496lSPmds4NQr2hhs4zOVP+lVdibu3WdLSkCQzvXEIbqR+dC/nb4brm3zewti2bRf
         07DhrutpUR+kvk0rt6s0Xiup3GTSY/O2qHWr4d9oAkiLcMAOxgGoFYW9GMVVaChMZIRv
         xTbwYRTqwXXlRy/1efapsMGiGogXhmKoqqUZOoU/SEAMmfXn8xjRtuPLus13MjmYkpQN
         uQtaAjQOr8Ctqmcn8REXrgcBJO9qmO3+UFI8qCNlkNlWOgzFS+8vjHzX8EjVI7Lf+CEB
         ujig==
X-Forwarded-Encrypted: i=1; AL+hErGELp7P8pPID6h4LigtQeYNzIMiZRQVTeVr1VKSzuhFzmUjoBm0ZrLGRWyRTes3UfwBZqEX9Qerttf+8IjH@vger.kernel.org
X-Gm-Message-State: AB4q+uG4Bm5dJiAYYzPZtVJb6LFa0+7Xad4KZ/9KjA099vqWx/OqQ0Pj
	/skGGPkyvJlBSgRseCONKr30kOYf1RrpvDzpdlqiM3LozDpM0KFsqKClIUy6uDKi6c6Fxt6+jDR
	U9L45LwlqTe127Yn2sRG4QC+FXw6VyqQUrkQf3WbBD1ls4k2NFXVWc3vqRpg14cmQgDbY
X-Gm-Gg: AZFdTZcZHOGl/LH6tGD6Wy0CfON2/nvBBib2EyDMN8Xl/Ox7qDASI+VfVcWimuDqq7C
	3ri5AvgKQQ3mvnefl9rehpUJSSbKvIXIOhshGNTDNuqORm7WcCNgJDH4H/3y37zj1+XGrvgwv39
	+lP3DvGZw29+/jv80hA89urxPvcQsFP9/0MKvI6h1Motz6AV710Sa8OJR37Ab6EmIAMSaqb/kGH
	g/SPoqlrjIB9EsqxRb37K8NmrTEhzwDzjJEfMZf7ZWjclfEbY0qu4ftFnUh7frdU1//4KEGRyyZ
	IFBiV2pE37iL4loJpBY4rDE4+M4DhzvbLtVr5Veddh1y+/IX99cvmKkG+6CeU8SLeqXlOUQKmdZ
	/tdV9Rsw3kv5wwZ7O9LDMJGwoylYCjcHt4E+UA8Kg+7+emYhfa0UfOOhQYyD1JkGdgvWjSlGdBN
	vRBRZtQQ==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1552582e0c.5.1797426899140;
        Wed, 16 Dec 2026 05:14:59 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1552561e0c.5.1797426898680;
        Wed, 16 Dec 2026 05:14:58 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm79560966b.12.2026.12.16.05.14.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:14:57 -0800 (PST)
Message-ID: <40f123e7-3138-4841-9796-fb22ab7c728a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:14:53 +0100
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 01/11] drm/msm/dp: configure voltage swing and
 pre-emphasis for all active lanes
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-2-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MccCdxpYBg7KxV_UMWjvgYfHj2wz4aTn
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b228ed4 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=AF7cJIjlEkqePo4KPkoA:9
 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-ORIG-GUID: MccCdxpYBg7KxV_UMWjvgYfHj2wz4aTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfX3KCrTBpmwHWz
 LC+ThmXafVEtH8IeX0cFv6JKgCrCUHQujnWQVNVbFBGa7kBrFnxu1eo7IyU1P6QKARLo6uwu/1F
 KXu8DRikt/klGPm7kWjzmlJpIt0Us0g=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MiBTYWx0ZWRfXxJeUosiUQwg/
 ZvDAzSpdvfYLGm63Dn7J4pwA4k+UgQBHzUr5UQgP/BXt8MhNDigGLRfGA6nuD74rZ9yyj0tmrpX
 DgygzYXPtasCeZ/Du+qyOZXiWrbB/9tk9Kq4WR7FoAWx8Dl66zLNU1mywhCck8EJP5D2Oj+OOnI
 QXKcEYkigvNH9mnN3hM+1dRH8AHV+EqBgdPR5j9C0WavUlL89iwGNtOkDiBfGS1/iI9tDKpUZWm
 Zb7dyWN8kDgeoqyRAUnMoJUjfUh/S5tHUY12Vridx5/c3wjjDpNaI/4lR2g3xkdWpy18MDOhN/R
 eSMAXa/dhb3e5ff9gBuaNg256L2qeDA5xlgDPtDMHRw5L6/PBOECH2l3D+9McOdOpDv/ep8DoCD
 US+OnFiYMmctm5Z3gLm7GaSMh3CrEaOR+iHqdXf0G5m5N+xUTQ1TuelSbkNRsh/1Ftjo5BUr1/u
 xRcEXekbk2nAwk89wIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160052

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> msm_dp_ctrl_set_vx_px() only populated voltage[0] and pre[0] in struct
> phy_configure_opts_dp and relied on phy_opts->dp.lanes and
> phy_opts->dp.link_rate remaining unchanged since
> msm_dp_ctrl_enable_mainlink_clocks(), which leaves them stale if link
> parameters change during link maintenance (e.g. DP_TEST_LINK_TRAINING).
> 
> Populate phy_opts->dp.lanes and phy_opts->dp.link_rate from the active
> link parameters and program voltage swing and pre-emphasis across all
> active lanes to match the generic PHY DP configuration contract.
> 
> Fixes: 937f941ca06f ("drm/msm/dp: Use qmp phy for DP PLL and PHY")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
