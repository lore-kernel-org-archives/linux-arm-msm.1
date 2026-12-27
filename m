Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336557;
	b=HYh+lLDPssMbAJzEG94OIudsP3peb+T6wwg+fGpBqUt5TO3Y5t34CuKyJd0cmqm9kU+e
	 z7JQQX/s/XBDoDJL9isFUufPUIgEHTGUmjb8De5his+TLtrDGJnkLYkaEUCgB5ptRmFUZ
	 s1dwHRdJnb5f/0hyeUyqgmHE9qT4qstd45hvJam5p7tN/Cx1YeGMJL0dScKPCR3tnC3m5
	 l+AKIqHIstnukNUVHZ/BAmbTRVAdKPNgG8sXqwh+yw3RiMXIJNE6tRrawAk/hHY8WxFxV
	 rv0jrh6wsxhHc+3XfAfH8UNHWrAH6YQay7L2oCTNtFaemoAcpjcYZ1kEBy4AD2bAtSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
	b=hsQtdGR3xBw0AU0nZt7T25oywV2WFZwv3/Ytl0MoZHGnCFjvveZu/3fVCmNtLp6KDOS0
	 6yxCEX2SGII70BS0vxETEi3+JA7TI5cSHir4EXfTA4ZAAhvb/lY0bdX6YYI/cOrbbQxdz
	 GwPd4fbY4kp4z+mt12Rs8SvX0J6fJltSgfBCgXLja1SHu/6G9rCg9C7g0QKBldAawDvuo
	 DWrPEO2SNzUu1BiUNv26MrColB4lm2JvBaDVPOetcVeFf5FgFU/oCf8lTSvXUMsgzk42k
	 Ccz3eOOseorMV00+mn7j8Xu1Ib4Qhm9AkrABFQ6e3Ph8kH8P3cQsRKy5IegY5K3vFRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f7/s1vmb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CF1606A31A
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 01:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8CF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7/s1vmb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0kDvR3519133
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZGjKb+lqdHe/NxGWFIkW2HaH
	enNGTEIVmbtEIZBn/tk=; b=f7/s1vmboHJhTjGYgdU9BzQNFmmeGdJoTf9XVHho
	VwlEOWr6gHMgsLtSHOVks+pygrbCHpCXsokQ4TU7MMrkQmjufDIQVzkxzpxVUxnx
	N40VOHV/LOeIISU7iAN+oSpJxiWhs1Dd6hOC5o9kNA6Ex6Kzlnj4EzCFUD+r5hlk
	WkLA5zWJZ454yGovGtTZD0VywqvwJee2qe+rrpWGGWWwrauAy8tI8sNZNuXeIQYR
	QM67/nF8BAlvZcxGubvvIdFqkuuvAMzxeXzB0H3Ryx83Yw0iZ+w8GbRnfPPvRdXe
	YJbIdvXP360kDHLKtBI9ndvQk2T05Z5b0tJjobMN4x4czg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrhtae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531f865af0so816572085a.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 17:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798336554; x=1798941354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=WmyV8kRAb8FCjfyY53BiwvPMTmgBigK9pAbPJgNMxdJP2IyQtr8iJN7beLglL3xOEI
         bbxNcRIxe7mtD4o4LLNuC/7IIyEzcxy8adiQFpXOiWGnXPXpERzje0cy3h0nbfOsAAii
         /pbFgkyFOXtp/Y2K+HSEgtDquxbmMUZKW/HDcm6xMkXyW2Im4+pXb+YhRDiD/lyV4Fc1
         OUn7HYG45ovnlSmwuVOAEG0t+sQGwDrOstYG5M3cxsaoxQy+w4vy6s3cFkMKPKZjES0g
         UOAgKuZ/OhZb+RPD5c3k9FmxnoaSbEg85GcPo+JnBFGZkHixhzC5+F/jwz8SLkCumlpZ
         l8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336554; x=1798941354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=p2qKITOVaTCXmjFNigHxFrutPJGEv7gKXocs6nvNdmT5NXGva0cI3o7lOBGQcrjpUs
         EzRzYaZinE9SaMe81TYCYiNOs5b7KiTFVX7X7gsFpRggyCaj6VBMS6yp0gScaHfbmvwJ
         L2ECf53R93QgFc9HblKyiBYJjg6+QUeXYrgtKyKdHIfA+1XTAiuy28mqEvQwlTb5GpHX
         lBOF/guUq9vHI602LUU1WuKFBgYdgmEcjC18ZuZ+oW0v3y94IqZgm9zbHTiVU5cTHh6F
         nXvT48DNVcw7HYnWpOXffFRWdr52Xb/kQRZc6U9TJGwRCB89y4Rq5ZVzf5sQXRL5jWvt
         04DQ==
X-Gm-Message-State: AB4q+uHkkSA50WfaQBnMbc4Oh/XXQlYsPtjTu2szIzrdpP1T5t/lhUjJ
	ked1SBkI5gfzCYq4q7//CMRxKZYP+dOsF9U3uHIg6ydiZYwp2oB78VKik+kxah+APo50BivqTQw
	ZMftvVuk5Izct6j9ZnpBFzJhk0jkVake9c5TjrhBOy+HlyvZm5TiQs8Wjb4idlVGCQyeN
X-Gm-Gg: AZFdTZenOVX+e6vwiGPn784V5fH1TNykFD+deiCu4KcbyKdUitoL/gPQOLlHYAxcSpq
	LgxTuAe3nDTTqBS7YLzHUtsAKMSz3An6a5tF2+PvuJG19ka4I/aQ9QAFDqvIjhSPfjJ/A4PwEw7
	YBBBxcFi62mI/WOMVMBct8BkjpgCKed7v8yFidK3OGcXh7xD18Ni7+Uzlc5ZWonJayj6OFdwM19
	oW2a9VjaunUTtZGkTTurdcRTBXY8aB85+xAVsmQRL2sfm/HTz+eyPK5lG4IOYIVXYq29/2RicNY
	4NAO2BvFLAOlwp/QNOfETx7i449aHGdsAY0losMjrW+ITL9T6gL3BuMgwT3wHj4oO7h9BvKSNkL
	ni2Kz4RB7dseYr/Dt38aSu23PjP03e1jyGd5EUfVRO5hj5cBvz6a8+u/BNMULpgfJrOa6F7RAgM
	Xlce66bbeeAr8IPSrC0o0IDSWv8Ynldp7ENUAaUMgqOj3T6KCySV9iDcgEa/pxQkeCphPdcVNR
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959127885a.74.1798336554123;
        Sat, 26 Dec 2026 17:55:54 -0800 (PST)
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959126485a.74.1798336553618;
        Sat, 26 Dec 2026 17:55:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4395287e87.6.2026.12.26.17.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:55:52 -0800 (PST)
Date: Sun, 27 Dec 2026 03:55:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
Message-ID: <zrqlip7em7ey7hv2kt77f2x2hvdcegmsv6whwwa4jcqbxsya2v@qq75llsanjlu>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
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
In-Reply-To: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b30702b cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=7xGhp1MdaaFubPLcB6IA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 5-iONLEPus7xmyrDeVhF7PzdJLp0pYBT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfXwSUNH5f9gJre
 7t2UQ37XRodBK6bAj5voAFZxa0u//zvx4cTm1uJscXdpAq0/NfT5Ud6NyrlR8D9ALL/0LrEQr7u
 gUgkYChs44Rc+gUvOKs+YE4xKL93vbI=
X-Proofpoint-ORIG-GUID: 5-iONLEPus7xmyrDeVhF7PzdJLp0pYBT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfXxSnOQia6+aNG
 KHw5SpwM6h70iVC3p4uOyREve2ERwTYX+a9cK4g/Iq/CRwk3BMsOtxCF7Zodu/Z+bDbXenjMWIg
 adbNbxWyJJYGPzvBNZE5M8lYB6mdqDBfx3yYtKTwsmPihbwu1khTBdXgyv6kXw+p8/AVheKvRl/
 zRrHdUvGCp665Ynf+kmD8N6wIwzDZS5ARk3KFLwezE+DnbBtTt3EMk0x4+kAWqFRtSF/3JNqTk3
 oV0H0Za63d0uTxO9Vz6Zo9hlshbaBejXXd6YHW7+xpU3ZCxQjt7fqSmgElJjdboW/KGSIdL8G7D
 LgN/1RsQlropfT+2cN87H5ymy4LunmXW6iKOrvLcnvMyM/X9YUYJh+JfqyBPXwYZMctfTnuZomc
 s0mrBNsOgeN7jd5GaGjfaSQg+Mu99ubqEPFqfnUcXATh9YgMCqE6jWNfm+KeLockCnSrpgwt7SJ
 oAzLJ9BhfMdHVML+iuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270007

On Sat, Dec 19, 2026 at 01:13:00PM +0200, Dmitry Baryshkov wrote:
> The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
> the wrong address the mux driver fails to probe, the Type-C controller
> and the DisplayPort controller keep waiting for it and the display
> subsystem never binds.
> 
> Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

FWIW:

Cc: stable@vger.kernel.org

-- 
With best wishes
Dmitry
