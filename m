Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816240;
	b=N0W1S8E9RZTnKclWdgFSiRxsUYu02dY2LcfWvfhP1tIOg3nakNssdKTVQXw+TyyFD0KJ
	 BVW3qM/SXcau0y8CFkRfzKw+cbwK06ar4HPZfg5r3Uff3oBw64RGdbZgQEHd5w2yJ4Lnf
	 OPooyDWyQWzvj3j9x9HXe0Q4RkQcZ0Z7HpUlDFZhnPs6uzwv0tboTyDjjDkfYnp+6wnh/
	 blKH/PykSa9cYCYs30DdxSbp+d0ntKMXkMrt1OyTqRUI2yYeeX3ROWs/+2V6hM+xWwyQ4
	 XGcV9/tUj8z2nACzRsTSniwD3yztSwWZmZgjcOW1lVzyv0vaNMyRF/Lo/VS6vpT8EUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=;
	b=v72ePRDs99E8JDSWML+xqolH2w3oB/XiDkH2kNA9Q2HAViNdRSZ5s+d5f6CSb47ZdGFW
	 VUNzZ2S51DI2seOInyi5DI1Y8qzRkiO+rvTdsOQTnagLX5qf8/tsJkI+z/djhxBaB6Opp
	 OJI1WpdJ8LPjZbyBztMseiSkQWwZFgdm5fTe0QIrThPQWb6wWzXqvpSOMDUOCk4Kdk2Xd
	 EbdLZtH6XrtuT2ILADuzH18PGbR5XeLs76ei29X+G6GdAMPNXbNmTQDVGbXQ91VqF2ouv
	 KNOyfmyabUDtIVbOSmli2LOxEBmUqkOzVY6pAliqM/0FFb4g+QWwCP70uVE0/Y30y3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOaELLWS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6xtRJS6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F80F606A33A
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 11:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F80F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HOaELLWS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6xtRJS6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASKNb423131
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 11:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=; b=HOaELLWSJ/5ztYC9
	gxQA9OKNVONZBGpkNhYLgo0s8gJUwT2bPOIvYowTLpnRxDSIYcnqFe45vMvN9lam
	wFJqD52s/VT+CJS4cF0DnCkCL9Ce1CuLfQ15vGVI5P5nKcaqdxiRzdQz1VmGBd4n
	sWYmjdYqEfYOsyH+a5YUXtv9IK1T1DJVkuBJWnAEL6aOiAPX5tfaqwGRCq4SOZHC
	Xl2GSlgQ/Q/VcCEhVRkEsqQ7ncBtULp44rdEFJuSVQeGDoLEq/2fg0580MVtnENA
	0YlC/91RFM6xrYDCTlyP09SM1Q+WVMDm7CC8lHZ7hP746q3EV6jQlxthWzWbVFq0
	5p3MEw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv3fj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 11:37:19 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f04580de55so5182365ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 03:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796816238; x=1797421038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=;
        b=X6xtRJS6/8WelTWSOEQEDc9H3R0HrRDvJpL1bjblFSYew2feylF9t132+V/YYxM7kV
         WsK3LqgujmJ4YWk/yKT9/FtESO1bYfrEVMZ4v8kP5T9eZsgeREIR9c7DeVSfDlrEelv+
         yaSngvRximZZ8mdK22QsDhqYewPqUTNYS9Bhv0cNqsaqxza6wWEacE2R9QRGyIsQ3N/7
         LFWfM2FBteiLo7lW9VMr1baJfvlIt1ZtLPvPK/IC8QVHjdc4bH/lcgnVKLouGUQo+CpV
         VIFuwyubbMivK7689XqvA/6KbIsluvu81D9yFSvt08FxITUcQQ6lkH/X44L7Rf8ByS92
         JLVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796816238; x=1797421038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rkWswRgdRmJHeD46RR+30upX2oupB8Im+oNAdO7nKB4=;
        b=2zWeuHf0rek2nA3ZZZtHjL3fS6Kle9oiPPpQZIrN048O1Yq6dWWpVNHIGaa3xpdGTB
         WmMvv3TsrYPXxU4JRJvzEDef1J3AptUaC5M3xLsuh5VD4VSpPZOt9Jc01s5UUhRfVCV8
         Do6CO5PKJ3tTlV938WRPSQxSwEWkMf3s+CWiRNNO/9Iibmd5TEkbEAkQQAR9HfUW2hYp
         9HzwvCoQLpbKj5m2xXHzOxTzsieUfAptJfz1vQIipz2RDkp6hcIQRLysNMRGKdw1hQ1E
         v3BkpyzOoBT6gqm0LOxz29vRGc5rwkmXj7oSvPrvQ9/kLWyjUH662uOJT2yAK095D245
         UT8g==
X-Forwarded-Encrypted: i=1; AL+hErHjPdlfnr2o+HGOYXks4oeIM8ok4ugtqcAUOWdSsRsje43hd+SbOrBBKGX1uky16lvyhTy8flSEOPCxvXJq@vger.kernel.org
X-Gm-Message-State: AB4q+uHYMfGI7IxA+blp+vEfUeU70uuHzNf+3ke2ha/eVOv4SxwbI73z
	xhhLUfuj0H97C5mg8eDRoZZCaxU/Va+bfMvAB/7QpnzavGeie5vJT3b9bSE36ofniT59uKEyXYU
	xB5u1O3/6TejA1kJvPZp3svpiUTT6OasCpIfzQ5I3uEBduQavAheW+uxznotv56aT1xRs
X-Gm-Gg: AZFdTZeBhvpKRpgs9DHXbq1SN9JXuExZp4m4RgqVOAVqfOj1ab+tQOhpP5ozU6Mb3NC
	Hr29gOQA798/GXVG4yb+tGNn9KOLqcIg1I3Zntsz/7sfkWs/g3uUxEWLN8JLOrnsEZOGrrM4AMe
	+qY+KwkokqWAebN9halYK8Cxcxs9+xqudqoX3Ix8bReIVwNlnbthRuqa1Rmq9s/7UpwkPnBen9b
	PSielKaIA4fH06CwoE+uksee+nOqzDBMcSZ8fGySpnMylqY/0HH2mim7G7uXZgjDeUbJPQcEg71
	fyDN/T1P3roXZcBuE1mClvXPMilWrNRMrscFgRqAM3+m/EBEYoruBwpjkS/VKd7JQMJqybAlI5k
	yOPM0avZt2PRbXZIi7ER/vAzImRhPZ7pfEes8UFR3dNFwyphouCIabVD+IjeOcyynk41xFpOnKN
	qO9g0slq9lRs83
X-Received: by 2002:a17:902:fdae:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f42c576639mr23199975ad.23.1796816238536;
        Wed, 09 Dec 2026 03:37:18 -0800 (PST)
X-Received: by 2002:a17:902:fdae:b0:2ee:2557:4069 with SMTP id d9443c01a7336-2f42c576639mr23199785ad.23.1796816238110;
        Wed, 09 Dec 2026 03:37:18 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c412495sm14707915ad.74.2026.12.09.03.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:37:17 -0800 (PST)
Message-ID: <51d32800-311f-4c87-b9c6-1c83f39a9e86@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:07:12 +0530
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
Subject: Re: [PATCH v2 0/2] phy: qcom: edp: Update v8 programming sequence
To: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Christian Cortner <ccortner@gmail.com>,
        Burke Cates <burke.cates@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org
References: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261207-glymur-edp-phy-v2-0-8248f71f56d2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: QZwc4Rjdkm8jo8V4hdt8ShbaffgR2Bwn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX7OELldxAcoCK
 yVR5Us2t0p3GW1222fAytphj5zZXnXNukHlBx7s83UZJEMnxvW20gBBjKDoUZPiYZguTa25fhJH
 1DwYjq+sfGWVuXNBXLYWk3tT+sncskIiQd/J67hOZrgeEAxToBAYg9HL1cTWkAIwxbwSVIJ+ltf
 A9PcMLjoAy+AJDXYEKrb/YcjzozviK+q4P85dnn8k+XLlBDUBmtqmPPJeCDdUXgWhTekxiHzHLy
 KVnmT9Mw8IRAzFi0MfmP1H/pd4Q3AYAogfrSn6ukkMapbsQ7/euUtw7pExkFst+kbE/nYNWh6RA
 DmPBQUJkd+aFGXDhxcYi8nr4XpcKliyZ3QZFCWvy+VUjybPgrYywQdhrN3xQOCgAjzN5om6J2su
 Ho5RKucNCJ+xQd0x3JNzUwdVobJ/P1Py47+gp732HO8ohd6z3UClHAFw5wPx2g5H4AGENhorrvU
 48sbio1G64Y80M0tTCA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b193d6f cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=i6b08jYPgf9hlKoMg_EA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: QZwc4Rjdkm8jo8V4hdt8ShbaffgR2Bwn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MyBTYWx0ZWRfX32CVPsKY8g/j
 4yqFFPPYW14XamLp6HRMNKFyUaAxYn/axcYQNn6uNK/SOaAa+MoBTiBVfwQLmwuYLb5bYLV8/MW
 wqoMrXL55UPqgMVPT4FazQ46ZdXOESA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090043



On 12/8/2026 1:27 AM, Bjorn Andersson wrote:
> The programming sequences introduced for v8 doesn't work other than for
> 4-lane 8.1Gbps. For 2-lane 5.4Gbps link training fails and for 2.7 and
> 1.62Gbps PLL lock isn't reached.
> 
> Update the driver to match the documentation (and Windows driver for the
> 1.62Gbps PLL settings), to get past the link training on lower
> resolution monitors.
> 
> Changes in v2:
> - Write swing settings (DRV_LVL) to the correct register
> - Configure TX LANE_OFFSET
> - Fail when asked to perform after-PLL with a single lane, since
>    expected values aren't clear.
> - Correct confusion between LDO_CONFIG and LDO_CFG, make sure LDO_CONFIG
>    values rate-specific
> - Drop 0x20 bit from LDO_CFG
> - Initialize correct DRV_LVL registers
> - Fix bogus AUXLESS_CFG1 write
> - Link to v1: https://lore.kernel.org/all/20260622-glymur-edp-phy-v1-0-814b45089ac9@oss.qualcomm.com/
> 
> Signed-off-by: Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
> ---
Tested-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com> #
Surface Laptop 8 (Mahua), eDP HBR2 4 lanes

Thanks,
Gopikrishna
