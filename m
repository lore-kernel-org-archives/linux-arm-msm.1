Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333487;
	b=U5ZFt6Gi/mS9Yu2dQyXaGlyOBGs7tfirQ/OjEkaS6lO12bMdDjsEso9JpfgofAkvHD/O
	 ZClxwVn8DwpAwBb5Js6G9m4EezhZu2vmOBAVVsTmtLJu/rh3DN/nkUVk7K+OfxnmXAx9j
	 FQnjxNQGbhvw8uDrXy6sY5Dmh0QhySJhZvYeSU5uVl9JZDQTVvUBWXuuqtwwTNFuCxpUj
	 lMonqj/wus3CVx/Od0nLAualJiLbb6YgMkZOLYx+hfoH48nIIfkB6eNCRZ2bmdOtLhaH3
	 XJIg/u7qv/MvaHX0J/ufP2dy6SwB7cZAgP/oxQk1pBV2hBVVIvXMsB7myRoeTtzsLGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333487;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
	b=kZ6cOH7MwvcK9UaShW+mqPB8Xoxd0ZU/sJxs1csMfSIffpxc0S0lFi6qK6evh64d+B9w
	 rwmeD9/5hfcaDnJSpBAkxVBvqrncZYoRqhfiodluWJtN4S54l9JLSFqMLUi7kpC2TBozA
	 R6+W8EGrA1Rw9RmZgHlUN4v3cf2R/+M22/8sNobhv52DB30iUnCL4WxSSm1Np70i/3FyD
	 IUvT6ccLdX+01muiOlNvEYrkDotKS7SPjbf+Yf/B5C49JzAZ+t8qZseug+eptQCyKeqF4
	 gQDixI5TCHsW2V9s9tkx5WxgHHROPeQ2Ie5Veb3IA2JEuX1sEk2TlQhGL7QpmBlVlCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvSgnLvY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eavUuIbq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0426A606A683
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0426A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NvSgnLvY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eavUuIbq
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9ARe43215753
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=; b=NvSgnLvY1LQ/QC1s
	QrIOEdbtQAu+aDnRX39pCae8+JocWmU1A8FOgr2L/2wsARfXd2OrKrY8PN81RI/d
	l1TVIxtAKNCy5vKXf6rpwTzRSPf4NmIhkrQbkvne7b8A4z+mEIwbGMUcMZ4cwSkb
	ofYw1qjwBKv9oGK5X9qao5N/z3pIFfGXSpiB8Sj8jSDAo3QbSEN19gj19pzncBku
	Pxl7tN5/gfvdKz8btU/UilqiB2ZjnO5qWqfGbw1x8349LmuMHrKXYry8u7NrYM/O
	fSu28P6ANZiWYR7eQ2+4DHje3FPRHM+uOL9OkNDB4xu104HlB4CR7Bj00Tsi7jJh
	te4qkg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gu0e0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 11:18:06 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55e7c8ba388so775041cf.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 03:18:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797333485; x=1797938285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
        b=eavUuIbqM8rxtxXBoduOiOxPqVqTsXaY3X51UbeSY7jpLqy5WYAe2TYy8cxLKhLXKH
         Zpt0tx1w+DnVhc6MpqhojCPQdcIcA8nveIq0Gao5R1SX2gH+xSbCECC5cvrIsrYPs5Iz
         XP4IckDIBIRNgw7t1ykYUXOsnqo3yIVbPzEmNR0d6wt/eKr+/yC/jsJSjR32ZKftlBJ6
         A++szpoqI3Xs2JO5KmiyaYqDEBsdUc1McvZQLHDRLjStPIpMCdXgivFs7226tkMcm4cR
         T1l7gSpq6aktfLNniyti/hDSHOXDTSE2FAJiX8yhGNSCIZ3QYUmNwqtXo0S3qli02H3C
         eiOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797333485; x=1797938285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4DwmrPt8+GMd7bovlyJg8ZuN7uNCVNqfHZ+LVkywey4=;
        b=SwgO7sVPryFOAh2ovOFj8+8gnpu8gdDQYe/EksIkCtG7S8ZrfRavLiVQadOYIxJBRR
         C3yEw0c7X4qgKCA1R7tgE5kbrDlJH/8n494sBCAHm6ygfQKXBDtRMJeRoo5yqvSrz21i
         KhcdzODecjwndPH4x4EEYuzqkGoARFXaCL2pELZdjsQPBnky1t6qO4WGhQq3KejLHlsR
         LuAqGd4rGRNaQVhy3m2cGVWXz6anRmUzWg3gQPuf5uK0zn5UxKaMZERmy6IHccIQw0w8
         q9GIa/iVieLrWfee85WE0zZz5Gd4n/Uk+scx32GfNLVlRfw4E62PulX3gMCNcItmZT1y
         z9Mg==
X-Forwarded-Encrypted: i=1; AL+hErHuf8njA2WFURAxR2Kx+sxAu0D7hsTW9m+TN3lP9U3Op1surSnnHp+oo/WwKrQFv/vgBEFVqmnvRy0DOJ1I@vger.kernel.org
X-Gm-Message-State: AB4q+uFSmtGoH7ECifbYTTz1OqgQWEnwpO4N7C0ewMC0tOH0O8jhDENN
	hykCK6Xyh6tFUMCPVO0LHkp1KL42m+GRBVjydKUvSHKXY8HfqfhivRTPwLWkoquKBhf6p6ODwlB
	mRFimBX/F/eVdDouleTfVCq8imNpfehDme4KnHpdfN2dC+w/gChFnAcRdlqiKixr55EHy
X-Gm-Gg: AZFdTZfy/4LkDwogIO7yrAArjIbWMghs4cqatUiOr+Kxhw/g08Q0l7AtmdThkdMSX9Q
	7vW0xgpyaASnlfVRVOwfIuTOxXKnldz3/tsdmIa+HmiXizyXbUILiNcAPqkVLxyFcs4acENF31G
	ejYM/SUOxGQsKOXEbOHoytnJnJW/Yj9NFW0xUaDABZo8uDnglzY3ewdrcLnbdjQPxCMKv+uIXFA
	ELgXgv6lFcrfumAm6EoNDM1BTdRnrwLbK+HOcNfmnGwgE+WP/P8UY1bOHXdErJjb/Lk8kFV7Wn6
	F47nrxsWAx7f2KYb1E/Pw+P5aWaHdI8d+e/WLgCN+qQYZA/mLuVcS26UVh7jTkNBvJl12optFJ0
	86lMUkAHWh4YSsACZ/FJAM6nXwqPBQizxBaCc6x0hxrnZ8hoGeu01UDC+ZY4JU7R9oWNy5GM=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr229418181cf.4.1797333485194;
        Tue, 15 Dec 2026 03:18:05 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr229417571cf.4.1797333484434;
        Tue, 15 Dec 2026 03:18:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d3616sm46005666b.70.2026.12.15.03.18.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:18:03 -0800 (PST)
Message-ID: <8cf2e384-966e-4f41-adba-e6b139f2e844@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:18:01 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sdm845-oneplus: Enable front and
 back camera
To: david@ixit.cz, Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
References: <20261123-op6-upstream-cameras-v1-0-234fb3b7bb18@ixit.cz>
 <20261123-op6-upstream-cameras-v1-3-234fb3b7bb18@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-op6-upstream-cameras-v1-3-234fb3b7bb18@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX3OvA49t7iBhl
 obYxWLlk/g0RF1w9TEBJI+Gex4cHNX2xpg1A5YYtu/ML6pG7/ZiGuQey06690vQZ0Me9emFBjlc
 Cq79TscXNloW6hum/EDKci6PsuRBpj8=
X-Proofpoint-ORIG-GUID: 2wBRdE0pwxRYXjmU3f-Cw0NHoxqYILsW
X-Proofpoint-GUID: 2wBRdE0pwxRYXjmU3f-Cw0NHoxqYILsW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NCBTYWx0ZWRfX3WjGnjLjRuA/
 4cpjV1v+NQvaB5i/cJN8qTaS2BtcN0CXBbVd3thIiPlB0H2ip+0YuZDvlG7OGn5OaSPeuOBi2fW
 gs2TLGZlRc6K7Txt91zSTGeIrDG0WyQFFcHbn07tZVs3laL4Ma6u5+DE3JLj1Zy3g57OFMlwjv1
 iz6GoYKXkorue7rWEJfZgQRfxcI4FXecjpgC3Dz81aYTJ6bTFq5+LhDqDsjld3ofSa4GvTXBNw+
 U/Z4whGzkeBm45YmtpAZXNdahIa8XUHJPglGql6o8UVzdFXt7c5mFenuyETVw6QkRpDQAzcfdCw
 hmTWqM+jf2UETTyX+ZyXzsWKaobvDMgs/wtknnWpQ77m1L6Z5icBfN8ldCNHQYC8t6jtHn+zUCX
 aQUV5kF+VkjHp9j81ra4VFcGtsUAFOZYyzByFMshJ3u5TifJEoErYXfpuzj2Mf1JaW+gTRiOYc0
 HatQ4yyrx/mkGMEYUnQ==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b2121ee cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=nU1nsLnw8eifB2lBIkoA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150044

On 11/23/26 2:21 AM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> OnePlus 6 and 6T now support one back and front camera using generic MIPI
> CCS driver.
> 
>  - Sony IMX376k (rear)
>  - Sony IMX371 (front)
> 
> Based on work of Robert Oscilowski.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

[...]

> +		cam_vio_1p8:

Please don't add additional unnecessary labels

[...]


> +	ports {
> +		#address-cells = <1>;
> +		#size-cells = <0>;
> +
> +		port@1 {
> +			reg = <1>;
> +			csiphy1_ep: endpoint {

Add a \n before each subnode, please


> +	sub_cam_default: sub-cam-default-state {
> +		rst-pins {
> +			pins = "gpio23";
> +			function = "gpio";
> +			bias-disable;
> +			drive-strength = <2>;

All other TLMM subnodes put drive-strength before bias, please
follow that

Konrad
