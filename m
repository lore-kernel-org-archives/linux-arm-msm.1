Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551704;
	b=s52aOjedjFqqdffEbV5XhIoAl1HzbELKWgCqhmIPC074ejjjAbXFv8bvgeUtNHO/Qk9w
	 VNlkD1KhI1+WtC2lFxOJMNpCElggVrG3RSBU/leT+eDqTKY+4g/Rh8bVsxfvvfrHOBGTy
	 CNT8xoe8XNGLZmQam7kqk+xpu1+OtOXKmAFCGXxtSo4czLEu2uO5qfPbBgsaX9dbxMdT8
	 CUTADnmYHzJ4wPe+VA5M56s15EUS6tKI6sZtJz0ojw5eWIqaxfJRwb9DYqWG61JOau7Uy
	 urDkTm4KFcDiVqVKigxMNnfgaB1JvWiBHbamuQq7pazZojCgVwgHzkWae7OWWSH1+Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551704;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
	b=yuKp1oKNr+igLS9bbAeRkXRqKNOAELlLv+M+zk/h04YdnvZp4e1YorbM6ZQeEYeQLNag
	 jOHultcxh6nBmh/TmvVwd+yk7Si1AAikXx+uC3RbKxe818o6nc3frx0wgDTbrx5W0PGa0
	 C6K//XJQ5IqC1GMN/C5qCItJWAhQOg9qMjuFh67bl9ZrrZEEfgschZNrfkYMoLeZvMKcO
	 brL2ttnYd0rUBbhgbjiyoRfqM189EsAJdcVcvnqLBy8OOQxYZp/pzfeAtDwaU96h3EB7U
	 HnUi+l1gKYtIaPxtfN3M3SVHrF8NvqmHatDBa9g3J05xUHrfdA4mw11W/C0eLI3ThwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Ib/Jtz02";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VALxa6X8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A737606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun,  6 Dec 2026 10:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A737606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ib/Jtz02;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VALxa6X8
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B66a1b23460700
	for <linux-arm-msm@vger.kernel.org>; Sun, 6 Dec 2026 10:08:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=; b=Ib/Jtz02Z47NOQqd
	+k8JeqJ12j6Fgs2/qReZ4Lh68ALgpdtkZCK+8crmPP+NZw6Lz0zgG+5zYSscAP5J
	ZVrxEMKffwwYGHXP+hwAqvdx1njXr7mnw0ZSzvE2hA4+nacz0dGygfeYW979wAZY
	p8Mvgn9V5nFwAKySM06GZtlqlqCTgdqQKBA/ScdqQ2fCSC2jmp3JoSagE8YMsZu2
	rPR4cEUgeFVwsITp8I2m0QD4uteYdIi3R4zaJcDiBKS/+HggKeDav8DVi7nYzjL0
	WDxlbx9RoWaHPpTQnHBoOmDZ3WKbJCZshGw18YXNKIJmbhFFevQGhlJjb1VR0fye
	igdAtQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs3ajf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 10:08:23 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f26dd2165so651790285a.3
        for <linux-arm-msm@vger.kernel.org>; Sun, 06 Dec 2026 02:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796551702; x=1797156502; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=VALxa6X8ZZB7vNBkmsLAzR9CnUMcgGMhMjrGK9M3zmkAtuuoHw2um4/XJwnLKaG5yA
         fQfmbzxm4tje75YerKspjXvrosCwJi61KdpReBf4/dZmUl4SxN70iDMQQMNUylneyQUj
         B6hlDGE7hRFMEsP2C9mvA4h4A8Gdj3AGaLNjXD9B7l65kBp4qaNLN5ivQoijABblV7CS
         hLb6E96yL2ELVipuPbSaYBDHi3MTIKSdfcmHottOCJhJ+zOrELnzU8fl+JnUDoSUBvfW
         HDEzos11k/+Q8DpqvuIijKHs2dxwmMdbJCtycc2ZAeM/RR0rhhpWAxelyv+v6Jd/wPcz
         gpLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551702; x=1797156502;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7MbRIz3LjtRSyryrOExXlE+kBpRrwcrHRPI0tzoHPgE=;
        b=RhlDf84u56JcxKnruwbnZtAo7WunlL8MnxKSpcKJg/nnuJ0Ht7OyQfGu4wcGzwuOdF
         WOcf2p9T+EaurVECQ0P2jBQ2jCJgT54p+TV/giOX0itxc0m7xnTcEXqSBC2xT+N6NMLz
         ougA1bFZPcRapBjYPOBxbvcpjgjNPGqr3F3ybSfkeUBp9IpqIHSQLKlKq1ZkNKM3sf5A
         8mK2IVI18tTSm9+Sog8RVE62/IX94v6z6rVMhIkoCikO7fu8nOVjKGh2IU4/XKl+nMoG
         kUd7+UC9+8ioScaRNJxmt1V7cv8SQWsctblKHr6Az3t8cKQlpxqKbNIJJHCyi5SgQi0+
         AefA==
X-Forwarded-Encrypted: i=1; AL+hErHa5svBNiNvUsWdTt6wUxtdQdpifTJ0Tqez8voC358IeR6LzlJslwuYR/EEuJHwgJ66CD46giNVia2GFlAb@vger.kernel.org
X-Gm-Message-State: APuU4Z9M5nN6HZKNWqFl3UUyn5vQZ/ZYw2CcvctarBZNZzd9qaCUF6HJ
	xFNt/YiBQLQAZifIaGn/cGA/P6HqM221bEXewPhmz2vWB1+6z91NVV7hdWXKQn6gPO/c09lMCJM
	r0LAWy8G0OqcNbhKdy9hbItCy+YqtdJZxd+MziY63XP6/DRfRxFXTovbinRqXO7n+bK4Q
X-Gm-Gg: AZFdTZfQxz8A3fqDz/I2wmzfgSAmStGVhnsHNREbEmf0x+c0qvNPs19tSElzb6CBcnr
	26cT88BiVv1JSEdq9lks7tm06Eh/PgDUEx36fjvtirv9Q6GTuGSyfCspLqgyAmR3UuqdMKxeHnR
	cSZRwMM9+6VUf+9DHDK33u3Td7KY6EYSpprv0wP7fOLgeWYIT7AbQ0O/AaDTLUDG5PDzQJXx0Cs
	xzftA/Blg+1iJVdav4TVnNBWIWg4gwbASmwhJ4q/J7X3QaC3vxnomRS4NxCAiZViQ65mgeMPufP
	MVAV97aqJpaMX5uRj4WXqfv8F/Pmbrs7w87Ivnh0QIXlj1JhjpoSGSpiRB9xrTLMuakWHKzEZs5
	7PsV2xxymgI81WgIi5crIew3Iz09b2UGDniIjB7VDX+mUoq1bHS4EHrlJPYyGrdISwCE2OKaqGy
	YawfpdV4TIywZAvpBbxaZSUWq4jkrKznXOD9uNu09SrtjTtLNOH4t5+zv76gLb
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113425885a.47.1796551702448;
        Sun, 06 Dec 2026 02:08:22 -0800 (PST)
X-Received: by 2002:a05:620a:8013:b0:949:64c2:1630 with SMTP id af79cd13be357-94a82de8753mr1113423885a.47.1796551701825;
        Sun, 06 Dec 2026 02:08:21 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b01f9bb0c9sm6808771fa.24.2026.12.06.02.08.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:08:19 -0800 (PST)
Date: Sun, 6 Dec 2026 12:08:16 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
Subject: Re: [PATCH v4 05/10] drm/msm/dpu: Add missing INTF_9/INTF_10
 interrupts
Message-ID: <sm7gng6nt32eyhpq3ocbbwdlbjajxeik3lsdpmhhxzolauhizm@xetm7i5jmcp4>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
 <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203-nord-drv-dt-v4-5-a899d23af07a@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfXziH7SUtCwDtR
 ZJmB7AbianR02IoxCWIYxt1RvuIcePvx+1W8sxUwUG2aYyTeo8WJOYY5l8NrpjtABNqQlfOCVGs
 W7xBjAf+m2pHoUiTLO02+QWf1pZPDWbNHhUuKpLftYmqTV5AGM20jk1SfaD9dKL0v+Ai/uCO5Ez
 ojhlMXj86SnjTSHXYrkIlyNmjvjOlaSBj0K9HGZnGNlfdBRUp1uVCClv/Nn9kdQQc2/YZFWAMzP
 RT14R9bxv9MVN990kgCbuEYHmLn+ofCJ/NR/NXgqbH8deWN0tKaaJ+0KkTMP2QYSCJuhG6riZyu
 diBGF7pIUm9ZLKikxPRNwWFln8hPDbClfmARE+RyXa9a55+3sqw1RbUbhhy71d1Hk9X0kEDcF/g
 ELEbMRrQMfet6FPNKlY3Q50c78v6Ha4nV7Z8pAwrO+rOR7UItXynLVbHQw/Ub2wcZX3KC0BdtOc
 n4Ud7kJ7flktgBzGIcA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b153417 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=axwNCnHJ3kynPT85DcUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzMyBTYWx0ZWRfX9jAfFhtvI9in
 Xp1SZjTGyogKP1vkbEZSVYAXXmqjTkFpNibeLLpk7GiV5Qw/KkS7cI7TM7C18bBpdQYnD2DOdrt
 JILXwFyKZ3Ig+5WbQ00cmGwp2HtotKo=
X-Proofpoint-ORIG-GUID: i-xaCAvjjHHwh5VBc6zWV-nTMXeRN28T
X-Proofpoint-GUID: i-xaCAvjjHHwh5VBc6zWV-nTMXeRN28T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612060033

On Thu, Dec 03, 2026 at 04:06:15PM +0530, Nabige Aala wrote:
> Nord requires INTF_9 and INTF_10. However, enum dpu_hw_intr_reg relies
> on all MDP_INTFn_INTR entries being sequential — MDP_INTFn_INTR() macro
> computes the interrupt index as MDP_INTF0_INTR + (intf - INTF_0).
> Appending INTF_9 and INTF_10 after the tear entries would break this
> assumption, causing DSI tear interrupts on existing platforms to map to
> wrong interrupt registers.
> 
> Fix this by inserting MDP_INTF9_INTR and MDP_INTF10_INTR before

The commit message is inaccurate, there is nothing to fix because
INTF_9/_10 were not defined. Please write a correct commit message.

> MDP_INTF1_TEAR_INTR and MDP_INTF2_TEAR_INTR, keeping the sequential
> block intact. Add the corresponding register entries to
> dpu_intr_set_7xxx and dpu_intr_set_13xx.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>  3 files changed, 24 insertions(+)
> 
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> index 142358a105c5..7b8a04f8d209 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h
> @@ -27,6 +27,8 @@ enum dpu_hw_intr_reg {
>  	MDP_INTF6_INTR,
>  	MDP_INTF7_INTR,
>  	MDP_INTF8_INTR,
> +	MDP_INTF9_INTR,
> +	MDP_INTF10_INTR,
>  	MDP_INTF1_TEAR_INTR,
>  	MDP_INTF2_TEAR_INTR,
>  	MDP_AD4_0_INTR,
> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> index 0e65bf5ddc4a..7eccb4d2c65e 100644
> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h
> @@ -226,6 +226,8 @@ enum dpu_intf {
>  	INTF_6,
>  	INTF_7,
>  	INTF_8,
> +	INTF_9,
> +	INTF_10,
>  	INTF_MAX
>  };
>  
> 
> -- 
> 2.34.1
> 

-- 
With best wishes
Dmitry
