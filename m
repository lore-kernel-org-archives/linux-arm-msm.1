Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253513;
	b=vqXzShUplgS6EF3i5Fiiu7F4P6cbKK07ixoCuyn1/im6xpjJaPnYYlRt/WdLO2PRU4xe
	 BW0ektCL7d0s1H/S9ETwEns/LUUoFaYlO6w2uP8CoYHhOMYZv7M7i48DCmwr1KP1S5phh
	 Zphas10a5A1GQTWRONsD4qRueh3GRarg1PscveiJblmn7Pag0fvZ36TZ0l0LgE4XgJh/v
	 xGKN4yToqLZIdaIXCtmTieN9p+32xGxohKpTTfmyGL5f9vTZ15c31n2IGUpHRENyTuSRv
	 F0KCk945OEuWgVTb86UK3Onb+fZi0tk2lgC9zHya9FgKu+u06IXYy/J2qMVZLbtnAVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
	b=0CI8ex+mFIzdkgstf/mqbQ/gUn5i86B3+KpRV8N7BEQGUMnuWZ+bhrdpu37PzjUXd0Rc
	 R0SrTcqGT0eSLLpzNB0afEmLJvtDH5GWxB/pQaxn+a8SjtQbVPW5TVomH9z99l2T74s68
	 0O/EJh9Dy+F/G8qZAevyb+JRIT44mwauUgypFq6wWTotFZtsxE6u3G0/fJU6CZ695ezVo
	 40MWcYdzvDWY+EgxSXRTL4Id3Sx1FXFU1VDesdSAt04UprzHC9tM6JrhAGmQDPCeI0jOk
	 n5bkFpJlnt3n3OhQcq4QL9a2YhnhVu45yhsHEBVcKQ7wmLOTgG3t+zZ2vJIAGCIWQPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="pn/PSErv";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHlhNHPg;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D46606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:05:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D46606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pn/PSErv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHlhNHPg
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BECo9GN2988648
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:05:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=; b=pn/PSErvMIQbcRxh
	QyF/7HyiVQqHTjhBpK1YWj+BIt5OMhMfONqnddPOKRHrSJEmJGHB3AIK5LqH5h17
	hIjiKa6JXZ3hxlZrDPARDJ/zhX39IhEKaT6eSX+bSSuVsiGsYX8R+PM9E4X3mIFq
	bWDLkwb2qIrx0bPzHnzHDAKDnqtCRUztXNhHKNpKFI8531Q/XH5De2SsJPRiY3lG
	gwIFmOjuyB+hgYzWSDZm231kF0Z85N2L8SFBZOdtn93/Dtg9TkpCbOORI+vvmLw6
	gaRu2P4mXNaiaI3dBW3qYS2Bogv+y660RLesGJ5vg2+NqHNV6TGitCLg0emqlD8n
	n12E1A==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfg1hh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:05:10 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-99e2ae86687so40811241.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253510; x=1797858310; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=IHlhNHPgekxVprwNCZJ+FZPwLoDGN3L0r0gAijQbnoNA+dhgHyZLPY99gjnJBkSLPl
         Zk3twuL5fu88wnb14dyzIxAqj8PkvVM1eRWL0W5RmIVd8r2BGWMBTCW0WBp/bCFkB3Bd
         ihT/OVeZU9TE28x5XJGYuEGYeKErr+WEz/108ENhSjb6FJBXF0ggV6iMqI2RbnNrZvO7
         sS0ojMflXzMcpqBUp5O6sbtH2Fa0RzvXgGt1DE9tWoXbfdAMuQnaCvYJfFsIwLGDsqIl
         r+YSlGmquFXEBRfYA4ASKpnAR94TcSha1G0zbLO75XjIHGYgWdCVrnm674vuMUgj4Rb9
         ZCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253510; x=1797858310;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHgV/QK3BDmrtVrXGTEzpSTyohaYYUSgOyuatOH21qI=;
        b=uimJi6vj0fMOXCgcZcdhvZVoGNLwSwoc7LSFRzODVQlZ5ihEWlCo+1cnlHLWP3GLai
         Vr0FIY1gkf6LE5W1hCAosXBFkN69ErD/VMQrp77seLTvbF61FDUOUVXCbDbXoqpoOHrd
         hcj3K/9NURoUTNHow5nznLiX7rVN+Wl/zAOSN/Us0fbRCpBajnXIXmQCIshRNppjvx1Z
         X+IPa/Rv5K7t5VqRRjsOS/E5JIU6K/zKtJf1AHuoeVxDFLHD7fV2hyKx5qlzcxURU+iv
         bmjIQrEcMdRL+YP3G9pfgWnAmTAGAiyobj5eAeGcvhLWsIfPh7FTGf428w6p8hWMmmwO
         Jr8Q==
X-Forwarded-Encrypted: i=1; AL+hErEidCPPJdLL6J0njKkmjbY4uiqw+q5Xal6T6v5+188FKZsku4rVjSnA4bGGD7KBzkSxemYAg1GODsznfhHB@vger.kernel.org
X-Gm-Message-State: AB4q+uG1mcik2DQoMuY2F2SwPeACDFVD84/2L0rr4xz34dvZ8N4fDNwX
	TfZ1d5ijb5x12pmKh2Dz4eUmVrj4Fa1kaxT8szrAwpXZd5GjcTb9KeSxmWNppE/XAryhRe7kWWO
	XHlUHU98FgiTDqinPua/zQ8FxsiP9h0u8O44fOg/UWZ+dryk6ZhWUHV1kUzFGMGUgzBQB
X-Gm-Gg: AZFdTZdZTkI8QX7haGpW1g28RIntP/eeIimL/N8RDFznziEcw6a9SfA0qP++AWQPVqz
	DtmRUNcr0g1uVZ7aJ1zpkJNjLrV6XFaM27trQgzB9+eoVG/GosZ0813nj7JYJHF5V4MQ1q9axYx
	D4UYOcDFFvfFQJ8csVEEZqlC5YILb9o88ETYZzALd9y1Wy4yN9SDAtR21QMTv3LCrEr0UULbNrq
	mCXM0fpAdX8RW/VCLFk+0XaEvqeOQUoCh8Sw2EJVTAOk5xk9JJyzbpl1/396auGxtxXE/0NitnS
	fFJC6zq2DBeN1gjxeqn7GKieR7iUG0Obci65j+kXPO/SFCcnpy1emut0CVo/vY/U1S5Um1LazGW
	nj/LmNmEoH/kGXDnbmiStZoUNkmx9owZNKkXb7Qb6mmLgusGqNhJfRl9DhrMPMf4qeZYtnaM=
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770501137.2.1797253510121;
        Mon, 14 Dec 2026 05:05:10 -0800 (PST)
X-Received: by 2002:a05:6102:6315:20b0:7db:2865:f44 with SMTP id ada2fe7eead31-7db7c32c8fdmr4770412137.2.1797253509535;
        Mon, 14 Dec 2026 05:05:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd13e1sm1316190e87.58.2026.12.14.05.05.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 05:05:08 -0800 (PST)
Message-ID: <247dce5d-45f0-4854-98c1-d3feebedc735@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 14:05:04 +0100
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
Subject: Re: [PATCH v3 09/11] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
To: Victor Mora <vjmoralesmora@protonmail.com>, nabige.aala@oss.qualcomm.com
Cc: abhinav.kumar@linux.dev, airlied@gmail.com, andersson@kernel.org,
        conor+dt@kernel.org, devicetree@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        jesszhan0024@gmail.com, krzk+dt@kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, lumag@kernel.org,
        maarten.lankhorst@linux.intel.com, mahadevan.p@oss.qualcomm.com,
        mani@kernel.org, marijn.suijten@somainline.org, mripard@kernel.org,
        neil.armstrong@linaro.org, quic_khsieh@quicinc.com,
        ritesh.kumar@oss.qualcomm.com, robh@kernel.org,
        robin.clark@oss.qualcomm.com, sean@poorly.run,
        shengchao.guo@oss.qualcomm.com, simona@ffwll.ch, tzimmermann@suse.de,
        vkoul@kernel.org
References: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125202615.74643-1-vjmoralesmora@protonmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: b18h-18xG4bqTwPr3tTem6vVvuU5hemZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX16qEKN09IuNO
 LWutdnB6tBoxCwfBk/r+5HPtKFYOSEEBNdnK95HySa3/fcjImM+EGvdAlOIYtxny//UEFgQuAgW
 9+vaKQbwJuJ+t+s9+UnpIqbjFMal2CaWdqZcW2mwIQ5sCxzCmt6a+ChS/xRwuStyTUKOE70AP+L
 2oZ/8RTwwFp4w9DCVssrxUEMcTVSGYDcZmCZ1PuzQxvYOdIlQ6jVk6HZpzOIc8WJS1OGwLTDKaT
 f02KiMhCFaxL7sgixgRss82WoQMQujcp+/xQO/Z5c1K6JKjOTrJ0Q6e3cFyh6a+wTjmbf3pUg7O
 T7qhu3AF4BIl0WsFGN53j2Kzf5fQpa99lnfQDu5/nVXusFcHl1quG7mBIIkrAw1XiwIteFIDm3c
 hNl6zeZu+CBwIParbo3aPojWAqWoYRGj5sVseY8nXgzslM/wrfp3JFqlnXsZVSZCHtyEj022rYi
 g4ktJzwepreNA+hZvNw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXy/jA1S5ijYuf
 eQvH2Cbq07XRv2CnOcPkgnu22fRtKcKB6LQEmJ8gmXMxJxvRViaIDXp4XdbEiqPMuoyEg2WL6t0
 aVfJvXH2CMt5fmtO9OogQGh/C9BpvwM=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b1fe986 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=yyOWszR8abhIm5sU2DEA:9 a=QEXdDO2ut3YA:10 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-ORIG-GUID: b18h-18xG4bqTwPr3tTem6vVvuU5hemZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 11/25/26 9:26 PM, Victor Mora wrote:
> Hi Nabige, Ritesh,
> 
> On Mon, Nov 16, 2026 at 06:46:48PM +0530, Nabige Aala wrote:
>>  static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>> @@ -1087,6 +1124,8 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
>>       .dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
>>       .edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
>>       .ver_ops = &qcom_edp_phy_ops_v8,
>> +     .phy_status_reg = DP_PHY_STATUS,
> 
> On my Glymur-based laptop (Lenovo IdeaPad Slim 5 13Q8Y11, X2P-42-100),
> the eDP panel only works when the PHY status is read from 0x114
> (QSERDES_V8_DP_PHY_STATUS in phy-qcom-qmp-dp-phy-v8.h) instead of
> 0x0e0. With 0x0e0 the panel stays black.
> 
> Could Glymur use 0x114 here? I'm happy to send a follow-up patch on top
> of this series if you'd prefer.

That's funny because the right offset for Glymur here seems to be
+0x110 (DP_PHY_STATUS)

+0x114 is AUX_BIST_STATUS0 and that register doesn't even have
anything at bit 1, so it should always read zero there..

0xe0 is definitely wrong

Konrad
