Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556023;
	b=Im73qmsut8xyqFWHGBm/GiIh2D4/Db5F8Yz5U3LPvXy3ZXNUsjKMtG99C6vv1bXYc7GQ
	 2n0wUNMc8Z4rtFrnsPRee84d0bei++VgwdfV1YhugD/uTKSl1JLV4VFctDmKXfXh1ju8h
	 LJpXh25/ok0upSnOG8Xz0ZYIkbohCB3DlIYUEfCAwu2E+n53dUdL3yay6t3p/HvZNcfnR
	 2JZYTzsFchqR1kOilL2msnzT31a0obKRvLuvtDEFTODJCLMOO9VArx5mno8EKlXrECx7W
	 ppCO5HXmZwgszq1d86O/n9TI1EjpOnJCXX5Or0UBvAHwZa2WOFrfrBqaL0Ay31kuYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556023;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
	b=aT0SzW60u7uMF7MxBPpkJvZpNNiqGSvnMTeKV5QPK5v44ltRZNAxS+/yNvurRucp9KD4
	 bISs7gVWkrAzJ2SLOtAAn0v7pNhzuUjg3zMfBMQnaR57UGiNFoORxWy1S1VI9NMIH0i7W
	 EXjYj/TbHqZBXkle6lVbLpJWhmcZ6uI2R2EGHIUzXYMwBz56rFhhZJO1mujKLDlowjgbX
	 2+BjFdWJWtiv2J/X9tTh3hX1KnKa8+ZhDMz9tcitoXIL5hhoylkJNNAvIUhmSFpaxNque
	 HY7jkTbhSDe/24ec9hWjhtj7jjciAn9mbsst4RNkfYeHndE83ccijXF+e3lS1BxNntQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ldqb4IEa;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRNwgF48;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 556AA606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 11:20:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 556AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ldqb4IEa;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CRNwgF48
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AKvTU1175586
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 11:20:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=EhAuZzvOVoZsbbh1m97So67e
	a0aTIforzjOXW2CN4zU=; b=Ldqb4IEaJcHZoZUifKlOFBoXr+utpCuzdJ1C2Yq8
	8+yS9p5EOwHUVP0pgVKwtHeO7EwRfT30sLuG0L04tl/OCPN0DWcHzsVX4js5E+6N
	RguD7+BYO3xkZW26Ulx+tu+tvNRKaPWrkxFAKOU53zP5/Ipu6N82Tqby9XqW3KCh
	pTid1TcnnGm2UiLjdPHuf9TqKXptSP2iRET8LnLV8qn6QawvUs//inVa/S3Iiabd
	B33HpqZYlSQxkyW5dk4e+b4vtTx4NqXm5pEgIvKI5x4mKQhnufcF1QFFJs4+5iUk
	+EcJ9Pv+HxtczS1VAFhNF84o6jbsD1B+7zm6iILpcVgDWw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh3drk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 11:20:22 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3bf3so368367685a.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 03:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556021; x=1797160821; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
        b=CRNwgF48Rj/R1mc5n1RHMfDaIpSS/TzzTdJpiT9LusJRyWNmumYdf9gjdw+B6q1eIT
         5EISNwSQw6Ry4vf7SzuK+KZunUDdI1uCfWngkh7N6kD9ok//EDIiCXVBSYUNM2iSm4tG
         GpfJOTZ6fWzwD5b/v+O+9xVQIIZObHldFY7yltgu1pQptX/3zVG7L6Pg2moDi8q7NlmE
         MyBhsCn8NcJNU03KpWj+GQDk9ZxhuBoACsXOUHgJxxdcapwmH5AGhzIRfzMK0F2Kvrx0
         LIz+VEs598u6Hgm+vaFtKDe8iVVrGBkw8tRGmttJIZ3ufbCDyJ0eE/m1oQGnJwzPpcd0
         qcYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556021; x=1797160821;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EhAuZzvOVoZsbbh1m97So67ea0aTIforzjOXW2CN4zU=;
        b=oruUCPl3StUVQg+gYIOesYGi1KBrr/v2J69Hj/whHLuozdFHRbdhe//hjgaJGUpFiT
         s/T5aA9pcMQQJgj0V2/7XozG80dGrpCrKLXu4bSX2pi6ktwNePmF4Z5aUy2HhJyKc2lZ
         muR3TErv84B2oyfPi+fvYfNsQmXv5xQtxYdJlRwv/7ZeRagzA721G1AifjU5WUsywRvd
         KrZf2MV7TTVazlr4S/9hR0ZXCEEtqQrla/vaY3Nq1wSOOkoVS0dBpE54l2snhMGBVzMG
         ZdN4qx/bbU2TMm2aPNPBydGSIFrpd04uJtgvlLgJ+QKtUXWAJqwkmzibpEiloU6S+p3K
         ALAQ==
X-Forwarded-Encrypted: i=1; AL+hErFHIpfnM4Qvoz94g6DVdHJBYWdvFOl3/o1pI7YFhLvuHw1N9xpbtebwtzIQAOuzEL+kLsABnLweniDyxiFX@vger.kernel.org
X-Gm-Message-State: APuU4Z/RTAMlTtAe+R15A2Iz19aNwaEeo6Eq9n49LeNEBJBTIpXh1eRb
	yQQWHok1aPkKqJGpVtGo9kbOMUZoEY8kc9Z5EfdeerZNl2JVPQMDSzut8FEymqydL0fwSeJYtL6
	B7f4IH2OFUV5VuFr/9ZBbtD6TpUElyvK1CsCrFGCJAuEg0oWXHFI8M4NYflLKsTrd6tnu
X-Gm-Gg: AZFdTZfQBzqj1Scfl7Edz64YPwCsC6lAVGzW4HqqR8D9H/As/twLi8tA8Pags14ItpH
	m7zQyFcwf66ohbnDV+DJl+LM26nnKzLc3AAKLlOSTCbfgarneeostMoX4gIa7YBYDcM0Y4O6rGC
	12o3Mg+2Ne1CYmArtVujf4jdnlZ+0nHm1K8epRz+QUahjvRQ7MAmq+7vxctARoCWZMjOlfIZn2X
	RVA4VCgl3hb/5o8hoiOgi/1IPKtPN9xxP/GCcNaS9Wxq+K7oDC4CKxDJz3i20bY9v0i2B8Oha+m
	mCqtpLrgDIfXBbxEsNhs6tc9hcuXzeyqzLoeWre29SSyRDiQ8q/h0NqWllx6hdmzOR3FroZU5rP
	Z6WxkP56TQvAxB50+4m946qhaTmkBq8mtsNX/m4xKvLToO2v54KSgqtP7Y/W16/6jU95xlTV/f2
	NjAAZD3Foipqk7v1apJgrAD41q6+r3cjFJxtZ59s5nUMxryi/zz+ZuD6Jb29G4
X-Received: by 2002:a05:620a:444f:b0:949:6b0d:7309 with SMTP id af79cd13be357-94a82e1b1c9mr1107034985a.75.1796556021490;
        Sun, 06 Dec 2026 03:20:21 -0800 (PST)
X-Received: by 2002:a05:620a:444f:b0:949:6b0d:7309 with SMTP id af79cd13be357-94a82e1b1c9mr1107033585a.75.1796556021091;
        Sun, 06 Dec 2026 03:20:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c398f76e2csm526432e87.55.2026.12.06.03.20.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:18 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: "Beat M. Liechti" <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] drm/msm: drop the CTM modeset hack from
 msm_atomic_check()
Message-ID: <k4vsxzxia26d3qm47t4wculy5paeozx6hvno4pucxfsun7qqsz@avrjtidk4ppx>
References: <20261101095754.33840-1-beat@softbase.tech>
 <20261101122943.8155-1-beat@softbase.tech>
 <20261101122943.8155-3-beat@softbase.tech>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261101122943.8155-3-beat@softbase.tech>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXy637Uv7NOANB
 sKiD59xhVTuF4Xxn87tJ/NNq6w6vrhbpJHJsG5xaBmXcA+CiV1GaGqCMn7b574eFiMs0mQJiIDP
 655eHkioZ98wE0fc4z7k6lilUi8CWzz84xEbfALxQSzRmIzs5S1sHH1U+o6qsmDOA8Z5E7fPzcj
 l0vCr1YwW2NR3DeCXU9Dswub/0frUC9AubPvNsdO8EmftsL1OcSKUH8in2243f/UArPQdsx42+9
 XXNaWhSaLbbSfxuQISotHgneVb40rhmgj/n1yyp3TTf8zNMMYSTUNA8YGoCvsFEG95XhsBJumQ7
 bNJpc+y/Y50dtVuvCjA1ltN8ySEfgBgn4V5aKJWvWcSnQkh4NplhuN3vHU1+n4JB6XGo9PCnpbF
 8OlG4+On5zNGa4z+mhFIkXZWwc7t0oz1CoynPiFupEMyWFURVf10ILPa01Lgn53XaREi0epJogK
 r4xkXM6u2OzkRNNvy1w==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b1544f6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=J3dXz60RvATZ9Ja-4_YA:9 a=CjuIK1q_8ugA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 76FRFCM22sqzg80lb5d6TjzW_JnOqwN5
X-Proofpoint-GUID: 76FRFCM22sqzg80lb5d6TjzW_JnOqwN5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXyxDfOHh7pYAL
 Jv5fyjBIRBkMhhYrvYLQfKwDh77Xx7rYpU4ufkWqZM3YVZ25yuiFgKJTQ3mXVcd3FdsIv8lzUsT
 jqXV7W6xOM/0NOj5YwSMeo2W8naLOiU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Sun, Nov 01, 2026 at 01:26:58PM +0100, Beat M. Liechti wrote:
> msm_atomic_check() forces a modeset, and sets allow_modeset on behalf
> of userspace, whenever the CTM property of a CRTC is set or cleared.
> This was added so that DPU could reserve DSPP blocks for the CTM.
> 
> DPU is the only msm display driver that exposes color management, and
> dpu_crtc_check_mode_changed() now requires a modeset whenever the DSPP
> requirement changes, for both CTM and GAMMA_LUT. The generic check is
> therefore redundant. It also forces needless modesets when the CTM is
> toggled while a GAMMA_LUT keeps the DSPPs reserved, and it overrides
> the userspace decision about modesets.
> 
> Remove it, as the FIXME suggested. Commits that toggle the CTM without
> DRM_MODE_ATOMIC_ALLOW_MODESET now fail with -EINVAL instead of
> silently becoming a modeset.
> 
> Assisted-by: LLM
> Signed-off-by: Beat M. Liechti <beat@softbase.tech>
> ---
>  drivers/gpu/drm/msm/msm_atomic.c | 17 +----------------
>  1 file changed, 1 insertion(+), 16 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
