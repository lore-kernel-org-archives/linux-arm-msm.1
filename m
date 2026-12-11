Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987340;
	b=pI0uH0Em7KGLycivtu564t62k3YjGJ53cQF+vuvln+UzneIr94S09mJqR6c7TqS1ngvp
	 62dZ51ilA+CxK0ZDhiZuLtxNKhQt/ReQ+tse1EmM1NKFh3cU9LGzwLajT9eKNig4EIImf
	 kx+pBU8vSUX3SAdqe4gYiUGUDTmsv9DS1nvdd5Gd2vm1cKxT/cjaTRYy9WBH2fnR8T76l
	 A+UjLmqSTr7K4SNYDJA4VXb+drjJPH5kw4sWFXWQYiGGkEdrqpAsHgGtXYtvO/OtnGIf7
	 OzXyAMOIvIqd7n+rjG+v6J7Wr++4SMTO59VfTc4RnGbClD2+Gh1ScpKmSVvZMzZi0mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987340;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:From:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
	b=ycg7y5J1tFOCW9UBguUKVvUKH+ZRH+OyTjlMTVNvStFucfKDRrEDWerDp0V8pVdriU5G
	 Of/J8DeVN43s8A4s+FdCo4fADxwcsloHMk9ijULm46HFddy0llY2vdUeUNWQGCIaLceSi
	 2b7JiDYMQk4G6erc2AYddee6mT6XL5WfGkkv4QseMHz4IaXryBezDu4uDAYWZ7M4Bpgt7
	 ez6tY56Njrhjh7W3zR+MYQ/A5NcCGjIX85RRbsdzvUq8/rg+jdodNLXnyepHucBHK8319
	 WSrjC5kZQnowwuAV2n3BrPcMgWYcOzIgl4lKaA2rNtUEnOz/DmqmC8tsef6bxASdU4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="L+/SI9cF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2G9Q1a9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 022BB606A31A
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:08:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 022BB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L+/SI9cF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2G9Q1a9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pVTE2019490
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:08:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=; b=L+/SI9cF/o6KdwXp
	NR1npBCr8uMmCPEriBY1UcWDWwXX3RIz4AQhmwDAq28hn7hgpOf1n5vmW3zsNMrV
	yTWZLePaeNIbVkzqwWXrkrDoYAfCak42/l5KS1CdCjsjqPRdI5Klzu0T/1HLqi47
	W2xGwz1KosGnKPCjv1RQAB2pQQmN4w88dKClu4W/a0wLyFUFm6JMRERIApHMrwCm
	oytT1NyfvYtcskVLOhWfDNmpYB1s7/v9KSjQ1ckJ+i9SlXkJ8u6eYJ2wcsgZbp7W
	RwD2/cxoUY4K39c7hcC96af/5Enm3mVH7gPrnN2TxE9HlhatLFxm8aimxFIGweXz
	3eZ/UQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1u24u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:08:59 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso2275211cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:08:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796987338; x=1797592138; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
        b=b2G9Q1a9XmGthagY1ZiiwsSS9vwrUYvWl4/A3tJMBu+AVcvJZPRS45qeyMOilAD+kR
         r0q8jdIAQtpHb0B5uNCumzqqZV4dLOA2NMedHqPbjCsCvEqh85IVMuw+6s9Bd4yA2HA4
         pcICW12knMowIC3QdwnOnny/lanihbI4uM+7bRqklZlQvbGVJQbGPtu3NM6mUzADRXdr
         qLRTmr2dkCDKigurqyrfiA592H5Ayv5u+LuJwMrkwZF41IZ/mIP/urs2VPvSolKaaY8O
         REnZiqMvpdzUoxI9/ifBeBdIYpdrrw5zgHCKkudBihNUraVrsPDysteQsvJgp7T9BvSM
         bA7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987338; x=1797592138;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l4CfUZKoAvJ9VZ56seE8zoEo5ligVr5ShJi3FAlHai0=;
        b=1L8ZQK4kDJ42AidjdD/AHhBiN1rii52E/Pq2/SUNPiLgvllGgPkt264k7I7HunQ1eb
         XRbszf6VsfABIIiLI3ocr01lgguJYx8cMgAbTn2iqDdZ053qdtwym76lwdEv8Vu/jSKU
         aQHub6rSoh7Y6+TD9X/PlY9no0VBKY0vFCi9RleuXvqTaRIAaJQXA28Db5/xc/T+zT+d
         O3HPZnOBEl/K+iSVZ8OO0rZgg+zhxu4hdgWQORuMiMkHIFlAOl1z0zLx3Uhos1FNcYZR
         30sXjtnGPLNP9f1ev+iR5uf9n1MBNkaCMv2jIWBIcrrmXQClMHoXjPrlqjkvZ2ZFAlP6
         pkZw==
X-Forwarded-Encrypted: i=1; AL+hErGNvr7a62Fdd0kmAdOuYmAgtAOgoWgAUfIsBX4t7+Xi52Pu3WRlUn83PX15a5y5lpwsf+DOYRMbBSXWou7u@vger.kernel.org
X-Gm-Message-State: APuU4Z99DqxXK9ip77eP2j8qHv5+WSkR5i3XCCp0Sxq4mf2bHI2Gp9Je
	ljrhGf2AAtHGYvj17zb3eTznx6LId8MY0+SUYKlW/V1ZbrDDLQ4nX3vRtJXXn0zI6mtaUxEdOcI
	HiVMZ5kV3Itum8CelncivCVLmADG3chBXLigjfMsvwrTM99ib1QcXB8CWu9FlkKgB2Iiq
X-Gm-Gg: AZFdTZeUvJI7XKmmMjonCA00Rf4yM6q5aqj9b8SzKzfapt6QloKJQMBIqg7OLiJ7ySd
	KPBDNengXGm2MCoDkFwLrwSJL2Lbr/QOPyztovpV2BRYPd9lQAmPlHaSoEsDSDVi/1n299zrHTI
	D+vPB0i+WKoMTXZu2zaaO+ABrdLYgkdsvqY25oRGvWJC4NLHrg0/yrc4MwZkgho6e30sZmDu91A
	YcnNcGLKRVr2dcpIgFYZ3n9gq0fGaAMly35TzO1rU6JDqJoA6BQkg/4j3aVhtZKNrY7kyFTWDD4
	0jW03vN8PsAgMhKrrksbUSe/r23SOS/7XOKra92HuU4CvVVATkubAEvxxr6jTzX3xJ5IK1amKzd
	GZkdzxpC4HJNAhiZQZ7FLkF13SGQqLBpojO7UQ0OwYPNT4AGevpDlEvF00101gtvHdshST+M=
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e98fbe4b8mr42659791cf.1.1796987337966;
        Fri, 11 Dec 2026 03:08:57 -0800 (PST)
X-Received: by 2002:ac8:719a:0:b0:55d:3123:cc62 with SMTP id d75a77b69052e-55e98fbe4b8mr42659171cf.1.1796987337267;
        Fri, 11 Dec 2026 03:08:57 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0950644sm67261966b.17.2026.12.11.03.08.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:08:56 -0800 (PST)
Message-ID: <112c78cd-68ea-44f9-8e6d-1523c889be9f@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:08:52 +0100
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
Subject: Re: [PATCH v5 05/10] drm/msm/dpu: Add INTF_9 and INTF_10 interrupts
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
To: Nabige Aala <nabige.aala@oss.qualcomm.com>, Vinod Koul
 <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
 <20261211-nord-drv-dt-v5-5-e33a86730caa@oss.qualcomm.com>
 <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <ba4ca3fd-c49c-4b9f-9851-861483ad06f2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1vsRVhPV2wZi
 BtOfDFeRnWAo6pGLDhEKK1VQSSFlzoMWmyeM1zQX+oFfFHuP/NN3enGqtXLljCzcsec/0a4IhIv
 an87mkxuRomH/ZWJ6vnylLPUhfsFWXzDpsHfLzPbcU8bADjJVm1V/y7fr9Yyke+60P2TTjqHOmC
 QTs5u41+JhY7nY+OIWw3G9JiNURS6ZeyhdausuEha9JpGeWr2Vl0qkdbQGNJst5SQjHrP8PxBBB
 r89TtOTS1jq+aPipgSqbofI5Yg0DtDcFFRnxV9ncVVvlksAMQeLNx1CMRf7oDWrtcoTCHwTvcf+
 2bxFUFESD+CSBz1LeU/XznWvYiRT+tUtFfm+eZ5ETWTJE5DVk+9AOfV9npAO6tbwzKy/XKjDkwp
 DYvMfvW6bsoKoRB8RTQuRz5iDAa4uhTPMG54L59Z2aFN0n1USsmy55moorNBoxNwi8ZFW5dMtSt
 Uj/JXgty7b6VLd7U8qA==
X-Proofpoint-GUID: G-q9-h1e7cCCQTDzHVG58buQSlFhcjyl
X-Proofpoint-ORIG-GUID: G-q9-h1e7cCCQTDzHVG58buQSlFhcjyl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NCBTYWx0ZWRfX1jW4SgQ+CVeG
 vpfysROsUpEJZoZN4oDo4AWCXgKskgclvAsibCVnXE8XQk2bqxVdJFzdNWkg38hwG5hdaHhdlB8
 J2L8/nERbEQecXQzyGytmIz7gXDpmR8=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd9cb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=zjW-h6Ts3950Uqb437kA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110044

On 12/11/26 12:05 PM, Konrad Dybcio wrote:
> On 12/11/26 11:53 AM, Nabige Aala wrote:
>> Add INTF_9 and INTF_10 support in the DPU interrupt tables for newer
>> MDSS revisions used by Nord.
>>
>> This adds:
>> - INTF_9 and INTF_10 to enum dpu_intf
>> - matching MDP_INTF9_INTR and MDP_INTF10_INTR enum entries
>> - interrupt register mappings in dpu_intr_set_7xxx and dpu_intr_set_13xx
>>
>> The dpu_hw_intr_reg enum keeps MDP_INTFn_INTR entries contiguous (0..10),
>> which matches how MDP_INTFn_INTR(intf) derives the index.
>>
>> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
>> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
>> ---
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c | 20 ++++++++++++++++++++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.h |  2 ++
>>  drivers/gpu/drm/msm/disp/dpu1/dpu_hw_mdss.h       |  2 ++
>>  3 files changed, 24 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> index 5b7cd5241f45..c9c297ca080c 100644
>> --- a/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> +++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_hw_interrupts.c
>> @@ -206,6 +206,16 @@ static const struct dpu_intr_reg dpu_intr_set_7xxx[] = {
> 
> But DPU7.0/SM8350 only goes up to INTF5..
> 
> DPU8-12 go up to INTF8
> 
> Only MDSS13 gets INTF9/10

Correction, 12.1 (Nord) does too and so does 12.2 (Glymur)

12.4 (Eliza) gets up to INTF11

But then 13.0 (Kaanapali) gets up to INTF10 only, again.. perhaps
we can't have a if (ver > X) for this

Konrad
