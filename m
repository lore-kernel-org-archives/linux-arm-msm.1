Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040885;
	b=of9LCyxAedc0sMKSJDuk/N2qvcNmJ9sJL7C6s1LUO3BwQUXb7hrcBZ15+/3csvd59MQp
	 FxiAbSuuKVfELISbw0s61C/PLbraW69iRxSxhEaO3XJKcl/4HENHHO1R4RGBl2XVazG7d
	 eNLnEai+jCUxIDRoVkWwazSGoweMFIThY8dn5DwNvxfxXzf0VL8gWqiLVZ0A94F3y2PLf
	 wu3cp0/CO4mhgI3TK9dJsA/t4PKO8n7CtIuV4g9Gr90ci4Q6+QwdRBUGQh8RVSQn6iki3
	 OZ188IJSxZJkRMLUDCkvjBtZQioMr+LXtX9p6mxlFKpWUccUVqiLsotkQXxF+75Jccg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=;
	b=SxUbGJ6UFsXAXUXh3LVwkUOyokh8e7mrGEShJsz3yePcvKezXx9USlEzsElpHs0V7XfB
	 18oESmsyYI+qD8W/ncEJS+696a1CY0GtlYNFrAMuaC4GzxrjwNeBgXZu6c1relXFJ+OcH
	 jcM9lIYD2k6+9j03ujKvTK4U/Rjaj6yli5zh2wpil3gmUqE1yGW4A6cDykHoPQyMXt8zm
	 93T3EIadCzlBX6n6HIF53AjGKMGT635TepE3qyy2/+W/846hsvTxNfOEPIYsHz3DcAPbz
	 +hhySPg7atpnf5oavPmWJogmd/limGIxNHtoQAoHMRuYmVOt6ZUV442yVAyfBYyqfmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBVdu0Sj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPvTjJP1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3CCA606A325
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3CCA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBVdu0Sj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fPvTjJP1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3fC61431368
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=; b=TBVdu0SjaERCjUos
	BRjc3OYxUOlhGEiyBXC4Knm2WjwqVxcTPpTeK8qVSdmd/aMGs3OItCGGgY2UN96g
	g72UeTjv84PYS6JLxKAMYsxrhZOrDYVUZ5VlJvFNMFnYr5IX38JcDBvg8L1QJ2Ut
	9WbqhnrTWZ/gyTW9199grGBzZ+rGYlHUgKSg50D49RLkh7LJUCJdMUg82E8er7Nc
	liVtyGIN6MZQ/vV1HOYvWOcVGmAVbVV1SGhE8+tnsarfQUqPqX9C6HLN5AII4hoT
	d1T2/NAK0xHtX8ffJjDouRiqomis9Q9YK5y1ZK50EKI47GAXGkQNeyPIHiIypMrs
	HjeTKw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drg14-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 12:14:44 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cde9044a96aso6720464a12.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 04:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040884; x=1796645684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=;
        b=fPvTjJP1YjL+DQxavPNxqDfaQjO5k2Xn+3BQ64IajJARqBIAnZVED73pn5uFSn9ir/
         XYawrJMux1qoUlVZ/ImkGtNCPgmhZx+ir+bgwoneG/4d4y3FpPTiViLcrp3G9BnHxk2C
         BHDzBWN8s51F6eBELb8KBYJDiGFFARJfy0ufumhBU1e32iOiS5/ISnrxzUha0Va4pnU4
         peRPjy781nIKRekU6UoPA6MgNeMdmPva/TJH5ZuoxrTO6sDaVLLBKMAG1dwcY/iakcgk
         fuQX6dXABgvzLoJzlfCGbaCOn2pdss6ii+DhwKKiAorHWVIILjj3fUvLvCn8Bi7TY8G6
         oBcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040884; x=1796645684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=;
        b=Pq9pTxRzaTXtHsHyth5HqHEiYA3YSu9YIY7gqBFq80TXcC+sSCk1/cT94pJITRnlP4
         X9TYnFMUlLEzQvGVotLuJdlpXu/zGvOMoG9oyBBvQ6awanpaAgc2BLi7k6s/oWTeTPCm
         EmbvZuEDBt4r/0LPAqbP5bAZpHPLkwv9+n646dMRgJw4qp6oWvq+WqNReRG9Q1QXL2LF
         8JSp8fpzqEMSETtzkNSc8egREoTqqTUk472Sj/Rza8bZWa7zhScLOYli+bsLWIXDn8vT
         eJyWd15kgEPqMy9O/uOLLWwmsBOWx/a7rTdd8pXpnjaVBMccEqvPXUdH8bGjv7FwQ6fU
         mIYg==
X-Forwarded-Encrypted: i=1; AL+hErEqpTQCR3aYIMeTkFmtqw8E2GRnOrwomw5o1ifGa0g8/m2CgID8figtHtTUiplojZSuTbl5/q6hxYSkREuH@vger.kernel.org
X-Gm-Message-State: APuU4Z+idH3T3m9gtJEOGTsQYGyc5Xwzbjhs1QFRluct2MqUg5jO8U3b
	Ul4cY283lEwTggIsukua/AuTHd/0TYYGfpYtdV5G6heRErmDXrNoKB0SmVOwaRGfvldiEVo/IIi
	lRTpzxqIn2ujVlRNOtkQdQsvw3WMDtZ/Vz9YiUaXLoxte9Pr+IouDLX0M99wXYQmv0XYN
X-Gm-Gg: AZFdTZchjotAftXlH3MNqICQ6ghlrsL92ARcb6PKFASBvvmyQXT9U6+dd/QT9SB68RJ
	tSkpAOGcVrAIDK5NzsKCHDCIOlpoXIqaBewXcZk7xy9Z1PLFkWjTzB/WsDlXZee0jZXGLtlBafi
	d0n6L+j71sUdQ7AWGrJPTivphTyYWoIizVEKIXCa/T+SpCrMcA7WwHNTHeyJb/RJJj/suER+sUz
	iOyN7ATY3n+/o1N1teVDde3xUpCYd/T0ISaq/mvNqv/ORBqLcHnymCjjcOSp8YmfbjdJc0/A7z0
	NgW2eWLAIQXRl2mu7q0niuwQh9YDNsMhvD0Y+4L0JVjj7Kf7iXcUjJ80UwMIjSGRIqdxvJXqzHx
	PUf0oXuglFrvuswU7Pt5/XboI4YON2Wum5Csl6Z2BHGneeylE0Qy0FlbG27MVJ//uyRtessvulh
	VBUuSkUkt6cfktDkQl/lexkfUbp5lXXikk9zbpbJw9u/epitIekk/0a+Bc1VjPmILgr5XcMivGP
	Cw=
X-Received: by 2002:a05:6a21:6e4a:b0:3f9:a1e0:a2cc with SMTP id adf61e73a8af0-40148dcb973mr36129818637.4.1796040883519;
        Mon, 30 Nov 2026 04:14:43 -0800 (PST)
X-Received: by 2002:a05:6a21:6e4a:b0:3f9:a1e0:a2cc with SMTP id adf61e73a8af0-40148dcb973mr36129789637.4.1796040883066;
        Mon, 30 Nov 2026 04:14:43 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde84cd5ed8sm14437785a12.10.2026.11.30.04.14.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:14:42 -0800 (PST)
Message-ID: <56138f89-6cc9-4fa3-9def-e8075ca72659@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:44:38 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in
 qcom_ssr_get_subsys()
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: rishabhb@codeaurora.org, sidgup@codeaurora.org, elder@kernel.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130121001.799528-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261130121001.799528-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: -JZx_5rg8cgRYkxsLMWZDsGBblnU_jPs
X-Proofpoint-GUID: -JZx_5rg8cgRYkxsLMWZDsGBblnU_jPs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX1DvU9ZOPyYfk
 XSIt4+UX+4VwjxW1wHZrEFwN9jfpZA3l/cza6xh3HVvPYO8F1JRkK/uHfUDXJo7P00RBys7ebNB
 qmc99EVKCHpn3iq4ptSTRGVBtyE3ntb+d/+Rf+jeYJmsQjbZVhiZsNVoczbtuIWZYGmMtyYpJSZ
 amI0AX9OckMYGtiko72i3A3OiamhKI0v9noRuPld8MzbOoIE2ypGsX/e2ktsBrIKbSil0QY7oKN
 fUc/qvZC2+Ed4Iv0/jkLLrnKzuwvvJWedGlAHgG+VXUWVyahF4ZcanbL2eEerRsEVztxm9+kFzi
 UbDrZ29ahtBdokywDavM51nDWP/p8r4nIcPgNb77IXcwgbJ397jv0azLUTbi5XVoHoOjylpz7mW
 Wa3hP/kjwkbmB+d/q6Tyhjq26d3loGFnennX4LKFs/rGlmqqK4rsCxuNeyga3UnuPNzU6T+GHlD
 Gb6IS0OAPLNWp+hU4Xg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX2TdHKOnfp2GT
 Rn9WAyByyUOOQQdam52adB06rrAoxvDmuC5gIzyJDvUW9sVHegQzkVjc4oKKaABNTqlHJucY7SZ
 I14tGeaXOwnUDdxOXg1CcS+rcpquAhY=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d68b4 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OEli1cGYk8QcaxtvCR0A:9 a=QEXdDO2ut3YA:10
 a=UzISIztuOb4A:10 a=QYH75iMubAgA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

Hi,

Sorry for the noise, I accidentally sent this patch twice. The two
copies are identical, please ignore this one and review the other.

https://lore.kernel.org/all/559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com/

Thanks,
Gopikrishna
