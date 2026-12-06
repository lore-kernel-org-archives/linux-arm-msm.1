Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553446;
	b=VCZYXZxq+FmlLzM02SKE6C7MdP8vIFm7k+Fqy9xi3Sun1SvzV++Bzlsadbg02Kp5lBpk
	 XhuObbi4XrsAZ3Ar84j2QgmYLKkAXz0QlO4hEVJRLNCsrUjYsGc5NQUJPHNayyqw95+A7
	 AsTRh9ZQHWm03NF8X3i3FaietFBJN1hTqDrAmeNaj4MpQHSmz+w0XL+9GqPxZS/TXg3DK
	 1zK4NZJZ0/kmj3mGibpNE8FLu9fJnuVo4DPbIf+JfqCNdFU1ucdSAadUKaCVuUtKy4KTl
	 JiVIHo9dRMC5rM/qGWMC0ocmdIBCf2gxsIRhPZ7SNXENq9OFtAmNajD4B492dE9Pq1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hp8/BNVJBJi1fzEdlGLl0ITZbZPI0Th5EiLHbsrhbjQ=;
	b=tBTc54slcxlBT54IDWxX68WR43fN+bYcbUIxKuygw/Geiavr/nMzdhuEPgntP1K2HFuE
	 SPeJ0LYIIgKlMhhX42MIQtzhuJ1xq3y7VeTd0FC9St0EZUZWQSqRWeaTSnfpmsvTCEBFb
	 acBUupTveWam+v9mKcoAB7UZpOWbKr4kTRA+eYoJ52Lh1n0Sco+AqM0ijZRwaST/tKfwk
	 gwwBpf4/yeCELKrZaNlbNshcBIIcZWlOkF7ZK2G2PEVHGxS/l/LuPp1Zek0eMndBhQj2Z
	 2VL2geyjapvPdQQo+iGU1Dznpfo8zwI8431j5QoD+EZ5b8qS8vZHcHbMD54pSxxKuGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L//G1VFK";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KOuHkO/l";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831BA606A321
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L//G1VFK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KOuHkO/l
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALUFL4151572
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:37:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hp8/BNVJBJi1fzEdlGLl0ITZ
	bZPI0Th5EiLHbsrhbjQ=; b=L//G1VFKpenYUPcwbtFGt48KHyCTIbcSDHRbdpln
	QHCv/HEpVjjFiK+lI3C7/Pc2rqsPsLKtEZH1rPB+MUtfrLIioK+7w++ot2/VLA9+
	GRbQnlbH8MuV0Vm9jhS4yaZNwaMy2imCDVAjEKgXLfhGHLAvaVNPpRdP6u9kqypS
	Dm7bdAtEZ5xgTeKVYsD2zLPlb0Hop8bBZ/rgveTEkOgM1R2mXwFleAR+tF2REXsT
	9ahvNS52rQ2HwJuY7KEl8+FQPJ3pn76lAZ1AxK4qXh5OYw/d2e5+HgA7/z0GS1BM
	f8gF3xIAx20NDi3cL6gL8XC4cIoo9UM4T/0nSHSuDF375g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjtkbkm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:37:24 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55daa76673aso59661401cf.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:37:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796553442; x=1797158242; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hp8/BNVJBJi1fzEdlGLl0ITZbZPI0Th5EiLHbsrhbjQ=;
        b=KOuHkO/lqwguB1kNY0pcVke+3ABR/w6teX2KDgCvuJJItVXZQctdgKFXw8Q02OhjLA
         IXwd8vVJAJYolZsgWRCo7qAp9QxM8YvW51UpG5oToGxNTjMdh5BaCH+Z+iXzPDekZ6Ph
         vK8Eu6L+Xx3blv40kK8IY3p9u1eH0+WgBzTHIPO4grx7QO+m2Pt/7TWL7GgTyZX3bwP+
         g6JD8V/SGlVPSWGXOkNfDFTCYmJOuJjiKhtIuznoC2hRR4df725Tv1sTTa/gBWC/CQ5A
         XlBVMtROE/Qr6IVqEJh49mjzW14WEXNVhkus+JzeYdl6UYgszsTX+X2AjXRo2m/iKbve
         CZwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553442; x=1797158242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hp8/BNVJBJi1fzEdlGLl0ITZbZPI0Th5EiLHbsrhbjQ=;
        b=XRgFMDYewxbp46mt2jzrbaw+0zoWLvkMwjrDpeyc5fg54+v036HMNPN6k3mV/QB2b1
         +Cp5gZkHCL9OEwMNMf9sAR96ftWeegxM0JDMXlamti1eBqGHEHLbidhFyBU9YTUeNCgj
         QS7oVE3USQo5k3qyFrz42ToylqNknEEc3+GpNuYW4DBs7bhRZxEQS8Qa5WmBkjfuhu2S
         6UB7iNeBhuGeTf5IElZC3DWfL+qaLl7mgWzbHXzdh16vKGmKpFrjU2SNsYzv25CLvW9e
         2hPBp+fVomC04gbAaefKdmbEbCSqKvZw6bYjj0l+ndCMfDKNhOdMbkiAC0e0ES0Q+mrk
         hI4A==
X-Forwarded-Encrypted: i=1; AL+hErE85/VEXKk+czNIT8YrEIs5eXEYVhZDUmwaEH2uLWaMDEtCpwugDaZCFYeYy+dNaZ++SK7BpkJ7LLYYt3go@vger.kernel.org
X-Gm-Message-State: APuU4Z9QIDAITUTebFSHPxZwnSnvgMkjmgdxiNFAkMCJYRBIqyW+dFRm
	UTRqUEFdyip/lsyg9B9fbm53I9Eoqxw10597alUKvnX58jKSP9cPSMzuRUx8W8mIcFhFlCyn6hf
	RHHfO1bDQq9102RcLuaFWb5S/7DjUEWdv5h4eWvDLJktmRPRWCGhpMfA24awf1TpYVJQU
X-Gm-Gg: AZFdTZd9sQj8iO460Afwp+a+wxA4PNT2GR7DTLKnBci6r+T2nsuB00PMn0ByF9BH6Il
	zTBP9AW/9qlyZ+KDm5CR0YK158cnm4SnSv/ZkTGCT7RYOEr19wr90/aJ01NTeyJfG36qVRMZpYC
	R2qzZ3AO7X2kZp1Rum4S9YUaIdS5ehM7tUWhUthat1syCuKbsrlX5fQfc1cOZQPFKLH8JXfZ+Fd
	3s83QXcLMUDjgI4HoF6S95hLAYb6HJGaaBVtU72DbJTIIJ4v/ifQ1e4WbgcHGEOmKeKdzizIIWO
	AK7BddEx7HHuL0euYV8blLjcQgK/4HIYnlaX3UqhX1SZK5dqg21OmxOKaBn6uh4rsXkc5576TZE
	WD6fMN7BQI/jANFo4HHaOk+uVzHeVdYn9lnKLwhqRHDEIhsXWpju8Aeix3vGixgL6wQs6a3jWeJ
	Z/YgwJvkWwbvXi37uZYevsCVuG5Kj2bdWQNfUU+dZdMo5E8IH0QJ5dtA3CpKS1
X-Received: by 2002:a05:622a:4c7:b0:55d:3695:c1b8 with SMTP id d75a77b69052e-55e38598333mr105017731cf.11.1796553442522;
        Sun, 06 Dec 2026 02:37:22 -0800 (PST)
X-Received: by 2002:a05:622a:4c7:b0:55d:3695:c1b8 with SMTP id d75a77b69052e-55e38598333mr105017561cf.11.1796553442082;
        Sun, 06 Dec 2026 02:37:22 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a8a255sm2208155e87.57.2026.12.06.02.37.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:37:21 -0800 (PST)
Date: Sun, 6 Dec 2026 12:37:19 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Stephen Boyd <swboyd@chromium.org>,
        Vara Reddy <quic_varar@quicinc.com>,
        Guenter Roeck <groeck@chromium.org>,
        Tanmay Shah <tanmay@codeaurora.org>,
        Chandan Uddaraju <chandanu@codeaurora.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org,
        Kuogee Hsieh <quic_khsieh@quicinc.com>
Subject: Re: [PATCH v3] drm/msm/dp: clear AUX_TRANS_CTRL on reset and enable
 HPD_REFTIMER
Message-ID: <lild3woa2hzpav34pyw5asuxhgnj3isaeu3c3jiabhbvvjohhq@nqoxijcotdq6>
References: <20261127-drm-msm-dp-aux-resume-v3-1-2db151decaab@gmail.com>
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
In-Reply-To: <20261127-drm-msm-dp-aux-resume-v3-1-2db151decaab@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX9ffv6bBECN54
 yoGr9NsjOyPM3rzUFM/RRFwVF0Ze/I/QP6KfKPXIdclVnsplFvbFSNQXxAW6p48A+1/8+5iMygz
 R8EdgRNDVmnVf7t91hfahWvBd0kAwzxrg0iuLMWttOYQE3K2EnfYU/dYHNFunfR48STc+rcwsqi
 kAAexxevlalc1n5dgGLEpMnL2nV+d/DR0/zMdY/LaF6UA+G5xtE+0uoWmMbZr9PRTVBvupj7Sip
 MymEIvLruKSbDYtLAre4AqDn72N0wpItdcOM7Nf2at7jiOS6HZXWsJtXXN75TUZS2+go6fdBzpJ
 g2K2YYvzs6CQnfOSJTtyoDHNOSr6QQi4g9zRmZ6AniFQ9yoDMUMXDQdqH0ZqFbIlNxJMyxYSZr6
 W0BOPVW0gSNQm87XOwzZJ4XBvd2G98Vr1RwzfRvySliFXqdzz3pctbg8Ewp7R8HTPuCNofXItGY
 oD1krVTRelYWnQI1P9w==
X-Proofpoint-GUID: N3HjPEAWk9BDiJqccumzwPYo6wPCvW5J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXz6rnKIfudtjr
 DS9C3C284F0Q17yxPaLTuKkVjPDPfDAZ29Bc0lumb3xyDpVZ+gmwX/J1XcdzO1kEohZ1UwDdF4D
 Oy/fNuwX6N2kcOrIWILBuJ8en/FbV9I=
X-Authority-Analysis: v=2.4 cv=c4U+0h9l c=1 sm=1 tr=0 ts=6b153ae4 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=c-djrjcYc7DrJ4U3EtgA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: N3HjPEAWk9BDiJqccumzwPYo6wPCvW5J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0 impostorscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Fri, Nov 27, 2026 at 03:27:06PM +0100, Robert Ijtsma wrote:
> On boards using an external HPD bridge (such as Microsoft Surface Pro X /
> SC8180X), internal HPD_CTRL is never enabled via msm_dp_aux_hpd_enable().
> Across runtime PM or s2idle suspend/resume power collapse, several AUX
> controller issues prevent reliable link re-training:
> 
> 1. msm_dp_aux_reset() does not clear REG_DP_AUX_TRANS_CTRL before
>    pulsing DP_AUX_CTRL_RESET, which can leave a stale transaction bit
>    latched across reset.
> 2. msm_dp_aux_enable() relies on msm_dp_aux_hpd_enable() to set
>    DP_DP_HPD_REFTIMER_ENABLE; when internal HPD is unused, AUX timeouts
>    can stall after power collapse because the 1us reference timer is off.
>    Move DP_DP_HPD_REFTIMER_ENABLE teardown symmetrically from
>    msm_dp_aux_hpd_disable() to msm_dp_aux_disable() so disabling HPD
>    polling during suspend does not stop the timer while AUX is active.
> 3. msm_dp_aux_transfer() gates msm_dp_aux_reset() on
>    msm_dp_aux_is_link_connected(), which reads internal HPD status and
>    always returns 0 when internal HPD_CTRL is disabled, and also skips
>    resetting AUX on hardware DP_AUX_ERR_TOUT timeouts.
> 
> Clear REG_DP_AUX_TRANS_CTRL in msm_dp_aux_reset(), manage
> DP_DP_HPD_REFTIMER_ENABLE across msm_dp_aux_enable()/disable(), and
> reset AUX on both transfer errors and DP_AUX_ERR_TOUT timeouts when the
> link is connected or transfers are enabled with internal HPD disabled.
> 
> Tested on Microsoft Surface Pro X SQ2 (SC8180X) across s2idle suspend
> and resume.
> 
> Fixes: c943b4948b58 ("drm/msm/dp: add displayPort driver support")
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
> Ensure AUX reset clears REG_DP_AUX_TRANS_CTRL and msm_dp_aux_enable()
> enables the 1us HPD reference timer even when internal HPD is unused.
> ---
> Changes in v3:
> - Check aux->is_edp before DP_DP_HPD_CTRL_HPD_EN in msm_dp_aux_should_reset()
>   so eDP boards without internal HPD wired still reset AUX on errors.
> - Route hardware DP_AUX_ERR_TOUT timeouts through the ret < 0 retry and
>   phy_calibrate() path alongside msm_dp_aux_reset().
> - Link to v2: https://lore.kernel.org/r/20261126-drm-msm-dp-aux-resume-v2-1-3324420b6770@gmail.com
> 
> Changes in v2:
> - Move DP_DP_HPD_REFTIMER_ENABLE teardown from msm_dp_aux_hpd_disable() to
>   msm_dp_aux_disable() so HPD teardown during suspend does not disable the
>   1us timer while AUX transfers are still active.
> - Reset the AUX controller on both transfer failures and DP_AUX_ERR_TOUT
>   timeouts, falling back to aux->is_edp || aux->enable_xfers when internal
>   HPD_CTRL is disabled.
> - Link to v1: https://lore.kernel.org/r/20261125-drm-msm-dp-aux-resume-v1-1-17f5a40b9a61@gmail.com
> ---
>  drivers/gpu/drm/msm/dp/dp_aux.c | 36 ++++++++++++++++++++++++++++--------
>  1 file changed, 28 insertions(+), 8 deletions(-)

I think this still needs to be split into several smaller patches, each
addressing a single issue. This split would also provide a more exact
Fixes tags.


-- 
With best wishes
Dmitry
