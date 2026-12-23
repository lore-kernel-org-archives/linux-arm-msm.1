Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798027619;
	b=5NzIY/EHoSxv6rBYDuJqNMt0nCb/6NfOJfXQygG+Yt2WdnyF3VqRbp2St0JK18ZNFA2I
	 Sy8dQjEH1sLI7q/tJ/W5d74vWU44DDN/f9G9Y+NN2oOvCUq/npqVhOd2RrqgKBqO0SVPg
	 WGu6acnbAmP16bpz5S96Yuu5v74ycB0RdtrRVHk2Y8hPtv/Qb4aYFEj52zkk9f2GQ/5lo
	 7p0MNiPBB6AltrojFvFASbE+uzFSZw5uWCJTm5g16XweBHynJyrVilvG208SINy3ZAVr3
	 BOMpNTWyPmiJ/DmCgAi0z9/t7tpEORVy7HjlaGm9IFLwyDEmJ8NMAL4dlC6k4UcBAvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798027619;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
	b=lYMR6TSvVn6XKmEjvS3AdwkLFfBnTPnNb2hFHJVrgNuM8ICRzjAbXQvPRS2HsxtDAu3G
	 AbzISrjNUIw3QG3Yz3XYukdXa543MicEXifC2G17e/u2odSUf2PfxSXP3pj2GDhkqGwOB
	 ac0JSo6Zd+gqzKHhCXzd7+X1bG+GMSb2F1qBiIS/uLEuam869yELG5j3QlHaRSyZhPReF
	 93iOCKyh0uX3rpu56Yx8gVsFdxw44I0kiCfvC4Ih1Dm0HfcMwWnWkF/h0nltQk06dMKFw
	 IpjrRcj2neuzjRJVeO9uIZjyTinPrMld0bXO+g8kspvNN9a/mruVCdL59l50L8686/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388C4606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FXmSt+eW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmLiAA4i
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNC2pQM2434393
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:06:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=; b=FXmSt+eWHR7B9IS0
	oVozOwSzMKCin9dN26ZyCt7XBYc5m3qO939jATjM5DsC7Pr7RFBKQhLqzDSiafN0
	gj5Wj3KmuhQ/oi9OALh/QCszu9zY/u4Rje1ZY/sxAmmV/dewVQmEWJbjJhpm+D1p
	bGFDHBbz5tXxxr4wD0j6F6mTO12YCn9g4cmfKTqJDvQyQBAUTpIUcaJHMq6WQ78E
	nfZ+q3PR1TMeyvwfOIm5Un3vSGc2MaChZ8t8YEa2+mlGbnHLDtgyk5c7ENlrNoM3
	yyRn7Fyi5G8nIa3PwtCcqCayNv5z+5v6bGwdG0sHnPMk8drKZhgfnLouX5hdebEo
	ZNH1og==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr0bgav1b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 12:06:56 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so18521235ad.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 04:06:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798027616; x=1798632416; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=WmLiAA4irNNyT/W1sISfWnvV+2k452/sgYhXibTUz8P2o3k3pORnu2w4xVs3rrBhem
         wwjvFV0sTof2xVbRuLs52TpWziITYznv+DfdX0Yu5jEQ7AAL3+YP/MtVa4ksrEkUInhm
         j0HaYGLPuQ6mVqb1mUs10T4D2WHyTaQYIzyQJUpqIb5uQkpxfrM6BTvhyA1olczRS+11
         r9gvx/W9pWp0Z61bSKAMwAydoeS/gIsv9AvI9STpFaeACXAUPzI1eLuxWxA4emvRVhiV
         7KwXm0vHboV9Enld3AJ8Clud8stT5v8ukSIZbgy3V+Y97iOc79rvC0oPbWRM/xm7MO4A
         P6gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027616; x=1798632416;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE/Kb64zCrrKHNGqnlQ/dBZNocqgw1SwjFM+wbehCPE=;
        b=LvMPpzmdrArxLe+XoWuDC7rqDnBS8zkRwoxHaB/kQIWB/bLxQMzbLDW3hY/mClUURc
         V42JKjlLnf3V5z5WcmZ4YVM1OmJNgSF72VEh0wjl9L8lUaHSeGlyw/4d3dghVMWxNwms
         /y3PggtdR5I+tEo89oqUiGY6SXLaF/Ur/A6hSIike7ooWq6K7pXkW7ggNdWr1KkFACN6
         xFj0pBT4ix7A4WZopqx7WgY6eq52b5bS+tz53koNFP4Fyiz1Jyi9zhkcCxOnz/LTP94i
         KvqHM91PwRZ3LFU58EAC9URGXqSPauFxaVN8HlXsFL+wEDiCgoxwwWELkvGHvI5G+9+K
         Fn0A==
X-Forwarded-Encrypted: i=1; AL+hErG4KP9oZx5dAcTKuNqBJBN77+MNQoF3kpBq5rKpwL/zzH1AinHQD2LIFTBDSprf/7jVUyPxmHcrTZzXOioE@vger.kernel.org
X-Gm-Message-State: AB4q+uFhNnsqeNJHI0EGqDB5Ef/nUiMJTy3W9zuPqtxbcg0YBd6IQnhQ
	nOm5Vb2JVHQRWRViMHWtI8nqePfg5z3JSReSB8Yv1G7R1crMsLvPeGhjot0VwNaQAnmF/+h0aP6
	NgEFxqIhvc7TVsriMx2nm5f9HG+rqlCKzMpPwSTsZ4E75DNWit4rAgy0KwoWBfOVCm5jb
X-Gm-Gg: AZFdTZfV23yGDNpS1OFgQ+Wl0i+WIdrrnbamrzZ5q9JQRR+eavWIxvMdK/KvdDr26jx
	YKdcfRKvcbSqbsTORnkygNwhrrDqWIJPhMnQAxUaa9i1SrhbYhG+bV5a/Cs5sy+0hj+f1EuX5MU
	HbwY1MIvkbhHv5jluLYdsQbLvGwhh2RQiRGcorX8fSkniN+PMuwCIoTbq7cKzFfL+7Q+vgvdiGs
	pNNpxyr7b9WBfX/Kcg1JHfJwyHQvgZl0fFL4zJcYWRZGinnSnLcKlcH/sHLA+b6Op/2KqTTmIFz
	hXsjhgeu4DcdLW6FWjPubSsg8MzrKsoAqtsT4zTh2ucWOkY44znFefLDdsG/Aj4j1HFy7AwVa3V
	9tLMczuhdzcVvDYBoUCnXZOCzn2PJR1HkNoGOXFKS0BO3nyoTKmtFV5WIbM0g64d/tKyACiSvG4
	UFCcEJ7ojxNslrDA==
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34831155ad.10.1798027616003;
        Wed, 23 Dec 2026 04:06:56 -0800 (PST)
X-Received: by 2002:a17:903:41d2:b0:2f4:9110:a41f with SMTP id d9443c01a7336-2f77213c98dmr34830895ad.10.1798027615495;
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Received: from [192.168.88.8] ([183.82.128.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f78464155bsm25113175ad.0.2026.12.23.04.06.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 04:06:55 -0800 (PST)
Message-ID: <b1223772-0513-4614-9ed7-4857151cbd3a@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 17:36:49 +0530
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
Subject: Re: [PATCH 35/36] arm64: dts: qcom: glymur-crd: Enable AV1E video
 encoder
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-36-dipayaan.roy@oss.qualcomm.com>
 <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Language: en-US
From: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
In-Reply-To: <usszm5ljs2ueccstsk3d3r4ojs3gtpwplolvsjbqmajmz6qfff@d3nuefj4azk3>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: s440ExqPlEqX9jaGnnf8a4yWTDk56ydX
X-Authority-Analysis: v=2.4 cv=c/0+0h9l c=1 sm=1 tr=0 ts=6b2bb960 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=1VSHnFdfnKU9UjGYDkvCTQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=HQ2DRE5cJ9zgE-rZD6QA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: s440ExqPlEqX9jaGnnf8a4yWTDk56ydX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX+tK//A6hcck/
 w0nEvxPhsLTJuIV3OTGn+ol+a3SnkmQc86RBXDf09dP3PqOphyiHZFrWZqSOdFNCDN9lw7YNSvg
 U8b0Ep7Re+L3Q0eGF4RSkIsPFp/hj34=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA0NSBTYWx0ZWRfX8UE/9kIPzRXf
 S3SUjcNQgJEcrsLRkFngBUpE5hWRlGyaM9PofFvCkB/5qlIg5bQXY8J/VL931CaZzBl5+G2Uyut
 lf2N/AT6GQa8easY3bxEVCMGADGVWQ21Y71pq7E2F059KMCI0GJT/WqCDk2aj/WC+xbzEcA3zQo
 FBKIn0uCOXOJg65IUv+UteTyNOIONRmvhaccy8Fl/DnLyYqt/bCvVhxkcVXGf/grYoWQwvyWKsb
 FDNZARq+A7utfaCn/RLWNUNc1vkvs/tcjwq2SlNw7tDF3TuzpfdNcL6kyHaShxoCNF/z8HalRqw
 kxNYP4lk+diKIUHuAQH5XIZCy5/yJkwtUuoUjHEYCy+tls+d3JVuipjQm5uCR/38IcZd9fQto0Q
 Qq5Ozq6uQexl7QESkt7b+ixb1x+U0RA8LjL1FT2jjgdI3PVrYZM6xjxS2q/MTfvmqFHxnZ7vEqw
 wteSuXjsKryOo2a5PeQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230045

On 18-12-2026 00:52, Dmitry Baryshkov wrote:
> On Fri, Dec 18, 2026 at 12:16:23AM +0530, Dipayaan Roy wrote:
>> Enable the AV1E video encoder on the Glymur CRD with the CRD firmware.
>>
>> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 6 ++++++
>>  1 file changed, 6 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> index 58158b51fe29..7f15774f05c8 100644
>> --- a/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/glymur-crd.dtsi
>> @@ -589,6 +589,12 @@ vreg_l4h_e0_1p2: ldo4 {
>>  	};
>>  };
>>  
>> +&av1e {
>> +	firmware-name = "qcom/vpu/qcav1e8480.mbn";
> 
> Looking forward to getting it in linux-firmware.
> 
>> +
>> +	status = "okay";
>> +};
>> +
>>  &i2c9 {
>>  	clock-frequency = <400000>;
>>  
>> -- 
>> 2.43.0
>>
> 

Hi Dmitry,

Thanks for the feedback. I have initiated the internal process to make the AV1E firmware
available in linux-firmware and will keep you updated on the progress.

Regards
Dipayaan Roy

