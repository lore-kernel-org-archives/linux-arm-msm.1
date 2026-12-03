Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796313719;
	b=zixyRT4LKD5c2sSNAxTynSSICELmz0Q3Vx9I0JjYc2M+trRZdxoXMkEEwIHRwajn7A9m
	 braNhW6uUsTVcWcYNcI/DRvvMoUwcxmCH+FxyMCavYqGzQiNbe823GAiKxDfoRDvRZdJf
	 he1QJZMbXE6wCczIB4nJ5xCCOsKP5VBT/5iCdNdVULF4uxrPVztIFKbwkt1Jpv3jd0t6Q
	 KB+/QUVWhvny0Ma4JUvGO2vgFlLq16WpfCFcm+ckSyhI0v35U4KOkrAdoBAY7Gp+ZF3Yw
	 I0RwEQKKsd09Ii2CqQlkQ5uU5K+FFNp9AnySwmC8UGiHitL7NA9kdKDGcZ16Wd0ZyrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796313719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
	b=NHM/+d+WJ1ZG5+Rdh8xC5sqqQlXPNy9jLLb1uNU9uqc/NkS7uUnL06BaiC4JoveGJxvq
	 8bKJ+Xwm46v+lTl9rV5sWNshouiONx6WKJUmwxmtJRmJ6GKqaIka2qNbnmThzAQLcaND/
	 WuvWxEaDqC3y45SSPKsu0E1WxFmwj48aljG3IwowSggL/qVEIFpjGfPN3nQw0rBva8hAj
	 p3pLdEYKC3R066jWzNkSlpTnqgS6a46njE5Ce0AOosP41kBtGt5R8xA0gWsOOGxxzEKWu
	 bIryvs3amI+SUs4HYulqtQwcKniGfE5TktUz+wT2bX8GF2ozO6ofBRVrKVoiqv6m4UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rkt1XyZl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeIuFKXA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3653606A32C
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 16:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3653606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rkt1XyZl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TeIuFKXA
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmWsZ3919065
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 16:01:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=; b=Rkt1XyZlzF+RlP0o
	3mfuQHoJwV0bQySOjTivuaWp/nwEIM/u7HWB/I5Y9P5NzrlwbgAmHfXJoVCH8l28
	Tsc9J/LVV4jVY3Zp5xFFUa2VE/MmQU4N+kteWkVlV7aBu5SNLB3YKFRcbHnMf3c0
	k466+joaAvfHtoVUplZ0AX/sbsYmaoaiHkBo1SZEuBxbUzf1aVoloXvNee3/ReDm
	m07DGwyQ1sI8bjmMdGB6UmQZ6C/CNpTWEYJJ3HUYiY2V2F5GIjwM4oF81z7jom3u
	rv2+Fn7hDaum1gzJIrnlJBvPtimlq3xNuMJlssxFTKA8eWni/XxViovpC662OtM9
	n96U5A==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq10ax-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 16:01:52 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-8b4ed72293aso212467907b3.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 08:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796313712; x=1796918512; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
        b=TeIuFKXAsBT07FRXipixUsOZAH+wJ48YtGVvtEqtX8IXoGcBsWkzAYnVOUHqJkuw1n
         md+eHk4xmHP1+2UEJfp8xcKduxEEmCnkwB0eNwRSwhV5gxdEiaYwpnpAzfYhylCF97/U
         FC2kecwsKk0EvlPHsjqAIl3kBCGH/MRefm7cw7KD3QnxYBbL7LAlrFWd1M56bpuuUIHV
         cjz2BeN4QtuJjd+12IqPZyp3GNjwGLnkyzUs6TdIzPHuj1p3y4s3p2wOrx0GxmHHUsuv
         4OPXJdI4QnSetG57T1+Z0hZOmoLOyLzyQfFaBqnyRAgLbqB2mTyqVC8fdWBxLHzUwWUN
         X1NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796313712; x=1796918512;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZDQqNx1iZ+6l/LykX63jAQTw6ACeEx56BJXH0p0cnDA=;
        b=ewd33gkSmk14ETbuQR3CS/Csof2lZwM2xR/MJ5KznqSZP+HGhum3txM9myTNbq3E3Y
         9a/pWYWhkQr6EisAFPyCecWIgV8PlS3LHTto0MvtAcQgaYECObm2XMJIk/ioeJrreNdM
         hXMiPDOA9awBIUQo5wFRE0HM3Il9Gv7ZvLvsL2Q9RCnVq9Xez/A4b6GTe78fC+pP7YA/
         wTXeXPHiF4ZBvWJ8HNhPcv+3/d8RUYlBy1bva3YvrwoxT6jpaiAD05jBGqRWpgFIIaSW
         D7U4ZPEz2zgF63PLImdziKS00te3+NvhHS/x27WM9WpDOsC77bbGVTchw7FEVyGC62Ag
         W9rQ==
X-Forwarded-Encrypted: i=1; AL+hErEk4VSSnuwFSp3hrVDLxtAxLbp4yZzPsykqHS5M0C3qRDJxmZX4pJXrr2dopYYWD64PbzBxDBsOIykJd3aN@vger.kernel.org
X-Gm-Message-State: APuU4Z9I9wOgt2Z/v7SexrV4j97cnDnRbohN+0wdPUNSx2dPYGE22gL/
	rk6xFCEQ8aWLGuy278uTOzw7f9ft1iu2qt0yZprYuCaeN1MCJ7LDm9RJ4JFX/NZYNg2AG6dSrMv
	9KEO7tSDDI7cmiRsNAxVEWv5I9pAVCr/iREO+94XOrESwoYecZboyNr6DeW9lmnuddvZjIjQyVT
	+y
X-Gm-Gg: AZFdTZe8QF3ByPlAY8vLK1P3OQyez8ivHWt6kCeaGhZHIym75en0J9//K69+S6sp30q
	OL1gXnJEFrFeChK+KPqLHj1WZ0c3jl7zec31YA0wh8TXhYrCN0Z1S8Zp1lc21K0b773GbvAeV3s
	Xjk1CLlK7lJAlJ6/XPNNV23qm1IXIsxbhBm674CN4qIdlLLWHMkmudFi/JVXcp7Co5FEy8BeJI6
	vHnsVFDcvU0BRSYl1I/zzoImd/j769zGN0K1eG21ZtFKwO6dwzxpqhG+9P5TkM1ug18PpWdkRx/
	VVc1sWE3BYaQe5MciVZh2VB0nXR3pomwQp2+NCocjMlhwCK0ZeAe/jpQpKndbjW2CXtRnyRM9tZ
	DDcHf5GXNGs9ETYcjBpkP3x1Vd/Fc3Lra5/ag2uXLxab1/546bHPUW1E9+sGTqQjl6b3iZ/6y/i
	eeUkYATZb6avg=
X-Received: by 2002:a05:690e:43cb:b0:67d:a6fc:6bbb with SMTP id 956f58d0204a3-67df44f65admr9337654d50.87.1796313712120;
        Thu, 03 Dec 2026 08:01:52 -0800 (PST)
X-Received: by 2002:a05:690e:43cb:b0:67d:a6fc:6bbb with SMTP id 956f58d0204a3-67df44f65admr9337611d50.87.1796313711626;
        Thu, 03 Dec 2026 08:01:51 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm86818855e9.10.2026.12.03.08.01.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:01:50 -0800 (PST)
Message-ID: <19e03bd1-7532-40cb-a751-b01b930b7073@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 18:01:49 +0200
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
Subject: Re: [PATCH RESEND v2 03/12] media: qcom: camss: Add streams enable
 field to camss resources
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, Hitesh Patel <hitesh@ebytelogic.com>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
        Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
References: <20261125182326.2767771-1-gjorgji.rosikopulos@oss.qualcomm.com>
 <20261125182326.2767771-4-gjorgji.rosikopulos@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261125182326.2767771-4-gjorgji.rosikopulos@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX1mBbeg/a9mcq
 DP1HneIjd3L25bWELrohuCJtj1fpQfqoT0hvT3Es9R5rs96C2T0sTe1wxPTv1+i1WgIXuYSLKYF
 tx2QhOYyWpJxEnvfO75XniY1PS4JkS8=
X-Proofpoint-ORIG-GUID: LTpbfgp8NepFOvHJ3YfFT754tbPOIVWf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2MiBTYWx0ZWRfX2BnuZbi870XO
 HmIxjWZUx2qxdPPb9kejTNeeW9plBf9bm0JlozthLM8T58jxkVI4gfWkPAHrY0QbIc+RG0054oR
 zD71P0M4bFDIMLaaZ/+DjKrTBL/foUf7K3A8yoHDGxZINvkTcDLf1+lXKvp6l8Q047KjFD9GfKi
 d1suhYrC2dyp0EPMCBIQH62gYL4JBZC9je/VNta2x82LosmAWrciND1Ffmlyn/vr7R6iXqHBBxG
 N3X0ITY1u0wWroafB+Hv4R9mquZe0djfLgU0bKny77I0DjP/ROx2Y5kWHjGT2ASSCoo9vZBoGVt
 73+m5Ucqw6L8SJU0WgMCVtJHSPR1D2rZ40iOnrZC05ZSOK5jMfDypowZzqjILa/bHvwGOL+x9ik
 rxd5HkLWiUE6PcoVf7Z8JNr7zDZ00Q==
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b119270 cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=gmv_cWQL6D0Jf28gQFwA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: LTpbfgp8NepFOvHJ3YfFT754tbPOIVWf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 adultscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2611040001 definitions=main-2612030062



On 11/25/2026 8:23 PM, Gjorgji Rosikopulos wrote:
> Add a per-SoC streams_enable field to struct camss_resources, used by
> subsequent subdevices to select between the legacy s_stream()-based
> pipeline and the V4L2 subdev streams API.
> 
> Suggested-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss.h | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
> index 7564a7c46fa2..621ea2e3eba1 100644
> --- a/drivers/media/platform/qcom/camss/camss.h
> +++ b/drivers/media/platform/qcom/camss/camss.h
> @@ -121,6 +121,7 @@ struct camss_resources {
>  	const unsigned int tpg_num;
>  	const unsigned int csid_num;
>  	const unsigned int vfe_num;
> +	const bool streams_enable;

During the internal discussion we have decided to use stream_api by default. 
This means that no need of additional flag.
The v4l2 is backward compatible so everything should work as expected.
We will need to test on all platforms we can test and most probably
ask for the community members with old available boards to verify this patchet.

~Gjorgji

>  };
>  
>  struct camss {

