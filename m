Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448611;
	b=HofShPzPmYUJIbxt15W1poCjEYwP56jrA1nT7VJbaaGGiT+7edYW+oVa/u11Dg7cokmM
	 v83ETNWGwO8QXqXp7/gjMDP7VngFr9LryuxPcklm4kVdv8mPZayAsM1VcpL43uwOQqunr
	 y1m1f+kGpj5Pq1lq0eObRpHXUIMmxF4oWElJQit8cbqLy25SQs+1reD2USUh1JhMv/IZ2
	 PorLeZm5PIc2rCzducjCWWS2gIn1V0W8RoFdkVSb3CfJb4h63x988sVF+mslbQH5KAWHq
	 Lgqg0LvyGRG7QnHbEx/WkFO3KroOTB0JIKfWxDlsedk2ovdGNCdaYP+1sIl/2WNKSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=;
	b=zoXIeyxB+eijeiHhnZOn24GpnBSXusmHynzPhomq7dAA+bfX+uRxTAg9rAQWAZA+oBTd
	 o6C1y36KxDCrsJJxDndJDfW7ZLIz5KuFM/S0RT8FxpUsbEm5miGzKtZpbPwqb/GVzEYfQ
	 gEEeE84ifkqVMqcd9G5kjhqyc2u14K/AfZvSUxzuBHF/l3anO8JhLHOTd5mGMUO0937qt
	 WqwDWyQ7oPrthdqu9AACm6PDPx/s27fwVFdzljjEkTK1RgyWasa201CA3Wbp+tjYgAMpF
	 j4tvUpoIiFHKHgSlvSjKj7MkbpTtwevvbZhbakh/v3hDutQdAQvbKxn59s1P8pmhPuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="I/jGQ79p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="VY92VGs/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BDC9606A320
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BDC9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I/jGQ79p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VY92VGs/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFp5kB3946848
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:16:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=; b=I/jGQ79pVXY6mdfD
	BGMWDHFvmmynUxC/p2fgaeEuR5dR4aoR3LIXurvGAsJ6fk6ypJEjh1h44lLpFGgo
	YBe1l4UwSrkXXxqiQciuXXI8yXnH+8rC+I4s3cXDIiWhqgIYgsD9WsSoO2S7VMdz
	tS0WLYWXz2XwXn/X/QLYYHJX6npK5j3AKNlYIQpXBBPl422bRjMHIgbHIHFY8dfr
	adqb2shSaMIAFSgiLMmOlhd5p5a1E6xw4Y+rwC4g+kuHk/DpdBVRIS0C2Vhb1SWu
	J20yrjVF1O4XlEAj9NYy0qpktQDHM7cDwIPrzGLS3GO/qw7ngU03EqPS6Gm7YQ5w
	ymk3Fw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9aathn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 19:16:49 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1baa3f9aeso64689e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:16:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797448608; x=1798053408; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=;
        b=VY92VGs/eVzV6IWSZ3QqMYEJdLRVS7Xg86w30qcfmFFip58tBGQWg3eT/M0yIEc2HH
         I6l/EOGgKzcXwMdsAguMWJIkHKBDtQiGKlVybzY6ml1ZZzRHgUp0nZpgpFNsySm2mM+B
         jaPD5kBKukSioakXqT7H3iygUIU+e9ck/r/I/wI8bs+BbLLp0z0xoc5AL7Gw6JOMTC6b
         3eSfI9pdFq3Nm8zuAHYtfpjr8IvnSFXQjwHmazXqG6j2erSyCYt16HFwKlFoCWsAboTU
         jQZhHm7x6y0pcfWvjp9kLh0VzZs677nxbxeTnfTOAGMoOcSe7HP1Z5WZ5El4hqYCr5CM
         fuxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448608; x=1798053408;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QW2IWqVyrtkYx28lw5BZramI1g3ZLDV4P8pGQGZMa+U=;
        b=z6wo6wlcr+g05Hlx+b/mcdkCrIKaEn2isY3Kgsk+enFkTxO7DmOsPDfxK9HUJyaNq9
         2I5iJfyliUlbYlqcaco3mae6niIWlVupdfkFqfHGzicvVpYCK5EDKZrIcl9ELwwxJcpe
         XnfDNZrAYda+3M9ZAQIBKHCwr37J0pn4Ws9jpI3oVEXcGM/tHWfb7S7ozzUgcWKCwHSw
         hPgTKmx3BqHfD0XKXw/pJo1BEpIdGd9E2IUzjJgqc7HBF4J/6GZUvNMDIYIidW+qUShc
         +r5gEOWDCEwLOsJtt6m61cd6YSS8wYmEcCiwuyuBBESuIAoeiTEJqUBo4fYWUYxRxGj5
         p9qQ==
X-Forwarded-Encrypted: i=1; AL+hErEgl7PgMHBSuoRqWzQGFe4BzBGDmdqYh30fC4tTscHqaDJVdDk/RU9PAnknKbov/p+NYgn6ng1tuw8N0cyY@vger.kernel.org
X-Gm-Message-State: AB4q+uHC//wlH0BdtzH9d8A7f+4IKXisGb80IvgT83fg+sbULtTPfU9z
	SFlE6UtVUx7F6OD1+lCX930xc9pfS7TIEu00Y0Y6aGNm8Z01smhDIUI5/jWzsadB9RJzNwUzSrG
	isvcQTngN+gaaIw52R4g0/+CA/4d5ilPMKKj4CmLcLLr4Ujq53HhZ/OfFHj8Ck5nSJcgM
X-Gm-Gg: AZFdTZceWWl5DdwfuwoBlzinto0mW5NAvENJ7X7OnAMxVSw22LSnAnUfKUXezA7WWNG
	kKIZxwUtzMzVTLEErMKUORH5Mx+tiHfl3/MpuKsWnbEXg8Aze/TpNqDv1WbjoqOCy2LNiI9Ccm4
	Z0eIMxrRwbYAZNbLFWaCnJVvH4bNP2tO/4xpZTcQnr4plc+UI/ZCdXGfm7tpW6XLm4sETLVbX8M
	J1/FQKloO+0FeYqZi3oNSZW8gBFNMVx3Bv+sXPa6dCciYUzns0nZ3tbbuaG1J7I6P108ZAMqusS
	o9oe7dzb/9RiccSUPXaM74pbXpi2K5KCrwIoHs59Aktkqk/Yf2o0YLsRDolp24pVIIwR6tSulKr
	S0VrETJ2YcMpKcYJeO7cnK99Yx63BFK1SYAH+Q5SqECEvgQHmTWMVO52q2ZI492su/9APHz17y3
	cS/TIYopQq0Te048mY6RQivFI=
X-Received: by 2002:a05:6122:1c84:b0:5f0:f3c:6475 with SMTP id 71dfb90a1353d-5f1ab6799e6mr2370182e0c.12.1797448608502;
        Wed, 16 Dec 2026 11:16:48 -0800 (PST)
X-Received: by 2002:a05:6122:1c84:b0:5f0:f3c:6475 with SMTP id 71dfb90a1353d-5f1ab6799e6mr2370159e0c.12.1797448608067;
        Wed, 16 Dec 2026 11:16:48 -0800 (PST)
Received: from [192.168.1.35] ([85.196.172.179])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4ca1sm104723066b.47.2026.12.16.11.16.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 11:16:47 -0800 (PST)
Message-ID: <aa962858-d635-44ec-9cd1-9dc5ef5e3cbc@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 21:16:45 +0200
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
Subject: Re: [PATCH] media: qcom: camss: csid: Handle all source pads in
 csid_try_format()
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Robert Foss <rfoss@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
        Milen Mitkov <quic_mmitkov@quicinc.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261216-camss-compliance-v1-1-96a572e44403@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22e3a1 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=Q/e3f29T3Hw2hnAEzBPF7w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=ve6gnWneCSnV6d0Z_vAA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: rssW-0rsidjjA82mGf5_3RfN-ugtvsX8
X-Proofpoint-GUID: rssW-0rsidjjA82mGf5_3RfN-ugtvsX8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfXy+zKE/RxD6NJ
 UeYhSN/GMi6vTEWjPmgAnkjVk35Ucai/BbkZTP2OidRwaqYr2JDM0MJaJWMSGNwc4a8juGed2e7
 FJR0ayZ5qg5se3+mt+y+5J9tbCja3Rk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3NiBTYWx0ZWRfX7hH7wdRMCiqr
 KuWDOsFvZPeybRwypQXGjZDEf2IIpDYhhJ4qfESR0YQrGzG3NNdt5XVK+ao+QIJ1iFfMTquWsTj
 U3QdcxjZDwq1dX/Mad5q3dfYaODIle7923hnNbGtK6EmQt3vyFGk1t5JEVB41dqN7h1IMc55U+y
 JIi4OZCxOvViC2BkVWRJizr8mwH+3svs2zABlsm4Qv3kNtt6IdMWXXHXpkZ/RwMkQrwFVfw5ioQ
 XmGfv8WYkGCMEvXnw+RxQhczOEiouRCazQ/jOaHApbX32sN18hjEpiKwFOxEMbUX2DaCPaIr/WG
 2tlo52xR7LfFSPcarKHn1nWXUGkjR4g6Iiceis1Tny+hD2QrNlblrqMfT6jXHkG/UIh+sOhN1pT
 YsIPxf3GSTPfVMYjhi6/WlhqtfPi7gcbeRKzf0kautCy5YqXqYWb+SLVn8YYmwn0qsd8vFZhMN2
 fQtCpGWXgSz8IqjWf+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160076

Hi Loic,

On 12/16/2026 7:37 PM, Loic Poulain wrote:
> Since the introduction of virtual channel support, CSID has four source
> pads, but csid_try_format() only handles MSM_CSID_PAD_SRC (pad 1). For
> source pads 2 to 4 the requested format is returned unmodified, which
> breaks frame size enumeration and set format, as reported by
> v4l2-compliance:
> 
>   fail: v4l2-test-subdevs.cpp(171): fse.max_width == ~0U || fse.max_height == ~0U
>   fail: v4l2-test-subdevs.cpp(448): s_fmt.format.code == ~0U
> 
> Apply the source pad handling to all source pads.
> 
> Fixes: 3c4ed72a16bc ("media: camss: sm8250: Virtual channels for CSID")
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
> index e8ecac3505b7..64508633b2a2 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid.c
> @@ -843,7 +843,7 @@ static void csid_try_format(struct csid_device *csid,
>  
>  		break;
>  
> -	case MSM_CSID_PAD_SRC:
> +	default:
>  		if (csid->testgen.nmodes == CSID_PAYLOAD_MODE_DISABLED ||
>  		    csid->testgen_mode->cur.val == 0) {
>  			/* Test generator is disabled, */

For me if/else here is more readable, it is really one sink pad and everything else is source.
But i am totally fine with this change as it is as well.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji

> 
> ---
> base-commit: 065bc586f60ad077f3887e9d1ebf3b8b9600aecf
> change-id: 20261216-camss-compliance-573312a3b40b
> 
> Best regards,
> --  
> Loic Poulain <loic.poulain@oss.qualcomm.com>

