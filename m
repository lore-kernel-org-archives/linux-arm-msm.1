Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588438;
	b=fV71tRqoayGlbS3CeLAB3SJKe4TzLFc6p1gCTuuBi5EgTkZYq13HF4TKauPJqMnkEn1d
	 YIK3WlDzjQ8Sx5vAFDhKO6IsRWNYmWaNFPz/BWRjqBOT7zFherd4nILnbOIqFgFtBChM6
	 FUbIRpsjpTJ1rP11oBzS0hUd9NLonE4jV0fBOfDIziH+0JACv6Cpb6+NtRylHHa626e0L
	 WxedXxZFT8cTLlohG4eJDNxDSIW0UlXLSfS0XXJqGYGqLbJKinGn78L40W06cTNO2JR4c
	 S4lIHIzWGBEpgw36P7SW//U2ZbsqoDTeAzW2ijNiKe42cqTOyJYS0sSk5t6EJOImI1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588438;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
	b=RsppcJbMKX9lTdDOluW7kBYNOiW7n8NJlyNI2GOXn4j3yUQWJJex1uR8aU/J5aKnQrW4
	 8f1vkdQRv8+IVZN+K+tKVgm3SwFsUoLI6a57vyRCO2vZxMH57dpcy/lEp4S7xoe3DUEL+
	 5GpdPTuC16VoE+/EgxY17DORjpINDzXhlL8nFwORloynJqz9NNghzFSw/u0x5sULd8jQV
	 GQr4tesxFiGrxlnjHOhgP2n8WedTm0Ade7NBDgZBL+Y5aObtV/YfGMXTh5vFPjsZP6btT
	 wA15ln38XxHcpYeMHNsDvfUpt8BV4Anp2LcWOryUbwMlrhcpweGGhhNydu/rkw6qySg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cBx+P3/y";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F84A606A332
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:07:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F84A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBx+P3/y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JMJw0r1x
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QIFe2017003
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=; b=cBx+P3/yUJ7sWo6Q
	sauD3iSsk0BTSjMS/OyVwadID+Zz9mh7uWrIuTfxAGtXFH8PBhHOkh8+AfkDsJm5
	sY0Au8yqrVI86SzetlF9I8uBdbgCn/kOKqDmndx/e2WSPf5OyCtUpriCv2U4sMc6
	LaT7/bLB3CLH4OyGaisI2YpXS2/1efIk0rhtzm5Tam5Anlty3BGK/M3qo1uMFC3n
	Pb+k9keI5umRhK9s0Z+XLSCUin8dOnS1qbJ6GCNCKBA+hGKO+5sAymKmmfQvqPEn
	hGREcMx8+cSXs2i15x4tyFGJRUCftUx9f4eCuxzdZSaWDJAL+4uwGCiENj1b/HQG
	PaKY3A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab43c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 10:07:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9618804bdso1775010a91.3
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 02:07:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588436; x=1798193236; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=JMJw0r1x4Mzlh7px3Z2/d6ZCo0mE8mw5TonU929qJ26aE7DOaQIgtH2WLOWhtZIKeC
         fhcsSrcbcmKGAN9ra2t+1Jwk7kbHBdlSbuUDVdiPU15GifBenjAWpFow0WjUAE68ZDhT
         0RKIykKu/8ICjQrbFaYYMK9/b6GG7cb+Zv/0FU6ma5DeIsvM2ngNmJxK4hilI35juB3o
         Qt3wY/DIgx0pL+9xv9C2bzXrEuYeNzG1UpGkkeL/pjFxxdKi6YbhtCGD+j368BfQXD0M
         0lDn8mWNURt8te1DvSXyNUrrmeGCw5CT8crRZc9w9feZgmzw93B0SIXeYDwaqH3woYzi
         Ea+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588436; x=1798193236;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xwb6k5saQO405/R0nc3h28phMsNVuL7yDRoZ1xXv46M=;
        b=eG4s+oPLTdm8aCeEyEeOgW7ogOKTEAIp7qmqplk7yOw7J+pY3Yt4AwCfkh7puMSvZb
         o1xohZSxwJinOnkDM0InBV0EF3YDo+PTd1ejClrbACPgDobr9B334zJfhi/sN8syWoaZ
         oZ21QKF7XUhSfgo1a8nelmDt+3Hl4XyLU62QH4aerOOCvsGmloFUc80X8PjnU3XKimLx
         xOVZP1NOfgE00hlAbx8V5K399pOKGQjK+HHLrWldYqvQ1KE0+uVySzmtqObZXUCiJqMF
         tj7PxIpbjjy72Gu6wAwPcC542tua4pa43Pc5XPkXk0XvWQbm0uzXXnjcqedVPvWp59oX
         itQQ==
X-Gm-Message-State: AB4q+uFsFi2sfZM0BrxCUHtRd78+auF7iGytcojxuQYc9x3SnM0/jZfK
	jSqCyR4Li04Pn44/mFvYtZqiFAp3WHUNGAxvMFSO94HfsD6FIZAjjFaNAYgMalwAI8ZEb/4Svj4
	yn0LqF4S+L0ST7LRE7XZRBfzeilGVUhYry9+m3WmBhPa7FQS5+DvHQ0hem3pnfctB+hoT
X-Gm-Gg: AZFdTZcjuB9JWSbxIcQy8IGJTf7FfmmKEJSrecleXdQnRxEUss5FB5t8WG6rHVnYcMn
	td9asZaD9yw1Iq/vT3zOOQlex0G2DwJocsAYqC3DoCYypuNKwZqJmObBB9mPgzn3vvSVk6ER6ED
	9mfcrmLehN9ENX8mLy1T/GCi2guBm0C+38NEYzqndRyf8Ldy27BzIWOg6H+Y29XrqZONLWPBqcK
	sa5xdvWYgEHQ9OMzrFTl4n1OwnfwMGp4ZmS3s+wf4s+7Jj4jh0dDPFh9t0OP3pU3cPt2pND5AN1
	0jM7KvzdZvIiBYFRmS92+WOAESB5x8PTvq7n3rDgkWNWOhmOG+BEwC8rm12cd9xWdLtUzh4fofi
	CaAKcXIngN6qJuASen9bqdxf1N1Giie6r/vKVarfxQm3oSs2Z40J9o7iAesVfdtHC2Zl8sQh5fB
	fbxo6CSEX18Wc=
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909059a91.62.1797588436300;
        Fri, 18 Dec 2026 02:07:16 -0800 (PST)
X-Received: by 2002:a17:90b:1dc8:b0:3b4:d4a3:3639 with SMTP id 98e67ed59e1d1-3b97013b580mr3909028a91.62.1797588435758;
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Received: from [10.217.216.99] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b93531975csm21212413a91.15.2026.12.18.02.07.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:07:15 -0800 (PST)
Message-ID: <e7d77d85-9027-47e2-b028-f4c2d4f9d1dc@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:37:05 +0530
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
Subject: Re: [PATCH v2 02/17] clk: qcom: Add Hawi GXCLKCTL support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-2-25da554ab8bb@oss.qualcomm.com>
 <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Language: en-US
From: Taniya Das <taniya.das@oss.qualcomm.com>
In-Reply-To: <3be6b24d-2711-416b-a378-d87bc023fedb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2505d5 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=xzrjMoarT9B4oULE4vgA:9 a=QEXdDO2ut3YA:10 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX/a6c8D8szVlT
 8mswq/ijeRUMlxWxmr6eRntFtuDfB0W9ElfxodUSI2I/oKuZ/MZTtcoT9SZufDKKh8VWdv7YH4N
 pxbUHZ86pW6sOUzU1yXkDfQ7W4e3wZ4=
X-Proofpoint-GUID: 4P-5SYFetzA23M0R9C8KK0rkg47pNktz
X-Proofpoint-ORIG-GUID: 4P-5SYFetzA23M0R9C8KK0rkg47pNktz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX0jIXIxCeao8x
 X0elV4OCtPPAcMAnnD0jp/EMT2jHryuU4wyk10sLx82HOyRvFcHPSrCmk/zedz/79UbLi3/Fs6o
 vkXweuy3nNiiHIGODuQkG4/lS+0+bs6WBOpyf47RH88+yzAK9HrpFb3R/NVdDjcjmOrlVnYKArX
 v8CsbYcKKFewbRiRHoZpH+HRm1cyQ61wIET6MIyqxYiHdg9FZB95r8H0cylmj/0Xj/uWzG0Z71A
 JA8ZtQ0o9JwXJPyu9i2NIfo9i0CY1eOFOv1i3pwrp7P8WvzmDPCazCPJ78XPjATsvUvKYTakcwo
 jvq5kKxifPQaP1YjgDug5zV+zmEmlcE1r7J+jViGxNSSebrHRhwyU6HXdxKHktQyViAaF376k7u
 XlQfv+adKt7WY2IIyEuUblVkFe1K4dIOY6vESgS2nZSyrH/Pple20WbYXN7xrGRBY8l2Ol6FcsA
 XU+xVVvKc9C9OFPNTgA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040



On 12/15/2026 8:48 PM, Konrad Dybcio wrote:
>>  static int gx_clkctl_kaanapali_probe(struct platform_device *pdev)
>>  {
>> +	const struct qcom_cc_desc *desc;
>>  	int ret;
>>  
>> -	ret = qcom_cc_probe(pdev, &gx_clkctl_kaanapali_desc);
>> +	desc = of_device_get_match_data(&pdev->dev);
> Since it looks like a v3 is coming, please add a 
> 
> if (!desc)
> 	return dev_err_probe(&pdev->dev, -EINVAL, "Missing match data\n");
> 

Will take care in next patch.


-- 
Thanks,
Taniya Das

